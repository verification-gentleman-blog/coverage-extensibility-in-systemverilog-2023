module top;

    `include "types.svh"
    `include "instruction.svh"


    initial begin
        automatic instruction instr = new();
        $display("Instr = %p", instr);
    end

endmodule
