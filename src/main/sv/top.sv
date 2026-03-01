module top;

    `include "types.svh"
    `include "instruction.svh"
    `include "coverage_collector.svh"
    `include "no_mul_div_coverage_collector.svh"
    `include "fewer_regs_coverage_collector.svh"
    `include "fewer_regs_no_mul_div_coverage_collector.svh"
    `include "enhanced_coverage_collector.svh"


    initial begin
        automatic instruction instr = new();
        automatic coverage_collector cov_collector = new();
        automatic no_mul_div_coverage_collector no_mul_div_cov_collector = new();
        automatic fewer_regs_coverage_collector fewer_regs_cov_collector = new();
        automatic fewer_regs_no_mul_div_coverage_collector fewer_regs_no_mul_div_cov_collector = new();
        automatic enhanced_coverage_collector enhanced_cov_collector = new();

        if (!instr.randomize() with {
            operation == ADD;
            op1 == R0;
            op2 == R1;
            dest == R2;
        })
            $fatal(0, "Failed to randomize instruction");
        $display("Instr: %s", instr.to_string());

        cov_collector.sample(instr);
        no_mul_div_cov_collector.sample(instr);
        fewer_regs_cov_collector.sample(instr);
        fewer_regs_no_mul_div_cov_collector.sample(instr);
        enhanced_cov_collector.sample(instr);
    end

endmodule
