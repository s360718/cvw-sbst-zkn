# zkn/sha512sig1l

**Target:** the low-result-half path of the RV32 SHA-512 small-sigma-1
operation. **Runs on:** configurations that provide `zknh` (the task
configuration is `crypto`).

`sha512sig1l` returns the low 32-bit portion of:

```text
ROTR19(x) XOR ROTR61(x) XOR SHR6(x)
```

The 64-bit input is supplied across `rs2:rs1`.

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
