# zkn/sha256

**Target:** the four RV32 SHA-256 instructions: `sha256sig0`, `sha256sig1`,
`sha256sum0`, and `sha256sum1`. Runs on configurations providing `zknh` (the
task configuration is `crypto`).

## Method

All four instructions are exercised with zero, all-ones, walking-one,
walking-zero, alternating, and asymmetric operands. Each result contributes to
one rotating SBST signature.

## Results

| Configuration | Cycles | Fault list | Coverage (prime faults) |
|---|---|---|---|
| `crypto` | 267 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 42.46 %, alone (`TESTS=zkn/example`, whole program 1250 cycles) |
| `crypto` | 26692 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 97.22 %, all tests (`TESTS=zkn/aes zkn/sha256 zkn/sha512`, whole program 28958 cycles) |
| `crypto` | 4911 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 15.26 %, alone (`TESTS=zkn/sha256`, whole program 5883 cycles) |

## Use of AI tools

Copilot AI was used to prepare instruction tests and report structure. This first version consists in a "brute-force" approach with a large number of vectors and multiple iterations for each instruction. In the next iterations we will aim to optimize for cycle count. 
