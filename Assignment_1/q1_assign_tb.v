module combi_tb;

    // Inputs
    reg in1, in2, in3;
    
    // Output
    wire out;

    // Instantiate the module
    combi dut (
        .in1(in1),
        .in2(in2),
        .in3(in3),
        .out(out)
    );

    // Test stimulus
    initial begin
        $display("Time | in1 | in2 | in3 | XNOR(in1,in2) | out | Expected");
        $display("-----------------------------------------------------");
        
        // Test all 8 combinations
        for (integer i = 0; i < 8; i = i + 1) begin
            {in1, in2, in3} = i;
            #5;  // Small delay for combinational logic
            
            $display("%4t |  %b  |  %b  |  %b  |       %b       |  %b  |   %b", 
                     $time, in1, in2, in3, (in1 ~^ in2), out, (in3 ^ (in1 ~^ in2)));
        end

        #10;
        $display("-----------------------------------------------------");
        $display("Test completed.");
        $finish;
    end

    // Optional: Monitor changes
    initial begin
        $monitor("t=%0t | in1=%b in2=%b in3=%b | out=%b", 
                 $time, in1, in2, in3, out);
    end

endmodule