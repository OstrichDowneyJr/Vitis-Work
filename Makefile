all: csim  csyn cosim 

.PHONY: csim csyn cosim clean 

WORK_DIR=temp
csim: 
	@echo " "
	@echo "===C SIMULATION==="
	@echo " "
	vitis-run --mode hls --csim --config ./hls_config.cfg --work_dir $(WORK_DIR) 
	@echo " "
	@echo "===END OF SIMULATION==="
	@echo " "



csyn:
	@echo " " 
	@echo "===C SYNTHESIS===" 
	@echo " " 
	v++ --compile --mode hls --config hls_config.cfg --work_dir $(WORK_DIR)
	@echo " " 
	@echo "===END OF SYNTHESIS===" 
	@echo " "

cosim:

	@echo " "
	@echo "CO-SIMULATION"
	@echo " "
	vitis-run --mode hls --cosim --config ./hls_config.cfg --work_dir $(WORK_DIR)

	@echo " " 
	@echo "===END OF CO-SIMULATION===" 
	@echo " "
clean: 
	
	@echo " "
	@echo "CLEANING REPO"
	@echo " "
	@ rm -rf ./$(WORK_DIR)/*
	@echo " "
	@echo "CLEAN UP DONE"
	@echo " "


