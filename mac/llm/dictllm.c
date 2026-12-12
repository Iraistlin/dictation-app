// A small C front for llama.cpp, so Swift can load it with dlopen and call
// four plain functions instead of passing llama.cpp's structs across.
// Built by mac/scripts/build-llm.sh into libdictllm.dylib.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "llama.h"

#pragma clang diagnostic ignored "-Wdeprecated-declarations"

typedef struct {
    struct llama_model *model;
    struct llama_context *ctx;
    const struct llama_vocab *vocab;
    int n_ctx;
    llama_token end_of_turn;  // <|im_end|>, in case the model file doesn't mark it as an end token
} dictllm;

static int verbose(void) { return getenv("DICTLLM_VERBOSE") != NULL; }

static void quiet(enum ggml_log_level level, const char *text, void *user) {
    (void)level; (void)text; (void)user;
}

// Loads a GGUF model. The weights are memory-mapped, so they cost little until used.
// gpu: 1 to run on Metal, 0 for the CPU. Returns NULL on failure.
void *dictllm_open(const char *path, int n_ctx, int gpu, int threads) {
    static int ready = 0;
    if (!ready) {
        if (!getenv("DICTLLM_VERBOSE")) llama_log_set(quiet, NULL);
        llama_backend_init();
        ready = 1;
    }
    struct llama_model_params mp = llama_model_default_params();
    mp.n_gpu_layers = gpu ? 999 : 0;
    struct llama_model *model = llama_model_load_from_file(path, mp);
    if (!model) return NULL;
    struct llama_context_params cp = llama_context_default_params();
    cp.n_ctx = (uint32_t)n_ctx;
    cp.n_batch = (uint32_t)n_ctx;
    // The scratch space for one step holds a score for every word in the
    // vocabulary (130k) for each token in a step, so small steps save
    // ~200 MB. Prompts here are short, so this costs little speed.
    cp.n_ubatch = 128;
    if (!gpu) {
        // Keep everything on the CPU, including the attention cache.
        cp.offload_kqv = false;
        cp.op_offload = false;
    }
    cp.n_threads = threads;
    cp.n_threads_batch = threads;
    struct llama_context *ctx = llama_init_from_model(model, cp);
    if (!ctx) { llama_model_free(model); return NULL; }
    dictllm *h = calloc(1, sizeof(dictllm));
    h->model = model; h->ctx = ctx; h->vocab = llama_model_get_vocab(model); h->n_ctx = n_ctx;
    llama_token t[4];
    const char *eot = "<|im_end|>";
    h->end_of_turn = llama_tokenize(h->vocab, eot, (int32_t)strlen(eot), t, 4, false, true) == 1 ? t[0] : -1;
    return h;
}

// Greedy generation from a fully formatted prompt (chat template already applied).
// Returns a malloc'd UTF-8 string (free with dictllm_free_string), or NULL on failure.
char *dictllm_generate(void *handle, const char *prompt, int max_tokens) {
    dictllm *h = handle;
    if (!h || !prompt) return NULL;
    llama_memory_clear(llama_get_memory(h->ctx), true);
    int32_t len = (int32_t)strlen(prompt);
    int32_t n = -llama_tokenize(h->vocab, prompt, len, NULL, 0, false, true);
    if (n <= 0 || n >= h->n_ctx) return NULL;
    llama_token *toks = malloc(sizeof(llama_token) * (size_t)n);
    if (llama_tokenize(h->vocab, prompt, len, toks, n, false, true) != n) { free(toks); return NULL; }
    if (n + max_tokens > h->n_ctx) max_tokens = h->n_ctx - n;
    if (verbose()) fprintf(stderr, "dictllm: prompt %d tokens\n", n);
    if (llama_decode(h->ctx, llama_batch_get_one(toks, n)) != 0) { free(toks); return NULL; }
    free(toks);
    if (verbose()) fprintf(stderr, "dictllm: prompt read\n");

    struct llama_sampler *smpl = llama_sampler_chain_init(llama_sampler_chain_default_params());
    llama_sampler_chain_add(smpl, llama_sampler_init_greedy());
    size_t cap = 4096, used = 0;
    char *out = malloc(cap);
    out[0] = 0;
    for (int i = 0; i < max_tokens; i++) {
        llama_token tok = llama_sampler_sample(smpl, h->ctx, -1);
        if (llama_vocab_is_eog(h->vocab, tok) || tok == h->end_of_turn) break;
        char piece[256];
        int32_t k = llama_token_to_piece(h->vocab, tok, piece, sizeof piece, 0, false);
        if (k > 0) {
            if (used + (size_t)k + 1 > cap) { cap = (cap + (size_t)k) * 2; out = realloc(out, cap); }
            memcpy(out + used, piece, (size_t)k);
            used += (size_t)k;
            out[used] = 0;
        }
        if (llama_decode(h->ctx, llama_batch_get_one(&tok, 1)) != 0) break;
    }
    llama_sampler_free(smpl);
    if (verbose()) {
        fprintf(stderr, "dictllm: wrote %zu bytes\n", used);
        llama_perf_context_print(h->ctx);
        llama_perf_context_reset(h->ctx);
    }
    return out;
}

void dictllm_free_string(char *s) { free(s); }

void dictllm_close(void *handle) {
    dictllm *h = handle;
    if (!h) return;
    llama_free(h->ctx);
    llama_model_free(h->model);
    free(h);
}
