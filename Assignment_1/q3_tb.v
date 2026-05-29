module tb_full_adder;

    reg a, b, cin;
    wire sum, cout;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        $display("A B Cin | Sum Cout | Expected");
        $display("------------------------");
        
        for (integer i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i;
            #5;
            $display("%b %b  %b  |  %b   %b   |   %b   %b", 
                     a, b, cin, sum, cout, 
                     (a^b^cin), ((a&b)|(b&cin)|(a&cin)));
        end

        #10;
        $display("------------------------");
        $display("Full Adder Test Completed!");
        $finish;
    end

    initial begin
        $monitor("t=%0t | a=%b b=%b cin=%b | sum=%b cout=%b", 
                 $time, a, b, cin, sum, cout);
    end

endmodule