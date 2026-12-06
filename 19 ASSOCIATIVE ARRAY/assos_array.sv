//USING INTEGER INDEX 
module assos_arr;

  int marks[int];

  initial begin
    
      marks[10] = 100;
      marks[20] = 200;
      marks[30] = 300;

      $display("marks[10] = %d", marks[10]);
      $display("marks[20] = %d", marks[20]);
      $display("marks[30] = %d", marks[30]);

      $display("The array values of marks is = %p", marks);


  end

endmodule


//USING STRING INDEX
module assos_arr_string;

int marks[string];

initial begin
    
    marks["Krushna"] = 45;
    marks["harshal"] = 55;
    marks["Lokesh"] = 20;

    $display("Krushna = %0d", marks["Krushna"]);
    $display("Harshal = %0d", marks["Harshal"]);
    $display("Lokesh = %0d", marks["Lokesh"]);

    $display("The array values of marks is = %p", marks);

end

endmodule


//BIT INDEX 
module assos_arr_bit;

int marks[bit[3:0]];

initial begin

    marks[4'b0000] = 26;
    marks[4'b1111] = 55;
    marks[4'b1010] = 45;

    $display("Data = %0d", marks[4'b0000]);
    $display("Data = %0d", marks[4'b1111]);
    $display("Data = %0d", marks[4'b1010]);

    $display("Data = %p", marks);

end

endmodule


//USING ENUM
module assos_arr_enum;

    typedef enum{
        MONDAY,
        TUESDAY,
        WEDNESDAY,
        THURSDAY
    }day_in;


    int work[day_in];

    initial begin
        
        work[MONDAY] = 10;
        work[TUESDAY] = 20;
        work[WEDNESDAY] = 30;
        work[THURSDAY] = 40;

        $display("MONDAY Work = %d", work[MONDAY]);
        $display("TUESDAY Work = %d", work[TUESDAY]);
        $display("WEDNESDAY Work = %d", work[WEDNESDAY]);
        $display("THUESDAY Work = %d", work[THURSDAY]);

        $display("Work = %P", work);

    end

endmodule


//WILDCARD 
module assos_arr_all;

    int person[*];

    initial begin
        
        person[10] = 55;
        person["Krushna"] = 45;
        person[1'b1] = 11;


        $display("Value of Person 10 is %0d", person[10]);
        $display("Value of Person Krushna is %0d", person["Krushna"]);
        $display("Value of Person 1'b1 is %0d", person[1'b1]);

        $display("Value of Person is %p", person);


    end


endmodule