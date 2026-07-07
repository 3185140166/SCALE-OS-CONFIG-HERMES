# 分层编码 Skill

## 触发场景
需求评审 APPROVED 后加载此 Skill

## 工作流程
1. 读取 spec.md 和 tasks.md — 确认实现范围
2. 读取编码规范 — 确认约束条件
3. 按层实现 — Controller → Service → Domain → DAO → Adapter
4. 每层实现后运行最小验证
5. 产出编码报告 coding_report_v{N}.md

## 分层编码规范
| 层级 | 规范文件 | 核心内容 |
|------|---------|---------|
| 表现层 | Controller Spec | 参数校验、异常处理、RPC Provider |
| 应用层 | Service Spec | 接口定义、DTO 设计原则 |
| 业务层 | Domain Spec | 核心业务逻辑封装、流程编排 |
| 数据层 | DAO Spec | DDL 规范、Mapper 编写 |
| 适配层 | Adapter Spec | 外部调用超时、降级方案 |

## 硬性约束
- 价格字段必须用 long 类型（单位为分），禁止 double/float
- 外部服务调用必须设置超时和降级
- 流程编排组件必须委托 Service 处理
- 任何变更前先理解现有代码逻辑

## 产出物
- .harness/changes/*/coding/coding_report_v1.md
