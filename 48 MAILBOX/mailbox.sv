//MAILBOX EXAMPLE
module mailbox;

    mailbox mbox = new();
    int data;

    initial begin
        mbox.put(10);
        mbox.put(20);
        mbox.put(30);

        repeat(3) begin

            mbox.get(data);
            $display("Retrived data is %0d", data);

        end

    end

endmodule



//EXAMPLE 2
//SHARING SAME MAILBOX BETWEEN TWO CLASSES
// GENERATOR CLASS
class generator;

    mailbox mbx;

    // Constructor
    function new(mailbox mbx);
        this.mbx = mbx;
    endfunction

    task send_data();

        mbx.put(100);
        $display("Generator sent: 100");

        mbx.put(200);
        $display("Generator sent: 200");

        mbx.put(300);
        $display("Generator sent: 300");

    endtask

endclass

// RECEIVER CLASS
class receiver;

    mailbox mbx;

    // Constructor
    function new(mailbox mbx);
        this.mbx = mbx;
    endfunction

    task receive_data();

        int data;

        repeat(3) begin

            mbx.get(data);
            $display("Receiver received: %0d", data);

        end

    endtask

endclass

// TESTBENCH
module tb;

    mailbox mbx;

    generator gen;
    receiver rec;

    initial begin

        // Create mailbox
        mbx = new();

        // Create objects and share same mailbox
        gen = new(mbx);
        rec = new(mbx);

        // Execute both tasks
        fork
            gen.send_data();
            rec.receive_data();
        join

    end

endmodule