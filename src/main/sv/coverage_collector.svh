class coverage_collector;

    covergroup cg with function sample(operation_e operation, register_e op1, register_e op2, register_e dest);
        coverpoint operation;
        coverpoint op1;
        coverpoint op2;
        coverpoint dest;

        cross operation, op1, op2, dest;
    endgroup


    function new();
        cg = new();
    endfunction


    function void sample(instruction instr);
        cg.sample(instr.operation, instr.op1, instr.op2, instr.dest);
    endfunction

endclass
