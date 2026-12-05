# 项目状态

日期：2026-12-04

## V1.X 命令行回归入口

- `SMOLNES_AUTOREGRESSION` 仅包围命令行 ROM 参数解析。Release 构建不定义该宏，启动后仍使用 Windows 文件选择框。
- `scripts/build-v1.7-clang-regression-x86.cmd` 显式开启该宏，回归产物写入被忽略的 `build/regression-x86/`。
- 使用 Clang 23.1.5、x86、`-Oz` 和 Crinkler FAST/32 MB 配置构建。相较宏未隔离前，Release `.text` 减少 71 B，Crinkler EXE 减少 59 B；LLD EXE 文件大小因对齐保持 9,216 B。
- 宏开启/关闭构建均成功；map 显示 Release 不再导入 `GetCommandLineA`，仍保留 `GetOpenFileNameA`。没有启动 GUI 或运行时回归测试。
