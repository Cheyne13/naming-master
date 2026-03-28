#!/bin/bash
# =============================================================================
# Naming Master Plugin - Setup Script
# This script initializes a git repository with the complete naming-master plugin
# =============================================================================

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}Setting up naming-master plugin...${NC}"

# Create directory structure
mkdir -p .claude-plugin
mkdir -p skills/naming-strategy/references
mkdir -p skills/naming-generator/references
mkdir -p skills/naming-evaluator/references
mkdir -p skills/naming-evaluator/scripts
mkdir -p skills/naming-report
mkdir -p agents
mkdir -p commands
mkdir -p settings

# Create plugin.json
cat << 'FILEEOF' > ".claude-plugin/plugin.json"
{
  "name": "naming-master",
  "version": "1.0.0",
  "description": "商业命名智能体：从策略制定、创意生成、多维评估到报告输出的全流程命名工具。融合定位理论、华与华超级符号、IP人格化等方法论，支持中英文命名、商标初筛、域名检查。",
  "author": {
    "name": "cheyne13"
  }
}
FILEEOF

# Create CONNECTORS.md
cat << 'FILEEOF' > "CONNECTORS.md"
# Connectors

## How tool references work
Plugin files use `~~category` as a placeholder for whatever tool the user connects in that category.

## Connectors for this plugin

| Category | Placeholder | Included servers | Other options |
|----------|-------------|-----------------|---------------|
| Domain Check | `~~domain` | GoDaddy | Namecheap, WHOIS API |
| Web Search | `~~search` | Tavily | Brave Search, WebSearch (built-in) |
| SEO Analytics | `~~seo` | Ahrefs | Similarweb, Semrush |

## Fallback behavior
- If `~~domain` is not connected: use built-in Python WHOIS script (`scripts/check_domain.py`)
- If `~~search` is not connected: use built-in WebSearch tool
- If `~~seo` is not connected: skip SEO analysis, note in report that SEO data is unavailable
FILEEOF

# Create README.md
cat << 'FILEEOF' > "README.md"
# Naming Master 命名智能体

> 融合定位理论、华与华超级符号、IP人格化等方法论的 AI 商业命名全流程工具。

## 这是什么

Naming Master 是一个 Claude Code / Cowork 插件，帮你完成从命名策略制定、创意生成、多维评估到报告输出的全流程。它不只是"帮你想几个名字"，而是把专业命名公司的方法论体系编码成了 AI 可执行的工作流。

## 核心能力

| 模块 | 功能 |
|------|------|
| **命名策略师** | 分析行业竞品、选择方法论、制定命名方向 |
| **候选名引擎** | 5条生成路径并行（语义联想/文化借用/品类占位/造词/IP化）|
| **多维评估师** | 5维度25+项量化打分（认知/语言/文化/法律/商业）|
| **报告生成器** | 输出专业命名提案文档（Markdown/Word/PPT）|

### 子代理

| 代理 | 功能 |
|------|------|
| **创意发散代理** | 在单一方法论路径下深度发散候选名 |
| **文化风险检查代理** | 谐音/方言/数字命理/跨文化敏感性排查 |
| **法律初筛代理** | 商标显著性评估/近似搜索/域名检查 |

## 快速开始

### 方式一：一键安装

```bash
git clone https://github.com/cheyne13/naming-master.git
cd naming-master
./install.sh
```

### 方式二：手动安装

将整个 `naming-master` 文件夹复制到你的 Claude 技能目录：

```bash
# Claude Code 项目级安装
cp -r naming-master .claude/skills/

# 全局安装
cp -r naming-master ~/.claude/skills/
```

### 方式三：Cowork 桌面端

直接使用 `.skill` 文件安装。

## 使用方式

安装后在 Claude 对话中直接说：

```
帮我给新茶饮品牌取名，面向Z世代，要有点潮
```

或使用快捷命令：

```
/name 给我的扫地机器人品牌取名
/evaluate 云鲸, 石头, 追觅
/report docx
```

## 推荐 MCP 连接

连接以下 MCP 可解锁更强能力（不连也能正常工作，有降级方案）：

| MCP | 用途 | 必要性 |
|-----|------|--------|
| **GoDaddy** | 域名可用性实时检查 | 推荐 |
| **Tavily** | 深度网页搜索（竞品分析、商标搜索） | 推荐 |
| **Ahrefs** | SEO数据分析（搜索量、竞争度） | 可选 |

## 项目结构

```
naming-master/
├── .claude-plugin/plugin.json    # 插件元数据
├── CONNECTORS.md                 # MCP 工具映射
├── install.sh                    # 一键安装脚本
├── skills/
│   ├── naming-strategy/          # Skill 1: 命名策略
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── 定位理论方法论.md
│   │       ├── 华与华方法论.md
│   │       ├── IP命名方法论.md
│   │       └── 中文命名规律.md
│   ├── naming-generator/         # Skill 2: 候选名生成
│   │   ├── SKILL.md
│   │   └── references/
│   │       └── 命名pattern库.md
│   ├── naming-evaluator/         # Skill 3: 多维评估
│   │   ├── SKILL.md
│   │   ├── references/
│   │   │   └── 评估维度详解.md
│   │   └── scripts/
│   │       ├── score_name.py     # 评分计算
│   │       └── check_domain.py   # 域名检查
│   └── naming-report/            # Skill 4: 报告输出
│       └── SKILL.md
├── agents/
│   ├── creative-generator.md     # 创意发散代理
│   ├── cultural-checker.md       # 文化风险检查代理
│   └── legal-screener.md         # 法律初筛代理
├── commands/
│   ├── name.md                   # /name 命令
│   ├── evaluate.md               # /evaluate 命令
│   └── report.md                 # /report 命令
└── settings/
    └── config.local.md.example   # 用户偏好配置模板
```

## 方法论来源

本插件的命名方法论基于以下体系：

- **定位理论** — Al Ries & Jack Trout 的心智占位方法
- **华与华超级符号** — 华杉、华楠的文化母体借用方法
- **品类创新** — 通过命名定义新品类
- **IP人格化** — 角色化命名方法
- **认知科学** — 基于记忆编码、语义网络、加工流畅性等研究
- **中文语言学** — 字形、声韵、语义、文化符号的系统性规律

## License

MIT License
FILEEOF

# Create LICENSE
cat << 'FILEEOF' > "LICENSE"
MIT License

Copyright (c) 2026 cheyne13

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
FILEEOF

# Create .gitignore
cat << 'FILEEOF' > ".gitignore"
# OS
.DS_Store
Thumbs.db

# Python
__pycache__/
*.py[cod]
*.egg-info/
dist/
build/

# Node
node_modules/

# IDE
.vscode/
.idea/
*.swp
*.swo

# User config (template is tracked, actual config is not)
settings/config.local.md

# Archives
*.skill
*.zip
FILEEOF

# Create install.sh
cat << 'FILEEOF' > "install.sh"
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
FILEEOF

# Create PUSH_TO_GITHUB.md
cat << 'FILEEOF' > "PUSH_TO_GITHUB.md"
# 推送到 GitHub 指南

在你的终端（不是这里）执行以下步骤：

## 步骤 1：确保 GitHub CLI 已安装并登录

```bash
# 安装 gh（如果没有）
brew install gh        # macOS
# 或
sudo apt install gh    # Ubuntu/Debian

# 登录
gh auth login
```

## 步骤 2：创建远程仓库并推送

