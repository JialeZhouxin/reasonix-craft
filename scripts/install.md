# 安装指南

本仓是**模板源**。安装 = 拷贝/合并到本机 Reasonix 或项目目录。  
**绝不**自动写入 `.env` / credentials。

## 0. 你需要

- 已安装 Reasonix
- Git Bash / macOS/Linux shell，或 Windows PowerShell
- （research MCP）`npx`、`uvx` 在 PATH

## 1. Skills

### 推荐：薄脚本

在仓库根：

```bash
# 量子示例 → 当前目录项目 .reasonix/skills
./scripts/install-skills.sh --target project --set quantum

# 量子示例 → 全局 ~/.reasonix/skills
./scripts/install-skills.sh --target global --set quantum

# 全局可再分发集合（v0.1 可能为空）
./scripts/install-skills.sh --target global --set global
```

PowerShell：

```powershell
.\scripts\install-skills.ps1 -Target project -Set quantum
.\scripts\install-skills.ps1 -Target global -Set quantum
.\scripts\install-skills.ps1 -Target project -Set quantum -ProjectRoot "D:\path\to\repo"
```

### 手动

```text
templates/skills/examples/quantum/<name>/
  → <repo>/.reasonix/skills/<name>/
```

或拷到 `~/.reasonix/skills/`。也可用 Reasonix `[skills].paths` 指到本仓路径（高级；升级本仓即生效）。

## 2. Rules（手动）

| 模板 | 建议目标 |
|---|---|
| `templates/rules/AGENTS.global.md` | 全局 `AGENTS.md`（合并，勿盲覆盖个人条） |
| `templates/rules/examples/AGENTS.quantum-kg.md` | 知识图谱类**项目** `AGENTS.md` |

合并原则：保留你的本机偏好；只吸收可分享约束。

## 3. MCP（手动）

1. 读 `templates/mcp/mcp.md`
2. 选 `mcp.minimal.example.toml` 或 `mcp.research.example.toml`
3. 将 `[[plugins]]` 并入本机 `config.toml`
4. 设置 env，例如：

```bash
export PAPER_SEARCH_MCP_UNPAYWALL_EMAIL="you@example.com"
```

Windows 用户可用系统环境变量或 Reasonix 全局 `.env`（勿提交）。

5. 重启 / 重载 MCP，确认工具列表出现

## 4. Workflows

无需安装。需要时打开：

- `templates/workflows/research-topic.md`
- `templates/workflows/citation-audit.md`
- `templates/workflows/examples/quantum-three-tier-doc.md`

可复制到团队 wiki 或项目 `docs/workflows/`。

## 5. 第三方 skill

见根目录 `SOURCES.md`。用上游安装方式或 Reasonix `install-capability` / `find-skills`，**不要**默认 vendor 进本仓。

## 6. 自检清单

- [ ] 项目或全局 skills 目录出现预期 `SKILL.md`
- [ ] AGENTS 已合并且无密钥
- [ ] MCP 插件能连；失败先看端口/PATH/env
- [ ] `git status` 无 `.env` 误加

## 卸载 skills

删除目标目录中对应 skill 文件夹即可。脚本不提供卸载（刻意保持薄）。
