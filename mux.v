module mux(
    input [5:0] stop,
    input [5:0] tim,
    input [1:0] Enable,
    output reg [5:0] dout
);
    always@ (*)	// include all inputs in the senesitivity list
       begin
            dout = 6'b000000;
       case (Enable)	  
            2'b10:	dout=stop;	
            2'b11:	dout=tim;	
            default:
                dout = 6'b000000;	
        endcase 
       end
endmodule