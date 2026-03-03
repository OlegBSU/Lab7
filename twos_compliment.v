module twos_compliment(
 input [7:0]A,
 output [7:0]Two_Comp
);

wire [8:1]c;
wire [7:0]inv;


full_adder FA0(
.A(~A[0]),
.B(1'b1),
.Cin(1'b0),
.Cout(c[1]),
.Y(Two_Comp[0])
);

full_adder FA1(
.A(~A[1]),
.B(1'b0),
.Cin(c[1]),
.Cout(c[2]),
.Y(Two_Comp[1])
);

full_adder FA2(
.A(~A[2]),
.B(1'b0),
.Cin(c[2]),
.Cout(c[3]),
.Y(Two_Comp[2])
);

full_adder FA3(
.A(~A[3]),
.B(1'b0),
.Cin(c[3]),
.Cout(c[4]),
.Y(Two_Comp[3])
);

full_adder FA4(
.A(~A[4]),
.B(1'b0),
.Cin(c[4]),
.Cout(c[5]),
.Y(Two_Comp[4])
);

full_adder FA5(
.A(~A[5]),
.B(1'b0),
.Cin(c[5]),
.Cout(c[6]),
.Y(Two_Comp[5])
);

full_adder FA6(
.A(~A[6]),
.B(1'b0),
.Cin(c[6]),
.Cout(c[7]),
.Y(Two_Comp[6])
);

full_adder FA7(
.A(~A[7]),
.B(1'b0),
.Cin(c[7]),
.Cout(c[8]),
.Y(Two_Comp[7])
);



endmodule



module full_adder (
    input A, B, Cin,
    output Y, Cout
);

assign Y = Cin ^ A ^ B;

assign Cout = (A & Cin) | (A & B) | (B & Cin);

endmodule