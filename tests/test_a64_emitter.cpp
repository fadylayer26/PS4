#include "orbisarm/a64_emitter.hpp"
#include <iostream>
int main() {
    orbisarm::A64Emitter e;
    e.movz_w(0,20); e.add_imm_w(0,0,22); e.ret();
    const auto& w=e.words();
    if (w.size()!=3 || w[0]!=0x52800280u || w[1]!=0x11005800u || w[2]!=0xD65F03C0u) {
        std::cerr << "unexpected AArch64 encoding\n"; return 1;
    }
    try { orbisarm::A64Emitter bad; bad.movz_w(31,1); }
    catch (const std::invalid_argument&) { std::cout << "PASS: encodings and invalid-register guard\n"; return 0; }
    std::cerr << "invalid register was not rejected\n"; return 1;
}
