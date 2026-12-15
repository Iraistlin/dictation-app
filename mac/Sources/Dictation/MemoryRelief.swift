import Darwin

/// Hands memory that was freed but kept by the allocator back to macOS.
///
/// When a model unloads, its buffers are freed, but malloc keeps many of the
/// pages for later use, and Activity Monitor still counts them as Nook's.
/// Each load and unload left a few more behind, so idle memory crept up with
/// use. Asking malloc to give them back costs a few milliseconds, once per unload.
enum MemoryRelief {
    static func now() {
        _ = malloc_zone_pressure_relief(nil, 0)
    }
}
