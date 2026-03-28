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
