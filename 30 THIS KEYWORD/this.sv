class student;

    string name;

    function void set_name(string name);
        this.name = name;
    endfunction

    function void display();
        $display("Name = %0s", this.name);
    endfunction

endclass

module tb;

    student s1;

    initial begin
        
        s1 = new();

        s1.set_name("Krushna");
        s1.display();

    end

endmodule