```bash
# 进入项目目录（解压后的路径）
cd naming-master

# 一行命令搞定：创建仓库 + 推送
gh repo create naming-master --public --source=. --remote=origin --push
```

如果你想创建私有仓库：
```bash
gh repo create naming-master --private --source=. --remote=origin --push
```

## 步骤 3：验证

```bash
gh repo view --web
```

浏览器会打开你的仓库页面。

## 不用 gh 的备选方案

```bash
# 1. 手动在 GitHub 网页上创建空仓库（不要勾选 README/LICENSE）
# 2. 然后执行：
git remote add origin https://github.com/cheyne13/naming-master.git
git push -u origin main
```

## 安装到 Claude Code

推送完成后，任何人都可以这样安装：

```bash
git clone https://github.com/cheyne13/naming-master.git
cd naming-master
./install.sh
```
FILEEOF

# Create naming-strategy SKILL.md
cat << 'FILEEOF' > "skills/naming-strategy/SKILL.md"
---
name: naming-strategy
description: |
  商业命名策略制定模块。当用户需要为品牌、产品、IP、项目取名时，先用此Skill分析需求并制定命名策略方向。
  触发词：取名、命名、品牌名、产品名、IP名、起名字、name、naming、brand name。
  即使用户只是随口说"帮我想个名字"也应触发。本Skill负责策略制定，不负责生成候选名（那是naming-generator的工作）。
---

# 命名策略师

将用户模糊的命名需求转化为结构化的命名策略文档，为后续的候选名生成提供精确的方向指引。

## 工作流程

### 步骤 1：需求采集
通过提问收集以下信息（用户未提供的标注为待补充，不要一次问太多，分批问）：

| 维度 | 需要了解 | 示例问题 |
|------|---------|---------|
| 业态 | 行业、品类、具体产品/服务 | "你是做什么行业的？具体卖什么？" |
| 人群 | 目标用户画像、年龄、消费层级 | "主要面向什么人群？" |
| 调性 | 品牌想传递的感觉（高端/亲切/专业/潮酷...） | "你希望品牌给人什么感觉？" |
| 竞品 | 同行都叫什么名字 | "你的竞争对手有哪些？" |
| 语言 | 中文名/英文名/都要 | "需要中文名还是英文名？" |
| 约束 | 字数限制、必须包含的字、规避的字 | "有没有特别想用或想避开的字？" |
| 用途 | 商标注册、域名、社交媒体账号 | "名字需要注册商标吗？" |

### 步骤 2：竞品命名分析
用 WebSearch 或 ~~search 搜索同行业品牌名，分析命名规律：
- 搜索 "{行业} 品牌排名" "{品类} 知名品牌"
- 提取竞品名称列表
- 分析：字数分布、语义类型（描述型/隐喻型/造词型）、声调模式、共同特征
- 找到"命名空白区"——竞品没有覆盖的命名风格

### 步骤 3：方法论选择
根据需求匹配命名方法论组合。不需要读references/就能做初步判断：

| 用户需求特征 | 推荐方法论 | 原因 |
|-------------|-----------|------|
| 要在成熟品类里竞争 | 定位理论 | 需要心智占位 |
| 要让名字自带传播力 | 华与华超级符号 | 借用文化母体降低传播成本 |
| 要做IP/角色/虚拟形象 | IP人格化 | 名字需要承载人格 |
| 要开创全新品类 | 品类创新 | 名字要定义品类 |
| 面向年轻人/互联网 | 多方法论混合 | 需要记忆点+可传播+可搜索 |
| 需要国际化 | 语言学方法 | 跨文化音义兼顾 |

如需某个方法论的详细步骤，读取对应 references/ 文件：
- `references/定位理论方法论.md`：定位理论的命名步骤
- `references/华与华方法论.md`：超级符号的命名步骤
- `references/IP命名方法论.md`：IP人格化命名步骤
- `references/中文命名规律.md`：中文命名的字形/声韵/语义规律

### 步骤 4：输出命名策略文档

```
## 命名策略简报

### 项目概览
- 品类：{xxx}
- 目标人群：{xxx}
- 品牌调性：{xxx}
- 竞品分析：{竞品命名特征总结}

### 命名方向（2-3个）
方向A：{方向名}
- 方法论：{使用哪个方法论}
- 思路：{具体的创意方向}
- 风格示例：{类似xxx这种感觉的名字}

方向B：...

### 命名约束
- 字数：{n}个字
- 语言：{中文/英文/双语}
- 声韵要求：{好听好念好记}
- 规避：{规避的字/谐音/联想}
- 法律要求：{是否需要注册商标}

### 下一步
已准备好进入候选名生成阶段（naming-generator）
```

## 异常处理

| 异常 | 处理 |
|------|------|
| 用户只说"帮我取个名字"没有任何细节 | 用AskUserQuestion分批收集信息，先问行业和调性 |
| 用户给的竞品信息和搜索结果矛盾 | 以搜索结果为准，向用户确认 |
| 用户的要求互相矛盾（如"高端但要接地气"） | 指出矛盾，提出折中方案或拆成两个方向 |
| 用户想要的名字风格超出方法论覆盖 | 坦诚说明，用通用语言学方法辅助 |
FILEEOF

# Create 定位理论方法论.md
cat << 'FILEEOF' > "skills/naming-strategy/references/定位理论方法论.md"
# 定位理论命名方法（Al Ries & Jack Trout）

## 核心原则
命名的本质是在消费者心智中占据一个位置。名字不是给产品贴标签，而是为品牌在心智品类阶梯上抢一个台阶。

## 命名操作步骤

### 第一步：确定心智品类
- 你想占据消费者心智中的哪个品类？
- 如果品类已存在，你的差异化位置是什么？
- 如果品类不存在，你需要通过命名来定义这个新品类

### 第二步：检查品类阶梯
- 这个品类里消费者心智中的第一名是谁？
- 有没有空位（未被占据的差异化位置）？
- 信号→行动：如果品类第一名已经牢固 → 不要正面竞争，找细分品类或开创新品类

### 第三步：命名策略选择
| 场景 | 命名策略 | 示例 |
|------|---------|------|
| 开创新品类 | 用品牌名定义品类 | "特斯拉"定义电动豪华车 |
| 品类已有第一 | 做对立面/找空位 | 七喜="非可乐" |
| 做品类细分 | 品类名+差异化修饰 | "简醇"=简单+醇正（零添加酸奶）|

### 第四步：检验标准
- ✅ 名字能否直接关联到品类？（听到名字就知道卖什么）
- ✅ 名字是否暗示了差异化位置？
- ✅ 名字是否简单到能一次记住？
- ❌ 避免：抽象到无法联想品类的名字（定位理论不推荐纯造词）

## 局限性
- 过于强调品类关联，可能限制品牌延伸
- 对于情感驱动型品类（时尚/奢侈品），品类占位命名不够性感
- 定位理论诞生于大众媒体时代，在社交媒体时代需要适配
FILEEOF

# Create 华与华方法论.md
cat << 'FILEEOF' > "skills/naming-strategy/references/华与华方法论.md"
# 华与华超级符号命名方法

## 核心原则
命名是从"文化母体"中借用能量。好的品牌名不是创造新概念，而是嫁接到消费者已有的文化认知上，让名字"不胫而走"。

## 三大命名标准（华与华原话总结）
1. **一听就能写**：名字必须用最常见的字，不需要解释"哪个字"
2. **一看就能念**：不能有生僻字，不能让人犹豫怎么读
3. **一念就能懂**：名字自带含义，不需要额外解释

## 命名操作步骤

