<div align="center">

![PCS Grid-Forming Tutor Banner](./assets/hero-banner.svg)

<p>
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License: MIT"/>
  <img src="https://img.shields.io/badge/Format-Agent%20Skill-0ea5e9.svg" alt="Agent Skill"/>
  <img src="https://img.shields.io/badge/Curriculum-8%20Modules%20Adaptive-10b981.svg" alt="8 Modules Adaptive"/>
  <img src="https://img.shields.io/badge/Focus-5%20Dynamic%20Modes-8b5cf6.svg" alt="5 Dynamic Modes"/>
  <img src="https://img.shields.io/badge/Sourcing%20%26%20Visuals-Dual%20Track-ec4899.svg" alt="Dual Track Sourcing and Visuals"/>
  <img src="https://img.shields.io/badge/Dependencies-Zero-f59e0b.svg" alt="Zero Dependencies"/>
</p>

一个面向**储能变流器（PCS）构网控制学习与工程机理分析**的开源 Agent Skill。<br/>
不绑死固定课表，按你的**岗位节奏**与**提问侧重**动态装配内容，内置**权威资料溯源**与**双轨采图配图规范**，并把**等功率变换、标幺基准、无功正负号、离散 PI 量纲**锁进每一行推导。

</div>

---

## 为什么做这个 Skill？

直接问通用大模型学 PCS 构网，往往会遇到三个痛点：
1. **口径经常飘**：一会儿套论文里的等幅值 `3/2` 系数，一会儿漏乘采样周期 `Ts`，无功正负号和下垂方向经常写反；
2. **讲法千篇一律**：不管是零基础转岗还是来写 DSP 代码的工程师，全给你甩一屏幕拉氏推导；
3. **结论不够工程化**：结尾堆一堆公式，真正调机时先查什么、后改什么反而不清楚。

### 动画演示：同一个知识点，随提问侧重实时切换讲法

<div align="center">

![动态侧重演示](./assets/focus-switch-demo.svg)

</div>

<details>
<summary>点击展开：普通 AI 回答 vs 加载本 Skill 后的典型差异对比</summary>

| 对比维度 | 普通 AI 直接提问 | 加载 `pcs-grid-forming-tutor` 后 |
| :--- | :--- | :--- |
| **坐标变换与功率** | 常默认等幅值 $P=\frac{3}{2}(v_d i_d+v_q i_q)$，与等功率工程代码混在一起 | 强制对齐等功率变换 $P=v_d i_d+v_q i_q$；引用外部论文必给 $\sqrt{3/2}$ 换算 |
| **课程节奏** | 强塞一套冗长固定课表，不管你是想 10 分钟速通还是做深研 | 提供**极速入门 / 岗位实战 / 系统深造 / 按需专题** 4 种节奏，随时跳模块 |
| **代码离散化** | 只给连续传递函数 $K_p + K_i/s$，忽略采样延时和积分缩放 | 对齐单/双更新 $1.0\sim 1.5 T_s$ 延时、代码 `Ki` 是否含 $T_s$ 及抗积分饱和 |
| **最终总结** | 常常把所有推导公式再复读一遍 | **总结克制公式**，只留清晰的物理直觉、因果方向与先查后改判据 |

</details>

---

## 内部工作流程（渐进式披露）

<div align="center">

![内部工作流动画](./assets/workflow-animation.svg)

</div>

---

## 弹性模块化课程体系（不绑死固定课数）

每个人背景和目标不同，本 Skill 把构网知识拆为 **8 大自由拼装模块（M1～M8）**，配合 **4 种弹性节奏** 与 **5 类提问侧重**：

### 1. 先选节奏

| 学习节奏 | 适合人群 | 模块范围与跨度 | 单讲体量 |
| :--- | :--- | :--- | :--- |
| **极速入门** | 转岗新人、系统集成/售前、想先建大局观 | 约 6～8 讲；聚焦 `M1～M4` 核心概念 | 5～15 分钟速览 |
| **岗位实战** | 控制算法 / 嵌入式 / 现场调试工程师 | 约 15～20 讲；覆盖 `M1～M4` + `M6`、`M7` 实用核心 | 15～30 分钟标准讲 |
| **系统深造** | 需全面吃透建模、扫频稳定性、三电平与并网标准 | 30+ 讲（不设上限）；打通 `M1～M8` + 论文换算 | 20～40 分钟深度讲 |
| **按需点菜** | 带着具体现场或研发问题查漏补缺 | 无固定课表；直奔指定模块或专题，讲透即止 | 按需自适应 |

