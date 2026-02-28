<'
extend coverage_collector {
    has_mul_div: bool;
    keep soft has_mul_div;

    when FALSE'has_mul_div {
        cover cg is also {
            item operation using also ignore = (prev or operation in [ MUL,  DIV ]);
        }
    }
};
'>
