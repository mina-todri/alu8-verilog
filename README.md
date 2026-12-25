# 8-bit ALU in Verilog

An academic team project that builds an 8-bit arithmetic logic unit from an adder, logic and shift/rotate blocks, and multiplexers. The output includes an 8-bit result plus zero, negative and signed-overflow flags.

| Hex opcode | Operation |
| --- | --- |
| 0, 1, 2 | Add, subtract, increment A |
| 5 | Compare A and B for equality |
| 6, 7 | Shift B left, arithmetic shift B right |
| 8, 9, A, B | NOT A, AND, OR, NAND |
| C, D | Rotate A left, rotate A right |

## Simulate

Use Icarus Verilog. The self-checking testbench fails on an incorrect result or flag.

```sh
iverilog -g2012 -Wall -s tb_alu8 -o alu.vvp alu8.v tb_alu8.v
vvp alu.vvp
```

The public version corrects result-multiplexer routing for equality and rotation and checks 18 cases.
