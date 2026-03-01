class enhanced_coverage_collector extends coverage_collector;

    covergroup extends cg;
        operation_vs_same_op1_and_op2 : cross operation, op1, same_reg_both_ops {
            ignore_bins not_same_op1_and_op2 = binsof(same_reg_both_ops) intersect {0};
        }
        operation_vs_same_dest_and_op1 : cross operation, dest, same_reg_op1_and_dest {
            ignore_bins not_same_dest_and_op1 = binsof(same_reg_op1_and_dest) intersect {0};
        }
        operation_vs_same_dest_and_op2 : cross operation, dest, same_reg_op2_and_dest {
            ignore_bins not_same_dest_and_op2 = binsof(same_reg_op2_and_dest) intersect {0};
        }
        operation_vs_same_dest_and_both_ops : cross operation, dest, same_reg_both_ops_and_dest {
            ignore_bins not_same_dest_and_both_ops = binsof(same_reg_both_ops_and_dest) intersect {0};
        }
    endgroup

endclass
