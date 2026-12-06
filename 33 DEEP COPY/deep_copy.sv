
class student;

    int roll_no;
    string name;

    // Deep copy method
    function student copy();

        student temp;

        temp = new();

        temp.roll_no = this.roll_no;
        temp.name = this.name;

        return temp;

    endfunction

endclass


module tb;

    student s1, s2;

    initial begin

        // Create original object
        s1 = new();

        s1.roll_no = 101;
        s1.name = "Krushna";

        // Deep copy
        s2 = s1.copy();

        $display("Before Changing:");
        $display("S1 = %0d, %s", s1.roll_no, s1.name);
        $display("S2 = %0d, %s", s2.roll_no, s2.name);

        // Change copied object
        s2.roll_no = 202;
        s2.name = "Rahul";

        $display("After Changing:");
        $display("S1 = %0d, %s", s1.roll_no, s1.name);
        $display("S2 = %0d, %s", s2.roll_no, s2.name);

    end

endmodule
