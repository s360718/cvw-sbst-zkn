#include "sbst.inc"
#include "vectors.inc"

SBST_BEGIN
    la   t0, aes_vectors
    la   t1, aes_vectors_end
    SBST_SIG_INIT
    li   a1, 0
1:
    beq  t0, t1, 2f
    lw   a2, 0(t0)
    aes32esi  a3, a1, a2, 0
    SBST_SIG a3
    aes32esi  a3, a1, a2, 1
    SBST_SIG a3
    aes32esi  a3, a1, a2, 2
    SBST_SIG a3
    aes32esi  a3, a1, a2, 3
    SBST_SIG a3
    aes32esmi a3, a1, a2, 0
    SBST_SIG a3
    aes32esmi a3, a1, a2, 1
    SBST_SIG a3
    aes32esmi a3, a1, a2, 2
    SBST_SIG a3
    aes32esmi a3, a1, a2, 3
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 0
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 1
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 2
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 3
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 0
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 1
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 2
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 3
    SBST_SIG a3
    addi t0, t0, 4
    j    1b

2:
    la   t0, aes_vectors
    la   t1, aes_vectors_end
    li   t2, 0x13579bdf
3:
    beq  t0, t1, 4f
    lw   a2, 0(t0)
    xor  a1, a2, t2
    aes32esi  a3, a1, a2, 0
    SBST_SIG a3
    aes32esi  a3, a1, a2, 1
    SBST_SIG a3
    aes32esi  a3, a1, a2, 2
    SBST_SIG a3
    aes32esi  a3, a1, a2, 3
    SBST_SIG a3
    aes32esmi a3, a1, a2, 0
    SBST_SIG a3
    aes32esmi a3, a1, a2, 1
    SBST_SIG a3
    aes32esmi a3, a1, a2, 2
    SBST_SIG a3
    aes32esmi a3, a1, a2, 3
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 0
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 1
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 2
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 3
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 0
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 1
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 2
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 3
    SBST_SIG a3
    xori t2, t2, -1
    addi t0, t0, 4
    j    3b
4:
    ret
SBST_END
