module tb_alu8;
    reg [7:0] a, b;
    reg [3:0] op;
    wire [7:0] result;
    wire zero, negative, overflow;
    integer checked = 0;

    ALU_8 dut (
        .result(result), .zero(zero), .negative(negative), .overflow(overflow),
        .A(a), .B(b), .AluOp(op)
    );

    task check;
        input [3:0] opcode;
        input [7:0] lhs, rhs, expected;
        input expected_overflow;
        begin
            op = opcode;
            a = lhs;
            b = rhs;
            #1;
            if (result !== expected || zero !== (expected == 0) ||
                negative !== expected[7] || overflow !== expected_overflow) begin
                $fatal(1, "op=%h A=%h B=%h: got result=%h ZNV=%b%b%b, expected result=%h ZNV=%b%b%b",
                       op, a, b, result, zero, negative, overflow,
                       expected, (expected == 0), expected[7], expected_overflow);
            end
            checked = checked + 1;
        end
    endtask

    initial begin
        check(4'h0, 8'h05, 8'h03, 8'h08, 0);
        check(4'h0, 8'h7F, 8'hFF, 8'h7E, 0);
        check(4'h0, 8'h7F, 8'h01, 8'h80, 1);
        check(4'h1, 8'h05, 8'h03, 8'h02, 0);
        check(4'h1, 8'h03, 8'h05, 8'hFE, 0);
        check(4'h1, 8'h7F, 8'hFF, 8'h80, 1);
        check(4'h2, 8'hFF, 8'h00, 8'h00, 0);
        check(4'h2, 8'h7F, 8'h00, 8'h80, 1);
        check(4'h5, 8'hA5, 8'hA5, 8'h01, 0);
        check(4'h5, 8'hA5, 8'h5A, 8'h00, 0);
        check(4'h6, 8'h81, 8'h01, 8'h02, 0);
        check(4'h7, 8'h01, 8'h81, 8'hC0, 0);
        check(4'h8, 8'hA5, 8'h5A, 8'h5A, 0);
        check(4'h9, 8'hA5, 8'h5A, 8'h00, 0);
        check(4'hA, 8'hA5, 8'h5A, 8'hFF, 0);
        check(4'hB, 8'hF0, 8'hCC, 8'h3F, 0);
        check(4'hC, 8'h81, 8'h00, 8'h03, 0);
        check(4'hD, 8'h81, 8'h00, 8'hC0, 0);
        $display("PASS: %0d ALU result and flag checks", checked);
        $finish;
    end
endmodule
