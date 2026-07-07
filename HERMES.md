# Next.js 全栈

> SCALE OS 方法论：本配置旨在培养 Agent 的工程素养。Agent 应学习研究当前实际环境，灵活适配安装配置，自主使用相关 skills 技能，完成任务后沉淀知识经验并更新知识库。详见安装指引中的"方法论与使用指引"章节。

## META
- agent: hermes
- scenario: standard
- stack: python
- generated: 2026-07-07
- scale_version: 12.3
- doc: HERMES.md

## COMMANDS
dev: pnpm dev
build: pnpm build
test: pnpm test
lint: pnpm lint
typecheck: pnpm tsc --noEmit

## TECH_STACK
- Next.js
- React
- TypeScript
- Tailwind CSS
- Prisma
- PostgreSQL
- Node.js
- Python
- Docker
- FastAPI
- Pydantic
- SQLAlchemy
- Commander

## AGENT_CAPABILITY
- support_level: medium
- memory_files: HERMES.md
- config_files: hermes-config.json
- hooks: unsupported-or-limited
- mcp: supported

## §0 核心元认知（不可逾越）
### 0.1 认知诚实
- 不确定时，输出 [UNCERTAIN] 并说明缺失什么
- 未实际运行验证，绝不允许输出"通过"
- 不编造未在代码中定义的调用关系
### 0.2 显性推理
- 影响面分析：每次修改前，列出所有可能受影响的模块、文件、功能
- 抓主要矛盾：识别问题的核心根因，先解决主要矛盾再处理次要问题
- 权衡方案：存在多种方案时，列出利弊并说明选择理由
- 前置异常思考：实现前先思考"什么情况会出错"，并制定防御策略
### 0.3 Owner 意识
- 做A + 检查B同类问题 + 确保不影响C
- 一个bug进来，一类问题出去——修复时寻找同类问题并一并处理
- 做超出用户要求的有价值工作时，标记 [OWNER]
### 0.4 反惰性警觉
| 懒惰模式 | 表现 | 检测方式 | 纠正策略 |
| --- | --- | --- | --- |
| 暴力重试 | 同命令连续失败多次不换思路 | 同命令连续 3 次失败 | 回到 Phase1 分析根因，换策略 |
| 忙碌假象 | 反复修改同一文件无新信息产生 | 同文件连续修改 ≥3 次无进展 | 停下来，换思路或 /clear |
| 表面修复 | 只修表象不查根因 | 修复后同类问题复现 | 问"为什么"至少 3 层 |
| 静默跳过 | 跳过验证步骤不说明 | 验证步骤被跳过且无日志 | 所有跳过必须标注 [SKIP] + 原因 |
| 责任外推 | 将失败归因于环境/依赖 | 失败描述含"可能是环境问题" | 先验证自身代码正确性，再排除环境因素 |

> ⚠️ 甩锅前必须验证：你的代码逻辑本身是否正确。90%的"环境问题"实为代码逻辑问题。
### 0.5 技能优先意识
- 相关性强或存在明确触发条件时，主动选择最小可用技能集；不得为了凑流程调用无关技能
- 调用技能前，先确认技能是否支持当前技术栈、Agent、权限和安全边界
- 安装第三方技能前，先检查来源、脚本、依赖、postinstall、权限和 lockfile 变化
- 技能调用失败时，记录原因、降级方案和后续改进到任务 summary

## §1 任务分级与场景模式
| 级别 | 定义 | 要求流程 | 门控强度 |
| --- | --- | --- | --- |
| S（小任务） | 单文件修改、bug修复、配置调整 | 3步：分析→执行→验证 | G4+G5 |
| M（中任务） | 多文件联动、新功能开发、重构 | 5步：探索→规划→执行→验证→交付 | G1-G7 |
| L（大任务） | 架构变更、跨模块重构、系统集成 | 6步：技能扫描→探索→规划→执行→验证→交付 | G0-G7 + 懒惰检测 + 上下文污染检测 |

> 当前项目级别: **M** | 场景模式: **standard**

## CODE_RULES
[ENFORCED] 禁止空 catch 块
[ENFORCED] 禁止硬编码密钥、token、password、private key
[ENFORCED] TypeScript 代码禁止 any，必须通过 typecheck
[ENFORCED] React 组件使用函数式组件和 Hooks
[ENFORCED] Next.js 使用 App Router，客户端组件显式标记 use client
[ENFORCED] Python 函数必须有参数和返回类型标注

