# Zynq Retro FPGA · AX7020 V28

本项目面向 AX7020（XC7Z020-2 CLG400、1 GiB DDR），包含 21 个 PL 工程清单、Linux ARM 菜单和 Windows 上位机。工程组织参考 [ADI HDL](https://github.com/analogdevicesinc/hdl)，共享 RTL 放在 [library](library)，每个核心的设计输入放在 [projects](projects)，统一由 [build.py](build.py) 和 [Vivado Tcl](scripts/build.tcl) 重建。

**公开源码包可独立运行自检、仿真和 ARM 菜单编译。** 完整板级工程需要用户自行提供有权使用的外部输入。仓库不含游戏、商业封面、ROM 镜像、BIOS、私钥、用户存档、调试按键注入通道或成品固件。发布和再分发前请阅读[许可与来源](THIRD_PARTY.md)。

## 快速开始

安装 Python 3.10 或更新版本，在仓库根目录执行以下命令。基础自检只需要 Python 标准库，无需 Vivado、开发板、手柄、游戏或网络连接。

```sh
python build.py list
python build.py selftest
```

Ubuntu 22.04 / WSL 可使用下列命令编译 ARM 菜单并运行硬件和输入回归。

```sh
sudo apt-get install python3 build-essential iverilog gcc-arm-linux-gnueabihf libc6-dev-armhf-cross
python3 tests/controls.py
python3 tests/video.py
python3 build.py ps --verify
```

`--verify` 使用参考工具链核对所选版本的 SHA-256。公开版改用文字标识并从 SD 读取用户准备的 Bootix 数据，默认产物为 `build/ps/resident_menu_abi32`。其他工具链可去掉校验参数。正式 V28 与公开版的区别、完整复现和位流绑定见[重建说明](docs/rebuild.md)。

## V26 至 V28 的变化

- **V26** 增加 P1/P2 席位分配、掉线回中和重接，支持 GameSir 有线手柄及机械师 G3 V2 无线接收器。双人输入覆盖 NES、MD、SNES、CPS1、CPS1.5、CPS2 和 Neo Geo。只有 P1 控制菜单和 Home 返回。主机页同时按住两只手柄的 Start 约两秒可交换席位。
- **V27** 逐条保存 evdev 同一批中的 SYN_REPORT，为两位玩家分开排队。监督进程等待缩短到 2 ms，短按目标保持约 21 ms，游戏事件超过 80 ms 后丢弃。反向操作、断线及场景切换有独立处理。
- **V28** [Neo Geo 读取器](library/rtl/neogeo/neo_machine_reader.sv) 给 68000 只读程序数据增加 32 KiB 缓存。索引来自最终物理地址，4096 行，每行有效数据 8 字节。切卡时必须复位并清除有效位。没有使用重复发送方向键的方式补偿输入。

正式 V28 的《拳皇 2002》选人专项统计为 P1 160/160、P2 120/120，实体手柄复测已确认本次报告的漏按问题解决。结果限于这次测试条件，详见[验证记录](docs/verification.md)。

## Vivado 工程

使用 Vivado 2025.2，包含 Zynq-7000 支持。把已经授权的板级文件按 [local-inputs.json](docs/local-inputs.json) 原相对路径保存在仓库外，例如 `../private-inputs/`。脚本在构建前核对摘要，并在缺文件时列出具体清单。

```sh
python build.py check --inputs ../private-inputs
python build.py project neogeo --inputs ../private-inputs
python build.py project all --inputs ../private-inputs
```

上面两条创建命令是不同的使用示例。若已创建单个工程，可为多工程命令指定新的 `--out build/all`。脚本不会覆盖现有工程。也可以使用 `make project CORE=neogeo INPUTS=../private-inputs`。

| 菜单编号 | 工程名 | 平台 |
| --- | --- | --- |
| 1–4 | nes、gb、gba、snes | NES、Game Boy、GBA、SNES |
| 5–7 | sms、neogeo、gbc | SMS / GG / SG-1000、Neo Geo、GBC |
| 8–10 | atari | Atari 2600 / 5200 / 7800，三入口共用一个设计 |
| 11–13 | cps1、cps15、cps2 | CPS1、CPS1.5、CPS2 |
| 14–17 | fds、gng、lynx、md | FDS、JT GNG、Lynx、Mega Drive |
| 18–21 | ngp、ngpc、pce、sgx | NGP、NGPC、PC Engine、SuperGrafx |
| 22–23 | ws、psx | WonderSwan / Color、PlayStation |

## Windows 上位机

V28 继续使用原 GameSender 和 AU9 网络音频协议。两位玩家的输入由板端 USB 子系统处理，无需通过上位机转发。Windows 安装带 Tk 的 Python 后分别运行以下命令。

```powershell
python -m pip install -r host/requirements.txt
python build.py host-test
python build.py host
python build.py audio
```

`python host/package_windows.py` 可以在安装 PyInstaller 后生成两个单文件程序。离线核心包工具只提供不需要签名的内置后端描述入口。公开仓库保留验签逻辑及公钥，不包含原作者的签发环境。
