# 更新日志（Changelog）

本文件记录 `pcs-grid-forming-tutor` 的版本演进。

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
