
class student;

    string name;
    int age;
    int roll_no;

    function void display();

        $display("Name = %0s", name);
        $display("Age = %0d", age);
        $display("roll_no = %0d", roll_no);

    endfunction

endclass

module tb;


    initial begin
        
        student s1;     //instance

        s1 = new();     //object creation

        s1.name = "Krushna";
        s1.age = 20;
        s1.roll_no = 03;

        s1.display();

    end
    

endmodule