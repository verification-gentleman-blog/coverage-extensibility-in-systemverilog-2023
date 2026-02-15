<'
import types;
import instruction;
import coverage_collector;


extend sys {

    cov_collector: coverage_collector is instance;


    run() is also {
        var instr: instruction = new;
        print instr;
        cov_collector.sample(instr);
    }

}
'>
