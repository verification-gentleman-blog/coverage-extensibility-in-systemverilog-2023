<'
import types;
import instruction;
import coverage_collector;
import no_mul_div_coverage_collector;
import fewer_regs_coverage_collector;


extend sys {

    cov_collector: coverage_collector is instance;
    no_mul_div_cov_collector: FALSE'has_mul_div coverage_collector is instance;
    fewer_regs_cov_collector: TRUE'has_fewer_regs coverage_collector is instance;
    fewer_regs_no_mul_div_cov_collector: TRUE'has_fewer_regs FALSE'has_mul_div coverage_collector is instance;


    run() is also {
        var instr: instruction = new;

        gen instr keeping {
            .operation == ADD;
            .op1 == R0;
            .op2 == R1;
            .dest == R2;
        };
        print instr;

        cov_collector.sample(instr);
        no_mul_div_cov_collector.sample(instr);
        fewer_regs_cov_collector.sample(instr);
        fewer_regs_no_mul_div_cov_collector.sample(instr);
    }

}
'>