### 2. 再选模块（M1～M8）

| 模块 | 主题范围 | 标签 |
| :--- | :--- | :--- |
| **M1** | 构网 vs 跟网底层差异、PLL vs 功率同步、L/LCL 接口与等功率口径 | `基础核心` |
| **M2** | 功率下垂控制、感性/阻性耦合与无通信多机并联环流基础 | `基础核心` |
| **M3** | VSG 虚拟同步机模型、真实动能 vs 算法模拟动态、惯量与阻尼整定 | `基础核心` |
| **M4** | 电压电流双闭环、带宽配合、虚拟阻抗与输出阻抗重塑 | `核心进阶` |
| **M5** | 小信号稳定性、阻抗扫频分析、弱网与构网/跟网交互振荡 | `进阶选修` |
| **M6** | 三相不平衡、双同步坐标变换、负序控制叠加位置与直流二次纹波 | `工程专项` |
| **M7** | 故障限流（直接限幅 vs 虚拟阻抗）、抗积分饱和、LVRT/HVRT 与黑启动 | `工程专项` |
| **M8** | 三电平 NPC 7/9 段调制、死区补偿、中点平衡、并网标准对照与 DSP 落地 | `工程专项` |

### 3. 再叠提问侧重（5 种动态讲法，支持自由混搭）

更多完整开场示例见 [sample-prompts.md](./pcs-grid-forming-tutor/examples/sample-prompts.md)：

| 侧重方向 | 直接可复制的提问示例 |
| :--- | :--- |
| **概念入门 / 物理直觉** | “用 pcs-grid-forming-tutor 按极速入门节奏，通俗讲 M3 同步机摆动的物理含义，少放公式。” |
| **数学建模 / 控制理论** | “按系统深造节奏，从线性化传递函数角度推导 VSG 摇摆方程，并和等幅值论文做系数换算。” |
| **嵌入式 DSP 代码实现** | “按岗位实战节奏、偏 DSP 离散落地讲 M3/M4 一次调压环，重点说延时、Ki 缩放和抗饱和。” |
| **现场调试 / 波形排错** | “离网并机带不平衡负载时，负序环加在调制波端出现高频振荡，给出机理和先查后改步骤。” |
| **并网标准 / 面试速通** | “用面试速通表格帮我梳理 M7 高低电压穿越要点，并出 5 道自测题。” |
| **权威资料溯源与配图** | “帮我梳理 M3（VSG）和 M7（故障限流）的权威教材与论文清单，生成 RESOURCES.md 并配齐 7 列 INDEX.md 图库。” |

---

## 权威资料溯源与双轨采图配图

不仅能讲课和排错，本 Skill 还将多智能体课程系统的**资料核查与采图标准**原生内置到了 [resource-sourcing.md](./pcs-grid-forming-tutor/references/resource-sourcing.md) 与 [visual-assets-guide.md](./pcs-grid-forming-tutor/references/visual-assets-guide.md)：

- **权威资料溯源（`RESOURCES.md`）**：
  - 只收教材、同行评审论文（IEEE/arXiv/OpenAlex）与原厂芯片/标准官方文档，拒收低质搬运博客；
  - 完整网页正文可落盘至 `sources/`，遇到 403/登录墙/截断正文直接记入 `## Gaps`，**严禁拼接或脑补未核验内容**；交付前逐条核验 URL 可达性。
- **双轨采图与配图（`INDEX.md`）**：
  - **轨道 A（权威网页采图）**：只从 `RESOURCES.md` 点名站点抓 `≥400 px`、`≤500 KB` 的现成原图，不裁剪改图，严格按固定 7 列表头（`文件 / 主题标签 / 一句话说明 / 来源 URL / 许可 / 尺寸 / 抓取日期`）登记并记录 `Gaps`；
  - **轨道 B（电力电子矢量/交互自产）**：当网页缺图或需调参演示时，自动生成无 `<script>` 矢量框图、Mermaid 图或交互调参演示，并与轨道 A 统一入库登记。

