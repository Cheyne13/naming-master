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
