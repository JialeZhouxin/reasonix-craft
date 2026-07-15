# quantum example skills

来自量子计算知识图谱类项目的 **领域示例** skill，不是通用默认全局包。

| Skill | 用途 |
|---|---|
| `citation-audit` | 引用完整性审计、修洞、再生 HTML |
| `cross-route-comparison` | 跨公司/路线对比表 |
| `html-sync-from-md` | Markdown → WIRED 风格 HTML 同步 |
| `init-three-tier-doc` | 三层文档骨架（analysis / principles / engineering） |
| `paper-data-collection` | 多源论文检索与 sources 索引 |
| `quantum-paper-research` | 端到端论文调研工作流 |

安装到**项目**（推荐）：

```bash
./scripts/install-skills.sh --target project --set quantum
# 或指定项目根
./scripts/install-skills.sh --target project --set quantum --project-root /path/to/repo
```

依赖提示：部分 skill 假定项目内有 `scripts/gen_sidebar.py`、uv/python 等；按 SKILL.md 准备。
