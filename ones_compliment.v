// Implement module called full_adder
module ones_compliment (
input [3:0]A,
input [3:0]B,
output [3:0]OneComp
);


wire [3:0]sum;
wire [4:1]FaChain;
wire [3:1]IncChain;

// First level ripple carry adder for four bit sum

full_adder FA1(
.A(A[0]),
.B(B[0]),
.Cin(1'b0),
.Cout(FaChain[1]),
.Y(sum[0])
);

full_adder FA2(
.A(A[1]),
.B(B[1]),
.Cin(FaChain[1]),
.Cout(FaChain[2]),
.Y(sum[1])
);

full_adder FA3(
.A(A[2]),
.B(B[2]),
.Cin(FaChain[2]),
.Cout(FaChain[3]),
.Y(sum[2])
);

full_adder FA4(
.A(A[3]),
.B(B[3]),
.Cin(FaChain[3]),
.Cout(FaChain[4]),
.Y(sum[3])
);

// Second level ripple carry incrementer for carry out bit

full_adder FA5(
.A(sum[0]),
.B(1'b0),
.Cin(FaChain[4]),
.Cout(IncChain[1]),
.Y(OneComp[0])
);

full_adder FA6(
.A(sum[1]),
.B(1'b0),
.Cin(IncChain[1]),
.Cout(IncChain[2]),
.Y(OneComp[1])
);

full_adder FA7(
.A(sum[2]),
.B(1'b0),
.Cin(IncChain[2]),
.Cout(IncChain[3]),
.Y(OneComp[2])
);

full_adder FA8(
.A(sum[3]),
.B(1'b0),
.Cin(IncChain[3]),
.Cout(IncChain[4]),
.Y(OneComp[3])
);


endmodule

















module full_adder (
    input A, B, Cin,
    output Y, Cout
);

assign Y = Cin ^ A ^ B;

assign Cout = (A & Cin) | (A & B) | (B & Cin);

endmodule