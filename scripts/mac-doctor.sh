#!/usr/bin/env bash
# VideoStudio-Toolkit Mac 只读环境体检脚本
# 严格只读：不安装任何软件、不修改系统或仓库文件、不读取 .env、不输出任何 token。

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOOLKIT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

echo "=========================================="
echo "VideoStudio-Toolkit Mac 环境只读体检"
echo "=========================================="
echo "系统平台 : $(uname -s) ($(uname -m))"
echo "Toolkit  : ${TOOLKIT_ROOT}"
echo ""

check_cmd() {
  local name="$1"
  local version_cmd="$2"
  local cmd_path
  if cmd_path="$(command -v "${name}" 2>/dev/null)"; then
    local ver
    ver="$(eval "${version_cmd}" 2>/dev/null | head -n 1 || true)"
    [ -z "${ver}" ] && ver="(版本输出为空)"
    printf "  [OK]      %-8s | %s | %s\n" "${name}" "${cmd_path}" "${ver}"
    return 0
  else
    printf "  [MISSING] %-8s | 未在 PATH 中找到\n" "${name}"
    return 1
  fi
}

echo "1. 本机命令行工具检查（仅只读检测 PATH 与版本）"
check_cmd "git"     "git --version" || true
if check_cmd "gh" "gh --version"; then
  if gh auth status >/dev/null 2>&1; then
    echo "            └─ gh 登录状态：已登录（仅校验状态，不输出凭据与 token）"
  else
    echo "            └─ gh 登录状态：未登录（如需建仓可自行运行 gh auth login）"
  fi
fi
check_cmd "python3" "python3 --version" || true
check_cmd "ffmpeg"  "ffmpeg -version" || true
check_cmd "ffprobe" "ffprobe -version" || true
check_cmd "node"    "node --version" || true
check_cmd "pnpm"    "pnpm --version" || true
echo ""

echo "2. Toolkit 关键目录与索引检查"
AGENTS_SKILLS_DIR="${TOOLKIT_ROOT}/.agents/skills"
if [ -d "${AGENTS_SKILLS_DIR}" ]; then
  skill_list="$(find "${AGENTS_SKILLS_DIR}" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort | awk 'NR>1{printf ", "} {printf "%s", $0}')"
  skill_count="$(find "${AGENTS_SKILLS_DIR}" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')"
  echo "  [OK]      .agents/skills       | 共 ${skill_count} 个技能：${skill_list}"
else
  echo "  [MISSING] .agents/skills       | 目录不存在"
fi

VIBE_SKILLS_DIR="${TOOLKIT_ROOT}/vibe-motion/skills"
if [ -d "${VIBE_SKILLS_DIR}" ]; then
  vibe_count="$(find "${VIBE_SKILLS_DIR}" -mindepth 1 -maxdepth 1 -type d ! -name '.*' | wc -l | tr -d ' ')"
  if [ -f "${VIBE_SKILLS_DIR}/README.md" ]; then
    echo "  [OK]      vibe-motion/skills   | 共 ${vibe_count} 个动效技能目录（含 README.md 索引）"
  else
    echo "  [WARN]    vibe-motion/skills   | 共 ${vibe_count} 个动效技能目录（缺少 README.md）"
  fi
else
  echo "  [MISSING] vibe-motion/skills   | 目录不存在"
fi

if [ -f "${TOOLKIT_ROOT}/SKILLS_INDEX.md" ]; then
  echo "  [OK]      SKILLS_INDEX.md      | 统一技能索引已就绪"
else
  echo "  [MISSING] SKILLS_INDEX.md      | 未找到统一技能索引"
fi
echo ""

echo "3. Mac 平台提示"
echo "  - 请勿在 Mac 上运行 restore-studio.ps1，也不要使用 runtime-win-x64/ 中的 Windows 二进制文件。"
echo "  - 本脚本严格只读；如个别工具显示 [MISSING]，按具体视频任务需要再在本机原生安装即可。"
echo "=========================================="

exit 0
