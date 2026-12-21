# zkn/aes

**Target:** the four RV32 AES instructions: `aes32esi`, `aes32esmi`,
`aes32dsi`, and `aes32dsmi` (forward/inverse S-box, with/without MixColumns).
Runs on configurations providing `zknd` and `zkne` (the task configuration is
`crypto`).

## Method
The aim has been to achieve high fault coverage while minimizing execution cycles. To this end, the main test loop executes only the aes32esmi and aes32dsmi instructions for each input word, reducing the number of AES instruction executions with respect to a version in which for each of the same input patterns all four AES instructions have been performed. Fault simulation was performed to evaluate the effectiveness of this approach. The results show that the test achieves approximately 50% fewer execution cycles (from 7212 to 3114) , with only a 0.16% reduction in fault coverage. The input patterns are generated dynamically through arithmetic operations, avoiding the need to store them in memory. The test starts with the input word 0x03020100, containing the four consecutive byte values 0x00, 0x01, 0x02, and 0x03. At each iteration, every byte is incremented by 4. This process is repeated 64 times, generating 64 input words that collectively cover all 256 possible byte values.
At the end of the main loop, four additional tests are performed through the FINAL macro to exercise the aes32esi and aes32dsi instructions. The input values are carefully selected so that the forward and inverse S-box operations produce either 0x00 or 0xFF. Specifically, the forward S-box maps 0x52 to 0x00 and 0x7D to 0xFF, while the inverse S-box maps 0x63 to 0x00 and 0x16 to 0xFF. Each input byte is repeated across the entire word, allowing all four byte selectors to be tested with the same selected value.

## Results
| Configuration | Cycles | Fault list | Coverage (prime faults) |
|---|---|---|---|
| `crypto` | 267 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 42.46 %, alone (`TESTS=zkn/example`, whole program 1250 cycles) |
| `crypto` | 4275 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 97.18 %, all tests (`TESTS=zkn/aes zkn/sha256 zkn/sha512`, whole program 7188 cycles) |
| `crypto` | 3114 | `faults/zkn.sff`, 9061 prime faults (17736 in all) | 64.94 %, alone (`TESTS=zkn/aes`, whole program 4086 cycles) |


## Use of AI tools
The input patterns for the final four tests were identified with the assistance of AI, selecting values that produce 0x00 and 0xFF at the output of the forward and inverse AES S-boxes.
