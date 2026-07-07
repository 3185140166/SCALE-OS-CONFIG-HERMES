# 专家评审 Skill

## 触发场景
评审阶段加载此 Skill（与编码 Agent 分离）

## 两种评审循环

### 计划评审 (Plan Review)
审查对象：spec.md + tasks.md
检查维度：
- 需求理解是否完整
- 验收标准是否可验证
- 任务拆分是否合理
- 依赖关系是否识别
- 风险是否标注

### 执行评审 (Execution Review)
审查对象：编码实现
检查维度：
- 是否满足 spec.md 中的验收标准
- 是否遵循编码规范
- 是否覆盖边界条件
- 是否有潜在的线上风险

## 评审意见格式
每条意见必须包含：
1. 问题描述 — 具体指出现有问题
2. 修改建议 — 给出明确的修改方向
3. 优先级 — MUST FIX / LOW / INFO

## 评审结论
- APPROVED: 所有 MUST FIX 已解决，可进入下一阶段
- REVISION REQUIRED: 存在 MUST FIX 项，必须修改后重新评审

## 迭代上限
- 需求评审：最多 3 轮
- 编码/测试评审：最多 2 轮
- 超出上限升级到人工决策

## 核心原则
将做事的 Agent 和评判的 Agent 分开，是一个强有力的杠杆。
—— Anthropic

## 产出物
- .harness/changes/*/review/*_review_v{N}.md
