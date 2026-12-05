# VideoStudio-Toolkit 技能统一索引

最后更新：2026-12-05

本索引汇总 `VideoStudio-Toolkit` 当前收录的全部三类公共 Skills（导演与提示词、声音、动效）。所有路径均相对于本仓库根目录；实际制作时按当前任务按需读取对应 `SKILL.md`，无需一次性加载全部技能。

## 1. 导演与提示词 Skills（`.agents/skills/`）

已自阿拉德 MV 实战沉淀为公共技能，构成“上游分镜构图 → 中下游微动作/运镜与抽卡台账 → 下游模型编译”的完整协作链：

| 技能 | 阶段与定位 | 适用场景 | 入口路径 |
| --- | --- | --- | --- |
| `director-advisor` | 上游导演顾问 | 将剧本调度或歌词情绪段翻译为具备机位空间关系、头顶留白、物理光位、时长切点与设计理由的分镜方案及首帧构图基准（支持有对白短剧与无对白 MV 双模式） | [.agents/skills/director-advisor/SKILL.md](.agents/skills/director-advisor/SKILL.md) |
| `mv-directing-4dept` | 中下游执行层（四部门轻量工作流） | 面向无对白叙事 MV 与首尾帧 I2V：微动作时间链去 AI 僵硬、摄影运镜五要素与轴线守恒、单镜提示词编译前置门禁、场记 P0 连续性与单变量抽卡台账（`templates/shot-take-ledger.csv`） | [.agents/skills/mv-directing-4dept/SKILL.md](.agents/skills/mv-directing-4dept/SKILL.md) |
| `h3-prompt-writing` | 下游模型提示词编译 | 编写 MiniMax H3 视频生成提示词（支持 `T2VA` / `I2VA` / `FL2VA` / `L2VA` / `Ref2VA`），规范英文结构、字段顺序与参考标签 | [.agents/skills/h3-prompt-writing/SKILL.md](.agents/skills/h3-prompt-writing/SKILL.md) |

## 2. 声音 Skills（`.agents/skills/`）

来自 [sxhzju/sound](https://github.com/sxhzju/sound)，涵盖混音母带、离线程序化音乐/音效合成与免费音效检索：

| 技能 | 核心用途 | 依赖说明 | 入口路径 |
| --- | --- | --- | --- |
| `audio-mixing` | 使用 FFmpeg / ffprobe 进行多轨平衡、EQ、动态压缩、侧链闪避与双遍响度归一化（LUFS / dBTP） | 本机 `ffmpeg` / `ffprobe`（Python 标准库可选） | [.agents/skills/audio-mixing/SKILL.md](.agents/skills/audio-mixing/SKILL.md) |
| `procedural-audio` | 使用 Python 离线编排与渲染原创音乐、过渡扫频与定制音调音效 | Python 依赖见 `requirements.txt`；可选 Surge XT / sfizz 与采样库，详见 [安装指南](.agents/skills/procedural-audio/references/setup.md) | [.agents/skills/procedural-audio/SKILL.md](.agents/skills/procedural-audio/SKILL.md) |
| `sfx-sources` | 从 Pixabay、Freesound、Mixkit、Kenney 检索并并行下载免费音效素材 | Python 3 与网络访问（Pixabay 首次调用自动在 `~/.cache/sfx-sources/venv` 准备 `curl_cffi`） | [.agents/skills/sfx-sources/SKILL.md](.agents/skills/sfx-sources/SKILL.md) |

## 3. 动效 Skills（`vibe-motion/skills/`）

完整 17 个动效技能的详细说明、触发词与 GIF 预览见 **[vibe-motion/skills/README.md](vibe-motion/skills/README.md)**。按视觉与工程类别概括如下：

| 类别 | 包含技能 | 说明与入口 |
| --- | --- | --- |
| **Remotion 2D / UI / 数据动效** | `remotion-3d-ticker`、`remotion-candlestick`、`remotion-vinyl-player`、`wechat-2d-render`、`claude-typer`、`fisheye-motion`、`ruler-progress-render`、`light-spotlight-render` | 基于 Remotion 或 HTML 的 2D 动效、聊天/终端界面演示、金融 K 线、黑胶唱片机、照片瀑布流与聚光灯/尺子动效；入口为 `vibe-motion/skills/<技能名>/SKILL.md` |
| **Three.js 3D 与物理模拟** | `perspective-illusion`、`threejs-earth-render`、`3d-chladni-render`、`printed-curtain-render`、`procedural-fish-render` | 日式透视错觉 3D 循环、3D 地球航线、克拉尼声沙粒子、p5.js 线帘布料与程序化游鱼；入口为 `vibe-motion/skills/<技能名>/SKILL.md` |
| **品牌发布 / 转场与动画原则** | `brand-launch-video-star`、`pixel2motion`、`colorize`、`disney-animation-rule-skill` | 产品宣传片制作、像素 Logo 转矢量 SVG 动效、黑白转彩色旋焦转场，以及程序化动画的迪士尼 12 原则设计审查；入口为 `vibe-motion/skills/<技能名>/SKILL.md` |

## 在 Mac 上按需调用

1. **先做只读环境体检**：在终端运行 `bash scripts/mac-doctor.sh`，确认本机 `git`、`gh`、`python3`、`ffmpeg`、`ffprobe`、`node`、`pnpm` 与技能目录状态；该脚本严格只读，不安装也不修改任何文件。
2. **按任务直读目标 `SKILL.md`**：在具体视频项目（如 `~/Projects/VideoStudio-Workspace/VideoStudio-项目名/`）中开展工作时，按需让 AI 读取 `../VideoStudio-Toolkit/<入口路径>`；无需在立项阶段批量安装全部渲染或音频依赖。
3. **路径与产物归属**：若 Skill 原文包含 `.claude/skills/...` 或 Windows 示例路径，调用时适配到本机 Toolkit 源码路径；所有工作文件、素材（建议放项目 `assets/`）与渲染产物均输出到具体视频项目目录，不写入本工具仓。
4. **平台边界**：Mac 使用原生工具链，**不要运行 `restore-studio.ps1`，也不要使用 `runtime-win-x64/` 中的 Windows 二进制文件**。
