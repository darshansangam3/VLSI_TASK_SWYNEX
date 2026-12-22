module controller_tb;
	reg reset;
	reg enable;
	reg input_a;
	reg input_b;

	wire exp_out;

	
	controller DUT (reset,enable,input_a,input_b,exp_out);
//TO1
	integer i;
	initial 
		begin
			for(i=0;i<16;i=i+1)
				begin
					{reset,enable,input_a,input_b}=i;
					#10;

        				if(exp_out == (~reset & enable & input_a & input_b))
            					$display("PASS: inputs=%b%b%b%b exp_out=%b",
                     						reset,enable,input_a,input_b,exp_out);
        				else
            					$display("FAIL: inputs=%b%b%b%b exp_out=%b",
                     						reset,enable,input_a,input_b,exp_out);
				end
					$finish;
		end
endmodule