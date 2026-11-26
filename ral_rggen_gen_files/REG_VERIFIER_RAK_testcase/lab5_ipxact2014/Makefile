clean:	
	rm -rf reg_verifier_dir *.log *.key *.history *.shm xcelium.d cov_work INCA_libs/ irun.history

gen:
	reg_verifier -dut_name APB_SUBSYTEM_regs -top ipxact_example.xml -domain uvmreg -quicktest

test:
	irun -clean -uvmhome CDNS-1.2  \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
	../sv/uvc_pkg.sv \
        ../sv/tb_top.sv \
        test.sv -incdir . \
        +access+rw \
        +define+NUM_REGS=10 +UVM_RECORDING=1

test_old:
	irun -clean -uvmhome CDNS-1.2  \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
	../sv/uvc_pkg.sv \
        ../sv/tb_top.sv \
        test.sv -incdir . \
        +access+rw -define OLD_VERSION_CODE_SUPPORT \
        +define+NUM_REGS=10 +UVM_RECORDING=1  
