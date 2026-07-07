# SCALE OS 安装指引 · Hermes Agent

> 项目: Next.js 全栈 | OS: windows

## ⚡ SCALE OS 方法论与使用指引

> **重要：请在开始安装配置前，仔细阅读以下内容。这份配置不仅仅是工具配置，更是一套工程方法论。**

### 🎯 我们的意图与理念

SCALE OS 的核心目标不是"帮你写代码"，而是**培养 Agent 的工程素养和自主进化能力**。

- **方法论驱动**：不固定死技术栈和规范，而是让 Agent 学习优秀项目的架构设计、代码规范和工程实践
- **环境适配**：Agent 必须先学习研究当前项目的实际环境（目录结构、依赖版本、运行时配置），再进行适配安装
- **自主进化**：Agent 应在每次完成任务后，总结经验、沉淀知识、更新知识库（如 graphify），持续改进
- **诚实交付**：Agent 不得编造结果，所有验证必须真实运行，未验证项必须明确列出

### 📋 Agent 学习与适应流程

1. **环境探查**：读取现有项目结构、package.json/requirements.txt、配置文件，理解当前技术栈
2. **知识学习**：研究本配置中的方法论原则、工作流步骤、质量门控要求
3. **差异分析**：对比当前环境与配置目标的差异，识别需要安装/修改的内容
4. **适配安装**：根据实际环境调整安装命令和配置，不盲目照搬
5. **验证确认**：运行验证命令确认安装成功，记录结果
6. **知识沉淀**：将适配过程中学到的经验写入知识库，更新相关文档

### 🔧 安装配置注意事项

- **先读后写**：安装任何依赖前，先检查是否已存在、版本是否兼容
- **逐步验证**：每完成一步安装/配置，运行相关验证命令确认
- **灵活变通**：如果推荐方案与当前环境不兼容，Agent 应自主寻找替代方案
- **保持同步**：安装完成后，确保知识文档（CLAUDE.md/AGENTS.md 等）与实际环境保持一致

### 📚 推荐学习资源

- SCALE Engine: https://github.com/hongmaple0820/scale-engine
- Harness Engineering: https://github.com/deusyu/harness-engineering
- agentskills 规范: https://github.com/agentskills/agentskills

---

## 0. SCALE Engine 安装（推荐）
```bash
# 安装 SCALE Engine CLI
npm install -g @hongmaple0820/scale-engine

# 初始化项目（自动注入 Hook 和检测器）
scale init --agent hermes --scenario standard

# 验证安装
scale doctor
```

> SCALE Engine 提供运行时物理约束：Hook 拦截、FSM 状态机、9 大检测器
> 仓库: https://github.com/hongmaple0820/scale-engine