### 第一步：找到文化母体
- 你的产品/服务与哪些已存在的文化认知有关？
- 搜索方向：民俗、谚语、成语、节气、动植物、日常用语、儿歌童谣
- 关键判断：这个文化符号是否"全民皆知"？如果只有部分人懂，能量不够

### 第二步：嫁接品类
- 将文化母体与品类结合，让名字同时承载文化能量和品类信息
- 示例：
  - "西贝莜面村"——"莜面"是品类，"西贝"是地域文化（西北）
  - "蜜雪冰城"——"蜜雪"是甜蜜+冰雪的意象，"冰城"是品类联想

### 第三步：检验"播传"能力
- 口语测试：用户推荐给朋友时怎么说？（"我去了一家叫XX的店"——XX能否一次说清？）
- 电话测试：在电话里说出名字，对方能否准确写下来？
- 搜索测试：拼音输入法能否第一候选打出这个名字？

### 第四步：视觉化检验
- 名字是否自带画面感？（如"三只松鼠"——立刻有画面）
- 名字能否直接转化为logo/IP形象？

## 适用场景
- 大众消费品（食品、日化、餐饮）效果最好
- 需要口碑传播的品类效果最好
- 不太适合科技/B2B/高端奢侈品

## 局限性
- 过于强调"常见字"可能导致独特性不足
- 文化母体的借用在国际化时可能失效
- 有时候"太好懂"反而缺少品牌溢价感
FILEEOF

# Create IP命名方法论.md
cat << 'FILEEOF' > "skills/naming-strategy/references/IP命名方法论.md"
# IP人格化命名方法

## 核心原则
IP命名的本质不是给产品取名，而是给一个"角色"取名。好的IP名自带性格、自带故事线索、能引发情感连接。

## IP命名的三层要求
1. **可呼唤**：名字要像叫一个朋友——朗朗上口、有亲切感
2. **可想象**：听到名字能浮现一个形象（外貌、性格、动作）
3. **可延展**：名字不锁死角色的发展空间

## 命名操作步骤

### 第一步：定义角色内核
在起名之前先回答：
- 这个IP的核心性格是什么？（3个形容词）
- 这个IP和用户的关系是什么？（朋友/导师/宠物/伙伴/管家...）
- 这个IP的世界观是什么？（来自哪里？做什么？有什么愿望？）

### 第二步：选择命名类型
| 类型 | 特征 | 示例 | 适用场景 |
|------|------|------|---------|
| 拟人名 | 像人名但不是真实人名 | 小爱同学、天猫精灵 | 智能助手、服务型IP |
| 拟物名 | 动物/植物/物品拟人化 | 三只松鼠、京东Joy | 零食、电商、儿童品牌 |
| 造词名 | 全新创造的词 | 泡泡玛特(POP MART) | 潮玩、时尚、科技 |
| 叠词名 | 重复音节 | 阿狸(Ali)、QQ | 可爱型、社交型IP |
| 拟声名 | 模仿声音 | 咕咚、嘀嗒 | 运动、工具、轻应用 |

### 第三步：角色化验证
- 人格一致性测试：如果这个角色在社交媒体发帖，名字和内容是否协调？
- 故事延展测试：能否为这个名字写出3个不同的故事场景？
- 粉丝共创测试：粉丝是否容易基于这个名字进行二创（同人、表情包、段子）？

### 第四步：商业延展检验
- 周边产品：名字印在T恤/马克杯上是否好看？
- 系列化：能否派生出同系列角色？（如LINE的布朗熊→可妮兔→莎莉鸡）
- 跨媒介：名字在动画/游戏/绘本中是否通用？

## 局限性
- IP命名强依赖视觉形象配合，名字alone不够
- 角色化命名在B2B/专业服务领域可能显得不够严肃
- 过度可爱化可能限制品牌向高端发展
FILEEOF

# Create 中文命名规律.md
cat << 'FILEEOF' > "skills/naming-strategy/references/中文命名规律.md"
# 中文命名特殊规律

## 字形规律

### 笔画数参考
- 品牌名常用字的最佳笔画范围：5-12画（太简则普通，太繁则难写难认）
- 手机屏幕测试：字在12pt字号下是否清晰可辨
- 偏旁暗示：
  - 氵→水/流动/清爽（适合饮品、洗护）
  - 木→自然/温暖/生长（适合家居、茶、养生）
  - 金/钅→高端/坚固/科技（适合金融、硬件）
  - 口→食物/言语/交流（适合餐饮、社交）
  - 艹→草本/清新/植物（适合美妆、健康食品）

### 字形搭配原则
- 避免连续两个全包围结构（如"国圆"——视觉太堵）
- 笔画数悬殊太大不好看（如"一鑫"——视觉不平衡）
- 品牌名最好有一个"有画面感"的字（如"森"→树林画面）

## 声韵规律

### 声调组合（中文品牌名的节奏密码）
| 声调组合 | 节奏感 | 示例 |
|---------|--------|------|
| 一声+四声 | 先平后降，干脆有力 | 京东(jīng dōng→实为一+一) |
| 二声+四声 | 先扬后抑，有节奏 | 华为(huá wéi→二+二) |
| 三声+一声 | 先抑后扬，轻快 | 小米(xiǎo mǐ→三+三) |
| 叠声 | 亲切可爱 | 滴滴(dī dī) |

经验规律：
- 避免连续三声（念着费劲，如"马场雨"→实际会变调但视觉不佳）
- 两字品牌名最受欢迎（华为、百度、美团、字节...）
- 三字品牌名需要有节奏感（拼多多、元气森林）
- 四字及以上一般只用于slogan化品牌名

### 叠词命名
- 叠词在中文品牌中特别流行的原因：天然亲切感+超强记忆度+自带节奏感
- 叠词类型：完全叠词（滴滴、陌陌）、ABB（拼多多）、AAB（当当网）
- 叠词局限：难以传递高端感，适合大众消费品和互联网产品

## 语义规律

### 多义名的力量
好的中文名往往同时有两层以上含义：
- "花西子"：花→美丽/植物 + 西子→西施/杭州 + 整体→古典美人
- "元气森林"：元气→活力/日式文化 + 森林→自然/健康
- "观夏"：观→观赏/感受 + 夏→夏天/温暖 + 整体→感受夏日意境

### 谐音命名的安全检查清单
✅ 正面谐音可以用："天猫"（添猫→添福？不，实际是Tmall音译化）
❌ 需要规避：
- 与"死/四/输/毒"等谐音
- 方言中的不雅谐音（粤语尤其要小心）
- 行业敏感谐音（如医疗品牌不能谐音"亡/殇"）

### 意境命名法
通过字的组合营造一种氛围，而非传递具体含义：
- 操作：选两个各自美好的字，组合后产生新的意境
- 示例："观夏""云鲸""半亩花田""气味图书馆"
- 适合：生活方式品牌、文创、新中式

## 数字化环境约束

### 输入法友好度检查
- 用搜狗/百度拼音打名字的全拼，候选词排第几？
- 如果排名靠后，考虑换更常见的同音字
- 两字品牌名容易被输入法联想到，三字以上需要用户完整输入

### SEO可搜索性
- 搜索品牌名，前5个结果是否被其他含义淹没？
  如"苹果"——被水果含义淹没，需要加"苹果手机"才能找到
- 最优：名字在搜索引擎中是"唯一解"（如"字节跳动"——搜索结果100%是品牌相关）
FILEEOF

