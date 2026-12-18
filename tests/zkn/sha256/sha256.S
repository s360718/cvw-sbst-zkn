#include "sbst.inc"

SBST_BEGIN
    SBST_SIG_INIT
    li   t0, 0
1:
    li   a1, 0
    beqz t0, 2f
    li   a1, -1
2:
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    addi t0, t0, 1
    li   t1, 2
    bltu t0, t1, 1b

    li   t0, 1
    li   t1, 0x80000000
3:
    mv   a1, t0
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    mv   a1, t1
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    slli t0, t0, 1
    srli t1, t1, 1
    bnez t0, 3b

    li   a1, 0xaaaaaaaa
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x55555555
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x01234567
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x89abcdef
    sha256sig0 a3, a1
    SBST_SIG a3
    sha256sig1 a3, a1
    SBST_SIG a3
    sha256sum0 a3, a1
    SBST_SIG a3
    sha256sum1 a3, a1
    SBST_SIG a3
    ret
SBST_END
