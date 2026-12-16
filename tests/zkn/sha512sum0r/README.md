# zkn/sha512sum0r

**Target:** the RV32 SHA-512 sum-0 unit. **Runs on:** configurations that
provide `zknh` (the task configuration is `crypto`).

`sha512sum0r` operates on a 64-bit input pair and returns a 32-bit result:

```text
ROTR28(x) XOR ROTR34(x) XOR ROTR39(x)
```

## Method

`vectors.inc` contains zero, all-ones, alternating, asymmetric, and boundary
patterns. The routine also walks a single one through each bit of `rs1` and
`rs2`, then walks a zero through each half using complemented patterns. Every
result is folded into the SBST signature.

## Results

## Use of AI tools

Copilot AI helped map instruction semantics to separate routines and choose
paired edge, alternating, and walking-bit patterns. No fault-simulation
feedback loop was used.