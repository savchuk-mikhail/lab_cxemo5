`timescale 1ns/1ps

module tb_demux;

reg [7:0] D;
reg A0, A1;
wire [7:0] Q0, Q1, Q2, Q3;

demux1_4_8bit uut (
    .D(D),
    .A0(A0),
    .A1(A1),
    .Q0(Q0),
    .Q1(Q1),
    .Q2(Q2),
    .Q3(Q3)
);

initial begin
    D = 8'b10101010;

    A1=0; A0=0; #10;
    A1=0; A0=1; #10;
    A1=1; A0=0; #10;
    A1=1; A0=1; #10;

    $stop;
end

endmodule