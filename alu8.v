module half_adder (
    output sum,
    output carry,
    input  a,
    input  b
);
    xor(sum, a, b);
    and(carry, a, b);
endmodule

module full_adder (
    output sum,
    output carry_out,
    input  a,
    input  b,
    input  carry_in
);
    wire s1, c1, c2;
    half_adder ha1(.sum(s1), .carry(c1), .a(a), .b(b));
    half_adder ha2(.sum(sum), .carry(c2), .a(s1), .b(carry_in));
    or(carry_out, c1, c2);
endmodule

module adder_8 (
    output [7:0] result,
    output C_out,
    input  [7:0] A,
    input  [7:0] B,
    input        C_in
);
    wire [7:0] c;
    full_adder fa0(.sum(result[0]), .carry_out(c[0]), .a(A[0]), .b(B[0]), .carry_in(C_in));
    full_adder fa1(.sum(result[1]), .carry_out(c[1]), .a(A[1]), .b(B[1]), .carry_in(c[0]));
    full_adder fa2(.sum(result[2]), .carry_out(c[2]), .a(A[2]), .b(B[2]), .carry_in(c[1]));
    full_adder fa3(.sum(result[3]), .carry_out(c[3]), .a(A[3]), .b(B[3]), .carry_in(c[2]));
    full_adder fa4(.sum(result[4]), .carry_out(c[4]), .a(A[4]), .b(B[4]), .carry_in(c[3]));
    full_adder fa5(.sum(result[5]), .carry_out(c[5]), .a(A[5]), .b(B[5]), .carry_in(c[4]));
    full_adder fa6(.sum(result[6]), .carry_out(c[6]), .a(A[6]), .b(B[6]), .carry_in(c[5]));
    full_adder fa7(.sum(result[7]), .carry_out(C_out), .a(A[7]), .b(B[7]), .carry_in(c[6]));
endmodule

module MUX2_8 (
    output [7:0] out,
    input  [7:0] in0, in1,
    input        sel
);
    assign out = sel ? in1 : in0;
endmodule

module MUX2_1 (
    output out,
    input  in0, in1,
    input  sel
);
    assign out = sel ? in1 : in0;
endmodule

module MUX4_8 (
    output [7:0] out,
    input  [7:0] in0, in1, in2, in3,
    input  [1:0] sel
);
    wire [7:0] t0, t1;
    MUX2_8 m0(.out(t0), .in0(in0), .in1(in1), .sel(sel[0]));
    MUX2_8 m1(.out(t1), .in0(in2), .in1(in3), .sel(sel[0]));
    MUX2_8 m2(.out(out), .in0(t0), .in1(t1), .sel(sel[1]));
endmodule

module MUX8_8 (
    output [7:0] out,
    input  [7:0] in0,in1,in2,in3,in4,in5,in6,in7,
    input  [2:0] sel
);
    wire [7:0] lo, hi;
    MUX4_8 mlo(.out(lo), .in0(in0), .in1(in1), .in2(in2), .in3(in3), .sel(sel[1:0]));
    MUX4_8 mhi(.out(hi), .in0(in4), .in1(in5), .in2(in6), .in3(in7), .sel(sel[1:0]));
    MUX2_8 top(.out(out), .in0(lo), .in1(hi), .sel(sel[2]));
endmodule

module MUX16_8 (
    output [7:0] out,
    input  [7:0] in0,in1,in2,in3,in4,in5,in6,in7,
    input  [7:0] in8,in9,in10,in11,in12,in13,in14,in15,
    input  [3:0] sel
);
    wire [7:0] low8, high8;
    MUX8_8 mlow(.out(low8), .in0(in0), .in1(in1), .in2(in2), .in3(in3), .in4(in4), .in5(in5), .in6(in6), .in7(in7), .sel(sel[2:0]));
    MUX8_8 mhigh(.out(high8), .in0(in8), .in1(in9), .in2(in10), .in3(in11), .in4(in12), .in5(in13), .in6(in14), .in7(in15), .sel(sel[2:0]));
    MUX2_8 top(.out(out), .in0(low8), .in1(high8), .sel(sel[3]));
endmodule

module MUX4_1(
    output out,
    input in0,in1,in2,in3,
    input [1:0] sel
);
    wire t0,t1;
    MUX2_1 m0(.out(t0), .in0(in0), .in1(in1), .sel(sel[0]));
    MUX2_1 m1(.out(t1), .in0(in2), .in1(in3), .sel(sel[0]));
    MUX2_1 m2(.out(out), .in0(t0), .in1(t1), .sel(sel[1]));
