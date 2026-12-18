/* Each pair is {low 32 bits, high 32 bits} of a SHA-512 input value. */
SBST_RODATA
sha512_vectors:
    .word 0x00000000, 0x00000000
    .word 0xffffffff, 0xffffffff
    .word 0xaaaaaaaa, 0x55555555
    .word 0x55555555, 0xaaaaaaaa
    .word 0x01234567, 0x89abcdef
    .word 0x89abcdef, 0x01234567
    .word 0x80000000, 0x00000001
    .word 0x00000001, 0x80000000
    .word 0x7fffffff, 0xfffffffe
    .word 0xfedcba98, 0x76543210
    .word 0xf3bcc908, 0x6a09e667
    .word 0x84caa73b, 0xbb67ae85
    .word 0xfe94f82b, 0x3c6ef372
    .word 0x5f1d36f1, 0xa54ff53a
    .word 0xffff0000, 0x0000ffff
    .word 0x0000ffff, 0xffff0000
sha512_vectors_end:
