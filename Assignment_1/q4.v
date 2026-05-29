module xor_nand (
    a, b, xor_out
);
    input a,b;
    output xor_out;

    wire nand1, nand2, nand3;
    nand (nand1, a, b);
    nand (nand2, a, nand1);
    nand (nand3, b, nand1);
    nand (xor_out, nand2, nand3);

endmodule

module xor_nor (
    a, b, xor_out
);
    input a,b;
    output xor_out;

    wire nor1, nor2, nor3, nor4;
    nor (nor1, a, b);
    nor (nor2, a, nor1);
    nor (nor3, b, nor1);
    nor (nor4, nor2, nor3);
    nor (xor_out, nor4, nor4);

endmodule