endmodule

module MUX8_1(
    output out,
    input in0,in1,in2,in3,in4,in5,in6,in7,
    input [2:0] sel
);
    wire lo, hi;
    MUX4_1 mlo(.out(lo), .in0(in0), .in1(in1), .in2(in2), .in3(in3), .sel(sel[1:0]));
    MUX4_1 mhi(.out(hi), .in0(in4), .in1(in5), .in2(in6), .in3(in7), .sel(sel[1:0]));
    MUX2_1 top(.out(out), .in0(lo), .in1(hi), .sel(sel[2]));
endmodule

module MUX16_1(
    output out,
    input in0,in1,in2,in3,in4,in5,in6,in7,
    input in8,in9,in10,in11,in12,in13,in14,in15,
    input [3:0] sel
);
    wire low8, high8;
    MUX8_1 mlow(.out(low8), .in0(in0), .in1(in1), .in2(in2), .in3(in3), .in4(in4), .in5(in5), .in6(in6), .in7(in7), .sel(sel[2:0]));
    MUX8_1 mhigh(.out(high8), .in0(in8), .in1(in9), .in2(in10), .in3(in11), .in4(in12), .in5(in13), .in6(in14), .in7(in15), .sel(sel[2:0]));
    MUX2_1 top(.out(out), .in0(low8), .in1(high8), .sel(sel[3]));
endmodule

module eq8 (
    output [7:0] eq_out,
    input  [7:0] A,
    input  [7:0] B
);
    wire [7:0] xnor_bits;
    wire all_equal;
    assign xnor_bits = ~(A ^ B);
    assign all_equal = &xnor_bits;
    assign eq_out = all_equal ? 8'b00000001 : 8'b00000000;
endmodule

module logic_unit (
    output [7:0] logic_result,
    input  [7:0] A, B,
    input  [3:0] AluOp
);
    wire [7:0] notA = ~A;
    wire [7:0] andAB = A & B;
    wire [7:0] orAB  = A | B;
    wire [7:0] nandAB = ~(A & B);
    MUX16_8 pick(
        .out(logic_result),
        .in0(8'b0), .in1(8'b0), .in2(8'b0), .in3(8'b0),
        .in4(8'b0), .in5(8'b0), .in6(8'b0), .in7(8'b0),
        .in8(notA), .in9(andAB), .in10(orAB), .in11(nandAB),
        .in12(8'b0), .in13(8'b0), .in14(8'b0), .in15(8'b0),
        .sel(AluOp)
    );
endmodule

module shift_rotate_unit (
    output [7:0] shift_rotate_result,
    input  [7:0] A, B,
    input  [3:0] AluOp
);
    wire [7:0] arith_left  = B << 1;
    wire [7:0] arith_right = {B[7], B[7:1]};
    wire [7:0] rotate_left  = {A[6:0], A[7]};
    wire [7:0] rotate_right = {A[0], A[7:1]};
    MUX16_8 pick(
        .out(shift_rotate_result),
        .in0(8'b0), .in1(8'b0), .in2(8'b0), .in3(8'b0),
        .in4(8'b0), .in5(8'b0), .in6(arith_left), .in7(arith_right),
        .in8(8'b0), .in9(8'b0), .in10(8'b0), .in11(8'b0),
        .in12(rotate_left), .in13(rotate_right), .in14(8'b0), .in15(8'b0),
        .sel(AluOp)
    );
endmodule