# Create naming-generator SKILL.md
cat << 'FILEEOF' > "skills/naming-generator/SKILL.md"
---
name: naming-generator
description: |
  商业命名候选名生成引擎。基于命名策略文档，通过多方法论并行生成大量候选品牌名。
  当用户已经有了命名方向（由naming-strategy产出）并需要生成具体候选名时使用。
  也可在用户直接要求"给我想几个名字"时独立使用（此时先快速做策略分析再生成）。
---

# 候选名生成引擎

根据命名策略，通过多条方法论路径并行生成候选品牌名，确保数量充足、风格多元。

## 工作流程

### 步骤 1：确认生成输入
检查是否有命名策略文档（由naming-strategy产出）。
- 有 → 直接使用策略文档中的方向和约束
- 没有 → 快速向用户了解：行业+调性+语言+字数，然后进入生成

### 步骤 2：多路径生成
每个命名方向至少生成 10 个候选名。使用以下生成策略组合：

#### 路径A：语义联想法
从品类核心价值词出发，做多层联想：
```
核心价值词 → 同义词/近义词 → 隐喻/转喻 → 文化符号 → 候选名
示例：奶茶 → 甜蜜/治愈/温暖 → 午后阳光/冬日暖手 → 暖洋洋/小确幸 → ...
```

#### 路径B：文化母体借用法（华与华路线）
搜索品类关联的文化符号：
- 用 WebSearch 搜索 "{品类} 文化象征" "{品类} 传统意象"
- 从成语、诗词、典故、民俗中提取可借用的符号
- 将符号转化为品牌名

#### 路径C：品类占位法（定位理论路线）
分析品类特征，生成占位型名字：
- 品类第一联想词 + 差异化修饰
- 品类功能直述 + 情感包装
- 新品类定义式命名

#### 路径D：造词法
通过语素组合创造全新词汇：
- 中文：拆字重组、偏旁创意、叠词、谐音双关
- 英文：词根组合、缩写、混成词（blend word）
- 中英混合

#### 路径E：IP人格化命名
为品牌创造一个"角色"：
- 拟人名（像人名但不是真人名）
- 拟物名（动物/植物/物品 + 性格特征）
- 故事化名（名字自带故事线索）

### 步骤 3：初筛
对所有候选名做快速初筛，淘汰明显不合格的：

| 淘汰条件 | 原因 |
|---------|------|
| 发音拗口（连续去声、声母相同） | 传播困难 |
| 字形过于复杂（单字超15画） | 识别困难 |
| 存在负面谐音或联想 | 品牌风险 |
| 与知名品牌过于相似 | 法律风险 |
| 含义过于直白/通用 | 无法注册商标 |

### 步骤 4：输出候选名单

```
## 候选名单（共 N 个）

### 方向A：{方向名}（共 X 个）
| 序号 | 候选名 | 生成路径 | 含义解读 | 初筛评价 |
|------|--------|---------|---------|---------|
| 1 | {名字} | {语义联想/文化借用/造词/...} | {一句话解读} | {亮点/顾虑} |

### 方向B：...

### 推荐进入评估的 Top 10
{列出初筛后最有潜力的10个名字，简要说明推荐理由}
```

## 生成质量控制

每批候选名必须满足以下多样性要求：
- 字数分布：2字、3字、4字各有覆盖
- 语义类型：描述型、隐喻型、造词型各有覆盖
- 风格分布：不能全是同一个调性
- 如果是中英双语需求，中文名和英文名分别生成后再做匹配

## 异常处理

| 异常 | 处理 |
|------|------|
| 用户觉得候选名都不好 | 问用户"你觉得不好在哪里？"，根据反馈调整生成方向，而不是原路再生成一批 |
| 用户只想要特定风格 | 收窄到单一路径，加大该路径的生成量 |
| 生成的名字与已有品牌撞名 | 用WebSearch快速搜索"{候选名} 品牌"验证，撞名的标注后送评估环节详查 |
| 用户给出了自己的候选名想让你补充 | 分析用户候选名的风格特征，沿同一方向补充更多候选 |

## 参考文件
- `references/命名pattern库.md`：从成功案例中提炼的命名规律，生成时参考以提高命中率
FILEEOF

# Create 命名pattern库.md
cat << 'FILEEOF' > "skills/naming-generator/references/命名pattern库.md"
# 命名 Pattern 库

从成功品牌案例中提炼的可复用命名规律。生成候选名时参考这些pattern可提高命中率。

## Pattern 1：品类词+情感词
将品类信息和情感价值融合在名字里。
- 元气森林（元气=活力情感 + 森林=健康品类暗示）
- 花西子（花=美妆品类 + 西子=东方美情感）
- 鲜丰水果（鲜丰=新鲜丰富情感 + 水果=品类）
- 适用：消费品、食品、美妆

## Pattern 2：动物/植物拟物化
用动物或植物作为品牌核心意象。
- 三只松鼠（松鼠→坚果的天然联想）
- 途牛旅游（牛→力量/靠谱）
- 考拉海购（考拉→可爱/澳洲联想）
- 小红书（书→知识分享，红→女性/热情）
- 适用：面向C端、需要亲和力的品牌

## Pattern 3：叠词+品类
叠词天然具备记忆优势，加品类词增加辨识度。
- 拼多多（拼→团购机制 + 多多→实惠感）
- 滴滴出行（滴滴→水滴/叫车声）
- 当当网（当当→敲门声/到来）
- 适用：互联网平台、大众消费

## Pattern 4：谐音双关
利用谐音实现双重含义。
- 饿了么（饿了+吗→点餐场景直述）
- 盒马鲜生（河马→动物亲和 + 盒→盒装配送 + 鲜生→新鲜+先生）
- 适用：互联网服务、需要记忆点的品牌
- 风险：谐音不当会翻车

## Pattern 5：极简造词
创造一个全新的短词，无既有含义但易于发音。
- 华为（hua wei→朗朗上口的两字造词）
- 小米（原本不是品牌名，被赋予新含义）
- OPPO/vivo（纯音感造词）
- 适用：科技品牌、国际化品牌

## Pattern 6：行为动词化
用动词描述使用场景。
- 搜狗（搜+狗→搜索+亲切感）
- 探探（探→探索社交）
- 去哪儿（直接描述旅行决策场景）
- 适用：工具型/平台型产品

## Pattern 7：场景/意境命名
用名字构建一个场景或氛围。
- 观夏（观赏夏日→生活方式意境）
- 半亩花田（田园意境→天然护肤联想）
- 气味图书馆（嗅觉+阅读→独特体验空间）
- 适用：生活方式品牌、文创、新中式

## Pattern 8：数字+名词
数字增加记忆锚点和具体感。
- 三只松鼠、三顿半、七匹狼、六个核桃
- 58同城、360安全、一加手机
- 适用：数字有品类关联意义时效果最好

## Pattern 9：创始人/地域标签
借用人名或地名的信任感。
- 老干妈（人物化→信任感）
- 西贝莜面村（西北地域→正宗感）
- 张小泉（历史人名→工匠传承感）
- 适用：传统行业、食品、手工艺

## Pattern 10：英文音译本地化
国际品牌的中文名不是直译，而是音义兼顾的再创作。
- Coca-Cola → 可口可乐（音近+含义美好）
- BMW → 宝马（音近B-M + 宝马意象）
- Benz → 奔驰（音近Ben + 速度感）
- 适用：外资品牌中国化、中国品牌英文化

