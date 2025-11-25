all: csim cosim

.PHONY: csim clean

csim: 
	@echo " "
	@echo "C simulation"
	@echo " "
	vitis-run --mode hls --csim --config ./hls_config.cfg --work_dir csim 

clean: 
	
	@echo " "
	@echo "Cleaning repo"
	@echo " "
	@ rm -f .\csim\*
