# zkn/sha256sum0

Tests `sha256sum0` on zero, all-ones, single-bit, alternating-bit, and mixed-bit
operands. Generate the expected signature from the RTL with:

```sh
make golden CONFIG=crypto TESTS=zkn/sha256sum0
```