---

## 仓库目录结构

```text
.
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── CHANGELOG.md
├── .gitignore
├── .github/                                 # Issue / PR 协作模板
├── assets/                                  # README 动态矢量演示图
│   ├── hero-banner.svg
│   ├── focus-switch-demo.svg
│   └── workflow-animation.svg
├── scripts/
│   ├── install.bat                          # Windows 一键安装脚本（GBK 编码）
│   ├── install.sh                           # macOS / Linux 一键安装脚本
│   └── check-skill.ps1                      # 仓库质量与脱敏自检脚本
└── pcs-grid-forming-tutor/                  # ← 将此完整目录安装到你的 Agent skills 目录
    ├── SKILL.md                             # 主指令与路由入口
    ├── references/
    │   ├── curriculum-modular.md            # 4 种节奏 × 8 大模块 × 5 类侧重自适应规范
    │   ├── engineering-conventions.md       # 个人参数配置区 + 等功率/离散 PI 口径核对表
    │   ├── engineering-topics-template.md   # 6 大高频排错主题 + 个人案例自记录模板
    │   ├── resource-sourcing.md             # 权威资料溯源与 RESOURCES.md 四分节规范
    │   └── visual-assets-guide.md           # 双轨网页采图（7 列 INDEX.md）与自产配图规范
    ├── examples/
    │   └── sample-prompts.md                # 7 个覆盖不同节奏、侧重与采图溯源的示例
    └── evals/
        └── eval-checklist.md                # 多模型回归验收测试集（7 个测试用例）
```

---

## 安装指南

