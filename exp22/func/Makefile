obj_path = ./obj
inst_srcs = $(wildcard ./inst/*.S)
EXP = 0

default: 
	$(MAKE) all
	@echo "=====\nNote: do \"make EXP=N\"(N={0,6-16,18-19,21-23}) for corresponding EXP\n====="

.PHONY: default all tidy clean help

# Publish the description last so a partial update cannot be used as a test.
define publish_test
	mkdir "$(obj_path)/.publish-lock"; \
	trap 'rmdir "$(obj_path)/.publish-lock"; rm -rf "$$build_dir"' EXIT; \
	printf '%s\n' incomplete > "$(obj_path)/test.meta"; \
	for file in $(1); do mv "$$build_dir/$$file" "$(obj_path)/$$file"; done; \
	mv "$$build_dir/test.meta" "$(obj_path)/test.meta"
endef

all:
	@mkdir -p "$(obj_path)"
	@set -eu; \
	build_dir=$$(mktemp -d "$(abspath $(obj_path))/.func-XXXXXX"); \
	trap 'rm -rf "$$build_dir"' EXIT; \
	$(MAKE) obj_path="$$build_dir" "$$build_dir/inst_ram.coe" "$$build_dir/test.s"; \
	printf '%s\n' func > "$$build_dir/test.meta"; \
	$(call publish_test,inst_ram.coe inst_ram.mif test.s rom.vlog data_ram.coe data_ram.mif)

tidy: 
	rm -f ${obj_path}/convert ${obj_path}/main.bin ${obj_path}/main.data ${obj_path}/main.elf
	rm -f ${obj_path}/start.s ${obj_path}/start.o ${obj_path}/init.s ${obj_path}/init.o
	make -C inst clean 

${obj_path}/test.s: ${obj_path}/main.elf
	loongarch32r-linux-gnusf-objdump -alD ${obj_path}/main.elf > ${obj_path}/test.s

${obj_path}/libinst.a: ${inst_srcs}
	$(MAKE) -C inst EXP=$(EXP) libinst.a

${obj_path}/start.o: ${obj_path}/start.s
	loongarch32r-linux-gnusf-as -mabi=ilp32 ${obj_path}/start.s -o ${obj_path}/start.o
${obj_path}/init.o: ${obj_path}/init.s
	loongarch32r-linux-gnusf-as -mabi=ilp32 ${obj_path}/init.s -o ${obj_path}/init.o

${obj_path}/inst_ram.coe ${obj_path}/inst_ram.mif: ${obj_path}/main.bin ${obj_path}/main.data ${obj_path}/convert
	cd ${obj_path} && ./convert 

${obj_path}/convert: convert.c
	gcc ./convert.c -o ${obj_path}/convert 

${obj_path}/main.bin: ${obj_path}/main.elf
	loongarch32r-linux-gnusf-objcopy -O binary -j .text ${obj_path}/main.elf ${obj_path}/main.bin
${obj_path}/main.data: ${obj_path}/main.elf
	loongarch32r-linux-gnusf-objcopy -O binary -j .data ${obj_path}/main.elf ${obj_path}/main.data

${obj_path}/main.elf: bin.lds ${obj_path}/libinst.a ${obj_path}/start.o ${obj_path}/init.o
	loongarch32r-linux-gnusf-ld ${obj_path}/start.o ${obj_path}/init.o ${obj_path}/libinst.a -T bin.lds -o ${obj_path}/main.elf

${obj_path}/start.s: start.S
	@mkdir -p ${obj_path}
	loongarch32r-linux-gnusf-gcc \
		-Iinclude -nostdinc -nostdlib -D_KERNEL -fno-builtin -D__loongarch32\
		-DMEMSTART=0x10000000 -DMEMSIZE=0x04000 -DCPU_COUNT_PER_US=1000 -DEXP=$(EXP)    \
		-S start.S > ${obj_path}/start.s 
${obj_path}/init.s: init.S
	@mkdir -p ${obj_path}
	loongarch32r-linux-gnusf-gcc \
		-Iinclude -nostdinc -nostdlib -D_KERNEL -fno-builtin -D__loongarch32\
		-DMEMSTART=0x10000000 -DMEMSIZE=0x04000 -DCPU_COUNT_PER_US=1000 -DEXP=$(EXP)    \
		-S init.S > ${obj_path}/init.s 

clean:
	rm -rf obj

-include perf/perf.mk

help:
	@echo "################################################################"
	@echo "### help for compiling func"
	@echo "################################################################"
	@echo "### options:"
	@echo "###     make      : get compiled result, which is saved in ./obj"
	@echo "###     make clean: remove *.o, *.a, and ./obj"
	@echo "###     make help : show help information"
	@echo "###     make perf         : build the shared FPGA and simulation perf image (CoreMark + Dhrystone)"
	@echo "###     make perf-check   : verify pinned upstream perf benchmark sources"
	@echo "###############################################################"

