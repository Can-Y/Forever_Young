# Forever_Young

**AX7020 · Zynq-7000 · V28**　|　[简体中文](#简体中文) · [English](#english)

一块 AX7020 开发板，一套 Linux 菜单，23 个复古主机、掌机和街机入口。

One AX7020 board, one Linux menu, and 23 entries for classic consoles, handhelds, and arcade systems.

## 简体中文

[项目特色](#项目特色) · [硬件平台](#硬件平台) · [支持的核心](#支持的核心) · [工程重建](#工程重建) · [Windows 上位机](#windows-上位机)

在菜单中选择平台后，ARM 端的 Linux 程序通过 FPGA Manager 加载对应的位流，再把游戏数据和手柄输入交给 FPGA 中的硬件核心。按 P1 的 Home / Guide 键可以返回菜单，选择另一台主机。

> **先试源码，再准备硬件。** 只用 Python 3.10 或更新版本，就能在仓库根目录运行 `python build.py selftest`。公开版菜单可以独立编译。完整的 Vivado 工程还需要自行准备有权使用的板级文件，具体数量见下表。

### 项目特色

- **一套菜单切换多个系统。** 共用 SD 卡游戏目录、封面、收藏和输入管理。Windows 上的 [GameSender](host/sender.py) 可以通过局域网管理板端内容，[AU9 接收器](host/receiver.py) 负责播放网络音频。
- **双人手柄与短按处理。** V26 支持有线和 2.4 GHz 无线手柄分配 P1/P2。V27 为两位玩家分别排队，按每个 `SYN_REPORT` 保存状态变化，避免同一批事件中的按下和松开互相抵消。短按的目标保持时间约为 21 ms，超过 80 ms 的旧游戏事件会被丢弃。
- **Neo Geo 程序读取缓存。** V28 在 [68000 读取器](library/rtl/neogeo/neo_machine_reader.sv) 中加入 32 KiB 只读缓存，以最终物理地址区分存储区，减少重复访问 DDR。在《拳皇 2002》选人专项测试中，P1 的 160 次、P2 的 120 次方向输入均恰好移动一次。实体手柄复测也确认了该场景的修复。[查看测试范围](docs/verification.md)
- **按核心重建工程。** 参考 [ADI HDL](https://github.com/analogdevicesinc/hdl) 的目录结构，将共享 RTL、约束和 IP 描述放进 [library](library)，每个核心在 [projects](projects) 中维护独立清单。[构建入口](build.py) 调用 [Vivado Tcl](scripts/build.tcl) 生成工程。

### 硬件平台

| 部分 | V28 配置与用途 |
| --- | --- |
| 开发板 | ALINX AX7020，AMD Zynq-7000，Vivado 器件名 `xc7z020clg400-2`，1 GiB DDR3 |
| 处理系统（PS） | 双核 Arm Cortex-A9 上的 Linux 运行[常驻菜单](ps/ax7z020_linux/menu/resident_menu.c)，管理 SD 卡、USB 输入和位流切换 |
| 可编程逻辑（PL） | Verilog / SystemVerilog 实现核心、总线接口与视频链路，厂商 IP 由 Vivado 生成 |
| 显示与音频 | 通过 HDMI 接口输出 TMDS 视频，Windows 端可通过以太网接收 AU9 音频 |
| 手柄 | 已测试 GameSir Tegenaria Lite 有线手柄和机械师 G3 V2 无线接收器，支持 DInput、XInput 和 Switch 模式 |

建议将有线手柄接 USB 集线器第 1 口，G3 接收器接第 2 口。主机选择页显示 P1/P2 席位，同时按住两只手柄的 Start 约两秒可交换席位。游戏中断线后，请接回原端口并松开按键。菜单和返回操作由 P1 控制。

### 支持的核心

**21 个 PL 工程对应 23 个菜单入口。** Atari 三个平台共用一份位流。表中的工程名可直接传给 `build.py`，点击可查看对应的源文件清单。“双人”表示 V28 提供两路独立输入，具体游戏还需支持双人模式。“外部文件”是重建该工程需另备的文件数，多个工程会复用同一份文件。

| 入口 | 平台 | 工程名 | 双人 | 外部文件 |
| --- | --- | --- | :---: | ---: |
| 01 | 任天堂红白机 / NES | [`nes`](projects/nes/system_project.tcl) | 支持 | 4 |
| 02 | Game Boy | [`gb`](projects/gb/system_project.tcl) | — | 5 |
| 03 | Game Boy Advance | [`gba`](projects/gba/system_project.tcl) | — | 5 |
| 04 | 超级任天堂 / SNES | [`snes`](projects/snes/system_project.tcl) | 支持 | 4 |
| 05 | Master System / Game Gear / SG-1000 | [`sms`](projects/sms/system_project.tcl) | — | 4 |
| 06 | Neo Geo AES | [`neogeo`](projects/neogeo/system_project.tcl) | 支持 | 1 |
| 07 | Game Boy Color | [`gbc`](projects/gbc/system_project.tcl) | — | 5 |
| 08–10 | Atari 2600 / 5200 / 7800 | [`atari`](projects/atari/system_project.tcl) | — | 8 |
| 11 | Capcom CPS-1 | [`cps1`](projects/cps1/system_project.tcl) | 支持 | 3 |
| 12 | Capcom CPS-1.5 | [`cps15`](projects/cps15/system_project.tcl) | 支持 | 3 |
| 13 | Capcom CPS-2 | [`cps2`](projects/cps2/system_project.tcl) | 支持 | 3 |
| 14 | 任天堂磁碟机 / FDS | [`fds`](projects/fds/system_project.tcl) | — | 3 |
| 15 | JT GNG · 魔界村 | [`gng`](projects/gng/system_project.tcl) | — | 3 |
| 16 | Atari Lynx | [`lynx`](projects/lynx/system_project.tcl) | — | 4 |
| 17 | 世嘉 Mega Drive / Genesis | [`md`](projects/md/system_project.tcl) | 支持 | 3 |
| 18 | Neo Geo Pocket | [`ngp`](projects/ngp/system_project.tcl) | — | 2 |
| 19 | Neo Geo Pocket Color | [`ngpc`](projects/ngpc/system_project.tcl) | — | 2 |
| 20 | PC Engine / TurboGrafx-16 | [`pce`](projects/pce/system_project.tcl) | — | 4 |
| 21 | PC Engine SuperGrafx | [`sgx`](projects/sgx/system_project.tcl) | — | 4 |
| 22 | WonderSwan / WonderSwan Color | [`ws`](projects/ws/system_project.tcl) | — | 2 |
| 23 | 索尼 PlayStation | [`psx`](projects/psx/system_project.tcl) | — | 2 |

### 工程重建

以下命令都在仓库根目录执行。Windows 通常使用 `python`，Linux 和 WSL 可使用 `python3`。

#### 1. 无硬件自检

```sh
python build.py list
python build.py selftest
```

`list` 列出可用工程名。`selftest` 检查工程清单、模块引用、178 个 C 编译单元和接口绑定，并运行 10 项测试。此步骤无需开发板、Vivado、外部输入或网络。

#### 2. 在 Ubuntu 22.04 或 WSL 上仿真并编译菜单

```sh
sudo apt-get install python3 build-essential iverilog gcc-arm-linux-gnueabihf libc6-dev-armhf-cross
python3 tests/controls.py
python3 tests/video.py
python3 build.py ps
```

两个测试脚本分别覆盖手柄与 Neo Geo 缓存、TMDS 编码与动态时钟接口。菜单输出到 `build/ps/resident_menu_abi32`。使用参考工具链（GCC 11.4.0、`libc6-dev-armhf-cross 2.35-0ubuntu1cross3`）时，运行 `python3 build.py ps --verify` 可核对公开版 SHA-256。

公开版使用文字标识。启动 GB 游戏时，需在板端提供 `/mnt/sd/bios/GB/bootix_dmg.bin`。若要复现正式 V28 菜单，请按 [menu-inputs.json](docs/menu-inputs.json) 准备三份原始输入，再运行 `python3 build.py ps --reference-inputs ../private-inputs --verify`。两种构建的摘要分别记录在 [v28.json](docs/v28.json)。

#### 3. 用 Vivado 重建 Neo Geo

安装 **Vivado 2025.2** 和 Zynq-7000 器件支持。将 Vivado 加入 PATH，或让环境变量 `VIVADO` 指向启动程序。Windows 建议使用短路径。

以 Neo Geo 为例，创建工程只需一份外部输入。把符合 [local-inputs.json](docs/local-inputs.json) 摘要的板级封装放到 `../private-inputs/library/rtl/neogeo/wrapper.v`，保留目录层级。脚本在启动 Vivado 前校验所选工程的依赖。

```sh
python build.py project neogeo --inputs ../private-inputs
```

生成的工程为 `build/project/neogeo/neogeo.xpr`。工程会引用源码和本地输入，请保留两个目录。根据目标，也可以将 `project` 替换为下表中的其他阶段。**各阶段都从源码开始，任选一个即可。**

| 阶段 | 结果 |
| --- | --- |
| `project` | 创建工程，校验 Block Design，生成 IP 综合输入 |
| `rtl` | 快速展开 RTL，检查模块和端口连接 |
| `synth` | 执行综合，生成综合检查点及资源报告 |
| `bit` | 执行综合、布局布线、时序和 DRC 检查，生成 `build/bit/neogeo/NEOGEO.bit` 和 `build/bit/neogeo.bin` |

#### 4. 重建多个核心并绑定位流

完整清单共有 43 份外部文件，包括 33 份厂商生成的板级封装、3 份器件参考源、3 份 Atari 5200 受限实现和 4 份启动相关文件。`check --inputs` 核对全部文件。只构建部分核心时可跳过这一步，直接指定工程名。以下示例使用不同输出目录，避免已有工程冲突。

```sh
python build.py check --inputs ../private-inputs
python build.py project nes gb psx --inputs ../private-inputs --out build/selected
python build.py project all --inputs ../private-inputs --out build/all
```

脚本按顺序构建，遇到已有输出会停止。可用 `--out` 选择新目录，或用 GNU Make 执行 `make project CORE=neogeo INPUTS=../private-inputs`。

要生成 Neo Geo 位流，可运行 `python build.py bit neogeo --inputs ../private-inputs -j 2`。自编译位流的版本戳和摘要通常会改变。请先在同一目录准备 `nes.bin`、`gb.bin`、`gba.bin`、`snes.bin`、`sms.bin`、`neogeo.bin`、`gbc.bin`，再运行 `python3 build.py ps --images build/bit`。仅生成一份 Neo Geo 位流不足以重新绑定菜单。外置核心包仍须满足签名与 ABI 要求。[完整重建与绑定说明](docs/rebuild.md)

### Windows 上位机

安装带 Tk 的 Python，执行以下命令。最后两条命令可分别在不同终端运行。

```powershell
python -m pip install -r host/requirements.txt
python build.py host-test
python build.py host
python build.py audio
```

GameSender 默认连接板端 `192.168.1.222:4242`，配对码显示在板端接收页。AU9 默认使用电脑网卡地址 `192.168.1.3` 和板端 UDP 4258。请在可信局域网内使用。安装 PyInstaller 后，可运行 `python host/package_windows.py`，在 `build/host/` 生成两个单文件程序。

### 发布范围与许可

本仓库提供源码和重建脚本。制作可启动 SD 卡还需自行准备启动链、设备树、Linux 内核和根文件系统。游戏、ROM、BIOS、商业封面、存档、签名私钥及成品固件均不随包分发。

除另有声明外，Forever_Young 的原创代码（包括 RTL、PS 软件、上位机和构建脚本）采用 [GNU 通用公共许可证第 3 版或任何后续版本](LICENSE)（`GPL-3.0-or-later`），与 [MiSTer 主程序的许可声明](https://github.com/MiSTer-devel/Main_MiSTer/blob/master/main.cpp#L7-L11)一致。

第三方组件及其衍生代码仍按各自的许可条款分发。Atari 5200 的部分实现有非商业使用限制，相关文件已排除。再分发前请查阅[第三方来源与许可](THIRD_PARTY.md)及[许可文件](LICENSES)。

[返回顶部](#forever_young) · [Read in English](#english)

---

## English

[Features](#features) · [Hardware](#hardware) · [Supported cores](#supported-cores) · [Rebuilding the project](#rebuilding-the-project) · [Windows tools](#windows-tools)

Select a system from the Linux menu and the ARM processor loads its bitstream through Linux FPGA Manager. The FPGA runs the hardware core, using game data and controller input supplied by the board. Press Home / Guide on P1 to return to the menu and switch systems.

> **Start with Python 3.10 or later.** Run `python build.py selftest` from the repository root. You can also compile the public menu without a board. A full Vivado build needs separately supplied board files. The core table lists how many files each design requires.

### Features

- **One library across systems.** The menu manages games on the SD card, cover art, favorites, and controllers. On Windows, [GameSender](host/sender.py) manages content over the LAN and the [AU9 receiver](host/receiver.py) plays network audio.
- **Two independent controllers.** V26 added player assignment for wired and 2.4 GHz wireless controllers. V27 queues changes at each `SYN_REPORT` so a press and release in the same USB event batch stay distinct. Short presses are held for about 21 ms. Game events older than 80 ms expire.
- **Neo Geo program cache.** V28 adds a 32 KiB read-only cache to the [68000 memory reader](library/rtl/neogeo/neo_machine_reader.sv). Tags use the physical address after bank selection to reduce repeated DDR reads. In the *King of Fighters 2002* character selection test, each directional input moved the cursor exactly once across 160 P1 inputs and 120 P2 inputs. A follow-up test with physical controllers confirmed the fix in that scenario. [Test scope and results](docs/verification.md)
- **Per-core builds.** Following the [ADI HDL](https://github.com/analogdevicesinc/hdl) layout, [library](library) holds shared RTL, constraints, and IP descriptions. Each design has its own manifest under [projects](projects). The [Python entry point](build.py) calls [Vivado Tcl](scripts/build.tcl) to recreate a project.

### Hardware

| Component | V28 configuration and role |
| --- | --- |
| Board | ALINX AX7020 with AMD Zynq-7000, Vivado part `xc7z020clg400-2`, 1 GiB DDR3 |
| Processing system (PS) | Linux on the dual-core Arm Cortex-A9 runs the [resident menu](ps/ax7z020_linux/menu/resident_menu.c) and manages the SD card, USB input, and bitstream switching |
| Programmable logic (PL) | Verilog and SystemVerilog implement the cores, bus interfaces, and video path. Vivado generates vendor IP locally. |
| Video and audio | TMDS video over the HDMI connector. A Windows PC can receive AU9 audio over Ethernet. |
| Controllers | Tested with a wired GameSir Tegenaria Lite and a Machenike G3 V2 wireless receiver. The G3 supports DInput, XInput, and Switch modes. |

Connect the wired pad to USB hub port 1 and the G3 receiver to port 2. The system selection screen shows P1 and P2. Hold Start on both pads for about two seconds on that screen to swap players. If a controller disconnects during play, reconnect it to the same port and release all controls. P1 handles menu navigation and returning from a game.

### Supported cores

**21 PL projects serve 23 menu entries.** The three Atari systems share one bitstream. Each project ID links to its source manifest and doubles as the argument to `build.py`. The two-player column indicates independent controller inputs in V28. The game must also support two players. External files are counted per project, so shared inputs appear in more than one row.

| Slot | System | Project ID | Two players | External files |
| --- | --- | --- | :---: | ---: |
| 01 | Nintendo Entertainment System / Famicom | [`nes`](projects/nes/system_project.tcl) | Yes | 4 |
| 02 | Game Boy | [`gb`](projects/gb/system_project.tcl) | — | 5 |
| 03 | Game Boy Advance | [`gba`](projects/gba/system_project.tcl) | — | 5 |
| 04 | Super Nintendo / Super Famicom | [`snes`](projects/snes/system_project.tcl) | Yes | 4 |
| 05 | Master System / Game Gear / SG-1000 | [`sms`](projects/sms/system_project.tcl) | — | 4 |
| 06 | Neo Geo AES | [`neogeo`](projects/neogeo/system_project.tcl) | Yes | 1 |
| 07 | Game Boy Color | [`gbc`](projects/gbc/system_project.tcl) | — | 5 |
| 08–10 | Atari 2600 / 5200 / 7800 | [`atari`](projects/atari/system_project.tcl) | — | 8 |
| 11 | Capcom CPS-1 | [`cps1`](projects/cps1/system_project.tcl) | Yes | 3 |
| 12 | Capcom CPS-1.5 | [`cps15`](projects/cps15/system_project.tcl) | Yes | 3 |
| 13 | Capcom CPS-2 | [`cps2`](projects/cps2/system_project.tcl) | Yes | 3 |
| 14 | Famicom Disk System | [`fds`](projects/fds/system_project.tcl) | — | 3 |
| 15 | JT GNG · Ghosts ’n Goblins | [`gng`](projects/gng/system_project.tcl) | — | 3 |
| 16 | Atari Lynx | [`lynx`](projects/lynx/system_project.tcl) | — | 4 |
| 17 | Sega Mega Drive / Genesis | [`md`](projects/md/system_project.tcl) | Yes | 3 |
| 18 | Neo Geo Pocket | [`ngp`](projects/ngp/system_project.tcl) | — | 2 |
| 19 | Neo Geo Pocket Color | [`ngpc`](projects/ngpc/system_project.tcl) | — | 2 |
| 20 | PC Engine / TurboGrafx-16 | [`pce`](projects/pce/system_project.tcl) | — | 4 |
| 21 | PC Engine SuperGrafx | [`sgx`](projects/sgx/system_project.tcl) | — | 4 |
| 22 | WonderSwan / WonderSwan Color | [`ws`](projects/ws/system_project.tcl) | — | 2 |
| 23 | Sony PlayStation | [`psx`](projects/psx/system_project.tcl) | — | 2 |

### Rebuilding the project

Run commands from the repository root. Use `python` on Windows or `python3` on Linux and WSL as appropriate.

#### 1. Check the source tree

```sh
python build.py list
python build.py selftest
```

`list` prints the available project IDs. `selftest` checks project manifests, module references, 178 C translation units, and interface bindings, then runs 10 tests. This step requires only the Python standard library. It works offline without Vivado, a board, or private inputs.

#### 2. Simulate and build the ARM menu on Ubuntu 22.04 or WSL

```sh
sudo apt-get install python3 build-essential iverilog gcc-arm-linux-gnueabihf libc6-dev-armhf-cross
python3 tests/controls.py
python3 tests/video.py
python3 build.py ps
```

The tests exercise controller handling, the Neo Geo cache, TMDS encoding, and the dynamic clock interface. The menu builds to `build/ps/resident_menu_abi32`. With the reference toolchain (GCC 11.4.0 and `libc6-dev-armhf-cross 2.35-0ubuntu1cross3`), run `python3 build.py ps --verify` to check the public build's SHA-256.

The public menu uses text labels. To launch Game Boy games, supply the 256-byte Bootix file at `/mnt/sd/bios/GB/bootix_dmg.bin` on the board. To reproduce the production V28 menu, supply the three authorized files in [menu-inputs.json](docs/menu-inputs.json) and run `python3 build.py ps --reference-inputs ../private-inputs --verify`. [v28.json](docs/v28.json) records separate hashes for both builds.

#### 3. Recreate the Neo Geo project in Vivado

Install **Vivado 2025.2** with Zynq-7000 device support. Put Vivado on PATH or set `VIVADO` to the launcher path. Use a short checkout path on Windows.

Neo Geo needs one external file. Place the authorized board wrapper at `../private-inputs/library/rtl/neogeo/wrapper.v`. Its SHA-256 must match [local-inputs.json](docs/local-inputs.json). The script checks the selected project's dependencies before starting Vivado.

```sh
python build.py project neogeo --inputs ../private-inputs
```

Open `build/project/neogeo/neogeo.xpr` in Vivado. Keep the source and external input directories in place because the project references them. **Each stage starts from source.** Choose the stage you need by replacing `project` in the command above.

| Stage | Result |
| --- | --- |
| `project` | Creates the project, validates the block design, and generates IP synthesis inputs |
| `rtl` | Runs quick RTL elaboration to check module and port connections |
| `synth` | Runs synthesis and produces a checkpoint and utilization report |
| `bit` | Runs synthesis, implementation, timing and DRC checks. Produces `build/bit/neogeo/NEOGEO.bit` and `build/bit/neogeo.bin` for Linux FPGA Manager. |

#### 4. Build multiple cores and bind the menu to new bitstreams

The 43 external inputs include 33 vendor-generated board wrappers, three device reference files, three restricted Atari 5200 files, and four boot-related files. `check --inputs` verifies all of them. Skip that command if you only have the files for selected cores. The examples use separate output directories so they can coexist.

```sh
python build.py check --inputs ../private-inputs
python build.py project nes gb psx --inputs ../private-inputs --out build/selected
python build.py project all --inputs ../private-inputs --out build/all
```

Projects build sequentially. Existing outputs are protected. Choose a fresh directory with `--out`. GNU Make users can also run `make project CORE=neogeo INPUTS=../private-inputs`.

To generate a Neo Geo bitstream, run `python build.py bit neogeo --inputs ../private-inputs -j 2`. New bitstreams typically have different version stamps and hashes. To update the menu bindings, place `nes.bin`, `gb.bin`, `gba.bin`, `snes.bin`, `sms.bin`, `neogeo.bin`, and `gbc.bin` together in `build/bit/`, then run `python3 build.py ps --images build/bit`. The command requires all seven images. External core packages still need matching signatures and ABIs. [Detailed rebuild notes in Chinese](docs/rebuild.md)

### Windows tools

Install Python with Tk support. Run the last two commands in separate terminals to use both tools at once.

```powershell
python -m pip install -r host/requirements.txt
python build.py host-test
python build.py host
python build.py audio
```

GameSender connects to the board at `192.168.1.222:4242` by default. Enter the pairing code shown on the board's receive screen. AU9 uses the PC interface at `192.168.1.3` and UDP port 4258 on the board. Use a trusted LAN. With PyInstaller installed, `python host/package_windows.py` builds both standalone applications under `build/host/`.

### Distribution and licensing

This repository contains source code and rebuild scripts. A bootable SD card also needs a boot chain, device tree, Linux kernel, and root filesystem. Games, ROM images, BIOS files, commercial cover art, saves, signing keys, and prebuilt firmware are excluded.

Unless otherwise stated, the original code in Forever_Young, including RTL, PS software, host tools, and build scripts, is licensed under the [GNU General Public License, version 3 or, at your option, any later version](LICENSE) (`GPL-3.0-or-later`). This follows the [license notice in MiSTer’s main program](https://github.com/MiSTer-devel/Main_MiSTer/blob/master/main.cpp#L7-L11).

Third-party components and derivative works remain subject to their respective licenses. Parts of the Atari 5200 implementation have non-commercial restrictions and are excluded. Review the [third-party notices](THIRD_PARTY.md) and [license files](LICENSES) before redistributing.

[Back to top](#forever_young) · [简体中文](#简体中文)
