#pragma once
#include <cstdint>
#include <stdexcept>
#include <vector>

namespace orbisarm {
// Minimal AArch64 emitter for the first native JIT smoke test; not a general assembler.
class A64Emitter final {
public:
    void movz_w(std::uint8_t rd, std::uint16_t immediate) {
        check_register(rd);
        code_.push_back(0x52800000u | (static_cast<std::uint32_t>(immediate) << 5u) | rd);
    }
    void add_imm_w(std::uint8_t rd, std::uint8_t rn, std::uint16_t immediate) {
        check_register(rd); check_register(rn);
        if (immediate >= 4096u) throw std::invalid_argument("ADD immediate must be < 4096");
        code_.push_back(0x11000000u | (static_cast<std::uint32_t>(immediate) << 10u) |
                        (static_cast<std::uint32_t>(rn) << 5u) | rd);
    }
    void ret() { code_.push_back(0xD65F03C0u); }
    [[nodiscard]] const std::vector<std::uint32_t>& words() const noexcept { return code_; }
private:
    static void check_register(std::uint8_t reg) {
        if (reg > 30u) throw std::invalid_argument("register must be x0..x30");
    }
    std::vector<std::uint32_t> code_;
};
} // namespace orbisarm
