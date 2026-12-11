module mux(
    input [5:0] first,
    input [5:0] second,
    input [1:0] Enable,
    output reg [5:0] dout
);
    always@ (*)	// include all inputs in the senesitivity list
       begin
            dout = 6'b000000;
            if(first == 6'b000000 && Enable[1] == 1)
                dout = first;
            else begin
                case (Enable[0])	  
                    1'b0:	dout=first;	
                    1'b1:	dout=second;	// if enable = 1, output is second
                default:
                    dout = 6'b000000;	
                endcase 
            end
       end
endmodule