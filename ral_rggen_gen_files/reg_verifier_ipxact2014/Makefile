clean:	
	rm -rf reg_verifier_dir *.log *.key *.history *.shm xcelium.d cov_work INCA_libs/ irun.history

gen:
	reg_verifier -dut_name APB_SUBSYTEM_regs -top ipxact_example.xml -domain uvmreg -quicktest -cov 

test_old:
	irun -clean -uvmhome CDNS-1.2 -define OLD_VERSION_CODE_SUPPORT \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
        uvc_pkg.sv \
        tb_top.sv \
        test.sv  \
        -coverage U \
        +access+rw \
	+uvm_set_verbosity=*,RegModel,UVM_FULL,run \
        +define+NUM_REGS=10 +UVM_RECORDING=1

test:
	irun -clean -uvmhome CDNS-1.2 \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
        uvc_pkg.sv \
        tb_top.sv \
        test.sv  \
        -coverage U \
        +access+rw \
	+uvm_set_verbosity=*,RegModel,UVM_FULL,run \
        +define+NUM_REGS=10 +UVM_RECORDING=1  
