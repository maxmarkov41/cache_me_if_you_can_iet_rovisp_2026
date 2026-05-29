module q5 (
    x3, x2, x1,f
);
    input x3,x2,x1;
    output reg f;

    always @(*) begin
        f = (~x3 & x2) | (x3 & x1);
    end

endmodule