## 1. 放置项目级文件
- 知识文档: HERMES.md
- Agent 配置: other
- 运行时配置: .agent/project.json
- 工作流配置: .scale/workflow.json
- 质量契约: .scale/quality-contract.json / docs/workflow/QUALITY_CONTRACT.md
- 技能注册表: .scale/skills-registry.json
- 任务模板: docs/workflow/templates/*.md

## 2. 安装技能与 MCP
- core skill pack: hermes-skills
- MCP enabled: yes
- Hooks enabled: yes

### 技能安装路径 (agentskills 规范)
- 项目级（推荐）: `.agents/skills/` — 跨客户端互操作，提交到 git
- 客户端专属: `.<client>/skills/` — 如 .claude/skills/
- 用户级: `~/.agents/skills/` — 个人技能，不提交到 git
- 自动发现: 兼容的 Agent 会自动扫描含 SKILL.md 的子目录
- 规范参考: https://github.com/agentskills/agentskills

### 已选技能
- Graphify (graphify)
- Systematic Debugging (Superpowers) (systematic-debugging)
- Harness Engineering 范式 (harness-engineering)
- Brainstorming (Superpowers) (brainstorming)
- Freeze Guard (gstack) (freeze-guard)
- CE Work (ce-work)
- TDD (Superpowers) (tdd)
- Verification (Superpowers) (verification)
- QA (gstack) (qa)
- Review (gstack) (review)
- Investigate (gstack) (investigate)
- CSO (gstack) (cso)
- CE Compound (ce-compound)
- Ship (gstack) (ship)
- Land and Deploy (gstack) (land-and-deploy)
- Canary (gstack) (canary)
- Benchmark (gstack) (benchmark)
- Memory MCP (mcp-memory)
- Fetch MCP (mcp-fetch)
- Sequential Thinking MCP (mcp-sequential-thinking)
- Playwright MCP (mcp-playwright)
- Context7 MCP (mcp-context7)
- Figma MCP (mcp-figma)
- GitHub MCP (mcp-github)
- Supabase MCP (mcp-supabase)
- Sentry MCP (mcp-sentry)
- Slack MCP (mcp-slack)
- PostgreSQL MCP (mcp-postgres)
- Docker MCP (mcp-docker)
- GitHub CLI (gh) (cli-gh)
- jq (cli-jq)
- ripgrep (rg) (cli-ripgrep)
- AWS CLI (cli-aws)
- Sentry CLI (cli-sentry)
- web-access (web-access)
- awesome-design-md (awesome-design-md)
- ui-ux-pro-max-skill (ui-ux-pro-max-skill)
- Performance Optimization (Agent Skills) (performance-optimization)
- Zoom Out (MattPocock) (zoom-out)
- Code Review Graph (code-review-graph)

### 技能安全策略
- 不把所有 SKILL.md 一次性塞入上下文；先看 `.scale/skills-registry.json`，按任务阶段逐步打开。
- 安装第三方 skill 前检查仓库来源、安装脚本、postinstall、网络下载、二进制、全局安装和权限。
- `.scale/skills-registry.json` 会记录 riskFlags 和 recommendedAction，包含 `curl | bash` 等命令时默认人工审查。
- M/L/CRITICAL 任务在 `docs/workflow/templates/task-summary.md` 中记录 skills_used 与失败降级。

## 3. 项目命令
- build: pnpm build
- lint: pnpm lint
- test: pnpm test
- typecheck: pnpm tsc --noEmit

## 4. 必跑验证
```bash
bash scripts/validate-config.sh
bash scripts/tests/run.sh
bash scripts/gates/all.sh --dry-run
bash scripts/workflow/verify.sh default
```

> 注意：--dry-run 只验证门控脚本存在和可调度，不代表真实门控通过。真实交付前运行 `bash scripts/gates/all.sh`。

## 5. 门控脚本说明
当启用 Hooks 时，SCALE OS 会生成以下门控脚本来增强 Agent 的认知工作流：

| 脚本 | 用途 | 触发时机 |
| --- | --- | --- |
| .claude/hooks/session-start-reminder.sh | P1: 会话开始提醒，引导技能扫描和工作流确认 | 会话开始 |
| .claude/hooks/gate-skill-scan.sh | G1: 技能扫描强制门控，未完成扫描则阻断工具使用 | PreToolUse |
| .claude/hooks/detect-lazy-post.sh | G2: 懒惰模式检测，记录工具使用历史 | PostToolUse |
| .claude/hooks/gate-lazy-pre.sh | G2: 懒惰模式阻断，检测到懒惰行为时阻止操作 | PreToolUse |
| .claude/hooks/detect-context-pollution.sh | G3: 上下文污染检测，修正≥2次时警告 | PostToolUse |
| .claude/hooks/session-end-gate.sh | P0: 会话结束门控，验证工作流完成度 | Stop |
| .claude/session/.flow-state.example | 认知工作流状态文件模板 | 参考文件 |

### 验证门控脚本
```bash
bash scripts/validate-config.sh
```

> 门控脚本会自动检查 .claude/hooks/ 下的脚本是否完整和可执行。

## 6. Harness Engineering 设置
- .harness/ 目录已生成，包含 Rules、Skills、Wiki、Agents 配置
- 评审循环上限: 默认 3 轮（可在 .harness/rules/ 开发流程规范.md 中调整）
- 变更管理: 在 .harness/changes/ 目录下按模板创建变更摘要
- 质量门控: 运行 `bash scripts/gates/harness-gates.sh` 验证 Harness 专属门控
- 首次使用建议: 阅读 .harness/agents/owner.md 了解 Owner Agent 职责和调度流程