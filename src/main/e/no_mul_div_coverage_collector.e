<'
unit no_mul_div_coverage_collector like coverage_collector {
    cover cg is also {
        item operation using also ignore = (operation in [ MUL,  DIV ]);
    }
};
'>
