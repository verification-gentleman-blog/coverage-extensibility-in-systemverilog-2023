class instruction;

    rand operation_e operation;
    rand register_e op1;
    rand register_e op2;
    rand register_e dest;


    constraint r0_cannot_be_dest {
        dest != R0;
    }


    function string to_string();
        return $sformatf("%p %p, %p, %p", operation, dest, op1, op2);
    endfunction

endclass
