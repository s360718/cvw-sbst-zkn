#include "sbst.inc"
#include "vectors.inc"

SBST_BEGIN
    la   t0, aes_vectors
    la   t1, aes_vectors_end
    SBST_SIG_INIT
    li   a1, 0
1:
    lw   a2, 0(t0)
    aes32esi  a3, a1, a2, 0
    aes32esi  a3, a3, a2, 1
    aes32esi  a3, a3, a2, 2
    aes32esi  a3, a3, a2, 3
    SBST_SIG a3
    aes32esmi a3, a1, a2, 0
    aes32esmi a3, a3, a2, 1
    aes32esmi a3, a3, a2, 2
    aes32esmi a3, a3, a2, 3
    SBST_SIG a3
    aes32dsi  a3, a1, a2, 0
    aes32dsi  a3, a3, a2, 1
    aes32dsi  a3, a3, a2, 2
    aes32dsi  a3, a3, a2, 3
    SBST_SIG a3
    aes32dsmi a3, a1, a2, 0
    aes32dsmi a3, a3, a2, 1
    aes32dsmi a3, a3, a2, 2
    aes32dsmi a3, a3, a2, 3
    SBST_SIG a3
    addi t0, t0, 4
    bne t0, t1, 1b
    ret
    
SBST_END