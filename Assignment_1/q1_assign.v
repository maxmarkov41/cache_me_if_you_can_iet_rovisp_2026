module combi (
   in1,in2,in3,out
);

input in1,in2,in3;
output out;
wire int_xnor;

xnor(int_xnor, in1, in2);

assign out =  in3 ^ int_xnor;
    
endmodule
