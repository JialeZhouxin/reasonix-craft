# SOURCES — 第三方与外链能力

本仓 **P1 策略**：只 vendoring **自有 / 已确认可再分发** 的 skill。其余写清安装来源，不把上游整包拷进 git。

> 下列条目来自作者本机常用集合，供 starter 参考；URL/安装方式可能随上游变化，以官方文档为准。

## 建议用 Reasonix / 生态方式安装

| 名称 | 用途 | 安装提示 |
|---|---|---|
| `find-skills` | 发现/安装 agent skills | 官方 skills 生态或上游 skill 仓库 |
| `writing-skills` | 编写 skill | 同上 |
| `writing-plans` | 写实现计划 | 同上 |
| `grill-me` / `grilling` | 方案拷问 | 若本机有对应 skill 源，用 `install-capability` 或 skills path |
| `grill-with-docs` | 拷问并产出 ADR/术语 | 依赖 domain-modeling 等 |
| `brainstorming` | 实现前设计对话 | 社区 skill；注意与本仓 workflows 分工 |
| `code-quality` | 正确性/少过度设计 | 社区/自维护 playbook |
| `tdd` / `test-driven-development` | TDD 流程 | 社区 skill |
| `pytest` | pytest 用法 | 工具链 skill（常带 license 头） |
| `systematic-debugging` | 系统化调试 | 社区 skill |
| `subagent-driven-development` | 子代理驱动开发 | 社区 skill |
| `requesting-code-review` | 完成后请求审查 | 社区 skill |
| `using-git-worktrees` | git worktree 工作流 | 社区 skill |
| `improve-codebase-architecture` | 架构加深扫描 | 社区 skill |
| `handoff` | 会话交接文档 | 社区 skill |
| `setup-matt-pocock-skills` | 批量装 Matt 系 skills | 安装器 skill，装完通常可禁用 |
| `excel-mcp` | Excel MCP 工作流说明 | 常配合独立 Excel MCP server |
| `chinese-novelist` | 中文小说创作 | 专项；非默认开发包 |

## 本仓已 vendoring

| 路径 | 说明 |
|---|---|
| `templates/skills/examples/quantum/*` | 量子知识图谱项目示例 skills（6 个） |
| `templates/skills/global/md-to-styled-html/` | Markdown → 风格化 HTML（KaTeX / sidebar / awesome-design-md） |

## MCP（配置示例在 `templates/mcp/`）

| Server | 典型启动 | 备注 |
|---|---|---|
| `memory` | `npx -y @modelcontextprotocol/server-memory` | 知识图谱 memory |
| `open-websearch` | `npx -y open-websearch` | 网页搜索；注意端口占用 |
| `paper-search-mcp` | `uvx paper-search-mcp` | 论文检索；Unpaywall 等需 email env |
| `chrome-devtools` | `npx -y chrome-devtools-mcp@latest --autoConnect` | 浏览器自动化 |

密钥与邮箱：**只**通过环境变量注入，见 `templates/mcp/mcp.md`。

## 如何把上游 skill 升级为「入库」

1. 确认许可允许再分发（MIT/Apache 等）。
2. 去掉本机路径、密钥、个人数据。
3. 放入 `templates/skills/global/<name>/`。
4. 在本文件将该行移到「本仓已 vendoring」，并注明上游 URL 与版本/日期。

## 不收录

- Reasonix sessions / cache / desktop UI 状态
- 真实 `.env`、API key、个人邮箱硬编码
- 作者 `disabled_skills` 私人清单
