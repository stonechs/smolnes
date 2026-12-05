# 项目状态

更新日期：2026-12-05

- 当前基线：smolnes Windows-native V3.6，位于 `dist/V3.6/final/`。
- V3.6：采用 VirtuaNES 0.97 `m_PalDefault` 64 色表，按项目 DIB 通道掩码转换；标题面板颜色索引 `0x17` 对应源色 `#C07000`。GUI 画面尚未实测。
- V3.6 x86 保留 `-fno-vectorize -fno-slp-vectorize` 并用 Crinkler SLOW，成品 8,373 B，比 V3.5 GitHub FAST 版少 58 B。四个输出：x86 LLD 16,384 B、x86 Crinkler 8,373 B、x64 LLD 17,920 B、x64 UPX 12,288 B；SHA-256 见 `dist/V3.6/final/release/SHA256SUMS.txt`。
- V3.6 构建成功，UPX 完整性检查通过；未运行 ROM 回归、GUI、游戏或音频测试。
- V3.6 发布标签：`v3.6`；发布包见 `dist/V3.6/final/`。
- V3.5 历史版本：x86 支持单文件、单数据流 LZMA1 `.7z` ROM，x64 仍仅支持 `.nes`；V3.5 Release 仍保留在 GitHub。
- V3.5：x86 新增单文件、单数据流 LZMA1 `.7z` ROM 支持；x64 仍只支持 `.nes`。四个 exe 已发布在 GitHub Release [`v3.5`](https://github.com/stonechs/smolnes/releases/tag/v3.5)。
- 发布提交：`6998e68`；标签 `v3.5` 指向该提交，`main` 和标签均已推送到 `stonechs`。
- GitHub `v3.5` 发布输出：x86 LLD 16,384 B、x86 Crinkler FAST 8,431 B、x64 LLD 17,920 B、x64 UPX 12,288 B。
- 本地 V3.5 x86 构建新增 `-fno-vectorize -fno-slp-vectorize`，Crinkler 使用 SLOW，输出为 8,373 B；比前一版本地 SLOW 输出少 32 B，比 FAST 原版少 58 B。C 对象 `.text*` 总量增加 28 B，LLD `.text` virtual size 从 2,293,568 降至 2,293,564 B，raw 仍为 14,848 B。校验和见 `dist/V3.5/final/release/SHA256SUMS.txt`；本地提交尚未推送，GitHub Release 仍是原 FAST 版。
- 验证：无窗口回归测试在 debug/release 路径各有 116 项通过、3 项不支持格式跳过、0 项失败；未在本次发布中运行 GUI、完整游戏或音频设备测试。
- 文档：根 README 说明相对上游的 SDL 移除、PPU 渲染调整、DMC 修正和时钟方案。
- 音频实验（未发布）：在当前 `src/audio_win32.c` 的脉冲波生成中加入 PolyBLEP；与 V3.1 原始源码的 PCM 探针对比，10–23 kHz 高次谐波功率/基波从 0.01349 降到 0.00721（约下降 46.5%）。x86 Crinkler 候选增加 94 B；V3.1 正式文件未改。合成波形探针和 x86/x64 链接通过，未启动 GUI 或对实际 ROM 做听感确认。详见 `docs/audio-polyblep-experiment.md`。
- 试听候选（未发布）：缓冲队列改为 30 ms，并取消每样本的频率渐变；保留 PolyBLEP。四种架构/压缩输出已构建，PE 架构和 UPX 完整性核验通过。候选位于 `dist/experiments/v3.1-audio-30ms-direct-frequency/`；未启动，等待手动听测。详见对应实验 README 和 `docs/audio-30ms-frequency-step-experiment.md`。
- 当前试听候选（未发布）：缓冲恢复为 60 ms，频率变化不做 1 ms 渐变，保留 PolyBLEP。四个输出已构建并通过 PE 架构和 UPX 核验；未启动。位于 `dist/experiments/v3.1-audio-60ms-direct-frequency/`，与 30 ms 直切候选作对照。
- 音频试听候选（未发布，2026-11-21）：基于 60 ms 队列、频率直切、PolyBLEP 的候选，只对脉冲波按占空比去均值并峰值归一化，PolyBLEP跳变幅度同步缩放。Clang/LLD 构建四个输出；x86 LLD 15,360 B（与对照相同），x86 Crinkler 7,390 B（对照 7,385 B，+5 B），x64 LLD 17,920 B（相同），x64 UPX 12,288 B（相同）。UPX完整性测试通过；未启动 GUI、未加载 ROM，等待用户试听。候选位于 dist/experiments/v3.1-audio-60ms-dc-free-pulse/，四件 SHA-256 已记录；V3.1正式发布目录未改。
- 音频试听候选（未发布，2026-11-21）：基于 60 ms、频率直切的脉冲波形对照版本，去除占空比对应的直流偏移，并以占空比查表缩放，使理想方波 RMS 与原始 ±1 方波相等；PolyBLEP按跳变幅度缩放。四个输出构建成功，x64 UPX完整性检查通过：x86 LLD 15,360 B、x86 Crinkler 7,421 B、x64 LLD 17,920 B、x64 UPX 12,288 B。未启动 GUI 或加载 ROM，等待用户试听。候选目录 dist/experiments/v3.1-audio-60ms-dc-free-rms-matched/，SHA-256 已记录。
- 音频恢复（2026-11-21）：将工作源码 src/audio_win32.c 恢复为 dist/V3.1/final/source/audio_win32.c 的正式 V3.1 音频实现（含约 1 ms 频率渐变、60 ms 缓冲；不含 PolyBLEP 与去直流实验）。SHA-256 完全一致。实验候选目录保留；未启动程序。
- WinMM回调体积实验（未发布，2026-11-21）：在独立候选中用CALLBACK_WINDOW/MM_WOM_DONE替换应用自建音频线程与事件；移除线程句柄、事件、音频临界区和未启用的音频统计变量。每块仍480帧/10ms，共6块/60ms，PCM合成算法不变；完成消息由现有窗口过程在主线程处理。x86 LLD 14,336 B（较正式版-512）、x86 Crinkler 6,954 B（-322）、x64 LLD 17,408 B（-512）、x64 UPX 11,776 B（-512）；UPX检查和PE架构核对通过。未启动GUI/ROM，实际回调调度与听感未验证。候选位于 dist/experiments/v3.1-winmm-window-callback/。
- V3.2整理完成（2026-11-21）：新增 dist/V3.2/final/，采用WinMM CALLBACK_WINDOW/MM_WOM_DONE消息在现有窗口主线程回填10ms PCM块；保留6块/60ms队列、APU和混音算法。四个Clang构建输出已生成，PE架构、大小、SHA-256核对完成，x64 UPX完整性测试通过。x86 Crinkler 6,954 B，较V3.1少322 B；其余：x86 LLD 14,336 B、x64 LLD 17,408 B、x64 UPX 11,776 B。未运行GUI/ROM，回调调度、音频及游戏兼容性仍未实际验证；未提交、未推送。
- DMC实验（2026-11-21，未发布）：对照NESdev和Mesen2修正DPCM输出单元的字节边界/静音计数时序；`0xA5` 的LSB-first DAC序列单测通过。无窗口运行魂斗罗1,200帧，记录7,277次Mapper 2样本读取；逐字节对照ROM固定银行零不匹配。首段`$FCC0`读取145字节，与ROM军鼓样本前缀完全一致；游戏在593字节样本读完前写`$4015=0F`并重启DMC。原ROM与实验副本完全一致：131,088 B，等于iNES头部声明的8个PRG银行长度；`$FCC0`军鼓样本593 B位于声明ROM范围内，加载器对该ROM完整读取。58,216个采样位中0位占53.34%、1位占46.66%（5.91%指整字节恰为`0x00`）。Contra注释反汇编提示DPCM样本可能按反向位序打包；已生成真实`$FCC0`样本的标准LSB与逐字节反转位序A/B试听WAV，并完成全游戏无窗口反转位序诊断运行。正式V3.2和发布件未改。
- DMC PCM时钟核验（2026-11-21，未发布）：发现实验版CPU解释器的`cycles`仅保存超过指令最低2周期的部分；PPU按`cycles * 3 + 6`补齐基础周期，但原DMC分支只调用`apu_clock(cycles)`，导致APU/DMC时间轴约慢3倍。实验副本改为`apu_clock(cycles + 2)`。同时将headless音频捕获改为依据APU周期累计、每块480帧，与WinMM的10 ms回填一致，避免每视频帧固定生成800帧造成时间轴偏差。无窗口运行后记录11,805次DMC Mapper 2读取；实际`$FCC0`首读在21,591,232周期，DAC 117对应捕获PCM采样579,055的值2170，与当前线性换算`(117-64)*(0.08/64)*32767`相符；DAC 115对应值2088。队列未溢出，边沿按采样进入PCM。当前DMC线性换算峰值仅±0.08满量程；实际听感/音量仍需后续听测。正式V3.2及四个发布件未改；仅DMC实验副本和隔离headless诊断构建更新。
- 手动试听候选（2026-11-21）：从上述修正后的DMC实验源码单独构建x86 LLD（15,360 B）及x86 Crinkler（7,660 B），输出到`dist/experiments/v3.2-dmc-audio/release-clock-fix/`；两件PE均为x86，LLD头部核验通过，Crinkler输出由Crinkler构建成功并确认PE签名。未启动GUI，待用户手动听测；SHA-256分别为`4D8796FD5ED8CDF800B206A129148B951D598B5E8599A83780D512B46C13F3B0`及`1BFE1FE981064ACBF4935A00A45EB9FAD5B23D7F88C3E279E388044C4C1F3AB2`。
- DMC增益0.5试听候选（2026-11-21）：仅将实验版DMC线性系数由0.08改为0.5，时钟修正保留；构建x86 LLD 15,360 B及Crinkler 7,731 B，位于`dist/experiments/v3.2-dmc-audio/release-dmc-gain-05/`。构建成功，未启动GUI或做实际听测；V3.2正式版和上一组0.08候选未覆盖。

- V3.3 基线并推送（2026-11-21）：在 V3.2 上加入 NES DMC，采用线性增益 0.50；用户试听确认魂斗罗鼓声可辨。四个 Clang 输出已构建并核验哈希：x86 15,360 B、x86 Crinkler 7,731 B、x64 18,432 B、x64 UPX 12,800 B；DMC APU 单测、60 ms 预填充后的 PCM 混音测试通过，UPX 完整性测试通过。正式 V3.2 文件保持原样；未创建 GitHub Release。已推送至 stonechs/smolnes main，提交 30cbc51，标签 v3.3。版本包：dist/V3.3/final/。

- V3.3 整数 PCM 体积实验（2026-11-21，未合入正式版）：仅改 dist/experiments/v3.3-integer-pcm/source/audio_win32.c 的采样循环为整数相位、定点增益/累加/限幅及整数 DMC 时钟余数；控制接口/APU 仍保留 double。x86/x64 LLD、Crinkler、UPX 四输出构建成功；相对 V3.3，x86 Crinkler 7,731→7,596 B（-135 B），其余三种输出和 x86/x64 .text 原始大小均不变。音频对象体积下降（x86 -1,954 B；x64 -276 B），未做功能或听感验证。详见 dist/experiments/v3.3-integer-pcm/RESULTS.md。

- V3.3 整数 PCM 函数体积核对（2026-11-21）：x86 COFF 音频函数代码合计 1,364→1,203 B（-161 B）；其中内联渲染块 813→610 B（-203 B），audio_set_voice double 转整数控制增加 51 B。x64 LTO 映射中渲染区间 1,015→654 B（-361 B），但最终 .text/PE 因对齐保持原大小。明细见整数 PCM 实验 RESULTS.md。

- V3.3 全音频整数化体积实验（2026-11-21，未合入正式版）：在独立候选中继续把 APU 脉冲/三角/噪声频率和音量计算、audio_set_voice 接口、headless 音频捕获时钟改为整数；音量系数使用近似 Q15 整数。四个输出构建成功，x86 LLD/`.text` 各减少 512 B，x86 Crinkler 减少 250 B；x64 LLD 减少 1,024 B（`.text` 和 `.rdata` 各减 512 B），x64 UPX 减少 512 B。x86 APU+音频对象合计减少 4,093 B；所列 APU/音频函数代码合计减少 360 B。仅做构建、PE/节区/符号尺寸检查和 UPX 完整性检查，未做功能、听感或性能验证。详见 `dist/experiments/v3.3-full-integer-audio/RESULTS.md`。

- V3.3 全整数音频渐变死区修正版（2026-11-21，未合入正式版）：相位周期从4096提高到65536，并在非零频率/增益差右移6位变成0时应用最小±1步，消除渐变停在目标之外的问题。四个输出构建成功，UPX检查通过；相对V3.3 x86 Crinkler减少135 B，x64 UPX减少512 B；x86/x64 `.text` 分别减少512 B。整数数值推演中220/440/880/1000 Hz均收敛到目标步长。未运行程序/ROM、未听音，实际效果未验证。详见 `dist/experiments/v3.3-full-integer-audio-fixed/RESULTS.md`。

- V3.3 整数音频偶发爆音排查（2026-11-21）：对 V3.3 基线与相位渐变修正版分别做 5,400 帧（约89.85秒）无窗口 PCM 捕获。60–90秒内两者 DMC-only 波形均有71次相邻采样跃变超过10,000，且逐采样对齐游戏 `$4011` DAC 写入（如61.283秒写入0x75）；非DMC混音无超过10,000的突变。两者DMC事件队列均处理971,267事件，最大待处理551、溢出0。现有证据指向游戏主动改变DMC DAC电平造成的瞬时跳变；没有通过实时WinMM/用户设备直接听测。详见 `dist/experiments/audio-pop-headless/RESULTS.md`。

- 爆音后音量变小补充排查（2026-11-21）：90秒headless捕获的DMC每10秒RMS为8,746–10,841，峰值保持16,128–16,384，没有单调衰减；60–90秒内游戏仍持续向`$4011`写入47/117。混音PCM的10秒平均值为-4,878至-8,852，DMC单独平均值为-5,259至-8,770，存在明显负DC偏置；它可能与输出耦合/滤波共同影响听感，但headless不能验证真实WinMM或设备端的逐渐变小。音量衰减原因仍待实时输出侧核实，详见同一排查报告。

- V3.3 WinMM欠载诊断（2026-11-21）：用户手动运行首版约45.84秒，未发现`waveOutWrite`失败；其软件排队估计无诊断价值，首个回调375ms，之后最长32ms。用户随后运行记录`WHDR_INQUEUE`状态的新版，听到音量变小前后共38.56秒、3,857次回调；回调前至少4/6块仍在驱动队列，回填后至少5/6块；`waveOutWrite`错误0、无未跟踪完成；启动首个间隔250ms但仍有5块在驱动队列。异常出现的30–38.56秒区间没有≥60ms的回调停顿，最大31ms。现有数据强烈不支持WinMM缓冲队列耗尽是音量变小原因；未测最终输出振幅或Windows/设备端音量。两份CSV和详细分析保存在`dist/experiments/v3.3-winmm-underrun-diagnostics/results/`。
- V3.3 音频时钟静态检查（2026-11-21）：发现名义帧节奏为60.0 fps（3帧/50ms），而按262×341 PPU点、每CPU周期3点及1,789,773 Hz换算的周期为60.09849 fps，相对差约0.1639%，即约1.64ms/实际秒。固定60ms DMC前置时间在30秒时已累计偏差约49ms，在36.6秒时偏差约60ms。过期DMC事件会在渲染器同一样本的`while`循环中连续应用，可能压缩DAC变化时序，与约半分钟后声音改变的时间吻合。CPU/APU最低周期补偿与PPU三倍周期一致；实际`WHDR_INQUEUE`和回调数据也不支持缓冲见底。未修改/运行程序；详细分析见`docs/audio_timing_static_review.md`。
- V3.3 60fps音频时钟实验版（2026-11-21）：在独立诊断候选中将APU脉冲/噪声频率及DMC PCM采样时钟统一为`1,786,840 Hz = 60 fps × 89,342 PPU点 ÷ 3`；DMC事件保留APU周期和DAC电平，移除固定60ms事件偏移，渲染游标从初始化后的模拟周期0随PCM样本连续推进。WinMM六个10ms缓冲及0.50 DMC增益保持不变，并保留`WHDR_INQUEUE`诊断。x86 PE32已构建（16,384 B，SHA-256 `8DA9126BFE30FB1DA88D3CDC49CF4EA7CBC4350687B67B94E613EA041A5224D1`），尚未启动或功能验证；待用户手动运行90秒并回传CSV/听感。候选位于`dist/experiments/v3.3-frame-clock-synced-audio/`。
- V3.3 60fps音频时钟候选手动听测（2026-11-21）：用户运行《魂斗罗》约58秒并确认声音正常。CSV有5,826次回调，持续58.266秒；回调前队列最少4/6块，回填后最少5/6块，队列未空，`waveOutWrite`错误和未跟踪完成均为0；启动后的最长回调间隔32ms，其中10次超过30ms，但未造成队列见底。此轮约1分钟，未达到原计划90秒。日志副本在`dist/experiments/v3.3-frame-clock-synced-audio/results/manual-capture.csv`，详细记录见候选README。正式V3.3未改，实验版未发布。
- V3.3 30ms缓冲实验候选（2026-11-21）：以用户听感正常的60fps音频时钟候选为基线，仅将WinMM预填充队列由6个10ms块改为3个（30ms）；时钟、混音、DMC增益和诊断不变。Clang/LLD x86构建成功，PE为x86；EXE仍为16,384 B，`.text`原始大小仍为15,872 B，合并节段虚拟大小减少5,856 B（静态缓冲数据减少，代码大小未变）。构建和体积记录见`dist/experiments/v3.3-frame-clock-synced-audio-30ms/README.md`和`release/SHA256SUMS.txt`；听测结果另见下条，正式V3.3未改。
- V3.3 30ms缓冲听测结果（2026-11-21）：用户报告持续“嘀嘀嘀”噪音。对应CSV记录36.047秒、2,702次回调，其中291次（10.8%）回填前`WHDR_INQUEUE=0`，回填后最低1块；`waveOutWrite`错误及未跟踪完成均为0。诊断使用`GetTickCount`，0/15/16/31/32/46/47ms读数受其粗粒度影响，不能全部当作精确回调间隔；31/32ms记录多数仍有2块排队，46/47ms记录则180/187次队列为空。可确认30ms候选确有队列耗尽，但仅凭此计时分辨率不能定位具体调度延迟。音频时钟仍为1,786,840Hz，方波每采样点按目标频率推进；30ms候选唯一源码改动是队列块数6→3，不是脉冲波时标变化。详情见候选README和`release/audio-queue-diagnostics.csv`；正式版未改。
- V3.3 40ms缓冲高精度计时候选（2026-11-21）：基于60fps时钟候选，只将队列改为4个10ms块，并把诊断时间戳改为QPC微秒，继续采集`WHDR_INQUEUE`。Clang/LLD x86 PE32构建成功，16,896 B（比60ms诊断基线大512 B，来自QPC诊断代码）。用户手动听测报告声音正常；37.749秒、3,719次回调，均值10.028ms、中位数9.897ms、P95 16.897ms、最大40.519ms；14次超过20ms但队列未空，回调前最少1/4块，回填后最少2/4块，写入错误和未跟踪完成均为0。候选、日志及SHA-256见`dist/experiments/v3.3-frame-clock-synced-audio-40ms-qpc/`。正式V3.3未改。
- V3.3 30ms缓冲QPC对照候选（2026-11-21）：以40ms QPC候选为基线，只将队列块数4改为3；继续使用每块10ms、QPC微秒回调诊断和`WHDR_INQUEUE`采样。Clang/LLD x86 PE32构建成功，16,896 B，与40ms候选同大小。用户报告声音异常；19.699秒CSV有1,435次回调，均值13.331ms、中位数4.262ms、P95 39.759ms、最大45.638ms；回填前队列空132次（约9.2%），超过40ms的59次间隔全部伴随空队列，写入错误为0。相同诊断的40ms候选此前37.749秒声音正常且队列未空。实验记录及CSV见`dist/experiments/v3.3-frame-clock-synced-audio-30ms-qpc/`；正式V3.3未改。
- V3.3 30ms QPC帧消息泵修正候选（2026-11-21）：在帧定时器分支返回前主动泵消息；Clang/LLD x86 PE32构建成功，16,896 B。用户反馈仍有异常；13.731秒CSV记录1,004次回调、平均13.522ms、中位数5.222ms、P95 39.902ms、最大58.868ms；回填前队列空97次（9.7%），超过40ms间隔59次中47次队列为空，错误0。修正没有解决欠载，主线程具体延迟段仍未定位。详情和CSV见`dist/experiments/v3.3-frame-clock-synced-audio-30ms-qpc-drain/`。正式V3.3及此前候选均未改。
- V3.4 已同步（2026-11-21）：在全整数音频死区修正版上合入60fps音频时钟（1,786,840Hz）、DMC连续模拟周期游标，并设置50ms队列（5×10ms）。四个Clang输出：x86 14,848 B、x86 Crinkler 7,594 B、x64 17,920 B、x64 UPX 12,288 B；PE架构及UPX完整性检查通过，用户已完成运行测试。包位于`dist/V3.4/final/`，提交`f7fb953`和标签`v3.4`已推送至`stonechs/main`，未创建GitHub Release。2026-11-21本地`main`已快进至同一提交，并改为跟踪`stonechs/main`；保留既有工作区改动。
- V3.5 正式版（2026-11-23）：构建脚本从根 `src/` 编译；x86 通过 Clang `-Oz` 和 NASM 直编 LZMA1 解码器，支持单文件/单流 `.7z`，x64 仅支持 `.nes`。发行路径不执行 archive/iNES 结构与尺寸预检（仅 debug 宏启用）。无窗口回归各 116 PASS、3 SKIP、0 FAIL；四个输出大小与 SHA-256 见 `dist/V3.5/final/README.md` 和清单。未在此回归中测试 GUI、游戏运行或音频设备。
