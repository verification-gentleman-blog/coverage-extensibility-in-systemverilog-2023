class instruction;

    rand operation_e operation;
    rand register_e op1;
    rand register_e op2;
    rand register_e dest;


    function string to_string();
        return $sformatf("operation = %p, op1 = %p, op2 = %p, dest = %p", operation, op1, op2, dest);
    endfunction

endclass
