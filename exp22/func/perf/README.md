# 在 `soc_axi` 上运行性能测试（CoreMark & Dhrystone 2.1）

性能测试套件通过 `func/perf` 构建为**单份共享镜像**（`func/obj/inst_ram.coe` / `inst_ram.mif`），沿用 `soc_axi` 原工程的 AXI RAM 路径与 `sim_1` / `tb_top` 仿真流程。8 位拨码开关（低有效）分工如下：
- **`switch[6:0]`**：从 `0` 开始编号选择待测基准程序；
- **`switch[7]`**（第 8 位拨码开关）：切换数码管显示**绝对得分**（未拨下，默认）或**主频无关得分 `/MHz`**（拨下，基于 LoongArch32R 64 位稳定计数器 `rdcntvl.w` / `rdcntvh.w` 统计 CPU 周期）。

**全部 4 种显示模式统一为 8 位十进制 BCD 且末 2 位为小数（×100，即 6 位整数 + 2 位小数，上限 `999999.99`）**：

| 编号 (`~switch[6:0]`) | 物理拨码动作 (`switch[6:0]`) | 测试程序 | `switch[7]` 未拨下（默认绝对分） | `switch[7]` 拨下（`/MHz` 得分） | 预置 Trace 文件 |
| --- | --- | --- | --- | --- | --- |
| `0`（默认） | 全部未拨下 | **CoreMark** | `iterations/s`（如 `00023766` = `237.66`） | **`CoreMark/MHz`**（如 `00000238` = `2.38`） | `golden_trace_coremark.txt`（同步复制为 `golden_trace.txt`） |
| `1` | 拨下 `switch[0]` | **Dhrystone 2.1** | `Dhrystones/s`（如 `17570000` = `175700.00`） | **`DMIPS/MHz`**（如 `00000105` = `1.05`） | `golden_trace_dhrystone.txt` |

固件启动时自动从只读镜像还原 `.data` 并清零 `.bss`，在 FPGA 上切换待测程序后按一次复位键即可干净重跑；**测试通过亮绿灯（`0x0002`）后，直接拨动 `switch[7]` 即可实时切换数码管显示绝对分与 `/MHz` 得分，无需复位重跑**。

## 目录结构

```text
perf/
├── .gitattributes              固定上游源码为 LF 换行，便于跨平台校验
├── README.md                   构建、仿真单选、上板切换与打包说明
├── perf.mk                     定义 perf / perf-check 构建目标
├── bin.lds                     布局 1 MiB AXI RAM（256 KiB 只读区 + 768 KiB 可写区，固定 0x1c000100 结束入口）
├── start.S                     异常入口、DMW/CRMD、.data 还原、.bss 清零、OPEN_TRACE 开关与寄存器隔离调用
├── perf_soc.h                  SoC 寄存器、LED/阶段码与基准编号常量
├── perf_main.c                 读取 SIMU_FLAG 与 ~SWITCH_ADDR 分发基准测试，提供 BCD 显示与状态上报
├── image.py                    生成 inst_ram.coe、inst_ram.mif 与 test.meta ("perf")
├── coremark/
│   ├── core_portme.c           CoreMark 平台移植（自动校准、CRC 核对、得分计算）
│   ├── core_portme.h           CoreMark 裸机类型与内存配置
│   ├── upstream.sha256         EEMBC CoreMark 固定版本 SHA-256 清单
│   └── upstream/               EEMBC CoreMark 上游源码（零修改）
└── dhrystone/
    ├── compat/stdio.h          供上游源码使用的轻量裸机头文件
    ├── dhry_portme.c           Dhrystone 2.1 裸机移植（计时、OPEN_TRACE 控窗、校验和、Dhrystones/s）
    ├── upstream.sha256         Dhrystone 2.1 上游源码 SHA-256 清单
    └── upstream/               标准公开版 Dhrystone 2.1（dhry.h / dhry_1.c / dhry_2.c，零修改）
```

## 构建镜像与预置多份参考 Trace（WSL Ubuntu 24.04）

从 `mycpu_env` 目录运行构建（需 GNU Make、Python 3、LoongArch32R GCC，以及 Verilator 或 Icarus Verilog）：

```sh
make -C func perf-check
make -C func perf
make -C gettrace verilator-perf   # 或 make -C gettrace iverilog-perf
```

构建后产物如下：

| 文件 | 用途 |
| --- | --- |
| `func/obj/inst_ram.coe` | 单份 AXI RAM 镜像（同时包含 CoreMark 与 Dhrystone），供 Vivado 仿真与上板使用 |
| `func/obj/inst_ram.mif` | 同镜像二进制文本格式，供 `gettrace` 参考核读取 |
| `func/obj/test.s` | 当前程序的反汇编 |
| `func/obj/test.meta` | 测试类型描述符（`perf`） |
| `gettrace/golden_trace_coremark.txt` | CoreMark 预置参考 trace（同步复制为 `golden_trace.txt`） |
| `gettrace/golden_trace_dhrystone.txt` | Dhrystone 2.1 预置参考 trace |

