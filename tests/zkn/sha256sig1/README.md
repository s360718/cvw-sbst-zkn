# zkn/sha256sig1

Tests `sha256sig1` on zero, all-ones, single-bit, alternating-bit, and mixed-bit
operands. Generate the expected signature from the RTL with:

```sh
make golden CONFIG=crypto TESTS=zkn/sha256sig1
```
