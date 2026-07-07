# 部署验证 Skill

## 触发场景
CI 验证通过后加载此 Skill

## 工作流程
1. 确认部署环境参数 — 需人工确认
2. 执行部署
3. 验证核心接口可访问
4. 可选：Browser Automation 端到端验证截图
5. 产出部署验证报告

## 质量门禁
- 部署成功（无错误日志）
- 核心接口返回 200
- 关键功能路径可访问

## 产出物
- .harness/changes/*/deployment/deploy_report.md