- 仅需重新生成功能测试（如 `EXP=23`）时，执行 `make -C func EXP=23 && make -C gettrace verilator`。
- 若交叉编译器不在 `PATH` 或使用 LA32 v1.0 工具链，可通过 `CROSS_COMPILE` / `PERF_ARCH_FLAGS` 覆盖。

## Vivado 仿真：自主选择单个性能程序（无需重建 `axi_ram`）

在 Windows Vivado 中创建工程或刷新一次 `axi_ram`：

```tcl
reset_target all [get_ips axi_ram]
generate_target all [get_ips axi_ram]
```

之后**切换仿真 CoreMark 或 Dhrystone 都不需要重新编译 `.coe` 或刷新 `axi_ram`**：
- **方式 1（直接改 testbench）**：打开 [mycpu_tb.v](../../../soc_verify/soc_axi/testbench/mycpu_tb.v)，修改顶部：
  ```verilog
  `define PERF_SIM_BENCH 0   // 0: CoreMark, 1: Dhrystone 2.1
  `define PERF_SIM_DISPLAY 0 // 0: 绝对分 (switch[7]=1), 1: /MHz 分 (switch[7]=0)
  ```
  保存后直接点击 **Relaunch Simulation**。
- **方式 2（命令行/XSim 参数覆盖）**：在 Vivado 仿真配置或 `xsim` 命令行传入 `-testplusarg PERF_BENCH=0|1` 与 `-testplusarg PERF_DISPLAY=0|1`。

仿真会自动驱动对应 `switch`、打开对应预置 trace 文件，并校验 CRC/校验和、实际计时差值、`rdcntv` 稳定计数器周期数、数码管 BCD 显示与写回 trace，且无论 `PERF_DISPLAY` 取何值，汇总框都会同时输出 **`CoreMark/MHz` / `DMIPS/MHz`** 与 **100 MHz 绝对得分**。

> **仿真测试台模块化结构**：`soc_verify/soc_axi/testbench/mycpu_tb.v` 仅保留 SoC 顶层与功能测试逻辑，并实例化 [perf_monitor.v](../../../soc_verify/soc_axi/testbench/perf/perf_monitor.v)；各基准测试的私有校验与计分拆分为独立文件（[perf_coremark.vh](../../../soc_verify/soc_axi/testbench/perf/perf_coremark.vh)、[perf_dhrystone.vh](../../../soc_verify/soc_axi/testbench/perf/perf_dhrystone.vh)）。后续扩展新性能测试时，只需在 `testbench/perf/` 下新增对应 `.vh` 并在 `perf_monitor.v` 注册分发，无需改动 `mycpu_tb.v` 逻辑。

## FPGA 上板说明

1. 性能测试发布包已在 [axi_wrap_ram.v](../../../soc_verify/soc_axi/rtl/ram_wrap/axi_wrap_ram.v) 中开启 `` `define RUN_PERF_TEST ``（固定 25 拍读 / 3 拍写访存延迟），`switch[6:0]` 用于选择基准测试，`switch[7]` 用于切换绝对分与 `/MHz` 显示。
2. 下载单一 bitstream 后：
   - `switch[6:0]` 全未拨下（编号 `0`）→ 按复位键 → 运行 ≥10 秒 → `LED[1]` 亮（`0xFFFD`，低有效）；默认显示 CoreMark `iterations/s`（末 2 位小数），**直接拨下 `switch[7]` 可实时切换显示 `CoreMark/MHz`（末 2 位小数）**。
   - 拨下 `switch[0]`（编号 `1`）→ 按复位键 → 运行 ≥10 秒 → `LED[1]` 亮（`0xFFFD`，低有效）；默认显示 Dhrystone `Dhrystones/s`（末 2 位小数），**直接拨下 `switch[7]` 可实时切换显示 `DMIPS/MHz`（末 2 位小数）**。
3. 切换测试程序后按一次复位键即可开始下一项测试；同一测试 PASS 后仅切换显示模式无需复位。

| LED 值（低有效，`0` 为亮） | 点亮灯位 | 含义 |
| --- | --- | --- |
| `0xFFFE` | 仅 `LED[0]` 亮 | 运行中 |
| `0xFFFD` | 仅 `LED[1]` 亮 | 校验通过（PASS） |
| `0xFFFB` | 仅 `LED[2]` 亮 | 校验失败、非法编号或触发异常（FAIL） |

## 手动打包实验发布包（无需 CI）

在仓库根目录（WSL 环境）可直接运行 `.workflow/script/generate.sh`，默认同时生成 **UTF-8（Linux Vivado：`output/utf8/`）** 与 **GB2312（Windows Vivado：`output/gb2312/`）** 两种编码版本：

```sh
bash .workflow/script/generate.sh                       # 打包全部实验（exp1~exp23 + perf，含 utf8 与 gb2312）
bash .workflow/script/generate.sh perf                  # 仅打包性能测试实验包 output/{utf8,gb2312}/perf
bash .workflow/script/generate.sh --encoding gb2312 23  # 仅生成 Windows Vivado 用的 GB2312 版本
bash .workflow/script/generate.sh 23 perf               # 打包指定实验（支持 23 或 exp23）
```
