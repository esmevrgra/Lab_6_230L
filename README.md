# Number Theory: Addition

In this lab you've learned the basics of number theory as it relates to addition.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

Esmeralda & Nazifa
## Lab Questions
In this lab, We build and test three Verilog circuits on the Basys3: an XOR “stairway light” so one of two switches turns the light on but both switches together turn it off, a 1-bit adder where the sum is XOR and the carry is AND, and a full adder that adds A, B, and a carry-in. Then we chain two full adders to make a 2-bit adder by sending the carry from the LSB stage into the MSB stage, wire everything in top.v using the given switch/LED table, and update constraints.xdc before demonstrating it.

### 1 - How might you add more than two bits together?
we can use a full adder: it adds A + B + Cin (three bits) and outputs sum and carry. For bigger numbers, chain full adders so each carry goes into the next bit.

### 2 - What is the importance of the XOR gate in an adder?
XOR is important because it gives the sum bit in binary addition. It outputs 1 when the inputs are different, so it matches how the sum works (Sum = A XOR B, and with carry-in: Sum = A XOR B XOR Cin).

### 3 - What is the largest number a two bit adder can handle? What happens when you go over?
A 2-bit number can go from 0 to 3 (00 to 11), so a 2-bit adder can add up to 3 + 3 = 6 . When the result is too big to fit in just two sum bits, the “extra” part becomes the carry-out, which is the overflow bit.

