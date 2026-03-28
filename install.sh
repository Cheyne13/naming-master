#!/bin/bash
# =============================================================================
# Naming Master 命名智能体 - 一键安装脚本
# 支持 Claude Code (CLI) 和 Cowork (Desktop) 两种环境
# =============================================================================

set -e

PLUGIN_NAME="naming-master"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 颜色输出
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════╗"
echo "║     Naming Master 命名智能体 安装程序      ║"
echo "╚═══════════════════════════════════════════╝"
echo -e "${NC}"

# 检测安装环境
detect_environment() {
    if command -v claude &> /dev/null; then
        echo -e "${GREEN}✓ 检测到 Claude Code 环境${NC}"
        INSTALL_MODE="claude-code"
    else
        echo -e "${YELLOW}⚠ 未检测到 Claude Code CLI${NC}"
        echo "  将安装到当前用户的 .claude/skills/ 目录"
        INSTALL_MODE="manual"
    fi
}

# 安装到 Claude Code 项目
install_claude_code() {
    # 优先安装到当前项目，其次安装到全局
    if [ -d ".claude" ] || [ -f ".claude" ]; then
        TARGET_DIR=".claude/skills/${PLUGIN_NAME}"
        echo -e "${BLUE}→ 安装到当前项目：${TARGET_DIR}${NC}"
    else
        TARGET_DIR="${HOME}/.claude/skills/${PLUGIN_NAME}"
        echo -e "${BLUE}→ 安装到全局目录：${TARGET_DIR}${NC}"
    fi

    mkdir -p "${TARGET_DIR}"
    cp -r "${SCRIPT_DIR}/skills/"* "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/agents" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/commands" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/settings" "${TARGET_DIR}/" 2>/dev/null || true
    cp "${SCRIPT_DIR}/CONNECTORS.md" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/.claude-plugin" "${TARGET_DIR}/" 2>/dev/null || true

    echo -e "${GREEN}✓ 插件文件已复制${NC}"
}

# 手动安装
install_manual() {
    TARGET_DIR="${HOME}/.claude/skills/${PLUGIN_NAME}"
    echo -e "${BLUE}→ 安装到：${TARGET_DIR}${NC}"

    mkdir -p "${TARGET_DIR}"
    cp -r "${SCRIPT_DIR}/skills/"* "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/agents" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/commands" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/settings" "${TARGET_DIR}/" 2>/dev/null || true
    cp "${SCRIPT_DIR}/CONNECTORS.md" "${TARGET_DIR}/" 2>/dev/null || true
    cp -r "${SCRIPT_DIR}/.claude-plugin" "${TARGET_DIR}/" 2>/dev/null || true

    echo -e "${GREEN}✓ 插件文件已复制${NC}"
}

# 检查 Python 依赖
check_python() {
    if command -v python3 &> /dev/null; then
        echo -e "${GREEN}✓ Python3 可用${NC}"
    else
        echo -e "${YELLOW}⚠ 未找到 Python3，评分脚本和域名检查脚本将不可用${NC}"
        echo "  请安装 Python 3.8+：https://www.python.org/downloads/"
    fi
}

# 打印使用指南
print_usage() {
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}安装完成！使用方式：${NC}"
    echo ""
    echo "  在 Claude Code 或 Cowork 中直接说："
    echo ""
    echo -e "  ${YELLOW}\"帮我给奶茶品牌取名，面向Z世代\"${NC}"
    echo -e "  ${YELLOW}\"评估一下这几个名字：云鲸、石头、追觅\"${NC}"
    echo -e "  ${YELLOW}\"给我出一份命名提案报告\"${NC}"
    echo ""
    echo "  或使用斜杠命令："
    echo ""
    echo -e "  ${YELLOW}/name${NC}      快速取名全流程"
    echo -e "  ${YELLOW}/evaluate${NC}  评估候选名"
    echo -e "  ${YELLOW}/report${NC}    生成命名报告"
    echo ""
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "推荐连接以下 MCP 获得更强能力："
    echo "  • GoDaddy — 域名可用性检查"
    echo "  • Tavily  — 深度网页搜索"
    echo "  • Ahrefs  — SEO 数据分析"
    echo ""
}

# 主流程
detect_environment

case "${INSTALL_MODE}" in
    "claude-code")
        install_claude_code
        ;;
    "manual")
        install_manual
        ;;
esac

check_python
print_usage
