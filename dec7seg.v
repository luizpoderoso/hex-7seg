module output_a(output a,input X1, X2, X3, X4);
assign a = (~X2 & ~X4) | (~X1 & X3) | (~X1 & X2 & X4) | (X1 & ~X2 & ~X3) | (X1 & ~X4) | (X2 & X3);
endmodule

module output_b(output b, input X1, X2, X3, X4);
assign b = (~X1 & ~X3 & ~X4) | (~X1 & X3 & X4) | (~X2 & ~X4) | (X1 & ~X3 & X4) | (~X1 & ~X2);
endmodule

module output_c(output c, input X1, X2, X3, X4);
assign c = (~X1 & X2) | (X1 & ~X2) | (~X3 & X4) | (~X1 & ~X3) | (~X1 & X4);
endmodule

module output_d(output d, input X1, X2, X3, X4);
assign d = (X2 & ~X3 & X4) | (~X2 & X3 & X4) | (~X2 & ~X3 & ~X4) | (~X1 & X3 & ~X4) | (X1 & X2 & ~X4);
endmodule

module output_e(output e, input X1, X2, X3, X4); 
assign e = (~X2 & ~X4) | (X3 & ~X4) | (X1 & X3) | (X1 & X2);
endmodule

module output_f(output f, input X1, X2, X3, X4); 
assign f = (~X3 & ~X4) | (~X1 & X2 & ~X3) | (X2 & ~X4) | (X1 & ~X2) | (X1 & X3);
endmodule

module output_g(output g, input X1, X2, X3, X4);
assign g = (~X2 & X3) | (X1 & ~X2) | (X1 & X3) | (~X1 & X2 & ~X4) | (X2 & ~X3 & X4);
endmodule

module main(input in_X1, in_X2, in_X3, in_X4, output out_a0, out_b0, out_c0, out_d0, out_e0, out_f0, out_g0);
output_a a0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .a(out_a0));
output_b b0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .b(out_b0));
output_c c0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .c(out_c0));
output_d d0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .d(out_d0));
output_e e0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .e(out_e0));
output_f f0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .f(out_f0));
output_g g0 (.X1(in_X1), .X2(in_X2), .X3(in_X3), .X4(in_X4), .g(out_g0));
endmodule