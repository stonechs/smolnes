# 项目状态

日期：2026-12-04

## V1.8 已发布

- V1.8 四个输出已发布：x86 LLD 8,704 B、x86 Crinkler 4,256 B、x64 LLD 10,752 B、x64 UPX 8,192 B。最小压缩输出为 **4,256 B**。
- 改动包括 VirtuaNES 64 色表、单个 17 ms 帧定时器、命令行参数回归宏隔离和独立错误处理调试宏。
- PE 架构核对通过，x64 UPX 检查通过；未启动 GUI 或游戏运行验证。
- V1.8 源码、构建脚本、地图、对象、发布说明及输出保存在 `dist/V1.8/`；标签 `v1.8` 指向发布提交 `ecca494`。GitHub Release: https://github.com/stonechs/smolnes/releases/tag/v1.8

- 2026-12-04：默认 NES 调色板改为 VirtuaNES 0.97 的 `m_PalDefault` 64 色表，并按当前 DIB 通道掩码转换；标题背景索引 `0x17` 对应 VirtuaNES 的 `#C07000`。编译核对后未启动 GUI，实际画面待确认。

## V1.X 定时器与命令行回归入口

- `SMOLNES_AUTOREGRESSION` 仅包围命令行 ROM 参数解析。Release 构建不定义该宏，启动后仍使用 Windows 文件选择框。
- `scripts/build-v1.7-clang-regression-x86.cmd` 显式开启该宏，回归产物写入被忽略的 `build/regression-x86/`。
- 帧节律改为单个 17 ms 周期定时器，名义帧率约 58.82 fps。它比原 16/50 ms 双定时器慢一些；运行时节奏尚未验证。
- Clang 23.1.5 x86 `-Oz` Release 对比原双定时器、含命令行解析的构建：`.text` 从 7,170 B 降到 6,908 B，Crinkler EXE 从 4,413 B 降到 4,260 B，LLD EXE 从 9,216 B 降到 8,704 B。
- 回归构建显式开启参数宏后，`.text` 为 6,979 B、Crinkler EXE 为 4,308 B。Release map 不再导入 `GetCommandLineA`，仍保留 `GetOpenFileNameA`。
- Release 与回归构建均成功。没有启动 GUI 或做运行时帧率、游戏回归测试。
- 命令行宏改动已提交：`238e619`。
- 单定时器源码提交：`fa26855`。
