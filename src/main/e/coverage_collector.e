<'
unit coverage_collector {

    event cg;


    operation: operation_e;
    op1: register_e;
    op2: register_e;
    dest: register_e;


    cover cg is {
        item operation;
        item op1;
        item op2;
        item dest using ignore = (dest == R0);

        cross operation, op1;
        cross operation, op2;
        cross operation, dest;

        item same_reg_both_ops: bool = (op1 == op2);
        item same_reg_op1_and_dest: bool = (op1 == dest);
        item same_reg_op2_and_dest: bool = (op2 == dest);
        item same_reg_both_ops_and_dest: bool = (op1 == dest && op2 == dest);
    };


    sample(instr: instruction) is {
        operation = instr.operation;
        op1 = instr.op1;
        op2 = instr.op2;
        dest = instr.dest;
        emit cg;
    };

};
'>
