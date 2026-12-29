# 从源码重建 V28

## 无硬件自检

在解压后的仓库根目录执行 `python build.py selftest`。脚本检查 21 个工程的源清单、顶层、模块引用、公开与外部输入边界、178 个 C 编译单元、公钥一致性、正式位流绑定及缓存模块摘要。命令不需要 Git 历史、Vivado、开发板或任何外部资产。

`python build.py check` 仅检查源码及依赖声明，输出各工程的 packaged 和 external 文件数量。传入 `--inputs DIR` 后还会校验实际外部文件。无参数通过不能证明所有本地依赖均已准备。

Ubuntu / WSL 上安装 GCC、Icarus Verilog 和 vvp 后，可运行 `python3 tests/controls.py` 和 `python3 tests/video.py`。输入测试通过匿名管道提供合成事件，不会连接手柄或向板端写入按键。

## PS 的两种构建

参考环境为 Ubuntu 22.04、arm-linux-gnueabihf-gcc 11.4.0、libc6-dev-armhf-cross 2.35-0ubuntu1cross3。固件程序为静态链接的 ARM Linux 可执行文件。不同工具链可能产生不同摘要，普通编译可不加 `--verify`。

| 命令 | 产物 | 校验目标 |
| --- | --- | --- |
| `python3 build.py ps --verify` | `build/ps/resident_menu_abi32` | 公开源码版，文字标识及外部启动文件 |
| `python3 build.py ps --reference-inputs ../private-inputs --verify` | `build/ps/reference/resident_menu_abi32` | 正式 V28 菜单，需要三份匹配的合法本地输入 |
| `python3 build.py ps --images build/bit` | `build/ps/custom/resident_menu_abi32` 和 `backends.sha256` | 自编译硬件，需另外验收 |

公开版删除了内嵌 Bootix 字节，GB 启动时从 `/mnt/sd/bios/GB/bootix_dmg.bin` 读取 256 字节，检查普通文件、长度及 SHA-256。期望摘要为 `c313435280dda8ccfae0786c7159aab791a00930605101c647794f64bfa17b5e`。文件缺失或内容不匹配时 GB 启动失败。公开版不使用原始品牌图标。

要按正式版复现，按 [menu-inputs.json](menu-inputs.json) 的三个相对路径放置自行获准使用的源文件。构建脚本验证后只在临时编译树中使用它们。保留 C 源码的原始字节和换行。不要把本地资料复制进仓库。

## PL 依赖和生成

- 在仓库外准备 [local-inputs.json](local-inputs.json) 所列有权使用的文件。键为相对路径。例如 Neo Geo 的本地文件位于 `../private-inputs/library/rtl/neogeo/wrapper.v`。它是已按目标设计接线的封装，不能用通用空壳替代。
- 43 份外部输入由 33 份厂商生成的板级封装、3 份器件专用参考源、3 份 Atari 5200 受限实现、4 份启动相关输入构成。文件须匹配对应的 SHA-256。仅重建单项时只需满足对应的输入清单。没有这些文件的用户仍可独立完成上面的公开源码自检、接口回归和 PS 公开版编译。
- 安装 Vivado 2025.2 和 Zynq-7000 支持。将 Vivado 加入 PATH，或设置环境变量 `VIVADO` 为本机启动程序路径。Windows 建议使用短路径。项目仍引用仓库中的源文件及本地输入，请保留两个目录。
- 不应把生成的厂商 VHDL 当作用户设计提交。Vivado 生成的综合文件清单由 [gate.py](../scripts/gate.py) 依据路径、文件名和允许的内容摘要复核。若检查失败，应比对实际工具版本和 IP 参数。

```sh
python build.py project neogeo --inputs ../private-inputs
python build.py rtl neogeo --inputs ../private-inputs
python build.py synth neogeo --inputs ../private-inputs -j 2
python build.py bit neogeo --inputs ../private-inputs -j 2
```

四种命令分别从头创建工程，输出到 `build/<阶段>/<核心>/`。每次只选需要的阶段即可。已有工程不覆盖，用 `--out` 指定新目录。可给出多个核心名或使用 `all` 顺序处理。多工程共享本机内存，建议按顺序运行。

`bit` 运行综合、优化、布局布线、时序及 DRC 检查。以 Neo Geo 为例，位流为 `build/bit/neogeo/NEOGEO.bit`，对应 Linux FPGA Manager 数据为 `build/bit/neogeo.bin`。新位流的 USR_ACCESS 和摘要通常发生变化，不能直接替换原卡内容。

## 自编译位流与 PS 绑定

`--images` 目录必须提供 `nes.bin`、`gb.bin`、`gba.bin`、`snes.bin`、`sms.bin`、`neogeo.bin` 和 `gbc.bin`。额外提供 `psx.bin` 时更新 PSX 的版本戳和摘要。外部包 `gng.bin`、`ngp.bin` 和 `ngpc.bin` 可更新期望的版本戳。自定义绑定不更换验签公钥，也不绕过签名或 FDS 旧版兼容校验。MD 等外部核心仍需对应签名包、目录和匹配的 ABI。

V28 的启动基准见 [v28.json](v28.json)。[迁移记录](migration-signoff.csv) 仅保留前期语言迁移的原始核对数据。它不表示这些旧位流均被装入正式 V28。启动链、设备树、Linux 内核、根文件系统、签发环境及个人 SD 资源不在源码包内。

## 上位机

Windows 安装带 Tk 的 Python 和 [依赖](../host/requirements.txt)。默认 GameSender 对接板端接收页，地址 `192.168.1.222`，TCP 4242，使用屏幕显示的配对码。AU9 默认使用本机网卡 `192.168.1.3` 和对端 UDP 4258。请在可信局域网使用。V26 至 V28 的双人输入更新没有引入新的 PC 端控制协议。
