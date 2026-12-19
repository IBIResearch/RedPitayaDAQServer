# 'make' builds everything
# 'make clean' deletes everything except source files and Makefile

NPROCS = $(shell grep -c 'processor' /proc/cpuinfo)
#MAKEFLAGS += -j$(NPROCS)

FPGA_BUILD_DIR = build/fpga

DAQ_CORES = axi_cfg_register_v1_0 axi_sts_register_v1_0 axis_variable_v1_0 \
  axis_ram_writer_v1_0 axis_red_pitaya_adc_v1_0 axis_red_pitaya_dac_v1_0 \
  pdm_v1_0 signal_generator_v1_0

DAQ_PARTS = xc7z010clg400-1 xc7z020clg400-1

VIVADO = vivado -nolog -nojournal -mode batch
RM = rm -rf

all: daq_bitfiles

daq_bitfiles: $(addsuffix .bit, $(addprefix bitfiles/daq_,$(DAQ_PARTS)))

bitfiles/daq_%.bit: daq_cores
ifeq ("$(wildcard bitfiles/daq_$*.bit)","")
	vivado -nolog -nojournal -mode batch -source src/fpga/build.tcl -tclargs $*
	vivado -nolog -nojournal -mode batch -source scripts/runSynthAndImpl.tcl -tclargs $*
	mkdir -p bitfiles
	cp build/fpga/$*/firmware/RedPitayaDAQServer.runs/impl_1/system_wrapper.bit bitfiles/daq_$*.bit
endif
	
#$(subst $(SPACE),_,$(wordlist 1,$(call subtract,$(words $(subst _, ,$(1))),2),$(subst _, ,$(1)))) # Doesn't work yet
define strip_core_version
$(shell python3 -c "print('_'.join('$(1)'.split('_')[:-2]))")
endef

define GEN_DAQ_CORE_RULE
$(FPGA_BUILD_DIR)/${daq_part}/cores/$(call strip_core_version,$(daq_core)).xpr: src/fpga/cores/$(daq_core)/core_config.tcl src/fpga/cores/$(daq_core)/*.v
	#mkdir -p $(@D)
	$(VIVADO)  -source scripts/core.tcl -tclargs ${daq_core} ${daq_part}
endef

$(foreach daq_part,$(DAQ_PARTS), \
$(foreach daq_core,$(DAQ_CORES), \
$(eval $(GEN_DAQ_CORE_RULE)) \
) \
)

define GEN_DAQ_CORES_PART_RULE
daq_cores_${daq_part}: $(addsuffix .xpr, $(addprefix $(FPGA_BUILD_DIR)/${daq_part}/cores/, $(foreach daq_core,$(DAQ_CORES),$(call strip_core_version,$(daq_core)))))
endef

$(foreach daq_part,$(DAQ_PARTS), \
$(eval $(GEN_DAQ_CORES_PART_RULE)) \
)

daq_cores: $(addprefix daq_cores_,$(DAQ_PARTS))

server: 
	git submodule update --init
	@$(MAKE) install -C libs/scpi-parser
	@$(MAKE) -C libs/scpi-parser
	@$(MAKE) -C src/lib
	@$(MAKE) -C src/server
	cp scripts/daq_server_scpi /etc/init.d/
	chmod +x /etc/init.d/daq_server_scpi
	rc-update add daq_server_scpi default

clean:
	$(RM) -r bitfiles
	$(RM) -r build/fpga
	$(RM) .Xil usage_statistics_webtalk.html usage_statistics_webtalk.xml
	$(RM) vivado*.jou vivado*.log vivado*.str
	$(RM) webtalk*.jou webtalk*.log
	@$(MAKE) -C src/lib clean
	@$(MAKE) -C src/server clean
