<'
struct instruction {
    operation: operation_e;
    op1: register_e;
    op2: register_e;
    dest: register_e;

    keep r0_cannot_be_dest is dest != R0;
}
'>
