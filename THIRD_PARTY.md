# 第三方来源与许可范围

除另有声明外，Forever_Young 的原创代码采用 [GNU GPL 第 3 版或任何后续版本](LICENSE)（`GPL-3.0-or-later`）。根目录的许可证不改变上游代码、衍生文件或素材的授权。请优先查阅对应文件的 SPDX 标识、版权头和上游许可。例如 [WonderSwan 视频模块](library/rtl/ws/ws_video.v) 明确标注 `GPL-2.0-only`，[Atari 7800](LICENSES/atari7800.txt) 使用 MIT 许可。

下表列出源码来源及基准提交。请保留文件头、[上游许可与声明](LICENSES)、[Monocypher](ps/vendor/monocypher/LICENCE.md)、[DejaVu](ps/ax7z020_linux/menu/DejaVu-LICENSE) 和 [Noto](ps/ax7z020_linux/menu/Noto-OFL.txt) 的许可文本。涉及语言迁移的模块包含按板级参数展开的 Verilog。再分发时，请逐项核对源代码提供、修改标注和署名要求。

- [Atari 5200](LICENSES/atari5200.txt) 有非商业使用限制。涉及该实现的文件与启动数据均从本仓库排除，三合一工程保留接口与本地输入清单。另见 [Altirra 声明](LICENSES/altirra.html)。
- 厂商生成的板级封装、器件参考设计与启动数据未随包分发。完整工程只接受 [清单](docs/local-inputs.json) 中匹配的本地输入。接口元数据、可编辑 Verilog 和约束保留在源码树。Vivado 和厂商 IP 由用户本机提供。
- 官方菜单的两组标识替换为文字，公开版通过 SD 读取用户自行准备的 Bootix 启动文件。仓库没有附带该文件或原标识。PS 内的标题和授权媒体匹配摘要只用于格式识别和兼容性控制。
- [菜单复现清单](docs/menu-inputs.json) 与校验公钥只用于核对。私钥、商业封面、游戏、用户文件、成品固件和按键注入工具均不属于本仓库。

## 上游对照

| 使用范围 | 上游项目与基准 |
| --- | --- |
| NES / FDS | [NES_MiSTer 49a0a66](https://github.com/MiSTer-devel/NES_MiSTer/tree/49a0a662e244469ca77b2155746a066df704ffae) |
| GB / GBC | [Gameboy_MiSTer f6796f3](https://github.com/MiSTer-devel/Gameboy_MiSTer/tree/f6796f3a021db61f804c3151678941ce4d74a3b9)、[SameBoy 衍生启动代码](LICENSES/sameboy.txt)、[Bootix](LICENSES/bootix.txt) |
| GBA | [GBA_MiSTer 93790a0](https://github.com/MiSTer-devel/GBA_MiSTer/tree/93790a023395bbd90e5eaf4dfb2cb5910afd55f5)，含上游标注的 Normmatt 开放启动实现 |
| SNES | [SNES_MiSTer ef6aec3](https://github.com/MiSTer-devel/SNES_MiSTer/tree/ef6aec399af9fec5f228244c16aadc6a63e7ea16) |
| SMS / GG / SG | [SMS_MiSTer bb77fbd](https://github.com/MiSTer-devel/SMS_MiSTer/tree/bb77fbd8deca57e384d276e0ddb0454ee0242d32)、[SMS Boot Loader](LICENSES/smsboot.txt) |
| Neo Geo | [NeoGeo_MiSTer ffaab14](https://github.com/MiSTer-devel/NeoGeo_MiSTer/tree/ffaab14cd6cc8683bcf88b710cb7d52934f0ec68) |
| Atari | [Atari7800_MiSTer 7bd1fde](https://github.com/MiSTer-devel/Atari7800_MiSTer/tree/7bd1fde6a0c17afcbff4c6a22536432bd16d7a29)、[Atari800_MiSTer 79a6da5](https://github.com/MiSTer-devel/Atari800_MiSTer/tree/79a6da539103d2f056fe4008408f3d8bef6e5fcd) |
| CPS / GNG / NGP / NGPC | [jtcores b25314a](https://github.com/jotego/jtcores/tree/b25314ad8e978e13e678ecca1e1ed0467249e105)，另见下表 |
| MD | [Genesis_MiSTer adc0c42](https://github.com/MiSTer-devel/Genesis_MiSTer/tree/adc0c42cfb1fa5d484cc8566767f7d68982bc44a) |
| PCE / SGX | [TurboGrafx16_MiSTer 604c8c7](https://github.com/MiSTer-devel/TurboGrafx16_MiSTer/tree/604c8c720826a8114d42942a3836eafb3d6675c9) |
| Lynx | [AtariLynx_MiSTer fa30cfc](https://github.com/MiSTer-devel/AtariLynx_MiSTer/tree/fa30cfcf67c2464f2ef83a88561a8b42f13f02d2) |
| WS / WSC | [WonderSwan_MiSTer c964245](https://github.com/MiSTer-devel/WonderSwan_MiSTer/tree/c964245dcc99e430c38bbdc39de6db840a691f75) |
| PSX | [PSX_MiSTer 63e2dd6](https://github.com/MiSTer-devel/PSX_MiSTer/tree/63e2dd67b9524312af0c26c0ea8280f1ec010e96) |

| 依赖 | 固定提交 |
| --- | --- |
| jtfpga/fx68k | `1217ab8dc600de070c6adb71ea6fe69de8855362` |
| jotego/jt51 | `2ca6601e6e69e1a3a529920506ee0657ccd30513` |
| jotego/jt5205 | `cc421b8c32c9cff58b48b30b9bd815ca85ef582f` |
| jotego/jt6295 | `f55e8e2eb9be2323a85e2adda6a926835f845021` |
| jotego/jtdsp16 | `71fa564ae143527001868b6fb6fb3e41df6a1eb1` |
| jotego/jt900h | `57b599d370234eac2b9c5e6d55108aedd8ad7c17` |
| jotego/jt12 | `aad286de1a7c84f4d19b662b26934b736777b693` |
| jotego/jt89 | `b688c5767f4b5910c43f4c2b3909142156a8f584` |
