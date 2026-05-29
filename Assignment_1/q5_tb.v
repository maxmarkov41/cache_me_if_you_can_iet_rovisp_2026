module tb_q5;

    reg x3, x2, x1;
    wire f;

    q5 dut (
        .x3(x3),
        .x2(x2),
        .x1(x1),
        .f(f)
    );

    initial begin
        $display("x3 x2 x1 | f | Expected");
        $display("-------------------");
        
        for (integer i = 0; i < 8; i = i + 1) begin
            {x3, x2, x1} = i;
            #5;
            $display("%b  %b  %b  | %b |    %b", 
                     x3, x2, x1, f, ((~x3 & x2) | (x3 & x1)));
        end
        
        $finish;
    end

endmodule