module top (
input  [9:0]sw,
output [13:0]led
);

half_sub hs(
.A(sw[0]),
.B(sw[1]),
.Y(led[0]),
.C1(led[1])
);


ones_compliment one_c(
.A(sw[5:2]),
.B(sw[9:6]),
.OneComp(led[5:2])
);

twos_compliment two_c (
.A(sw[9:2]),
.Two_Comp(led[13:6])
);



endmodule