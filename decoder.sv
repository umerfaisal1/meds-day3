// 3-to-8 decoder with enable and active-high outputs
module decoder_3to8 (
    input  logic [2:0]  in,   // 3-bit input
    input  logic        en,   // Enable
    output logic [7:0]  out   // 8-bit decoded output
);
    
    always_comb begin
        out = '0;  // Default all zeros
        
        if (en) begin
            case (in)
                3'b000: out[0] = 1'b1;
                3'b001: out[1] = 1'b1;
                3'b010: out[2] = 1'b1;
                3'b011: out[3] = 1'b1;
                3'b100: out[4] = 1'b1;
                3'b101: out[5] = 1'b1;
                3'b110: out[6] = 1'b1;
                3'b111: out[7] = 1'b1;
                default: out = '0;
            endcase
        end
    end
    
endmodule