你可以直接让 AI 助手帮你自动安装并上手，也可以下载 [Releases](https://github.com/c0ward1ce/pcs-grid-forming-tutor/releases) 压缩包或克隆仓库后用脚本安装（**必须整目录保留 `SKILL.md` 与 `references/`**）：

### 方式 1：直接发给你的 AI 助手自动安装并带你上手（最省心）

把下面这段话直接复制发给你的 AI 编程助手（Antigravity / Claude Code / Cursor / Codex 等），它会自动安装并在完成后向你介绍整个项目的用途与用法：

```text
帮我安装这个 GitHub 仓库里的 Agent Skill：https://github.com/c0ward1ce/pcs-grid-forming-tutor 。
1. 请把仓库里的 pcs-grid-forming-tutor 整个文件夹安装到我的全局 skills 目录（注意不要套两层同名文件夹），并核验 SKILL.md 和 references/ 是否完整；
2. 安装完成后，请通读仓库里的 README.md 和 SKILL.md，用简明清晰的语言向我介绍：① 这个项目是干嘛的、相比直接问 AI 有什么优势；② 它支持哪些学习节奏、知识模块、提问侧重和资料溯源/配图功能；③ 我平时该怎么触发、怎么填写自己的工程参数口径；④ 最后给我 3 条可直接复制开用的入门示例，并提醒我新开对话生效。
```

### 方式 2：一键脚本安装（推荐本地压缩包/克隆用户）

- **Windows**：直接双击运行 `scripts/install.bat`（支持选择 Antigravity 全局、Claude Code 全局、项目级或自定义目录，自动校验文件完整性）。
- **macOS / Linux**：
  ```bash
  bash ./scripts/install.sh
  ```

### 方式 3：手动拷贝与多客户端目录速查

| 客户端 / 工具 | 个人全局目录 | 项目级共享目录 |
| :--- | :--- | :--- |
| **Antigravity** | Windows：`%USERPROFILE%\.gemini\config\skills\pcs-grid-forming-tutor`<br/>macOS/Linux：`~/.gemini/config/skills/pcs-grid-forming-tutor` | `<项目根目录>\.agents\skills\pcs-grid-forming-tutor` |
| **Claude Code** | `~/.claude/skills/pcs-grid-forming-tutor` | `<项目根目录>\.claude\skills\pcs-grid-forming-tutor` |
| **Cursor / Codex 等** | 对应工具全局 `skills/pcs-grid-forming-tutor` | `<项目根目录>\.agents\skills\pcs-grid-forming-tutor` |

命令行手动复制示例（Antigravity 全局）：
- Windows PowerShell：
  ```powershell
  Copy-Item -Recurse -Force ".\pcs-grid-forming-tutor" "$env:USERPROFILE\.gemini\config\skills\pcs-grid-forming-tutor"
  ```
- macOS / Linux：
  ```bash
  mkdir -p ~/.gemini/config/skills && cp -r ./pcs-grid-forming-tutor ~/.gemini/config/skills/
  ```

### 验证是否生效

新开一个对话，输入以下任意一句测试即可：
- `用 pcs-grid-forming-tutor 按极速入门节奏带我学 M1 构网与跟网的底层差异（偏物理直觉）。`
- `用 pcs-grid-forming-tutor 按等功率变换推导 VSG 摇摆方程。`

---

## 30 秒定制你的个人工程口径

> [!TIP]
> 打开 [engineering-conventions.md](./pcs-grid-forming-tutor/references/engineering-conventions.md)，在顶部 **“1. 个人项目参数配置区”** 填入你自己的额定参数、变换方式、无功正负号、DSP 采样/开关频率、`default_focus`（默认侧重）与 `learning_pace`（学习节奏），助手以后就会固定按你的代码口径推导与出题。即使完全留空，也可以直接使用。

---

## 强电工程安全与免责声明

> [!WARNING]
> - 本 Skill 仅用于技术学习、控制机理探讨与仿真思路整理；
> - 任何涉及真机高压、并网试验、故障限流阈值及保护定值的修改，**必须先在离线仿真或硬件在环（HIL）平台上充分验证**，并严格遵守现场高压安全规程与硬件保护边界；作者与贡献者不对任何未经核验直接上机操作造成的设备损坏或人身安全风险承担责任。

---

## 质量自检与回归验收

- **仓库质量自检**：修改或提交 PR 前，在仓库根目录运行只读检查脚本（自动校验 frontmatter、相对链接、8 大模块与 5 类侧重完整性、SVG 安全、脱敏规则与简体中文）：
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\check-skill.ps1
  ```
- **多模型回归验收**：更换大模型或大幅调整提示词后，可按 [eval-checklist.md](./pcs-grid-forming-tutor/evals/eval-checklist.md) 中的 6 个用例进行逐项验证。

---

## 常见问题与排查（FAQ）

1. **安装后新对话没有自动触发怎么办？**
   - 请检查是不是在原对话里直接试的（必须**新开一个对话**才会重新扫描 Skill）；也可以直接点名调用：`用 pcs-grid-forming-tutor 讲一下...`。
2. **解压或复制时不小心套了两层目录怎么处理？**
   - 确保最终路径是 `...\skills\pcs-grid-forming-tutor\SKILL.md`，而不是 `...\skills\pcs-grid-forming-tutor\pcs-grid-forming-tutor\SKILL.md`。使用内置的 `scripts/install.bat` 或 `scripts/install.sh` 会自动避免该问题。
3. **跨会话怎么接上上次的学习进度？**
   - 方式一：新开对话直接告诉助手“**按岗位实战节奏继续 M3 模块，偏 DSP 实现讲**”；方式二：把你的当前进度记在 `references/engineering-conventions.md` 的 `current_progress` 字段。
4. **本地装了其他泛用学习 Skill（如 StudyMate），会冲突吗？**
   - 不会冲突。如果只泛泛说“我想学点东西”，可能进入泛用学习流程；只要提问中带有 **PCS / 构网 / VSG / 逆变器下垂** 等领域关键词，或显式点名 `pcs-grid-forming-tutor`，就会路由到本 Skill；若需要用 StudyMate 生成带图、可离线导出的重度课件，也可以通过本 Skill 模式 D 联动。
5. **部分界面或客户端里数学公式渲染异常怎么办？**
   - 可以在提问中补充“**按物理直觉型讲解，少放公式**”，或提示助手用纯文本代码式表达关键变量关系。

---

## 参与贡献与开源协议

欢迎通过 Issue 或 Pull Request 补充新的构网排错主题、典型提问示例或并网标准对照框架，贡献前请先阅读 [CONTRIBUTING.md](./CONTRIBUTING.md)（严禁提交任何涉密工程参数与现场私有数据）。

本项目基于 [MIT License](./LICENSE) 开源。
