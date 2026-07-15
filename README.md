# reasonix-craft

**Collection of Reasonix AI-First Templates.**

可分享的 Reasonix 配置模板仓（对标 [timerring/craft](https://github.com/timerring/craft) 的思路）。

- **本仓 = 源**：改模板先改这里，再安装到本机 Reasonix。
- **本机 = 安装结果**：密钥、sessions、真实 memory、desktop 状态**永不入库**。

## 结构

```text
reasonix-craft/
├── README.md
├── LICENSE                 # MIT
├── SOURCES.md              # 第三方 skill / 能力：外链安装，不 vendoring
├── scripts/
│   ├── install.md          # 手装步骤
│   ├── install-skills.sh   # 薄脚本：拷 skills
│   └── install-skills.ps1
└── templates/
    ├── skills/
    │   ├── global/         # 可再分发的全局 skill（v0.1 占位）
    │   └── examples/quantum/  # 量子知识图谱领域示例 skill
    ├── rules/
    │   ├── AGENTS.global.md
    │   └── examples/AGENTS.quantum-kg.md
    ├── mcp/
    │   ├── mcp.minimal.example.toml
    │   ├── mcp.research.example.toml
    │   └── mcp.md
    └── workflows/
        ├── research-topic.md
        ├── citation-audit.md
        └── examples/quantum-three-tier-doc.md
```

## 装什么

| 模块 | 内容 | 安装方式 |
|---|---|---|
| **Skills** | `examples/quantum/*` 等 | 薄脚本或手动拷到 skills 目录 |
| **Rules** | `AGENTS.*.md` | 手动合并进全局/项目 `AGENTS.md` |
| **MCP** | 两档示例 toml + 说明 | 手动贴进 `config.toml` 的 `[[plugins]]` |
| **Workflows** | 调研 / 引用审计 / 三层文档 | 当 playbook 读，或拷到自有 workflows 目录 |

## 快速开始

1. Clone 本仓。
2. 读 `scripts/install.md`。
3. 装 skills（任选）：

```bash
# Git Bash / macOS / Linux
./scripts/install-skills.sh --target global --set quantum
./scripts/install-skills.sh --target project --set quantum
```

```powershell
# Windows PowerShell
.\scripts\install-skills.ps1 -Target global -Set quantum
.\scripts\install-skills.ps1 -Target project -Set quantum
```

4. 合并 `templates/rules/AGENTS.global.md` → Reasonix 全局 `AGENTS.md`（按需改）。
5. 从 `templates/mcp/` 选一档，把 `[[plugins]]` 片段并入本机 `config.toml`；密钥只用环境变量。
6. 需要调研/写分析时，打开 `templates/workflows/` 按步骤跑。

### Reasonix 路径速查

| 用途 | 常见位置 |
|---|---|
| 全局配置 | Windows: `%AppData%/reasonix/config.toml`；也见 `~/.reasonix/` |
| 全局 AGENTS | `%AppData%/reasonix/AGENTS.md` |
| 全局 skills | `~/.reasonix/skills/` 或 `config.toml` → `[skills].paths` |
| 项目 skills | `<repo>/.reasonix/skills/` |
| 项目 AGENTS | `<repo>/AGENTS.md` 或项目约定路径 |
| 密钥 | Reasonix 全局 `.env`（**不要提交**） |

具体以你本机 Reasonix 版本文档为准。

## 设计边界（v0.1）

**进仓**

- 可公开模板与自有/可再分发 skill 正文
- MCP 示例（`${ENV}` 占位）
- 通用 workflow + 领域示例

**不进仓**

- `.env` / credentials / sessions / cache / desktop 窗口状态
- 真实 memory 内容、本机绝对路径、个人称呼类偏好
- 社区 skill 整包 vendoring（见 `SOURCES.md`）

## 维护

1. 改模板 → 提交本仓。
2. 再跑安装脚本或手动同步到本机。
3. 新增第三方能力 → 只更新 `SOURCES.md`，默认不拷源码进仓。

## License

MIT。`SOURCES.md` 中外链项目遵循其各自许可。
