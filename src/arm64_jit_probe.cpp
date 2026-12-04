#include "orbisarm/a64_emitter.hpp"
#include <cerrno>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <iostream>
#if defined(__linux__)
#include <sys/mman.h>
#include <unistd.h>
#endif

#if defined(__aarch64__) && defined(__linux__)
int main() {
    orbisarm::A64Emitter emitter;
    emitter.movz_w(0, 20);
    emitter.add_imm_w(0, 0, 22);
    emitter.ret();
    const auto& words = emitter.words();
    const long raw_page_size = ::sysconf(_SC_PAGESIZE);
    if (raw_page_size <= 0) { std::cerr << "sysconf(_SC_PAGESIZE) failed\n"; return 1; }
    const auto page_size = static_cast<std::size_t>(raw_page_size);
    const auto code_size = words.size() * sizeof(words.front());
    void* page = ::mmap(nullptr, page_size, PROT_READ | PROT_WRITE,
                        MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    if (page == MAP_FAILED) { std::cerr << "mmap: " << std::strerror(errno) << '\n'; return 1; }
    std::memcpy(page, words.data(), code_size);
    if (::mprotect(page, page_size, PROT_READ | PROT_EXEC) != 0) {
        std::cerr << "mprotect RX: " << std::strerror(errno) << '\n';
        (void)::munmap(page, page_size); return 1;
    }
    auto* begin = static_cast<char*>(page);
    __builtin___clear_cache(begin, begin + code_size);
    using Fn = std::uint32_t (*)();
    const auto fn = reinterpret_cast<Fn>(page);
    const auto result = fn();
    (void)::munmap(page, page_size);
    std::cout << "OrbisARM ARM64 JIT probe returned: " << result << '\n';
    return result == 42u ? 0 : 1;
}
#else
int main() {
    std::cout << "SKIP: execution probe requires native Linux/AArch64.\n";
    return 77;
}
#endif