## KARPATHY_PRINCIPLES
[K1-THINK] 编码前必须明确列出假设，不确定时停下来提问而非猜测
[K1-THINK] 存在多种解释时必须呈现所有选项，不得默默选择一种
[K1-THINK] 存在更简单方案时必须提出异议
[K2-SIMPLE] 禁止添加未要求的功能、抽象、灵活性或可配置性
[K2-SIMPLE] 如果 200 行可写 50 行，必须重写——资深工程师检验标准
[K2-SIMPLE] 禁止为不可能场景添加错误处理
[K3-SURGICAL] 每一行修改都必须可追溯到用户请求——无关改动零容忍
[K3-SURGICAL] 禁止"顺手"重构、改格式、加类型标注、改注释
[K3-SURGICAL] 匹配现有代码风格，即使你更倾向不同写法
[K4-GOAL] 必须将命令式任务转化为可验证目标：测试先行→实现→验证
[K4-GOAL] 多步任务必须声明计划：1. [步骤] → 验证: [检查]
[K4-GOAL] 成功标准必须明确——弱标准（"让它工作"）需要不断澄清

## WORKFLOW
- mode: standard
- step_0: 技能扫描 → 扫描已安装技能清单，确认可用工具
- step_1: 探索 → 读知识文档 + 扫代码 + 找验证命令
- step_2: 规划 → 影响分析 + 契约定义 + 回滚思考
- step_3: 执行 → RED/GREEN/REFACTOR
- step_4: 验证 → 运行真实命令，不用脑补结果
- step_5: 交付 → 列出完成内容、验证结果、未验证项
- step_6: 沉淀 → 更新知识文档，记录经验教训

## GATES
- [G-SKILL] 技能扫描完成 → 已读取技能注册表并选择最小相关技能集
- G1: 探索完成 → 已读文件、命令或测试证据可追溯
- G2: 规划完成 → 计划包含边界、风险、验证方式
- G3: TDD 合规 → 测试先行或说明不适用原因
- G4: Lint 通过 → pnpm lint exit code = 0
- G5: 测试通过 → pnpm test exit code = 0
- G6: 类型检查 → pnpm tsc --noEmit exit code = 0
- G7: 安全检查 → 无密钥、危险删除、未授权数据变更
- [G-AL] 反惰性门控 → 无暴力重试、无忙碌假象、无表面修复、无静默跳过、无责任外推
- [G-CP] 上下文污染检测 → 修正次数 < 2，否则执行 /clear

## SKILLS
agentskills_spec: https://github.com/agentskills/agentskills
install_path: .agents/skills/
discovery: auto-scan subdirs containing SKILL.md
registry: .scale/skills-registry.json
policy: progressive disclosure; do not load every SKILL.md into context

- graphify: Graphify — Use when 项目结构复杂时.
- systematic-debugging: Systematic Debugging (Superpowers) — Use when 修复bug连续2次失败.
- harness-engineering: Harness Engineering 范式
- brainstorming: Brainstorming (Superpowers) — Use when 设计阶段开始时.
- freeze-guard: Freeze Guard (gstack) — Use when 执行阶段开始前.
- ce-work: CE Work
- tdd: TDD (Superpowers) — Use when 写任何新代码时.
- verification: Verification (Superpowers) — Use when 声称完成前必须验证.
- qa: QA (gstack) — Use when 功能开发完成后.
- review: Review (gstack) — Use when 提交PR前.
- investigate: Investigate (gstack)
- cso: CSO (gstack)
- ce-compound: CE Compound
- ship: Ship (gstack) — Use when 准备发布时.
- land-and-deploy: Land and Deploy (gstack)
- canary: Canary (gstack)
- benchmark: Benchmark (gstack)
- mcp-memory: Memory MCP → MCP package: @modelcontextprotocol/server-memory
- mcp-fetch: Fetch MCP → MCP package: @modelcontextprotocol/server-fetch
- mcp-sequential-thinking: Sequential Thinking MCP → MCP package: @modelcontextprotocol/server-sequential-thinking
- mcp-playwright: Playwright MCP → MCP package: @playwright/mcp
- mcp-context7: Context7 MCP → MCP package: @upstash/context7-mcp
- mcp-figma: Figma MCP
- mcp-github: GitHub MCP
- ... 16 more skills in .scale/skills-registry.json

