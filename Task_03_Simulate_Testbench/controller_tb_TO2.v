module controller_tb;
	reg reset;
	reg enable;
	reg input_a;
	reg input_b;

	wire exp_out;

	
	controller DUT (reset,enable,input_a,input_b,exp_out);

	initial begin
       // T02: Missing input simulation
        reset   = 0;
        enable  = 1;
        input_a = 1;
        input_b = 1'bx;

        #10;

        $display("T02: reset=%b enable=%b input_a=%b input_b=%b exp_out=%b",
                 reset,enable,input_a,input_b,exp_out);

	if (exp_out === 1'bx)
    		$display("T02 PASS: Output is X as expected");
	else
  		$display("T02 FAIL: Output is not X");

        $finish;
	end


endmodule