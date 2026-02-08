class no_mul_div_coverage_collector extends coverage_collector;

    covergroup extends cg;
        coverpoint operation {
            ignore_bins mul_div = { MUL, DIV };
        }
    endgroup

endclass
