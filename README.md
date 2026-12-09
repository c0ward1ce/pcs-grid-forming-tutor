# PCS Grid-Forming Tutor（储能变流器构网控制专属 Agent Skill）

一个面向**储能变流器（PCS）构网控制学习与工程机理分析**的开源 Agent Skill。支持 **48 课 8 阶段动态侧重学习**、**严格电力电子计算口径对齐**（等功率/等幅值换算、标幺基准、无功正负号、离散 PI 定义）以及**高频工程排错机理分析**，零代码依赖，开箱即用。

---

## 核心特性

- **按提问侧重动态装配内容**：同一门课或专题会根据你的需要自动切换 5 种讲法——**物理直觉型 / 数学建模型 / DSP 代码实现型 / 现场排错型 / 标准与面试速通型**（或自由混搭），不再千篇一律。
- **工程口径强一致红线**：强制对齐等功率变换（$\sqrt{2/3}$）与外部论文等幅值变换（$2/3$）系数、无功正负号闭环、采样/PWM 数字延时（$1.0\sim 1.5 T_s$）及代码 `Ki` 量纲。
- **总结克制公式、突出物理直觉**：所有环路原理分析的最终总结坚持“少放公式、重因果与工程判据”。
- **跨平台零依赖**：纯 Markdown 模块化结构，遵循渐进式披露，兼容 **Antigravity**、**Claude Code**、**Cursor**、**Codex** 等支持 Agent Skills 的工具；不强依赖任何外部插件。

---

## 内部工作流程

```mermaid
flowchart TD
    U["用户输入提问 / 学习诉求"] --> M{"意图识别<br/>仅先读 SKILL name + description"}
    M -- "非构网/普通编程" --> N["不加载本 Skill，零 Token 消耗"]
    M -- "命中 PCS 构网" --> R["读取 SKILL.md<br/>冷启动定标 + 挂接 6 条口径红线"]
    R --> A["模式 A：48 课体系化上课<br/>识别 5 类学习侧重动态装配"]
    R --> B["模式 B：控制机理与环路排错<br/>对齐口径 + 先查后改步骤"]
    R --> C["模式 C/D：按需扩展联动<br/>无插件自动降级为 Mermaid/表格"]
    A & B & C --> CHK["输出前 6 项自检<br/>简体 / 量纲 / 口径 / 总结少公式 / 安全提示"]
```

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
├── scripts/
│   ├── install.bat                          # Windows 一键安装脚本（GBK 编码）
│   ├── install.sh                           # macOS / Linux 一键安装脚本
│   └── check-skill.ps1                      # 仓库质量与脱敏自检脚本
└── pcs-grid-forming-tutor/                  # ← 将此完整目录安装到你的 Agent skills 目录
    ├── SKILL.md                             # 主指令与路由入口
    ├── references/
    │   ├── curriculum-48-lessons.md         # 48 课 8 阶段路线 + 5 类侧重动态装配规则
    │   ├── engineering-conventions.md       # 个人参数配置区 + 等功率/离散 PI 口径核对表
    │   └── engineering-topics-template.md   # 6 大高频排错主题 + 个人案例自记录模板
    ├── examples/
    │   └── sample-prompts.md                # 6 个覆盖不同侧重的开场示例
    └── evals/
        └── eval-checklist.md                # 多模型回归验收测试集（6 个测试用例）
```

---

## 安装指南

请克隆本仓库或从 [Releases](https://github.com/c0ward1ce/pcs-grid-forming-tutor/releases) 下载压缩包。推荐直接使用仓库内置脚本安装，或手动复制 **`pcs-grid-forming-tutor/` 整目录**（必须包含 `SKILL.md` 和 `references/`）：

### 方式 1：一键脚本安装（推荐）

- **Windows**：直接双击运行 `scripts/install.bat`（支持选择 Antigravity 全局、Claude Code 全局、项目级或自定义目录，自动校验文件完整性）。
- **macOS / Linux**：
  ```bash
  bash ./scripts/install.sh
  ```

### 方式 2：手动拷贝与多客户端目录速查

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
- `用 pcs-grid-forming-tutor 从第 1 课开始系统带我学 PCS 构网（偏物理直觉）。`
- `用 pcs-grid-forming-tutor 按等功率变换推导 VSG 摇摆方程。`

---

## 30 秒定制你的个人工程口径

打开 [engineering-conventions.md](./pcs-grid-forming-tutor/references/engineering-conventions.md)，在顶部 **“1. 个人项目参数配置区”** 填入你自己的额定参数、变换方式、无功正负号、DSP 采样/开关频率及 `default_focus` 默认侧重，助手以后就会固定按你的代码口径推导与出题。即使完全留空，也可以直接使用。

---

## 5 类学习侧重开场示例

更多完整示例见 [sample-prompts.md](./pcs-grid-forming-tutor/examples/sample-prompts.md)：

| 侧重方向 | 直接可复制的提问示例 |
| :--- | :--- |
| **概念入门 / 物理直觉** | “用 pcs-grid-forming-tutor 讲第 13 课同步机摆动的物理含义，通俗讲、少放公式。” |
| **数学建模 / 控制理论** | “从线性化传递函数角度推导第 14 课 VSG 摇摆方程，并和等幅值论文做系数换算。” |
| **嵌入式 DSP 代码实现** | “按嵌入式 DSP 离散化落地思路讲第 17 课一次调压环，重点说延时和抗积分饱和。” |
| **现场调试 / 波形排错** | “离网并机带不平衡负载时，负序环加在调制波端出现高频振荡，给出机理和排查顺序。” |
| **并网标准 / 面试速通** | “用面试速通表格帮我复习第 40 课高低电压穿越，并出 5 道自测题。” |

---

## 强电工程安全与免责声明

- 本 Skill 用于技术学习、控制机理探讨与仿真思路整理；
- 任何涉及真机高压、并网试验、故障限流阈值及保护定值的修改，**必须先在离线仿真或硬件在环（HIL）平台上充分验证**，并严格遵守现场高压安全规程与硬件保护边界；作者与贡献者不对任何未经核验直接上机操作造成的设备损坏或人身安全风险承担责任。

---

## 质量自检与回归验收

- **仓库质量自检**：修改或提交 PR 前，在仓库根目录运行只读检查脚本（自动校验 frontmatter、相对链接、48 课完整性、脱敏规则与简体中文）：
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
   - 方式一：新开对话直接告诉助手“**继续第 X 课，侧重 Y**”；方式二：把你的当前课次记在 `references/engineering-conventions.md` 的 `current_lesson` 字段。
4. **本地装了其他泛用学习 Skill（如 StudyMate），会冲突吗？**
   - 不会冲突。如果只泛泛说“我想学点东西”，可能进入泛用学习流程；只要提问中带有 **PCS / 构网 / VSG / 逆变器下垂** 等领域关键词，或显式点名 `pcs-grid-forming-tutor`，就会路由到本 Skill。
5. **部分界面或客户端里数学公式渲染异常怎么办？**
   - 可以在提问中补充“**按物理直觉型讲解，少放公式**”，或提示助手用纯文本代码式表达关键变量关系。

---

## 参与贡献与开源协议

欢迎通过 Issue 或 Pull Request 补充新的构网排错主题、典型提问示例或并网标准对照框架，贡献前请先阅读 [CONTRIBUTING.md](./CONTRIBUTING.md)（严禁提交任何涉密工程参数与现场私有数据）。

本项目基于 [MIT License](./LICENSE) 开源。
