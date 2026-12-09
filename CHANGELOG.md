# 更新日志（Changelog）

本文件记录 `pcs-grid-forming-tutor` 的版本演进。

## [v1.2.0] - 2026-12-09

### 新增
- **对齐 StudyMate 级别的权威资料溯源能力**（[resource-sourcing.md](./pcs-grid-forming-tutor/references/resource-sourcing.md)）：支持本地资料优先转存 `reference/`、标准四分节 `RESOURCES.md`、完整正文落盘 `sources/`、反截断铁律、礼貌抓取预算与 URL 核验摘要；
- **双轨采图与电力电子配图规范**（[visual-assets-guide.md](./pcs-grid-forming-tutor/references/visual-assets-guide.md)）：轨道 A 复刻权威网页采图防线（`≥400px`、`≤500KB`、不裁剪改图、固定 7 列 `INDEX.md` + `Gaps`）；轨道 B 提供无 `<script>` 矢量 SVG / Mermaid / 交互 UI 自产图补位并统一入库；
- 同步更新 `SKILL.md` 模式 C、自检清单、`sample-prompts.md`（示例 7）、`eval-checklist.md`（用例 7）、`README.md` 与 `scripts/check-skill.ps1`。

## [v1.1.0] - 2026-12-09

### 变更与增强
- **去固定课数客制化，重构为模块化自适应体系**：用 [curriculum-modular.md](./pcs-grid-forming-tutor/references/curriculum-modular.md) 替换原固定 48 课文件，提供 **4 种弹性学习节奏**（极速入门 / 岗位实战 / 系统深造 / 按需点菜）与 **8 大知识模块（M1～M8）** 自由拼装；
- **README 视觉动画与对照升级**：新增 `assets/` 下 3 个纯 CSS 动态矢量图（[hero-banner.svg](./assets/hero-banner.svg)、[focus-switch-demo.svg](./assets/focus-switch-demo.svg)、[workflow-animation.svg](./assets/workflow-animation.svg)），增加“普通 AI vs 加载本 Skill”折叠对比及 GitHub 原生 Alerts 提示；
- **同步更新校验与示例**：更新 `SKILL.md`、`sample-prompts.md`、`eval-checklist.md`、`install.bat`、`install.sh` 与 `check-skill.ps1` 以全面适配模块化弹性节奏与 SVG 资产校验。

## [v1.0.0] - 2026-12-09

### 新增
- 首次公开发布通用开源版 `pcs-grid-forming-tutor` Skill；
- 完整 48 课 8 阶段 PCS 构网课程框架（[curriculum-48-lessons.md](./pcs-grid-forming-tutor/references/curriculum-48-lessons.md)），支持按 **5 类学习侧重画像**（物理直觉 / 数学建模 / DSP 代码实现 / 现场排错 / 标准面试速通）及多侧重混搭动态生成课程内容；
- 首次冷启动定标（Onboarding）与跨会话进度续接提示；
- 工程口径配置区与通用核对表（[engineering-conventions.md](./pcs-grid-forming-tutor/references/engineering-conventions.md)），覆盖等功率/等幅值变换换算、无功极性闭环校验、数字控制延时与离散 PI 口径；
- 6 大共性构网排错主题及个人案例自记录模板（[engineering-topics-template.md](./pcs-grid-forming-tutor/references/engineering-topics-template.md)）；
- 6 个覆盖多侧重的开场提示词示例（[sample-prompts.md](./pcs-grid-forming-tutor/examples/sample-prompts.md)）；
- 一键跨平台安装脚本（`scripts/install.bat`、`scripts/install.sh`）与只读质量自检脚本（`scripts/check-skill.ps1`）；
- 多模型回归验收测试集（[eval-checklist.md](./pcs-grid-forming-tutor/evals/eval-checklist.md)）；
- 长对话防遗忘机制、FAQ 排查指南、GitHub Issue/PR 协作模板及强电安全边界规范。
