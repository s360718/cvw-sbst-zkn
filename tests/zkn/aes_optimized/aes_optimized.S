#include "sbst.inc"
#include "vectors.inc"

.macro ROUND op
    \op a3, a3, a2, 0
    \op a3, a3, a2, 1
    \op a3, a3, a2, 2
    \op a3, a3, a2, 3
.endm

.macro FINAL op, word
    li   a2, \word
    ROUND \op
    SBST_SIG a3
.endm

SBST_BEGIN
    SBST_SIG_INIT
    li   a3, 0
    li   a2, 0x03020100        /* bytes 0..3 */
    li   t0, 0x04040404        /* step to the next four bytes */
    li   t1, 0x04030200        /* value of a2 after 0xfffefdfc */
1:
    ROUND aes32esmi
    ROUND aes32dsmi
    SBST_SIG a3
    add  a2, a2, t0
    bne  a2, t1, 1b

    FINAL aes32esi, 0x52525252 /* S-box output 0x00 */
    FINAL aes32esi, 0x7d7d7d7d /* S-box output 0xff */
    FINAL aes32dsi, 0x63636363 /* inverse S-box output 0x00 */
    FINAL aes32dsi, 0x16161616 /* inverse S-box output 0xff */
    ret
SBST_END
