#include "sbst.inc"

.macro SHA256_VEC x
    li   a1, \x
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
.endm

SBST_BEGIN
    SBST_SIG_INIT
    SHA256_VEC 0xf0f0f0f0
    SHA256_VEC 0x0f0f0f0f
    SHA256_VEC 0xd739543b
    SHA256_VEC 0x431162a4
    SHA256_VEC 0xf9495568
    ret
SBST_END