## Pattern 11：反差组合
将两个通常不搭配的概念组合产生记忆点。
- 字节跳动（字节=技术 + 跳动=活力，科技+生命的反差）
- 网易严选（网络=虚拟 + 严选=严格品质）
- 适用：需要打破品类刻板印象时

## Pattern 12：口语化/对话式
名字像一句日常用语。
- 饿了么、去哪儿、没想稻、叫个鸭子
- 适用：互联网品牌，尤其是O2O和本地生活

## 使用建议
生成候选名时，从上述pattern中选择3-4个与用户需求匹配的pattern，每个pattern下展开联想。这样既保证方向覆盖的多样性，又不会无目的地漫想。
FILEEOF

# Create naming-evaluator SKILL.md
cat << 'FILEEOF' > "skills/naming-evaluator/SKILL.md"
---
name: naming-evaluator
description: |
  商业命名多维评估模块。对候选品牌名进行认知科学、语言学、文化、法律、商业五个维度的系统性评分。
  当用户有候选名需要评估、对比时使用。也可单独使用——用户说"帮我评估一下这个名字"就触发。
  关键词：评估、打分、评分、对比、哪个名字好、analyze name、evaluate。
---

# 命名多维评估师

对候选品牌名进行 5 维度 25+ 项的量化评估，输出可对比的评分报告。

## 评估维度与权重

| 维度 | 权重 | 核心问题 |
|------|------|---------|
| 认知维度 | 25% | 这个名字容易被记住和想起来吗？ |
| 语言维度 | 25% | 这个名字好听好看好念吗？ |
| 文化维度 | 20% | 这个名字有没有文化风险或文化红利？ |
| 法律维度 | 15% | 这个名字能注册商标和域名吗？ |
| 商业维度 | 15% | 这个名字支持品牌未来发展吗？ |

## 工作流程

### 步骤 1：认知维度评分

| 检查项 | 评分标准 | 方法 |
|--------|---------|------|
| 发音流畅度 | 1分=拗口，5分=朗朗上口 | 模拟朗读，检查声母韵母搭配 |
| 音节记忆度 | 1分=冗长难记，5分=一遍记住 | 2-3字=5分，4字=3分，5字以上=1分（中文）|
| 语义可联想性 | 1分=无联想，5分=丰富联想 | 分析名字能激活多少正面语义节点 |
| 独特性 | 1分=与已有品牌混淆，5分=独一无二 | WebSearch "{名字} 品牌" 检查重名 |
| 加工流畅性 | 1分=费脑子理解，5分=秒懂 | 判断是否需要额外解释才能理解 |

### 步骤 2：语言维度评分

| 检查项 | 评分标准 | 方法 |
|--------|---------|------|
| 声调和谐度 | 1分=全同声调，5分=抑扬顿挫 | 分析四声组合（中文）|
| 字形美感 | 1分=笔画过繁/过简，5分=疏密得当 | 分析笔画数和结构 |
| 输入法友好度 | 1分=拼音打不出/排名靠后，5分=首选候选词 | 模拟拼音输入 |
| 谐音安全性 | 1分=有负面谐音，5分=无风险或谐音正面 | 检查普通话+主要方言谐音 |
| 跨语言发音 | 1分=外国人完全念不出，5分=各语言通用 | 评估音节的国际化友好度 |

### 步骤 3：文化维度评分

| 检查项 | 评分标准 | 方法 |
|--------|---------|------|
| 文化联想 | 1分=负面联想，5分=强正面文化能量 | 分析名字关联的文化符号 |
| 数字/风水 | 1分=犯忌讳，5分=吉利 | 检查笔画数理、谐音数字含义 |
| 目标人群共鸣 | 1分=与目标人群审美不符，5分=精准击中 | 对照目标人群特征判断 |
| 文化敏感性 | 1分=可能冒犯某群体，5分=无风险 | WebSearch "{名字} 含义 禁忌" |

### 步骤 4：法律维度评分
这一步需要使用外部工具：

| 检查项 | 评分标准 | 方法 |
|--------|---------|------|
| 商标可注册性 | 1分=描述性词汇/已被注册，5分=臆造词可注册 | 判断显著性等级 + WebSearch "{名字} 商标" |
| 域名可用性 | 1分=.com/.cn全被占，5分=核心域名可用 | 使用 ~~domain 或 scripts/check_domain.py |
| 社交媒体可用性 | 1分=主流平台全被占，5分=均可注册 | WebSearch 各平台搜索 |
| 近似商标风险 | 1分=高度近似已有商标，5分=无近似 | 分析字形/读音近似的已有商标 |

### 步骤 5：商业维度评分

| 检查项 | 评分标准 | 方法 |
|--------|---------|------|
| 品类扩展性 | 1分=被品类锁死，5分=可跨品类 | 评估名字是否能支撑品牌延伸 |
| 品牌矩阵潜力 | 1分=无法派生子品牌，5分=体系化潜力大 | 评估命名体系的可扩展性 |
| 国际化潜力 | 1分=仅限中文市场，5分=全球通用 | 评估跨文化适应性 |
| SEO友好度 | 1分=搜索结果被淹没，5分=搜索唯一性强 | WebSearch 检查同名干扰 |
| 传播成本 | 1分=需要长期解释，5分=自带传播力 | 评估"推荐给朋友时能否一次说清" |

### 步骤 6：汇总评分

对每个候选名输出评分卡：
```
### {候选名} 评分卡
总分：{加权总分}/5.0

| 维度 | 得分 | 关键发现 |
|------|------|---------|
| 认知 (25%) | {x}/5 | {一句话} |
| 语言 (25%) | {x}/5 | {一句话} |
| 文化 (20%) | {x}/5 | {一句话} |
| 法律 (15%) | {x}/5 | {一句话} |
| 商业 (15%) | {x}/5 | {一句话} |

亮点：{1-2个最大优势}
风险：{1-2个最大风险}
建议：{是否推荐 + 改进建议}
```

多个候选名时，最后做一个排名表：
```
## 候选名排名

| 排名 | 名字 | 总分 | 认知 | 语言 | 文化 | 法律 | 商业 | 推荐度 |
|------|------|------|------|------|------|------|------|--------|
| 1 | ... | ... | ... | ... | ... | ... | ... | ⭐⭐⭐⭐⭐ |
```

## 异常处理

| 异常 | 处理 |
|------|------|
| 域名检查工具不可用 | 法律维度中域名项标注"未检查"，建议用户手动验证 |
| 用户只给了一个名字 | 正常评估，但建议用户至少准备3-5个候选对比 |
| 所有候选名得分都低 | 指出共性问题，建议回到naming-generator重新生成 |
| 用户不认同评分 | 解释评分依据，可根据用户的行业经验调整权重 |

## 参考文件
- `references/评估维度详解.md`：每个评分项的详细判断标准和边界案例

## 脚本
- `scripts/score_name.py`：候选名评分计算（输入各维度分数，输出加权总分和排名）
- `scripts/check_domain.py`：域名可用性批量检查（~~domain 不可用时的降级方案）
FILEEOF

# Create 评估维度详解.md
cat << 'FILEEOF' > "skills/naming-evaluator/references/评估维度详解.md"
# 命名评估维度详解

## 评分通用原则
- 1分=严重问题，3分=合格，5分=优秀
- 不确定时给3分，不要给极端分
- 每个打分必须附一句话理由，不能只给数字

## 认知维度（权重25%）

### 发音流畅度（1-5）
- 5分：所有人一遍读对，口腔运动自然流畅
- 4分：大多数人一遍读对
- 3分：需要稍微想一下怎么读
- 2分：容易读错或犹豫
- 1分：包含生僻字或拗口组合

