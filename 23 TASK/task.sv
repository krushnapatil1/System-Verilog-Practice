// module task_example;

//     task send_data(input int a);
//         $display("Time = %0t: Sending Data = %0d", $time, a);

//         #10;
//         $display("Time = %0t: Sending Data = %0d", $time, a);
       
//     endtask

//     initial begin
        
//         send_data(25);
//         $finish;

//     end
// endmodule


module task_example2;

    task send_data(input int a, input int b, output int result);

        result = a + b;

        $display("Time = %0t: Result = %0d", $time, result);

        #10;
        $display("Time = %0t: result = %0d", $time, result);
       
    endtask

    initial begin
        int x;

        send_data(25, 25, x);

        #30;
        $display("Time = %0t: result = %0d", $time, x);

        $finish;

    end
endmodule