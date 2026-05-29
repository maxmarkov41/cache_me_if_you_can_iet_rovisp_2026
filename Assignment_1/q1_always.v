module combi (
    in1,in2,in3,out
);
    input in1,in2,in3;
    reg inter, out;
    output out;
    always @(*) begin
        inter = ~(in1^in2);
        out = inter^in3;
    end

endmodule