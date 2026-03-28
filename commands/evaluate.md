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