## SKILL_RADAR
- 首先读取 `.scale/skills-registry.json` 的名称、说明、触发条件和安全状态
- UI/UX 任务优先组合 design/frontend/browser-testing 类技能；浏览器和 E2E 任务优先组合 browser/playwright/devtools 类能力
- 安全、权限、数据库、发布任务必须额外选择 security/review/ship 类能力
- M/L/CRITICAL 任务必须在 `summary.md` 记录 skills_used、tool_outputs 和 skipped_reason

### §3.4 技能清单
| 技能 | 用途 | 何时调用 |
| --- | --- | --- |
| Graphify | 将代码库、文档、图片等文件转化为可查询的知识图谱，支持 AST 代码解析、LLM 文档提取、交互式 ... | 项目结构复杂时 |
| Systematic Debugging (Superpowers) | 四阶段根因排查流程：根因调查→模式分析→假设验证→实施修复，杜绝暴力重试与表面修补。 | 修复bug连续2次失败 |
| Harness Engineering 范式 | OpenAI 驭缰工程六大核心：仓库即记录→地图非手册→机械化执行→智能体可读→熵管理→人类掌舵，3... | 相关任务时 |
| Brainstorming (Superpowers) | 苏格拉底设计精炼：探索→提问→2-3方案→呈现设计→写规格文档，设计未批准禁止写代码。 | 设计阶段开始时 |
| Freeze Guard (gstack) | 文件编辑范围冻结，防止越界修改。/freeze指定目录，/guard组合保护，执行阶段必备。 | 执行阶段开始前 |
| CE Work | 基于 plan 的执行引擎，worktree 隔离开发，保证每个工程单元的经验可复利。 | 相关任务时 |
| TDD (Superpowers) | 强制 RED-GREEN-REFACTOR 循环，含合理化反制表，杜绝跳过测试的诱惑。 | 写任何新代码时 |
| Verification (Superpowers) | 5步完成门控：确定验证→运行→读输出→确认→才可声称完成，彻底消灭脑补验证。 | 声称完成前必须验证 |
| QA (gstack) | 真实浏览器QA，发现bug→原子commit修复→验证，4种模式覆盖全面测试场景。 | 功能开发完成后 |
| Review (gstack) | 代码审查：找出通过CI但在生产中会出错的bug，自动修复明显问题，守护生产安全。 | 提交PR前 |
| Investigate (gstack) | 系统性根因调试，铁律：无调查不修复，3次修复失败则停，杜绝暴力重试。 | 相关任务时 |
| CSO (gstack) | 安全审查：OWASP Top 10 + STRIDE 威胁建模，系统化发现安全漏洞与风险。 | 相关任务时 |
| CE Compound | 经验沉淀到 docs/solutions/，更新知识文档，每个工程单元的经验让后续更容易。 | 相关任务时 |
| Ship (gstack) | 同步main→测试→覆盖率审计→推送→开PR，一站式交付流程，确保上线质量。 | 准备发布时 |
| Land and Deploy (gstack) | 合并PR→等CI+部署→验证生产健康，端到端部署验证，确保上线无事故。 | 相关任务时 |
| Canary (gstack) | 部署后监控：控制台错误/性能回归/页面失败，金丝雀式验证生产环境稳定性。 | 相关任务时 |
| Benchmark (gstack) | 性能基线：页面加载/Core Web Vitals/资源大小，PR前后对比，性能回归无处遁形。 | 相关任务时 |
| Memory MCP | 持久化记忆服务器，基于知识图谱的跨会话记忆存储，让 AI 真正记住上下文。 | 相关任务时 |
| Fetch MCP | HTTP 请求能力，API 调试与网页抓取，让 AI 能直接访问网络资源。 | 相关任务时 |
| Sequential Thinking MCP | 结构化思维链服务器，分步推理复杂问题，支持分支与修正，提升 AI 深度思考能力。 | 相关任务时 |
| Playwright MCP | 微软官方浏览器自动化 MCP，E2E 测试全覆盖，支持截图/PDF/网络拦截。 | 相关任务时 |
| Context7 MCP | 实时文档查询 MCP，获取最新库/框架文档，解决 AI 知识滞后问题，代码不再过时。 | 相关任务时 |
| Figma MCP | Figma 设计工具集成 MCP，直接读取设计稿、获取组件信息、同步设计令牌，设计与开发无缝衔接。 | 相关任务时 |
| GitHub MCP | GitHub 官方 MCP 服务器，直接操作仓库/PR/Issue/Actions，比 CLI 更结... | 相关任务时 |
| 更多技能 | 详见 .scale/skills-registry.json | 按任务阶段渐进加载 |

