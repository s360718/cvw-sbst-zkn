#include "sbst.inc"
#include "vectors.inc"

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

SBST_BEGIN
    SBST_SIG_INIT
    la   t0, sha512_vectors
    la   t1, sha512_vectors_end
1:
    beq  t0, t1, 2f
    lw   a1, 0(t0)
    lw   a2, 4(t0)
    SHA512_ALL
    addi t0, t0, 8
    j    1b

2:
    li   t0, 1
    li   t1, 0x80000000
    li   t2, -1
3:
    mv   a1, t0
    li   a2, 0
    SHA512_ALL
    li   a1, 0
    mv   a2, t0
    SHA512_ALL
    mv   a1, t1
    mv   a2, t2
    SHA512_ALL
    mv   a1, t2
    mv   a2, t1
    SHA512_ALL
    slli t0, t0, 1
    srli t1, t1, 1
    bnez t0, 3b
    ret
SBST_END
