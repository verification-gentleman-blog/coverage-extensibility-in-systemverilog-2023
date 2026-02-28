class fewer_regs_no_mul_div_coverage_collector extends no_mul_div_coverage_collector;

    covergroup extends cg;
        coverpoint op1 {
            ignore_bins r4_to_r7 = { R4, R5, R6, R7 };
        }
        coverpoint op2 {
            ignore_bins r4_to_r7 = { R4, R5, R6, R7 };
        }
        coverpoint dest {
            ignore_bins r0_cannot_be_dest = { R0 };
            ignore_bins r4_to_r7 = { R4, R5, R6, R7 };
        }

        operation_vs_op1 : cross operation, op1;
        operation_vs_op2 : cross operation, op2;
        operation_vs_dest : cross operation, dest;
    endgroup

endclass
