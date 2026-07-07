# SCALE OS Configuration

Generated: 2026/7/7 09:33:33
Agent: Hermes Agent (hermes)

## Files

- `HERMES.md` — 项目级（提交 git） — hermes project knowledge document
- `scale-hermes-config.json` — 项目级（提交 git） — Hermes Agent generic config
- `.scale/delegate-tools.json` — 项目级（提交 git） — Hermes Agent 委派工具配置 — 可调用 2 个 AI 编码工具（claude-code, codex）
- `scripts/check-delegate-tools.sh` — 项目级（提交 git） — 验证 2 个委派工具是否已安装（bash scripts/check-delegate-tools.sh）
- `.agent/project.json` — 项目级（提交 git） — Runtime stack and gate command config
- `.agent/report.json` — 项目级（提交 git） — Generated capability report
- `SCALE-REPORT.md` — 项目级（提交 git） — Human-readable capability report
- `.scale/workflow.json` — 项目级（提交 git） — Workflow state machine
- `.scale/quality-contract.json` — 项目级（提交 git） — Executable workflow quality contract
- `.scale/skills-registry.json` — 项目级（提交 git） — Progressive skill registry with safety metadata
- `.scale/governance.yaml` — 项目级（提交 git） — Unified governance DSL (profile=comprehensive, 12 gates active)
- `.scale/governance.schema.json` — 项目级（提交 git） — JSON Schema for .scale/governance.yaml — enables VS Code / JetBrains YAML autocompletion and validation
- `.vscode/settings.json` — 项目级（提交 git） — VS Code settings — wires governance.schema.json to governance.yaml for autocompletion
- `docs/workflow/QUALITY_CONTRACT.md` — 项目级（提交 git） — Human-readable workflow quality contract
- `docs/workflow/templates/mini-prd.md` — 项目级（提交 git） — Mini-PRD: Goal / Non-Goals / Acceptance Criteria (M+ user-facing)
- `docs/workflow/templates/task-summary.md` — 项目级（提交 git） — Task summary and verification evidence template
- `docs/workflow/templates/explore.md` — 项目级（提交 git） — G1: explore artifact — ≥3 files read + main contradiction
- `docs/workflow/templates/plan.md` — 项目级（提交 git） — G2: plan artifact — scope / exception / rollback / acceptance keywords required
- `docs/workflow/templates/spec.md` — 项目级（提交 git） — P0 6-element spec contract (L/CRITICAL deep planning): What / Why / Verification Surface / Constraints / Boundaries / Iteration Strategy / Blocked Stop / Acceptance
- `docs/workflow/templates/tasks.md` — 项目级（提交 git） — L/CRITICAL deep planning task checklist
- `docs/workflow/templates/reality-check.md` — 项目级（提交 git） — G2 必填：6 个分区 (Confirmed / Not Verified / Stub Fake Partial / Credential-Gated / Environment-Gated / User-Visible Risk)
- `docs/workflow/templates/runtime.md` — 项目级（提交 git） — G2/G18: Configuration source / Service topology / Verification boundary
- `docs/workflow/templates/resource-cleanup.md` — 项目级（提交 git） — G2: New resources disposition table (Keep / Move / Delete)
- `docs/workflow/templates/verification.md` — 项目级（提交 git） — G8: commands / passed / failed / regression / learning evidence
- `docs/workflow/templates/review.md` — 项目级（提交 git） — G19 (L/CRITICAL): Findings + Residual Risk
- `docs/workflow/templates/summary.md` — 项目级（提交 git） — Consolidation: what changed / verification / learning & prevention / follow-up
- `docs/workflow/templates/product-smoke.md` — 项目级（提交 git） — G8 productSmoke profile: real product boundary evidence (not just health endpoint)
- `docs/workflow/templates/vibe-prompts.md` — 项目级（提交 git） — Copyable prompt templates for product, design, engineering, debugging, and release workflows
- `docs/workflow/templates/vibe-templates.md` — 项目级（提交 git） — SCALE Vibe Coding 可视化提示词模板（8 模板 + 7 组合包，含角色/场景/技能/工具/产物/引导问题/方法论依据）
- `docs/workflow/templates/resource-governance.md` — 项目级（提交 git） — Generated resource maintenance policy template
- `docs/standards/ENGINEERING_RULES.md` — 项目级（提交 git） — Engineering rules for human-agent collaboration
- `.gitattributes` — 项目级（提交 git） — LF normalization for generated scripts and configs
- `scripts/lib/project-config.sh` — 项目级（提交 git） — Shared runtime config shell library
- `scripts/validate-config.sh` — 项目级（提交 git） — Enhanced config validator with hook checks
- `scripts/gates/all.sh` — 项目级（提交 git） — Quality gate runner (default profile: comprehensive, supports --profile fast-lane|standard|full|comprehensive + G0–G22)
- `scripts/gates/status.sh` — 项目级（提交 git） — Read-only gate catalog report (scale gates status equivalent)
- `scripts/gates/G0-verify.sh` — 项目级（提交 git） — G0 build gate
- `scripts/gates/G1-verify.sh` — 项目级（提交 git） — G1 exploration gate — ≥3 files read + Main Contradiction (TEMPLATE_GUIDE.md §4)
- `scripts/gates/G2-verify.sh` — 项目级（提交 git） — G2 planning gate — 5 keyword groups + reality-check/runtime/resource-cleanup companions (TEMPLATE_GUIDE.md §4)
- `scripts/gates/G3-verify.sh` — 项目级（提交 git） — G3 TDD gate
- `scripts/gates/G4-verify.sh` — 项目级（提交 git） — G4 lint gate
- `scripts/gates/G5-verify.sh` — 项目级（提交 git） — G5 test gate
- `scripts/gates/G6-verify.sh` — 项目级（提交 git） — G6 typecheck gate
- `scripts/gates/G7-verify.sh` — 项目级（提交 git） — G7 security gate
- `scripts/gates/G8-verify.sh` — 项目级（提交 git） — G8 no-AI-slop gate
- `scripts/gates/G9-verify.sh` — 项目级（提交 git） — G9 knowledge-updated gate
- `scripts/gates/G16-verify.sh` — 项目级（提交 git） — G16 commit discipline gate (blocking: >25 files / >180min / >1MB staged / whitespace)
- `scripts/gates/G17-verify.sh` — 项目级（提交 git） — G17 docs hygiene gate (advisory: broken internal markdown links)
- `scripts/gates/G18-verify.sh` — 项目级（提交 git） — G18 runtime evidence gate (blocking: ≥1 exit-code-0 record)
- `scripts/gates/G19-verify.sh` — 项目级（提交 git） — G19 code review gate (blocking for L/CRITICAL — Findings + Residual Risk)
- `scripts/gates/G20-verify.sh` — 项目级（提交 git） — G20 supply chain gate (blocking: no CRITICAL/HIGH vulns; lock file consistent)
- `scripts/gates/G21-verify.sh` — 项目级（提交 git） — G21 context budget gate (advisory: token usage vs configured budget)
- `scripts/gates/G22-verify.sh` — 项目级（提交 git） — G22 session health gate (advisory: stale worktrees / orphaned state)
- `scripts/workflow/verify.sh` — 项目级（提交 git） — Verification profile runner using service matrix
- `scripts/tests/run.sh` — 项目级（提交 git） — Generated scaffold self-test
- `SCALE-PROMPT.md` — 全局级（不提交 git） — Global reusable SCALE OS prompt
- `.scale/policies.json` — 项目级（提交 git） — SCALE Shield 策略配置 — 受保护路径与禁止命令
- `.scale/hooks/devin-shield.yaml` — 项目级（提交 git） — Devin 格式的 Scale Shield 配置
- `.harness/rules/工程结构.md` — 项目级（提交 git） — 工程结构约束
- `.harness/rules/开发流程规范.md` — 项目级（提交 git） — 10阶段开发流程规范
- `.harness/rules/项目编码规范.md` — 项目级（提交 git） — 编码规范与硬性约束
- `.harness/skills/request-analysis/SKILL.md` — 项目级（提交 git） — 需求分析 SOP
- `.harness/skills/coding-skill/SKILL.md` — 项目级（提交 git） — 分层编码 SOP
- `.harness/skills/expert-reviewer/SKILL.md` — 项目级（提交 git） — 专家评审 SOP
- `.harness/skills/unit-test-write/SKILL.md` — 项目级（提交 git） — 单元测试 SOP
- `.harness/skills/deploy-verify/SKILL.md` — 项目级（提交 git） — 部署验证 SOP
- `.harness/skills/code-review/SKILL.md` — 项目级（提交 git） — 代码检查 SOP
- `.harness/agents/owner.md` — 项目级（提交 git） — Application Owner Agent 定义
- `.harness/changes/TEMPLATE/summary.md` — 项目级（提交 git） — 变更摘要模板
- `.harness/wiki/architecture.md` — 项目级（提交 git） — 技术架构文档模板
- `scripts/gates/harness-gates.sh` — 项目级（提交 git） — Harness Engineering 质量门控脚本
- `INSTALL-GUIDE.md` — 安装指引
- `SCALE-PROMPT.md` — 全局系统提示词

## Level Legend

- **项目级**: 应提交到 git，团队成员共享
- **全局级**: 仅本地生效，不提交到 git

---
*Generated by SCALE OS Configurator v10.1*
