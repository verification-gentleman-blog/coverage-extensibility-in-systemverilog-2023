module top;

    `include "types.svh"
    `include "instruction.svh"
    `include "coverage_collector.svh"


    initial begin
        automatic instruction instr = new();
        automatic coverage_collector cov_collector = new();
        $display("Instr = %p", instr);
        cov_collector.sample(instr);
    end

endmodule