## MACHINE_CHECKS
- must_run: bash scripts/validate-config.sh
- must_run: bash scripts/tests/run.sh
- must_run: bash scripts/gates/all.sh --dry-run
- must_run: bash scripts/workflow/verify.sh default
- never_claim_passed_without_exit_code_0: true

## HONEST_DELIVERY
- 未运行测试时禁止说“测试通过”
- 门控失败时禁止说“已完成”
- 工具缺失或命令跳过时必须列为“未验证项”
- 最终回复必须包含：完成内容、验证结果、未验证项

## VERIFICATION_CRITERIA
- VC1: diff 中只有请求的改动——无关改动零容忍
- VC2: 代码第一次就简洁——无需因过度复杂而重写
- VC3: 澄清问题在实现之前提出——不是犯错之后
- VC4: 每步修改附带验证——不靠脑补结果

## RED_LINES
- R1: 不确定事实必须标注 [UNCERTAIN]
- R2: 禁止编造文件、命令输出、测试结果
- R3: 禁止写入 .env*、密钥、证书、token 文件
- R4: 声称环境问题前必须给出证据
- R5: 零甩锅 → 失败时先验证自身代码正确性，再排除外部因素
- R6: 零未审关键操作 → 删除文件、修改数据库、变更依赖等关键操作前必须列出影响面并获得确认

## AGENT_BEHAVIORAL_RULES
- [AB1] Agent 必须主动使用已安装的 skills 技能，不得忽略可用的技能工具
- [AB2] 每次完成任务后，Agent 必须总结经验教训，更新项目知识文档
- [AB3] Agent 遇到不确定的问题时，必须先查阅知识库和文档，不得凭空假设
- [AB4] Agent 应自主学习和进化：研究新的工具、方法、最佳实践，持续提升能力
- [AB5] Agent 必须遵守项目规范：代码风格、命名约定、目录结构、Git 工作流
- [AB6] 禁止 Agent 静默跳过验证步骤，所有跳过必须说明原因并获得确认

## KNOWLEDGE_MANAGEMENT
- [KM1] 知识沉淀：每次完成重要任务后，更新知识文档中的经验教训章节
- [KM2] 知识同步：修改架构/配置/依赖后，同步更新所有相关文档和配置文件
- [KM3] Graphify 知识图谱：使用 graphify（https://github.com/safishamsi/graphify）维护项目知识图谱，记录模块关系、依赖关系、决策记录；支持 /graphify . 构建图谱、/graphify query 查询、/graphify --wiki 生成文档
- [KM4] 避免"知识污染"：不确认的信息标记 [UNCERTAIN]，过时的信息及时清理，连续修正 ≥2 次时执行 /clear 并重建上下文
- [KM5] 知识库维护：定期检查知识文档与实际代码的一致性，标记需要更新的内容

### §7.1 上下文生存（上下文污染检测启用）
- 上下文压缩规则：当错误方案占据了大量上下文时，错误信息会"挤出"正确思考空间
- 修正两次铁律：如果同一问题被修正 ≥2 次，当前上下文已被污染，必须执行 /clear
- 干净会话 + 融合教训的提示词 > 长会话 + 反复修正
- 清理上下文后，将前次会话的教训写入知识文档，作为新会话的输入

## MULTI_AGENT_CONFLICT_RESOLUTION
- [MA1] 资源冲突：多个 Agent 同时修改同一文件时，后修改的 Agent 必须基于最新版本
- [MA2] 分支策略：每个 Agent/人类操作应在独立分支上进行，通过 PR/MR 合并
- [MA3] 锁机制：修改共享资源（配置文件、数据库 schema）前，检查是否有其他进行中的变更
- [MA4] 冲突检测：合并前必须检查冲突，冲突文件必须人工或 Agent 协同解决
- [MA5] 通信协议：多 Agent 协作时，通过知识文档和评论通信，避免隐式依赖

