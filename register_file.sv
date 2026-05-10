// Basic register file: 32 registers, each 32-bit wide
module register_file_basic #(
    parameter DATA_WIDTH = 32,
    parameter ADDR_WIDTH = 5,   // 2^5 = 32 registers
    parameter NUM_REGS   = 32
) (
    input  logic                     clk,
    input  logic                     rst_n,
    
    // Write port
    input  logic                     we,           // Write enable
    input  logic [ADDR_WIDTH-1:0]    waddr,        // Write address
    input  logic [DATA_WIDTH-1:0]    wdata,        // Write data
    
    // Read port 1
    input  logic [ADDR_WIDTH-1:0]    raddr1,
    output logic [DATA_WIDTH-1:0]    rdata1,
    
    // Read port 2
    input  logic [ADDR_WIDTH-1:0]    raddr2,
    output logic [DATA_WIDTH-1:0]    rdata2
);
    
    // Register file storage
    logic [DATA_WIDTH-1:0] reg_file [0:NUM_REGS-1];
    
    // Write operation
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (int i = 0; i < NUM_REGS; i++) begin
                reg_file[i] <= '0;
            end
        end else if (we && (waddr != '0)) begin  // x0 register is hardwired to zero
            reg_file[waddr] <= wdata;
        end
    end
    
    // Read operations (with forwarding)
    always_comb begin
        // Read port 1
        if (raddr1 == '0)
            rdata1 = '0;
        else if (we && (raddr1 == waddr))
            rdata1 = wdata;  // Forwarding
        else
            rdata1 = reg_file[raddr1];
        
        // Read port 2
        if (raddr2 == '0)
            rdata2 = '0;
        else if (we && (raddr2 == waddr))
            rdata2 = wdata;  // Forwarding
        else
            rdata2 = reg_file[raddr2];
    end
    
endmodule