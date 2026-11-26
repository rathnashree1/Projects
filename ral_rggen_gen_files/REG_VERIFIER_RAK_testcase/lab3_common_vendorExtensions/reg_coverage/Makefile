clean:
	rm -rf waves.shm xcelium.d reg_verifier_dir xrun.* *.log cov_work INCA_libs/ irun.history 


gen_default_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example.xml -domain uvmreg -cov -quicktest	

gen_rfields_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example_r_field.xml -domain uvmreg -cov -quicktest	

gen_wfields_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example_w_field.xml -domain uvmreg -cov -quicktest

gen_rwbits_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example_rw_bits.xml -domain uvmreg -cov -quicktest	

gen_rbits_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example_r_bits.xml -domain uvmreg -cov -quicktest	

gen_orow_bits_cov:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example_orow_bits.xml -domain uvmreg -cov	 -quicktest

test:
	irun -clean -uvmhome CDNS-1.1d \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
        ../../sv/uvc_pkg.sv \
        ../../sv/tb_top.sv \
        test.sv -incdir ../../sv/ \
	-coverage all -covfile cov.ccf -covtest test \
        +access+rw \
        +define+NUM_REGS=10 +UVM_RECORDING=1

test_old:
	irun -clean -uvmhome CDNS-1.1d \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
	../../sv/uvc_pkg.sv \
        ../../sv/tb_top.sv \
        test.sv -incdir ../../sv/ \
	-coverage all -covfile cov.ccf -covtest test \
        +access+rw -define OLD_VERSION_CODE_SUPPORT \
        +define+NUM_REGS=10 +UVM_RECORDING=1

analysis:
	imc -load test
