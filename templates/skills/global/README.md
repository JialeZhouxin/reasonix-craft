# global skills

可再分发、适合装到全局 `~/.reasonix/skills/` 的 skill。

## 已入库

| Skill | 用途 |
|---|---|
| `md-to-styled-html` | Markdown → 单文件风格化 HTML（KaTeX、sidebar、awesome-design-md） |

## 策略（P1）

- 默认**不** vendoring 未确认许可的社区 skill。
- 新增：确认许可与脱敏 → 放入 `global/<skill-name>/` → 更新根目录 `SOURCES.md`。
- 仍外链的能力见 `SOURCES.md`。

## 安装

```bash
./scripts/install-skills.sh --target global --set global
# 或项目
./scripts/install-skills.sh --target project --set global
```
