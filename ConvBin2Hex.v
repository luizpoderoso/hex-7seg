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

module main(
    input in_X01, in_X02, in_X03, in_X04, in_X11, in_X12, in_X13, in_X14,
    output out_a0, out_b0, out_c0, out_d0, out_e0, out_f0, out_g0,
           out_a1, out_b1, out_c1, out_d1, out_e1, out_f1, out_g1);
//  Display à esquerda
output_a a1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .a(out_a1));
output_b b1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .b(out_b1));
output_c c1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .c(out_c1));
output_d d1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .d(out_d1));
output_e e1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .e(out_e1));
output_f f1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .f(out_f1));
output_g g1 (.X1(in_X11), .X2(in_X12), .X3(in_X13), .X4(in_X14), .g(out_g1));

// Display à direita
output_a a0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .a(out_a0));
output_b b0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .b(out_b0));
output_c c0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .c(out_c0));
output_d d0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .d(out_d0));
output_e e0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .e(out_e0));
output_f f0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .f(out_f0));
output_g g0 (.X1(in_X01), .X2(in_X02), .X3(in_X03), .X4(in_X04), .g(out_g0));
endmodule