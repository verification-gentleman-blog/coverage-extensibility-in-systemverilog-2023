class coverage_collector;

    covergroup cg with function sample(operation_e operation, register_e op1, register_e op2, register_e dest);
        coverpoint operation;
        coverpoint op1;
        coverpoint op2;
        coverpoint dest {
            ignore_bins r0_cannot_be_dest = { R0 };
        }

        operation_vs_op1 : cross operation, op1;
        operation_vs_op2 : cross operation, op2;
        operation_vs_dest : cross operation, dest;

        same_reg_both_ops : coverpoint (op1 == op2);
        same_reg_op1_and_dest : coverpoint (op1 == dest);
        same_reg_op2_and_dest : coverpoint (op2 == dest);
        same_reg_both_ops_and_dest : coverpoint (op1 == dest && op2 == dest);

        option.per_instance = 1;
    endgroup


    function new();
        cg = new();
    endfunction


    function void sample(instruction instr);
        cg.sample(instr.operation, instr.op1, instr.op2, instr.dest);
    endfunction

endclass
