clean:
	rm -rf waves.shm xcelium.d reg_verifier_dir xrun.* *.log cov_work INCA_libs irun.history

gen:
	reg_verifier  -dut_name APB_SUBSYTEM_regs -top ipxact_example.xml -domain uvmreg -quicktest	

test:
	irun -clean -uvmhome CDNS-1.1d   \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
	../../sv/uvc_pkg.sv \
        ../../sv/tb_top.sv \
        test.sv -incdir ../../sv/ \
        +access+rw \
        +uvm_set_verbosity=*,_ALL_,UVM_DEBUG,run \
        +define+NUM_REGS=10 +UVM_RECORDING=1

make test_old:
	irun -clean -uvmhome CDNS-1.1d   \
        reg_verifier_dir/uvmreg/cdns_uvmreg_utils_pkg.sv \
        reg_verifier_dir/uvmreg/cdns_uvmreg_rdb.sv +define+CDNS_UVMREG_CONFIG_DATA_DIR=reg_verifier_dir/uvmreg/ \
	../../sv/uvc_pkg.sv \
        ../../sv/tb_top.sv \
        test.sv -incdir ../../sv/ \
        +access+rw -define OLD_VERSION_CODE_SUPPORT \
	+uvm_set_verbosity=*,_ALL_,UVM_DEBUG,run \
        +define+NUM_REGS=10 +UVM_RECORDING=1
