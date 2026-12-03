// ============================================================================
// Module Name: gcd_hcf_of_2_num
// Description: Computes GCD / HCF of two positive integers using Euclid's
//              Repeated Subtraction Method (hardware-friendly, no `%` needed).
// ============================================================================

module gcd_hcf_of_2_num;

    integer a, b;
    integer x, y;

    initial begin
        a = 12;
        b = 18;

        x = a;
        y = b;

        // Repeatedly subtract the smaller number from the larger number until both are equal
        while (x != y) begin
            if (x > y)
                x = x - y;
            else
                y = y - x;
        end

        // When x == y, both hold the GCD / HCF
        $display("GCD / HCF of %0d and %0d is: %0d", a, b, x);
    end

endmodule

/*
===================================================================================================================
                         EUCLID'S SUBTRACTION TRACE (`a = 12, b = 18`)
===================================================================================================================
  Step |  x  |  y  | Condition | Action Taken      | Next (x, y)
  -----+-----+-----+-----------+-------------------+------------
   1   | 12  | 18  | y > x     | y = 18 - 12 = 6   | (12, 6)
   2   | 12  |  6  | x > y     | x = 12 - 6  = 6   | (6,  6)     --> Loop stops because x == y (GCD = 6)
===================================================================================================================
*/