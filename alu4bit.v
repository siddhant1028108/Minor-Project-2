module alu4bit (
    input  wire [3:0] a, b,
    input  wire [2:0] sel,
    output reg  [3:0] result,
    output reg        carry,
    output wire       zero
);
    always @(*) begin
        carry  = 1'b0;
        result = 4'b0000;
        case (sel)
            3'b000: {carry, result} = a + b;      // ADD
            3'b001: {carry, result} = a - b;      // SUB (borrow in carry)
            3'b010: result          = a & b;      // AND
            3'b011: result          = a | b;      // OR
            3'b100: result          = a ^ b;      // XOR
            3'b101: result          = ~a;         // NOT A
            3'b110: {carry, result} = {a, 1'b0};  // SHL
            3'b111: {result, carry} = {1'b0, a};  // SHR
            default: begin result = 4'b0000; carry = 1'b0; end
        endcase
    end
    assign zero = (result == 4'b0000);
endmodule
