class enhanced_coverage_collector extends coverage_collector;

    covergroup extends cg;
        operation_vs_same_op1_and_op2 : cross operation, op1, op2 {
            ignore_bins not_same_op1_and_op2 = operation_vs_same_op1_and_op2 with (op1 != op2);
        }
        operation_vs_same_dest_and_op1 : cross operation, dest, op1 {
            ignore_bins not_same_dest_and_op1 = operation_vs_same_dest_and_op1 with (dest != op1);
        }
        operation_vs_same_dest_and_op2 : cross operation, dest, op2 {
            ignore_bins not_same_dest_and_op2 = operation_vs_same_dest_and_op2 with (dest != op2);
        }
        operation_vs_same_dest_and_both_ops : cross operation, dest, op1, op2 {
            ignore_bins not_same_dest_and_both_ops = operation_vs_same_dest_and_both_ops with (dest != op1 && dest != op2);
        }
    endgroup

endclass