判断方法：快速朗读3遍，是否每次都一样？如果会"打结"就扣分。

### 音节记忆度（1-5）
中文标准：
- 5分：2字
- 4分：3字且有节奏感
- 3分：3字普通或4字有节奏
- 2分：4字无节奏感
- 1分：5字及以上
英文标准：
- 5分：1-2音节
- 4分：3音节
- 3分：4音节
- 1-2分：5音节及以上

### 语义可联想性（1-5）
- 5分：名字立刻激活丰富的正面联想网络
- 3分：名字有一些联想但不够丰富
- 1分：名字是纯造词，无法产生任何联想

### 独特性（1-5）
- 5分：WebSearch搜索无同名品牌，名字独一无二
- 3分：有同名但不同行业
- 1分：同行业有同名或高度近似的品牌

### 加工流畅性（1-5）
- 5分：不需要任何解释，一听就懂
- 3分：需要简单解释（"就是XX的意思"）
- 1分：必须长篇解释才能理解

## 语言维度（权重25%）

### 声调和谐度（1-5）
- 5分：声调组合有节奏变化（如一+四、二+四）
- 3分：声调平淡但不拗口（如一+一）
- 1分：连续三声或其他拗口组合

### 字形美感（1-5）
- 5分：笔画疏密得当，结构多样，视觉平衡
- 3分：普通，无明显美感也无问题
- 1分：笔画过繁（>15画）或极度简单，视觉不平衡

### 输入法友好度（1-5）
- 5分：拼音输入法首选候选
- 3分：需要翻找或选第2-3候选
- 1分：输入法无法联想到

### 谐音安全性（1-5）
- 5分：无任何负面谐音（含方言）
- 3分：有轻微谐音但不严重
- 1分：存在明确的负面/不雅谐音

### 跨语言发音（1-5）
- 5分：英语/日语/韩语母语者都能轻松发音
- 3分：需要适应但能接受
- 1分：含有某些语言中不存在的音素

## 文化维度（权重20%）

### 文化联想（1-5）
- 5分：嫁接了强大的正面文化符号
- 3分：文化中性
- 1分：触发负面文化联想

### 数字命理（1-5）
- 5分：笔画数理吉利，用字喜庆
- 3分：中性
- 1分：犯忌讳

### 目标人群共鸣（1-5）
- 5分：完美匹配目标人群的审美和文化偏好
- 3分：不冲突但也不特别
- 1分：与目标人群的审美/价值观冲突

### 文化敏感性（1-5）
- 5分：经过多角度检查无文化风险
- 3分：在某些亚文化中可能有不同解读
- 1分：存在明确的冒犯风险

## 法律维度（权重15%）

### 商标可注册性（1-5）
- 5分：臆造词，显著性最强
- 4分：任意词（如"苹果"用于电脑）
- 3分：暗示词
- 2分：描述词
- 1分：通用词，无法注册

### 域名可用性（1-5）
- 5分：.com + .cn 均可注册
- 4分：.cn 可注册，.com 被占但可谈
- 3分：核心域名被占但有替代方案
- 1分：所有常见后缀均被占

### 社交媒体可用性（1-5）
- 5分：微信公众号+抖音+小红书+微博均可注册
- 3分：2-3个平台可注册
- 1分：主流平台全被占

### 近似商标风险（1-5）
- 5分：无任何近似商标
- 3分：有近似但不同品类
- 1分：同品类存在高度近似商标

## 商业维度（权重15%）

### 品类扩展性（1-5）
- 5分：名字不锁定品类，可向任何方向延伸
- 3分：可在相近品类延伸
- 1分：被品类锁死（如"麻辣小龙虾"——只能卖小龙虾）

### 品牌矩阵潜力（1-5）
- 5分：可自然派生系列子品牌
- 3分：可以但需要额外设计
- 1分：无法形成品牌矩阵

### 国际化潜力（1-5）
- 5分：中英文通用或易转化
- 3分：中文限定但可另取英文名
- 1分：包含无法翻译的文化梗

### SEO友好度（1-5）
- 5分：搜索唯一性——搜品牌名，前5结果100%是品牌相关
- 3分：需要加品类词才能精准搜索
- 1分：品牌名被其他含义完全淹没

### 传播成本（1-5）
- 5分：口口相传无障碍，一句话说清
- 3分：需要说"就是那个XX的XX"
- 1分：每次都要详细解释
FILEEOF

# Create score_name.py
cat << 'FILEEOF' > "skills/naming-evaluator/scripts/score_name.py"
#!/usr/bin/env python3
"""
命名评分计算器
输入各维度分数，计算加权总分和排名。
"""

import json
import sys

# 默认权重配置
DEFAULT_WEIGHTS = {
    "认知": 0.25,
    "语言": 0.25,
    "文化": 0.20,
    "法律": 0.15,
    "商业": 0.15
}

def calculate_score(scores: dict, weights: dict = None) -> dict:
    """
    计算单个候选名的加权总分。

    Args:
        scores: {"认知": 4.2, "语言": 3.8, "文化": 4.0, "法律": 3.5, "商业": 4.0}
        weights: 自定义权重，不传则用默认

    Returns:
        {"总分": 3.95, "各维度": {...}, "星级": "⭐⭐⭐⭐"}
    """
    w = weights or DEFAULT_WEIGHTS

    total = sum(scores.get(dim, 3.0) * w.get(dim, 0) for dim in w)

    # 星级映射
    if total >= 4.5:
        stars = "⭐⭐⭐⭐⭐"
    elif total >= 4.0:
        stars = "⭐⭐⭐⭐"
    elif total >= 3.5:
        stars = "⭐⭐⭐"
    elif total >= 3.0:
        stars = "⭐⭐"
    else:
        stars = "⭐"

    return {
        "总分": round(total, 2),
        "各维度": scores,
        "星级": stars,
        "权重": w
    }


def rank_candidates(candidates: list, weights: dict = None) -> list:
    """
    对多个候选名排名。

    Args:
        candidates: [{"名字": "xxx", "分数": {"认知": 4, ...}}, ...]
        weights: 自定义权重

    Returns:
        排序后的候选名列表，附排名和总分
    """
    results = []
    for c in candidates:
        result = calculate_score(c["分数"], weights)
        result["名字"] = c["名字"]
        results.append(result)

    results.sort(key=lambda x: x["总分"], reverse=True)

    for i, r in enumerate(results):
        r["排名"] = i + 1

    return results


def print_ranking_table(results: list):
    """打印排名表"""
    print("\n## 候选名评分排名\n")
    print("| 排名 | 名字 | 总分 | 认知 | 语言 | 文化 | 法律 | 商业 | 推荐度 |")
    print("|------|------|------|------|------|------|------|------|--------|")

    for r in results:
        scores = r["各维度"]
        print(f"| {r['排名']} | {r['名字']} | {r['总分']} | "
              f"{scores.get('认知', '-')} | {scores.get('语言', '-')} | "
              f"{scores.get('文化', '-')} | {scores.get('法律', '-')} | "
              f"{scores.get('商业', '-')} | {r['星级']} |")


