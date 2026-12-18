# zkn/sha256

**Target:** the four RV32 SHA-256 instructions: `sha256sig0`, `sha256sig1`,
`sha256sum0`, and `sha256sum1`. Runs on configurations providing `zknh` (the
task configuration is `crypto`).

## Method

All four instructions are exercised with zero, all-ones, walking-one,
walking-zero, alternating, and asymmetric operands. Each result contributes to
one rotating SBST signature.

## Results

## What remains, and why

## Use of AI tools

Copilot AI was used to prepare instruction tests and report structure. This first version consists in a "brute-force" approach with a large number of vectors and multiple iterations for each instruction. In the next iterations we will aim to optimize for cycle count. 
