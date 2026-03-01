class enhanced_coverage_collector extends coverage_collector;

    covergroup extends cg;
        operation_vs_op1_and_op2 : cross operation, op1, op2;
        operation_vs_dest_and_op1 : cross operation, dest, op1;
        operation_vs_dest_and_op2 : cross operation, dest, op2;
        operation_vs_dest_and_both_ops : cross operation, dest, op1, op2;
    endgroup

endclass