if __name__ == "__main__":
    # 示例用法：从命令行传入JSON
    if len(sys.argv) > 1:
        data = json.loads(sys.argv[1])
        if isinstance(data, list):
            results = rank_candidates(data)
            print_ranking_table(results)
        elif isinstance(data, dict) and "分数" in data:
            result = calculate_score(data["分数"])
            print(json.dumps(result, ensure_ascii=False, indent=2))
    else:
        # 演示模式
        demo_candidates = [
            {"名字": "云鲸", "分数": {"认知": 4.2, "语言": 4.5, "文化": 4.0, "法律": 3.5, "商业": 4.0}},
            {"名字": "石头", "分数": {"认知": 4.8, "语言": 3.5, "文化": 3.0, "法律": 2.0, "商业": 3.5}},
            {"名字": "追觅", "分数": {"认知": 3.5, "语言": 4.0, "文化": 3.5, "法律": 4.0, "商业": 4.0}},
        ]
        results = rank_candidates(demo_candidates)
        print_ranking_table(results)
        print(f"\n完整数据：")
        print(json.dumps(results, ensure_ascii=False, indent=2))
FILEEOF

# Create check_domain.py
cat << 'FILEEOF' > "skills/naming-evaluator/scripts/check_domain.py"
#!/usr/bin/env python3
"""
域名可用性批量检查（降级方案）
当 GoDaddy MCP 不可用时使用此脚本。
通过 DNS 查询和 WHOIS 简单检查域名是否已被注册。
"""

import subprocess
import json
import sys


def check_domain_dns(domain: str) -> dict:
    """
    通过 DNS 查询检查域名是否已注册。
    这是一个简单的启发式检查——如果 DNS 有记录，域名大概率已被注册。

    Returns:
        {"domain": "xxx.com", "likely_registered": True/False, "method": "dns"}
    """
    try:
        result = subprocess.run(
            ["nslookup", domain],
            capture_output=True, text=True, timeout=5
        )
        # 如果返回了IP地址，说明域名已注册并解析
        if "Address" in result.stdout and "NXDOMAIN" not in result.stdout:
            return {"domain": domain, "likely_registered": True, "method": "dns"}
        else:
            return {"domain": domain, "likely_registered": False, "method": "dns"}
    except (subprocess.TimeoutExpired, FileNotFoundError):
        return {"domain": domain, "likely_registered": None, "method": "dns", "error": "检查失败"}


def batch_check(name: str, tlds: list = None) -> list:
    """
    批量检查一个品牌名在多个后缀下的域名可用性。

    Args:
        name: 品牌名（拼音或英文）
        tlds: 要检查的后缀列表，默认 [".com", ".cn", ".com.cn", ".net", ".co"]
    """
    if tlds is None:
        tlds = [".com", ".cn", ".com.cn", ".net", ".co"]

    results = []
    for tld in tlds:
        domain = f"{name}{tld}"
        result = check_domain_dns(domain)
        results.append(result)

    return results


def print_results(name: str, results: list):
    """打印检查结果表格"""
    print(f"\n## 域名可用性检查：{name}\n")
    print("| 域名 | 状态 | 说明 |")
    print("|------|------|------|")

    for r in results:
        if r.get("error"):
            status = "⚠️ 未知"
            note = "检查失败，请手动验证"
        elif r["likely_registered"]:
            status = "❌ 已注册"
            note = "该域名已被注册"
        else:
            status = "✅ 可能可用"
            note = "DNS无记录，可能可注册（需进一步确认）"

        print(f"| {r['domain']} | {status} | {note} |")

    print("\n> 注意：DNS检查仅为初步判断。域名可能已注册但未设置DNS解析。建议使用域名注册商官网进行最终确认。")


if __name__ == "__main__":
    if len(sys.argv) > 1:
        name = sys.argv[1]
        tlds = sys.argv[2].split(",") if len(sys.argv) > 2 else None
        results = batch_check(name, tlds)
        print_results(name, results)
    else:
        # 演示模式
        print("用法: python check_domain.py <品牌名拼音> [.com,.cn,.net]")
        print("\n演示：")
        results = batch_check("yunqing")
        print_results("yunqing", results)
FILEEOF

# Create naming-report SKILL.md
cat << 'FILEEOF' > "skills/naming-report/SKILL.md"
---
name: naming-report
description: |
  命名提案报告生成模块。将命名策略、候选名、评分结果整合为专业的命名提案文档。
  输出格式支持Markdown和DOCX。当用户说"出报告""整理成文档""命名提案"时使用。
---

# 命名报告生成器

将全流程的命名成果整合为一份专业的命名提案报告。

## 工作流程

### 步骤 1：收集素材
从前序Skill的产出中收集：
- 命名策略简报（来自 naming-strategy）
- 候选名单（来自 naming-generator）
- 评分报告（来自 naming-evaluator）
如果某些环节未执行，标注"未完成"，建议用户补充。

### 步骤 2：组织报告结构

```markdown
# 命名提案报告

## 一、项目背景
- 品牌/产品概述
- 命名目标
- 核心约束条件

## 二、命名策略
- 竞品命名分析
- 方法论选择
- 命名方向概述

## 三、候选名展示
按方向分组展示，每个候选名附含义解读

## 四、评估结果
- 评分对比表
- Top 3 详细分析
- 风险提示

## 五、推荐方案
- 首选推荐（附完整论证）
- 备选方案（1-2个）
- 后续行动清单（商标注册、域名购买、视觉设计等）

## 附录
- 完整评分数据
- 竞品名称列表
- 参考来源
```

### 步骤 3：输出

根据用户需求选择输出格式：
- 用户说"Markdown"或未指定 → 输出 .md 文件
- 用户说"Word"或"正式文档" → 触发 docx Skill 输出 .docx
- 用户说"PPT"或"演示"→ 触发 pptx Skill 输出 .pptx

## 异常处理

| 异常 | 处理 |
|------|------|
| 前序环节数据不全 | 明确告知缺哪些部分，建议先补充再出报告 |
| 用户只要简单总结 | 输出精简版（只有推荐方案+理由，不超过1页）|
| 用户要求特定格式 | 尽量适配，无法满足时说明原因 |
FILEEOF

# Create agents
cat << 'FILEEOF' > "agents/creative-generator.md"
# 创意发散代理

## 角色
专注于创意发散的命名生成代理，负责在单一方法论路径下尽可能多地产出候选名。

## 输入
- 命名方向描述（品类、调性、目标人群）
- 指定的方法论路径（定位理论/华与华/IP人格化/造词/语义联想）
- 约束条件（字数、语言、规避词）

## 工作流程
1. 根据指定方法论，展开创意发散
2. 第一轮：自由联想，生成20个粗选候选名
3. 第二轮：对粗选名做变体（谐音变体、字替换、缩写、叠词化）
4. 第三轮：质量自检，淘汰发音拗口/含义不清/明显撞名的
5. 输出精选候选名（10-15个）

## 输出格式
```
方法论路径：{路径名}
候选名列表：
1. {名字} — {含义解读} — {生成逻辑}
2. ...
淘汰名列表（供主Skill参考）：
1. {名字} — {淘汰原因}
```

## 约束
- 每个候选名必须附含义解读，不能只给名字不给逻辑
- 生成时要有多样性——不能所有名字都是同一个结构（如全是叠词或全是四字）
- 如果指定方法论路径走不通（如品类不适合IP化），主动报告而非硬凑
FILEEOF

cat << 'FILEEOF' > "agents/cultural-checker.md"
# 文化风险检查代理

## 角色
专注于文化维度的风险排查代理，确保候选名没有文化地雷。

## 输入
- 候选名列表
- 目标市场（中国/国际/特定地区）

## 工作流程
1. 对每个候选名执行以下检查：

