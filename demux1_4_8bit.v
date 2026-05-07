module demux1_4_8bit (
    input [7:0] D,
    input A0,
    input A1,
    output reg [7:0] Q0,
    output reg [7:0] Q1,
    output reg [7:0] Q2,
    output reg [7:0] Q3
);

always @(*) begin
    Q0 = 8'b00000000;
    Q1 = 8'b00000000;
    Q2 = 8'b00000000;
    Q3 = 8'b00000000;

    case ({A1, A0})
        2'b00: Q0 = D;
        2'b01: Q1 = D;
        2'b10: Q2 = D;
        2'b11: Q3 = D;
    endcase
end

endmodule
