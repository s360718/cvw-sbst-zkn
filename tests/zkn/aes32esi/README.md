# zkn/aes32esi

This test targets `aes32esi`, the forward AES S-box instruction form that does
not apply MixColumns.

## Method

The 64-word vector table presents every byte value from `0x00` through `0xff`
once. For every word, the routine executes `aes32esi` with `bs` values 0 through
3. It makes one pass with `rs1 = 0` and one with changing non-zero `rs1` values,
then folds every result into the rotating SBST signature.

## Validation

## Results

## Use of AI tools

Implementation preparation used Copilot AI. It structured the instruction test,
byte sweep, and report template.
