
// HANDLE EXAMPLE

class student;

    int roll_no;
    string name;

endclass


module tb;

    student s1;  // Handle declaration
    student s2;  // Another handle

    initial begin

        s1 = new();  // Object creation

        s1.roll_no = 101;
        s1.name = "Krushna";

        s2 = s1;     // Handle assignment

        $display("S1 Roll No = %0d", s1.roll_no);
        $display("S2 Roll No = %0d", s2.roll_no);

        s2.roll_no = 202;

        $display("After changing S2:");

        $display("S1 Roll No = %0d", s1.roll_no);
        $display("S2 Roll No = %0d", s2.roll_no);

    end

endmodule
