`timescale 1ns/1ps
module alu4bit_tb;
    reg  [3:0] a, b;
    reg  [2:0] sel;
    wire [3:0] result;
    wire       carry, zero;

    alu4bit dut (.a(a), .b(b), .sel(sel), .result(result), .carry(carry), .zero(zero));

    task check(input [3:0] ta, tb, exp_r, input [2:0] tsel, input exp_c, exp_z);
        begin
            a = ta; b = tb; sel = tsel; #10;
            if (result !== exp_r || carry !== exp_c || zero !== exp_z)
                $display("FAIL sel=%b A=%h B=%h got R=%h C=%b Z=%b", sel, a, b, result, carry, zero);
            else
                $display("PASS sel=%b A=%h B=%h -> R=%h C=%b Z=%b", sel, a, b, result, carry, zero);
        end
    endtask

    initial begin
        $dumpfile("alu4bit.vcd"); $dumpvars(0, alu4bit_tb);
        check(4'hA, 4'h5, 4'hF, 3'b000, 1'b0, 1'b0); // ADD
        check(4'hC, 4'h7, 4'h3, 3'b000, 1'b1, 1'b0); // ADD overflow
        check(4'h9, 4'h4, 4'h5, 3'b001, 1'b0, 1'b0); // SUB
        check(4'h4, 4'h9, 4'hB, 3'b001, 1'b1, 1'b0); // SUB borrow
        check(4'hA, 4'hC, 4'h8, 3'b010, 1'b0, 1'b0); // AND
        check(4'hA, 4'hC, 4'hE, 3'b011, 1'b0, 1'b0); // OR
        check(4'hA, 4'hC, 4'h6, 3'b100, 1'b0, 1'b0); // XOR
        check(4'hA, 4'h0, 4'h5, 3'b101, 1'b0, 1'b0); // NOT A
        check(4'h9, 4'h0, 4'h2, 3'b110, 1'b1, 1'b0); // SHL
        check(4'h9, 4'h0, 4'h4, 3'b111, 1'b1, 1'b0); // SHR
        check(4'h5, 4'h5, 4'h0, 3'b001, 1'b0, 1'b1); // ZERO flag
        $finish;
    end
endmodule
