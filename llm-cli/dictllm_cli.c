// The phone's text model helper: the same C front the Mac app uses
// (mac/llm/dictllm.c), wrapped in a small program the app starts only when
// it needs the model. It keeps the model loaded between requests and exits
// by itself after a few idle minutes, which hands all of its memory back.
//
// Usage: libdictllm.so MODEL.gguf THREADS CONTEXT IDLE_SECONDS
// Requests on stdin:   "GEN <max_tokens> <prompt_bytes>\n" then the prompt.
// Answers on stdout:   "OK <bytes>\n" then the text, or "ERR <reason>\n".
// The first line it writes is "READY" or "ERR <reason>".
// Built for arm64 Android by llm-cli/build-android.sh.
#include <errno.h>
#include <poll.h>
#include <unistd.h>
#include "dictllm.c"

static int read_line(char *buf, size_t cap, int idle_ms) {
    size_t n = 0;
    while (n + 1 < cap) {
        if (n == 0 && idle_ms > 0) {
            struct pollfd p = { .fd = 0, .events = POLLIN };
            int r = poll(&p, 1, idle_ms);
            if (r == 0) return -2;  // idle: time to exit
            if (r < 0 && errno != EINTR) return -1;
        }
        char c;
        ssize_t k = read(0, &c, 1);
        if (k <= 0) return -1;
        if (c == '\n') break;
        buf[n++] = c;
    }
    buf[n] = 0;
    return (int)n;
}

static int read_all(char *buf, size_t len) {
    size_t got = 0;
    while (got < len) {
        ssize_t k = read(0, buf + got, len - got);
        if (k <= 0) return -1;
        got += (size_t)k;
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 5) { fprintf(stderr, "usage: %s MODEL THREADS CONTEXT IDLE_SECONDS\n", argv[0]); return 2; }
    int threads = atoi(argv[2]), n_ctx = atoi(argv[3]), idle = atoi(argv[4]);
    void *h = dictllm_open(argv[1], n_ctx, 0, threads);
    if (!h) { printf("ERR could not open the model\n"); fflush(stdout); return 1; }
    printf("READY\n");
    fflush(stdout);
    char line[128];
    for (;;) {
        int r = read_line(line, sizeof line, idle * 1000);
        if (r < 0) break;
        int max_tokens = 0;
        long bytes = 0;
        if (sscanf(line, "GEN %d %ld", &max_tokens, &bytes) != 2 || bytes <= 0 || bytes > 1000000) {
            printf("ERR bad request\n");
            fflush(stdout);
            continue;
        }
        char *prompt = malloc((size_t)bytes + 1);
        if (!prompt || read_all(prompt, (size_t)bytes) != 0) { free(prompt); break; }
        prompt[bytes] = 0;
        char *out = dictllm_generate(h, prompt, max_tokens);
        free(prompt);
        if (!out) {
            printf("ERR the model couldn't finish\n");
        } else {
            printf("OK %zu\n", strlen(out));
            fwrite(out, 1, strlen(out), stdout);
            dictllm_free_string(out);
        }
        fflush(stdout);
    }
    dictllm_close(h);
    return 0;
}