module Arithmetic_unit (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] AluOp,
    output [7:0] arithmetic_result,
    output       C_flag,
    output       overflowFlag
);
    wire [7:0] A_in;
    MUX16_8 A_in_mux(
        .out(A_in),
        .in0(A), .in1(A), .in2(A), .in3(8'b0),
        .in4(8'b0), .in5(A), .in6(8'b0), .in7(8'b0),
        .in8(8'b0), .in9(8'b0), .in10(8'b0), .in11(8'b0),
        .in12(8'b0), .in13(8'b0), .in14(8'b0), .in15(8'b0),
        .sel(AluOp)
    );
    wire [7:0] B_in;
    MUX16_8 B_in_mux(
        .out(B_in),
        .in0(B), .in1(~B), .in2(8'b00000001), .in3(8'b0),
        .in4(8'b0), .in5(~B), .in6(8'b0), .in7(8'b0),
        .in8(8'b0), .in9(8'b0), .in10(8'b0), .in11(8'b0),
        .in12(8'b0), .in13(8'b0), .in14(8'b0), .in15(8'b0),
        .sel(AluOp)
    );
    wire Cin;
    MUX16_1 Cin_mux(
        .out(Cin),
        .in0(1'b0), .in1(1'b1), .in2(1'b0), .in3(1'b0),
        .in4(1'b0), .in5(1'b1), .in6(1'b0), .in7(1'b0),
        .in8(1'b0), .in9(1'b0), .in10(1'b0), .in11(1'b0),
        .in12(1'b0), .in13(1'b0), .in14(1'b0), .in15(1'b0),
        .sel(AluOp)
    );
    wire [7:0] adder_sum;
    wire         adder_cout;
    adder_8 ad_inst (
        .result(adder_sum),
        .C_out(adder_cout),
        .A(A_in),
        .B(B_in),
        .C_in(Cin)
    );
    wire [7:0] eq_out;
    assign eq_out = (adder_sum == 8'b00000000) ? 8'b00000001 : 8'b00000000;
    MUX16_8 result_mux(
        .out(arithmetic_result),
        .in0(adder_sum), .in1(adder_sum), .in2(adder_sum), .in3(8'b0),
        .in4(8'b0), .in5(eq_out), .in6(8'b0), .in7(8'b0),
        .in8(8'b0), .in9(8'b0), .in10(8'b0), .in11(8'b0),
        .in12(8'b0), .in13(8'b0), .in14(8'b0), .in15(8'b0),
        .sel(AluOp)
    );
    MUX16_1 cout_mux(
        .out(C_flag),
        .in0(adder_cout), .in1(adder_cout), .in2(adder_cout), .in3(1'b0),
        .in4(1'b0), .in5(1'b0), .in6(1'b0), .in7(1'b0),
        .in8(1'b0), .in9(1'b0), .in10(1'b0), .in11(1'b0),
        .in12(1'b0), .in13(1'b0), .in14(1'b0), .in15(1'b0),
        .sel(AluOp)
    );
    wire ov_raw;
    assign ov_raw = (A_in[7] & B_in[7] & ~adder_sum[7]) | (~A_in[7] & ~B_in[7] & adder_sum[7]);
    MUX16_1 ov_mux(
        .out(overflowFlag),
        .in0(ov_raw), .in1(ov_raw), .in2(ov_raw), .in3(1'b0),
        .in4(1'b0), .in5(1'b0), .in6(1'b0), .in7(1'b0),
        .in8(1'b0), .in9(1'b0), .in10(1'b0), .in11(1'b0),
        .in12(1'b0), .in13(1'b0), .in14(1'b0), .in15(1'b0),
        .sel(AluOp)
    );
endmodule

module ALU_8 (
    output [7:0] result,
    output       zero,
    output       negative,
    output       overflow,
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] AluOp
);
    wire [7:0] arithmetic_result;
    wire       carry_arith;
    wire       overflow_arith;
    wire [7:0] logic_result;
    wire [7:0] shift_rotate_result;

    Arithmetic_unit arith_inst (
        .A(A),
        .B(B),
        .AluOp(AluOp),
        .arithmetic_result(arithmetic_result),
        .C_flag(carry_arith),
        .overflowFlag(overflow_arith)
    );

    logic_unit logic_inst (
        .logic_result(logic_result),
        .A(A),
        .B(B),
        .AluOp(AluOp)
    );

    shift_rotate_unit shiftinst (
        .shift_rotate_result(shift_rotate_result),
        .A(A),
        .B(B),
        .AluOp(AluOp)
    );

    MUX4_8 final_mux (
        .out(result),
        .in0(arithmetic_result),
        .in1((AluOp == 4'b0101) ? arithmetic_result : shift_rotate_result),
        .in2(logic_result),
        .in3(shift_rotate_result),
        .sel(AluOp[3:2])
    );

    assign zero = (result == 8'b00000000);
    assign negative = result[7];

    wire is_arith_op = ~(AluOp[3] | AluOp[2]);
    MUX2_1 ov_sel(.out(overflow), .in0(1'b0), .in1(overflow_arith), .sel(is_arith_op));
endmodule
