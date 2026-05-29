module tb_xor;

    reg a, b;
    wire xor_nand_out, xor_nor_out;

    // Instantiate both modules
    xor_nand dut1 (.a(a), .b(b), .xor_out(xor_nand_out));
    xor_nor  dut2 (.a(a), .b(b), .xor_out(xor_nor_out));

    initial begin
        $display("A B | NAND_XOR | NOR_XOR | Expected");
        $display("-------------------------------");
        
        for (integer i = 0; i < 4; i = i + 1) begin
            {a, b} = i;
            #5;
            $display("%b %b |     %b    |    %b    |    %b", 
                     a, b, xor_nand_out, xor_nor_out, (a ^ b));
        end

        $finish;
    end

endmodule