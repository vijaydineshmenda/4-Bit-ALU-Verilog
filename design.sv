// 4-Bit ALU
module alu_4bit(
  input [3:0] A, B,
  input [2:0] opcode,
  output reg [3:0] result,
  output reg carry, zero
);
  always @(*) begin
    case(opcode)
      3'b000: result = A + B;      // ADD
      3'b001: result = A - B;      // SUB
      3'b010: result = A & B;      // AND
      3'b011: result = A | B;      // OR
      3'b100: result = A ^ B;      // XOR
      3'b101: result = ~A;         // NOT A
      3'b110: result = A << 1;     // LEFT SHIFT
      3'b111: result = A >> 1;     // RIGHT SHIFT
      default: result = 4'b0000;
    endcase
    
    // Flags
    if(result == 0) zero = 1;
    else zero = 0;
    
    if(opcode == 3'b000 && (A + B) > 15) carry = 1;
    else carry = 0;
  end
endmodule