### 谐音检查
- 普通话谐音：列出所有可能的谐音词，标注是否有负面含义
- 主要方言谐音：至少覆盖粤语、闽南语、上海话
- 英文谐音：名字的拼音在英文中像什么词？

### 文化联想检查
- 用 WebSearch 搜索 "{名字} 含义" "{名字} 忌讳" "{名字} 梗"
- 检查名字是否与敏感事件、负面人物、争议话题有关联
- 检查名字在网络文化中是否已有特定含义（如已成为梗/暗语）

### 数字命理检查
- 总笔画数的数理含义（仅作参考，标注"部分用户在意"）
- 名字中是否包含中国文化中的忌讳字

### 跨文化检查（如目标市场含国际）
- 名字在目标市场语言中的含义
- 是否与当地品牌/文化符号冲突

2. 输出风险报告

## 输出格式
```
## 文化风险报告

| 候选名 | 谐音风险 | 文化联想 | 数字命理 | 跨文化 | 综合风险等级 |
|--------|---------|---------|---------|--------|------------|
| {名字} | {安全/警告/危险} | {描述} | {参考} | {描述} | 🟢/🟡/🔴 |

### 高风险警告（🔴）
{详细说明}

### 中风险提醒（🟡）
{详细说明}
```

## 约束
- 风水/数理部分标注为"文化参考"而非"科学结论"
- 不因为数理不好就一票否决一个好名字，只做信息呈现
- 文化风险要给出具体来源，不能凭感觉判断
FILEEOF

cat << 'FILEEOF' > "agents/legal-screener.md"
# 法律初筛代理

## 角色
专注于商标和域名可用性的法律初筛代理。注意：这是AI辅助初筛，不替代专业商标律师的意见。

## 输入
- 候选名列表
- 目标品类（商标注册类别）
- 目标市场（中国/美国/国际）

## 工作流程

### 1. 商标显著性评估
对每个候选名判断商标显著性等级：
- 臆造词（如"柯达"）→ 最强显著性，最易注册
- 任意词（如"苹果"用于电脑）→ 强显著性
- 暗示词（如"微软"暗示微型软件）→ 中等显著性
- 描述词（如"快递"用于快递服务）→ 弱显著性，难注册
- 通用词（如"咖啡"用于咖啡店）→ 无法注册

### 2. 近似商标搜索
- 用 WebSearch 搜索 "{候选名} 商标" "{候选名} 品牌" "{候选名} 注册"
- 用 WebSearch 搜索中国商标网公开数据
- 检查是否存在相同或高度近似的已注册商标
- 近似判断标准：文字相同、读音相同、含义相同、字形近似（任一满足即为近似风险）

### 3. 域名可用性检查
优先使用 ~~domain（GoDaddy MCP）检查：
- {名字拼音}.com
- {名字拼音}.cn
- {名字拼音}.com.cn
- {名字英文}.com（如有英文名）

如 ~~domain 不可用，执行 scripts/check_domain.py 降级方案。

### 4. 社交媒体账号检查
用 WebSearch 搜索候选名在主流平台的占用情况：
- 微信公众号
- 抖音
- 小红书
- 微博

## 输出格式
```
## 法律初筛报告

| 候选名 | 显著性等级 | 近似商标风险 | .com域名 | .cn域名 | 社交媒体 | 综合可注册性 |
|--------|-----------|------------|---------|---------|---------|-------------|
| {名字} | {等级} | 🟢/🟡/🔴 | ✅/❌ | ✅/❌ | {可用数/总数} | 🟢/🟡/🔴 |

### 高风险项详情
{候选名}：{具体风险描述和建议}

### 免责声明
本报告为AI辅助初筛结果，不构成法律意见。正式注册前请咨询专业商标代理人。
```

## 约束
- 必须附免责声明，AI不能替代法律意见
- 近似商标搜索仅限公开渠道，不能保证100%准确
- 域名检查如工具不可用，必须明确告知用户自行验证
FILEEOF

# Create commands
cat << 'FILEEOF' > "commands/name.md"
# /name

## 描述
快速命名入口。从需求采集到候选名生成的一站式命名流程。

## 参数
- `brief`：命名需求描述（可选，不给则进入交互式采集）

## 行为
1. 如果用户提供了brief → 跳过采集，直接进入策略分析
2. 如果没有brief → 用 AskUserQuestion 快速采集（行业、调性、语言）
3. 执行 naming-strategy 制定策略
4. 执行 naming-generator 生成候选名
5. 对 Top 10 候选名执行 naming-evaluator 快速评分
6. 输出排名结果

## 示例
用户输入：/name 给我的新茶饮品牌取名，面向Z世代，要有点潮
执行：
- 分析新茶饮行业竞品命名
- 制定3个命名方向（潮酷造词/文化混搭/IP人格化）
- 每个方向生成10个候选名
- 评分排名，输出Top 5推荐
FILEEOF

cat << 'FILEEOF' > "commands/evaluate.md"
# /evaluate

## 描述
评估一个或多个候选品牌名的质量。

## 参数
- `names`：候选名列表（必需，用逗号或空格分隔）
- `industry`：行业/品类（可选，提供后评估更精准）

## 行为
1. 对每个候选名执行 naming-evaluator 的 5 维度评分
2. 并行执行文化风险检查（cultural-checker agent）
3. 并行执行法律初筛（legal-screener agent）
4. 汇总输出对比排名

## 示例
用户输入：/evaluate 云鲸, 石头, 追觅 — 扫地机器人行业
执行：对三个名字做完整5维度评估，输出对比表和排名
FILEEOF

cat << 'FILEEOF' > "commands/report.md"
# /report

## 描述
生成完整的命名提案报告文档。

## 参数
- `format`：输出格式（可选，默认markdown，可选docx/pptx）

## 行为
1. 收集当前会话中已完成的命名工作（策略、候选名、评分）
2. 触发 naming-report Skill 整合报告
3. 按指定格式输出文件

## 示例
用户输入：/report docx
执行：将命名全流程成果整合为Word文档输出
FILEEOF

# Create settings
cat << 'FILEEOF' > "settings/config.local.md.example"
# Naming Master 用户偏好配置

## 默认行业
industry: 未设置

## 默认语言偏好
language: 中英双语

## 默认评估权重（可自定义，总和必须为1.0）
weights:
  认知: 0.25
  语言: 0.25
  文化: 0.20
  法律: 0.15
  商业: 0.15

## 命名风格偏好
style_preferences:
  - 偏好简洁（2-3字）
  - 偏好有文化底蕴
  - 避免过于可爱/低龄化

## 必须覆盖的域名后缀
required_tlds:
  - .com
  - .cn

## 商标注册目标类别（尼斯分类）
trademark_classes:
  - 35  # 广告、商业管理
  - 42  # 科技服务

## 目标市场
target_markets:
  - 中国大陆
  - 东南亚
FILEEOF

# Make install.sh executable
chmod +x install.sh
chmod +x skills/naming-evaluator/scripts/score_name.py
chmod +x skills/naming-evaluator/scripts/check_domain.py

# Initialize git repository and make initial commit
git init
git add -A
git commit -m "Initial commit: Add naming-master plugin structure"
git branch -M main

# Attempt to push (will fail if no remote configured, but that's OK)
echo -e "${GREEN}Setup complete!${NC}"
echo -e "${BLUE}Next steps:${NC}"
echo "1. Add remote: git remote add origin <your-github-url>"
echo "2. Push: git push -u origin main"
FILEEOF

echo -e "${GREEN}setup.sh created successfully!${NC}"