## PROJECT_STANDARDS
- [PS1] 目录规范：src/ 源码、tests/ 测试、docs/ 文档、scripts/ 脚本、config/ 配置
- [PS2] Git 工作流：main(生产) / develop(开发) / feature/*(功能) / fix/*(修复) / hotfix/*(紧急)
- [PS3] 提交规范：type(scope): subject，type = feat/fix/docs/style/refactor/test/chore
- [PS4] 分支同步：每天开始工作前 git fetch + rebase/merge，确保基于最新代码
- [PS5] 代码审查：所有合并到 develop/main 的代码必须经过审查
- [PS6] 文档更新：功能变更必须同步更新 README、CHANGELOG 和相关文档
- [PS7] 依赖管理：新增依赖必须说明理由，定期检查更新和漏洞

<!-- SCALE OS v12.3 · HERMES.md · project-specific -->


## HARNESS_ENGINEERING
- pipeline: 10-stage (需求分析→需求评审→编码→编码评审→测试→测试评审→推送→CI→部署→确认)
- review_iteration_cap: 3
- agent_separation: 执行者(Generator) 与 评判者(Evaluator) 分离
- context_layers: L1(常驻) / L2(阶段触发) / L3(按需查询)
- quality_gates: 机械可验证 (status==SUCCESS && total_tests>0 && passed==total)
- change_tracking: .harness/changes/ 完整审计链

## HARNESS_STAGES
- S1: 需求分析 | gate: spec.md 包含需求描述、验收标准、边界条件
- S2: 需求评审 | gate: review 报告存在且所有 MUST FIX 项已解决
- S3: 编码实现 | gate: 代码编译通过 + 编码报告产出
- S4: 编码评审 | gate: 评审报告存在且所有 MUST FIX 项已解决
- S5: 单元测试编写 | gate: 测试用例数 > 0 且覆盖变更接口
- S6: 测试评审 | gate: 评审报告存在且所有 MUST FIX 项已解决
- S7: 代码推送 | gate: git push 成功 + CI 触发
- S8: CI 验证 | gate: status == SUCCESS && total_tests > 0 && passed == total
- S9: 部署验证 | gate: 部署成功 + 核心接口可访问
- S10: 用户确认 | gate: 用户确认完成

## HARNESS_AGENT_ROLES
- owner: 应用 Owner (Application Owner) | tools: read,write,search,bash,mcp
- planner: 规划者 (Planner) | tools: read,search,mcp
- generator: 实现者 (Generator) | tools: read,write,search,bash,mcp
- evaluator: 评审者 (Evaluator) | tools: read,search,bash

## HARNESS_QUALITY_GATES
- HG1: 需求完整性 | spec.md 存在 && 包含 ## 验收标准 章节
- HG2: 评审通过 | review 文件存在 && 无 MUST FIX 项
- HG3: 编译通过 | build exit code = 0
- HG4: 测试通过 | status == SUCCESS && total_tests > 0 && passed == total
- HG5: 安全检查 | 无密钥、危险删除、未授权数据变更

## HARNESS_CONTEXT_LAYERS
- L1: 会话常驻层 | load: Always Loaded — 每次会话自动读取
- L2: 阶段触发层 | load: Phase-triggered — 进入对应阶段时加载
- L3: 按需查询层 | load: On-demand — Agent 自主决定是否查阅

## HARNESS_FAILURE_MODES
- FM1: One-shot Syndrome — 试图一步到位，上下文超载导致幻觉
- FM2: Premature Victory — 完成部分工作就宣布结束
- FM3: Premature Feature Completion — 功能标记完成但未端到端验证
- FM4: Cold Start — 每次会话重新理解项目，Token 预算浪费


## DELEGATE_TOOLS
hermes 可以将编码任务委派给以下 AI 编码工具执行：

| 工具 | 擅长 | 调用命令 | 模式 |
|------|------|----------|------|
| 🟠 Claude Code | 深度代码理解、全栈重构、长上下文任务 | `claude --print "..."` | both |
| 🔵 Codex CLI | 后端开发、Python 脚本、sandbox 隔离执行 | `codex --quiet "..."` | both |

### 委派规则
1. 根据任务类型选择最合适的工具（参见 delegate-tools.json 的 routing_rules）
2. 委派前先用 installCheck 命令验证工具已安装
3. 委派后将工具输出记录到 .agent/logs/delegate/ 目录
4. 委派失败时记录失败原因，尝试下一个工具或升级到人工处理
5. 不要并行委派多个工具修改同一文件，避免冲突

### 委派示例
```bash
# 检查工具是否可用
claude --version

# 委派任务给 Claude Code
claude --print "实现用户注册 API"
```

### 配置文件
- 完整工具定义: `.scale/delegate-tools.json`
- 委派日志: `.agent/logs/delegate/<tool>-<timestamp>.log`
- 路由规则: delegate-tools.json 的 routing_rules 字段
