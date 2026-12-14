class Animal;

    int age;

endclass


class Dog extends Animal;

    int breed;

endclass


module dynamic_casting;

    Animal a;
    Dog d;

    initial begin

        // Creating child object
        d = new();

        d.age = 5;
        d.breed = 10;

        // Parent handle points to child object
        a = d;          //it means parent handle a is stores their data into child objectj

        // Dynamic casting
        if ($cast(d, a)) begin          //This checks whether the object referenced by a is actually a Dog object.

            $display("Casting Successful");
            $display("Age = %0d", d.age);
            $display("Breed = %0d", d.breed);

        end
        else begin

            $display("Casting Failed");

        end

    end

endmodule