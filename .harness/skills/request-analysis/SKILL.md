# 需求分析 Skill

## 触发场景
用户提出新需求时加载此 Skill

## 工作流程
1. 理解需求意图 — 区分表面需求和真实需求
2. 识别边界条件 — 正常流 + 异常流 + 边界值
3. 澄清歧义 — 对不明确的需求列出 [UNCERTAIN] 项
4. 定义验收标准 — 每条需求必须有可验证的验收条件
5. 产出 spec.md — 包含需求描述、验收标准、边界条件、[UNCERTAIN] 项
6. 产出 tasks.md — 包含任务拆分、依赖关系、预估复杂度

## 产出物
- .harness/changes/{类型}-{名称}-{日期}/request_analysis/spec.md
- .harness/changes/{类型}-{名称}-{日期}/request_analysis/tasks.md

## 质量门禁
- spec.md 包含 ## 验收标准 章节
- tasks.md 每个任务有明确的输入输出
- [UNCERTAIN] 项已列出或确认无歧义
