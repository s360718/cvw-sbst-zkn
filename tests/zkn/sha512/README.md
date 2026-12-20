# zkn/sha512

**Target:** the six RV32 SHA-512 instructions: high and low result halves of
`sha512sig0` and `sha512sig1`, plus `sha512sum0r` and `sha512sum1r`. Runs on
configurations providing `zknh` (the task configuration is `crypto`).

## Method

The paired-word table exercises zero, all-ones, alternating, asymmetric, and
boundary 64-bit inputs. The routine also walks a single one through each input
half, with complementary patterns in the other half. Every instruction's
result contributes to one rotating SBST signature.

## Results

| Configuration | Cycles | Fault list | Coverage (prime faults) |
|---|---|---|---|
| `crypto` | 267 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 42.46 %, alone (`TESTS=zkn/example`, whole program 1250 cycles) |
| `crypto` | 26692 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 97.22 %, all tests (`TESTS=zkn/aes zkn/sha256 zkn/sha512`, whole program 28958 cycles) |
| `crypto` | 14569 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 17.53%, alone (`TESTS=zkn/sha512`, whole program 15541 cycles) |

## Use of AI tools

Copilot AI was used to prepare instruction tests and report structure. This first version consists in a "brute-force" approach with a large number of vectors and multiple iterations for each instruction. In the next iterations we will aim to optimize for cycle count. 
