#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
SRC_DIR="${REPO_ROOT}/pcs-grid-forming-tutor"
SKILL_NAME="pcs-grid-forming-tutor"

if [[ ! -f "${SRC_DIR}/SKILL.md" ]]; then
  echo "[ERROR] 未找到源 Skill 文件: ${SRC_DIR}/SKILL.md" >&2
  exit 1
fi

TARGET_MODE="${1:-}"
if [[ "${TARGET_MODE}" == "--target" ]]; then
  TARGET_MODE="${2:-}"
fi

if [[ -z "${TARGET_MODE}" ]]; then
  echo "=============================================="
  echo "  PCS 构网专属导师 Skill 安装工具 (macOS/Linux)"
  echo "=============================================="
  echo "请选择安装目标："
  echo "  1) Antigravity 全局目录 (~/.gemini/config/skills)"
  echo "  2) Claude Code 全局目录 (~/.claude/skills)"
  echo "  3) 当前工作目录项目级 (./.agents/skills)"
  echo "  4) 自定义父目录"
  read -r -p "请输入选项 [1-4，默认 1]: " CHOICE
  case "${CHOICE:-1}" in
    1) TARGET_MODE="antigravity" ;;
    2) TARGET_MODE="claude" ;;
    3) TARGET_MODE="project" ;;
    4)
      read -r -p "请输入目标父目录路径（无需包含 ${SKILL_NAME}）: " CUSTOM_PARENT
      TARGET_PARENT="${CUSTOM_PARENT/#\~/$HOME}"
      ;;
    *)
      echo "[ERROR] 无效选项: ${CHOICE}" >&2
      exit 1
      ;;
  esac
fi

case "${TARGET_MODE}" in
  antigravity) TARGET_PARENT="${HOME}/.gemini/config/skills" ;;
  claude)      TARGET_PARENT="${HOME}/.claude/skills" ;;
  project)     TARGET_PARENT="$(pwd)/.agents/skills" ;;
  "")          ;;
  *)
    echo "[ERROR] 不支持的 --target 参数: ${TARGET_MODE}（可选 antigravity | claude | project）" >&2
    exit 1
    ;;
esac

# 防止用户误传已带技能名的路径导致双层嵌套
TARGET_PARENT="${TARGET_PARENT%/}"
if [[ "$(basename "${TARGET_PARENT}")" == "${SKILL_NAME}" ]]; then
  DEST_DIR="${TARGET_PARENT}"
else
  DEST_DIR="${TARGET_PARENT}/${SKILL_NAME}"
fi

mkdir -p "${DEST_DIR}"
cp -R "${SRC_DIR}/." "${DEST_DIR}/"

if [[ ! -f "${DEST_DIR}/SKILL.md" ]] || [[ ! -f "${DEST_DIR}/references/curriculum-modular.md" ]]; then
  echo "[ERROR] 安装校验失败，目标目录缺少核心文件: ${DEST_DIR}" >&2
  exit 1
fi

echo "[OK] 安装完成！目标目录: ${DEST_DIR}"
echo "新开对话后可直接输入：用 pcs-grid-forming-tutor 按极速入门节奏带我学 M1 构网与跟网的底层差异。"
