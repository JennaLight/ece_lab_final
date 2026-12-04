//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input [1:0] en,
    output [5:0] state     //6-bits to represent the highest number 59
);
    
    wire stage1_q;
    wire stage2_q;
    wire stage3_q;
    wire stage4_q;
    wire stage5_q;
    wire stage6_q;
    wire stage1_y;
    wire stage2_y;
    wire stage3_y;
    wire stage4_y;
    wire stage5_y;
    wire stage6_y;
    wire stage1_c;
    wire stage2_c;
    wire stage3_c;
    wire stage4_c;
    wire stage5_c;
    wire reset_c;
    wire out_count;
    wire out_logic;
    wire final_out;
    
    full_adder add0 (
        .A(stage1_q),
        .B(1'b0),
        .C(1'b1),
        .en(en),
        .Y(stage1_y),
        .Cout(stage1_c)
    );
    
    full_adder add1 (
        .A(stage2_q),
        .B(1'b0),
        .C(stage1_c),
        .en(en),
        .Y(stage2_y),
        .Cout(stage2_c)
    );
    
    full_adder add2 (
        .A(stage3_q),
        .B(1'b0),
        .C(stage2_c),
        .en(en),
        .Y(stage3_y),
        .Cout(stage3_c)
        );
    
    full_adder add3 (
        .A(stage4_q),
        .B(1'b0),
        .C(stage3_c),
        .en(en),
        .Y(stage4_y),
        .Cout(stage4_c)
    );
    
    full_adder add4 (
        .A(stage5_q),
        .B(1'b0),
        .C(stage4_c),
        .en(en),
        .Y(stage5_y),
        .Cout(stage5_c)
    );
    
    full_adder add5 (
        .A(stage6_q),
        .B(1'b0),
        .C(stage5_c),
        .en(en),
        .Y(stage6_y)
    );
    
    d_flip_flop d0 (
        .data(stage1_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage1_q)
    );
    
    d_flip_flop d1 (
        .data(stage2_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage2_q)
    );
    
    d_flip_flop d2 (
        .data(stage3_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage3_q)
    );
    
    d_flip_flop d3 (
        .data(stage4_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage4_q)
    );
    
    d_flip_flop d4 (
        .data(stage5_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage5_q)
    );
    
    d_flip_flop d5 (
        .data(stage6_y),
        .store(clk),
        .reset(reset_c),
        .Q(stage6_q)
    );
    
    d_flip_flop d_out (
        .data(out_logic),
        .store(clk),
        .reset(reset),
        .Q(final_out)
    );
    
    assign out_count = (stage1_q & stage2_q & ~stage3_q & stage4_q & stage5_q & stage6_q);
    assign out_logic = (out_count ^ final_out);
    
    assign reset_c = (out_count | reset);
    assign out = final_out;
    
    assign state[0] = stage1_q;
    assign state[1] = stage2_q;
    assign state[2] = stage3_q;
    assign state[3] = stage4_q;
    assign state[4] = stage5_q;
    assign state[5] = stage6_q;
   
endmodule




