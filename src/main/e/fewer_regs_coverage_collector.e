<'
extend coverage_collector {
    has_fewer_regs: bool;
    keep soft !has_fewer_regs;

    when TRUE'has_fewer_regs {
        cover cg is also {
            item op1 using also ignore = (prev or op1 in [ R4, R5, R6, R7 ]);
            item op2 using also ignore = (prev or op2 in [ R4, R5, R6, R7 ]);
            item dest using also ignore = (prev or dest in [ R4, R5, R6, R7 ]);
        }
    }
};
'>
