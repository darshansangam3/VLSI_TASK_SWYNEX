module controller_tb;
	reg reset;
	reg enable;
	reg input_a;
	reg input_b;

	wire exp_out;

	
	controller DUT (reset,enable,input_a,input_b,exp_out);
//TO1
	integer i;
	integer pass_count;
	integer fail_count;	

	reg [15:0] expected_data;
	initial 
		begin
			pass_count = 0;
			fail_count = 0;

			expected_data = 16'b0000000010000000;
			for(i=0;i<16;i=i+1)
				begin
					{reset,enable,input_a,input_b}=i;
					#10;

        				if(exp_out === expected_data[i])
					begin
            					$display("PASS: inputs=%b%b%b%b exp_out=%b",
                     						reset,enable,input_a,input_b,exp_out);
						pass_count=pass_count+1;
					end
        				else
					begin
            					$display("FAIL: inputs=%b%b%b%b exp_out=%b",
                     						reset,enable,input_a,input_b,exp_out);
						fail_count=fail_count+1;
					end
				end
				
					$display("Total PASS = %0d", pass_count);
					$display("Total FAIL = %0d", fail_count);

					$finish;
		end
endmodule