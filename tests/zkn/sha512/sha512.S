#include "sbst.inc"

.macro SHA512_ALL
    sha512sig0h a3, a1, a2
    SBST_SIG a3
    sha512sig0l a3, a1, a2
    SBST_SIG a3
    sha512sig1h a3, a1, a2
    SBST_SIG a3
    sha512sig1l a3, a1, a2
    SBST_SIG a3
    sha512sum0r a3, a1, a2
    SBST_SIG a3
    sha512sum1r a3, a1, a2
    SBST_SIG a3
.endm

.macro SHA512_VEC x, y
    li   a1, \x
    li   a2, \y
    SHA512_ALL
.endm

SBST_BEGIN
    SBST_SIG_INIT
    SHA512_VEC 0xffffffff, 0x0000ffff
    SHA512_VEC 0x00000000, 0xffff0000
    SHA512_VEC 0x00ff00ff, 0xf0f0f0f0
    SHA512_VEC 0xf0f0f0f0, 0x00ff00ff
    SHA512_VEC 0x0000ffff, 0xffffffff
    ret
SBST_END