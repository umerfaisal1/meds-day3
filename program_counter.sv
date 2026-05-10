// Basic program counter with reset and enable
module program_counter_basic #(
    parameter WIDTH = 32  // Width of program counter
) (
    input  logic               clk,      // Clock
    input  logic               rst_n,    // Active-low reset
    input  logic               en,       // Enable (PC update)
    output logic [WIDTH-1:0]   pc        // Current program counter
);
    
    logic [WIDTH-1:0] pc_next;
    
    // Next state logic (increment by 4 for 32-bit instructions)
    assign pc_next = pc + 4;
    
    // Sequential logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            pc <= '0;              // Reset to zero
        else if (en)
            pc <= pc_next;         // Update PC
        else
            pc <= pc;              // Hold current value
    end
    
endmodule