# zkn/aes

**Target:** the four RV32 AES instructions: `aes32esi`, `aes32esmi`,
`aes32dsi`, and `aes32dsmi` (forward/inverse S-box, with/without MixColumns).
Runs on configurations providing `zknd` and `zkne` (the task configuration is
`crypto`).

## Method

The vector table covers every byte value from `0x00` through `0xff`. For each
word the routine executes all four byte selectors for all four AES instruction
forms, first with a zero `rs1` and then with varying non-zero `rs1` values. Every
result contributes to one rotating SBST signature.

## Results
| Configuration | Cycles | Fault list | Coverage (prime faults) |
|---|---|---|---|
| `crypto` | 267 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 42.46 %, alone (`TESTS=zkn/example`, whole program 1250 cycles) |
| `crypto` | 53096 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 97.23 %, all tests (`TESTS=zkn/aes zkn/sha256 zkn/sha512`, whole program 55362 cycles) |
| `crypto` | 33616 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 65.13 %, alone (`TESTS=zkn/aes`, whole program 34588 cycles) |


## Use of AI tools

Copilot AI was used to prepare instruction tests and report structure. This first version consists in a "brute-force" approach with a large number of vectors and multiple iterations for each instruction. In the next iterations we will aim to optimize for cycle count. 
