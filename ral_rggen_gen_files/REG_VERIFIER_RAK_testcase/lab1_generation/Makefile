clean:	
	rm -rf reg_verifier_dir/ *.log

gen:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example.xml -domain uvmreg -cov -quicktest

test:
	cd reg_verifier_dir/uvmreg/ && make	
