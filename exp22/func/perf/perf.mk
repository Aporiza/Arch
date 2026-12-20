CROSS_COMPILE ?= loongarch32r-linux-gnusf-
PERF_ARCH_FLAGS ?= -march=loongarch32r -mabi=ilp32s
PYTHON ?= python3

perf_dir := perf
coremark_dir := $(perf_dir)/coremark
coremark_upstream := $(coremark_dir)/upstream
dhrystone_dir := $(perf_dir)/dhrystone
dhrystone_upstream := $(dhrystone_dir)/upstream

perf_cflags := $(PERF_ARCH_FLAGS) -O2 -ffreestanding -fno-pic -fno-pie -fno-stack-protector
dhry_upstream_cflags := $(perf_cflags) -DTIME -fno-builtin \
	-Dmain=dhry_upstream_main -Dmalloc=dhry_malloc -Dtime=dhry_time \
	-Dscanf=dhry_scanf -Dprintf=dhry_printf \
	-Wno-implicit-int -Wno-implicit-function-declaration -Wno-return-type

coremark_upstream_objs := core_list_join.o core_main.o core_matrix.o core_state.o core_util.o
dhry_upstream_objs := dhry_1.o dhry_2.o
perf_common_objs := start.o perf_main.o core_portme.o dhry_portme.o
perf_all_objs := $(perf_common_objs) $(coremark_upstream_objs) $(dhry_upstream_objs)

.PHONY: perf perf-check

perf:
	@mkdir -p "$(obj_path)"
	@set -eu; \
	build_dir=$$(mktemp -d "$(abspath $(obj_path))/.perf-XXXXXX"); \
	trap 'rm -rf "$$build_dir"' EXIT; \
	(cd "$$build_dir" && \
		$(CROSS_COMPILE)gcc $(perf_cflags) \
			-I"$(abspath include)" -I"$(abspath $(perf_dir))" \
			-c "$(abspath $(perf_dir)/start.S)" "$(abspath $(perf_dir)/perf_main.c)" && \
		$(CROSS_COMPILE)gcc $(perf_cflags) \
			-I"$(abspath include)" -I"$(abspath $(perf_dir))" \
			-I"$(abspath $(coremark_dir))" -I"$(abspath $(coremark_upstream))" \
			-c "$(abspath $(coremark_dir)/core_portme.c)" \
			"$(abspath $(coremark_upstream)/core_list_join.c)" \
			"$(abspath $(coremark_upstream)/core_matrix.c)" \
			"$(abspath $(coremark_upstream)/core_state.c)" \
			"$(abspath $(coremark_upstream)/core_util.c)" && \
		$(CROSS_COMPILE)gcc $(perf_cflags) -Dmain=coremark_upstream_main \
			-I"$(abspath include)" -I"$(abspath $(perf_dir))" \
			-I"$(abspath $(coremark_dir))" -I"$(abspath $(coremark_upstream))" \
			-c "$(abspath $(coremark_upstream)/core_main.c)" && \
		$(CROSS_COMPILE)gcc $(perf_cflags) -DTIME -fno-builtin \
			-I"$(abspath include)" -I"$(abspath $(perf_dir))" \
			-I"$(abspath $(dhrystone_dir)/compat)" -I"$(abspath $(dhrystone_upstream))" \
			-c "$(abspath $(dhrystone_dir)/dhry_portme.c)" && \
		$(CROSS_COMPILE)gcc $(dhry_upstream_cflags) \
			-I"$(abspath $(dhrystone_dir)/compat)" -I"$(abspath $(dhrystone_upstream))" \
			-c "$(abspath $(dhrystone_upstream)/dhry_1.c)" \
			"$(abspath $(dhrystone_upstream)/dhry_2.c)" && \
		$(CROSS_COMPILE)gcc $(PERF_ARCH_FLAGS) -nostdlib -static -no-pie \
			-Wl,-T,"$(abspath $(perf_dir)/bin.lds)",--build-id=none,--no-relax \
			$(perf_all_objs) -lgcc -o perf.elf); \
	$(CROSS_COMPILE)objcopy -O binary "$$build_dir/perf.elf" "$$build_dir/perf.bin"; \
	(cd "$$build_dir" && $(CROSS_COMPILE)objdump -d perf.elf > test.s); \
	$(PYTHON) "$(perf_dir)/image.py" "$$build_dir" perf.bin perf; \
	$(call publish_test,inst_ram.coe inst_ram.mif test.s)

perf-check:
	cd $(coremark_upstream) && sha256sum -c ../upstream.sha256
	cd $(dhrystone_upstream) && sha256sum -c ../upstream.sha256
