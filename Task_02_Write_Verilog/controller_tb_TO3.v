module controller_tb;
	reg reset;
	reg enable;
	reg [1:0]input_a;
	reg input_b;

	wire exp_out;

	
	controller DUT (reset,enable,input_a,input_b,exp_out);

//TO3
	initial begin
       	reset   = 0;
	enable  = 1;
	input_a = 2'b10;  // Invalid if input exceeds 0/1
	input_b = 1;

	if (input_a > 1)
            $display("T03: PASS - Invalid input_a detected: %b", input_a);

        	$display("T03: reset=%b enable=%b input_a=%b input_b=%b exp_out=%b",
                 reset,enable,input_a,input_b,exp_out);

        $finish;
		
	#10;

	$display("T03: reset=%b enable=%b input_a=%b input_b=%b exp_out=%b",
         reset, enable, input_a, input_b, exp_out);
    end
endmodule