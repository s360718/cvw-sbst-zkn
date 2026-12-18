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

## What remains, and why

## Use of AI tools

Copilot AI was used to prepare instruction tests and report structure. This first version consists in a "brute-force" approach with a large number of vectors and multiple iterations for each instruction. In the next iterations we will aim to optimize for cycle count. 
