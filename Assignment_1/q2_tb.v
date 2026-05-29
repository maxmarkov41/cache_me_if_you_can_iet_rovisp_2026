module tb_q2;

    // Inputs
    reg x, y;
    
    // Output
    wire z;

    // Instantiate the module under test (DUT)
    q2 dut (
        .x(x),
        .y(y),
        .z(z)
    );

    initial begin
        $display("Time | x | y | z | Expected (x & ~y)");
        $display("------------------------------------");
        
        // Test all 4 combinations
        for (integer i = 0; i < 4; i = i + 1) begin
            {x, y} = i;
            #5;
            
            $display("%4t | %b | %b | %b |      %b      ", 
                     $time, x, y, z, (x & ~y));
        end

        #10;
        $display("------------------------------------");
        $display("Testbench completed successfully!");
        $finish;
    end

    // Optional: Continuous monitoring
    initial begin
        $monitor("t=%0t | x=%b  y=%b  | z=%b", $time, x, y, z);
    end

endmodule