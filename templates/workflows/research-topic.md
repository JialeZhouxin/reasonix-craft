# Workflow: 通用主题调研

端到端调研任意技术/科学主题。可与 skill `quantum-paper-research` / 论文检索 MCP 配合。

## 0. Pre-flight

建任务目录（示例）：

```text
.autoresearch/<task-id>/
├── task_spec.md
├── progress.json
├── findings.jsonl
└── sources/
```

`task_id`：`YYYYMMDD-HHMMSS-slug`。

`task_spec.md` 至少写清：目标、范围、非目标、成功标准、输出形态。

## 1. 需求对齐（短）

- 受众是谁？决策还是综述？
- 时间范围 / 必须覆盖的子题？
- 引用严格度（百科级 vs 论文级）？

## 2. 并行搜索

多源并行（arXiv、交叉引用库、官网、权威二次来源）：

- 每条结果记录：标题、作者、年份、ID/DOI/URL、为何相关
- 先列清单，再下载，避免无目录 PDF 堆积

## 3. 获取全文

优先级示例：

1. arXiv / 开放获取 PDF  
2. 出版社 OA / PMC  
3. 用户提供 PDF  

本地索引建议：`sources_index.json`（id → 路径 → 层级 1st/2nd/3rd）。

## 4. 结构化笔记先行

每篇核心文献一页笔记：

- 问题 / 方法 / 关键结果（带页码或章节）
- 可复用数据点（表格化）
- 局限与与课题的关系

## 5. 综合成文

- 按问题组织，不按论文列表堆砌
- **事实句带引用**；推论与推测分开标
- 冲突数据并列表述，不静默选边

## 6. 引用与一致性审查

走 `citation-audit` workflow：

- 每个引用能回到原文核对数值/语义
- 无源断言删除或降级为推测

## 完成定义

- [ ] `task_spec` 成功标准满足  
- [ ] 核心结论有可查来源  
- [ ] 审查记录已附或已存档  
