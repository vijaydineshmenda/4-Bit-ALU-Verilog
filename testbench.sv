module tb;
  reg [3:0] A, B;
  reg [2:0] opcode;
  wire [3:0] result;
  wire carry, zero;
  
  alu_4bit uut(A, B, opcode, result, carry, zero);
  
  initial begin
    $monitor("A=%d B=%d Op=%b | Result=%d Carry=%b Zero=%b", A, B, opcode, result, carry, zero);
    
    A=4'd10; B=4'd5;
    opcode=3'b000; #10; // ADD 10+5=15
    opcode=3'b001; #10; // SUB 10-5=5
    opcode=3'b010; #10; // AND
    opcode=3'b011; #10; // OR
    opcode=3'b100; #10; // XOR
    opcode=3'b101; #10; // NOT
    opcode=3'b110; #10; // LEFT SHIFT
    opcode=3'b111; #10; // RIGHT SHIFT
    
    A=4'd15; B=4'd1; opcode=3'b000; #10; // ADD with Carry
    
    $finish;
  end
endmodule
