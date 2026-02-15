class no_mul_div_coverage_collector extends coverage_collector;

    covergroup extends cg;
        coverpoint operation {
            ignore_bins mul_div = { MUL, DIV };
        }

        operation_vs_op1 : cross operation, op1;
        operation_vs_op2 : cross operation, op2;
        operation_vs_dest : cross operation, dest;
    endgroup

endclass
