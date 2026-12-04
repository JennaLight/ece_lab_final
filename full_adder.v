module full_adder(
    input A, B, C,
    input [1:0] en,
    output reg Y,
    output reg Cout
);

    always @(posedge en) begin
        if (en == 2'b10) begin
            Y <= (~A & ~B & C) | (~A & B & ~C) | (A & ~B & ~C) | (A & B & C);
            Cout <= (B & C) | (A & B) | (A & C);
        end
        else begin
            Cout <= 1'b0;
            Y <= A;
        end
    end

    

endmodule