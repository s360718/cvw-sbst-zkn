#include "sbst.inc"
#include "vectors.inc"

SBST_BEGIN
    SBST_SIG_INIT
    la   t0, sha512_vectors
    la   t1, sha512_vectors_end
1:
    beq  t0, t1, 2f
    lw   a1, 0(t0)
    lw   a2, 4(t0)
    sha512sum1r a3, a1, a2
    SBST_SIG a3
    addi t0, t0, 8
    j    1b

2:
    li   t0, 1
    li   t1, -1
3:
    mv   a1, t0
    li   a2, 0
    sha512sum1r a3, a1, a2
    SBST_SIG a3
    li   a1, 0
    mv   a2, t0
    sha512sum1r a3, a1, a2
    SBST_SIG a3
    not  t2, t0
    mv   a1, t2
    mv   a2, t1
    sha512sum1r a3, a1, a2
    SBST_SIG a3
    mv   a1, t1
    mv   a2, t2
    sha512sum1r a3, a1, a2
    SBST_SIG a3
    slli t0, t0, 1
    bnez t0, 3b
    ret
SBST_END
