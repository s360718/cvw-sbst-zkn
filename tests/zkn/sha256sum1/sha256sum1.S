/* Focused functional test of sha256sum1 over edge and mixed-bit operands. */
#include "sbst.inc"

SBST_BEGIN
    SBST_SIG_INIT
    li   a1, 0x00000000
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0xffffffff
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x80000000
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x00000001
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0xaaaaaaaa
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x55555555
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x01234567
    sha256sum1 a3, a1
    SBST_SIG a3
    li   a1, 0x89abcdef
    sha256sum1 a3, a1
    SBST_SIG a3
    ret
SBST_END
