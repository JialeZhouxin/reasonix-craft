---
name: paper-research-workflow
description: End-to-end workflow for researching any technical/scientific topic: parallel requirement+search, paper/PDF acquisition, structured note creation, subagent-based parallel extraction, cross-source integration, content-level citation audit. Use when user asks to research a technical topic, analyze papers, write a survey/summary/analysis document, or create structured knowledge base entries from multiple sources.
---

# Paper Research Workflow

通用文档调研流程：需求 → 搜索 → 资料获取 → 结构化笔记先行 → 并行提取 → 集成 → 内容审计。

适用任何技术/科学主题的深度调研。

---

## Stage 0: Pre-flight

```
.autoresearch/<task-id>/
├── task_spec.md        # 目标、范围、非目标、成功标准
├── progress.json       # 当前进度
├── findings.jsonl      # 每条发现一行 JSON
└── sources/            # PDF + extracted text + web snapshots
```

**创建 task_id**：`YYYYMMDD-HHMMSS-slug`，防冲突。

---

## Stage 1: Parallel Requirements + Search

**不要串行**。同时做：

```
[主线程] grill-me 式提问（scope？source tier？output format？）
[后台]   search academic DB (arXiv/PubMed/Semantic Scholar/Crossref)
[后台]   web_fetch(官网, Wikipedia, 权威媒体)
[后台]   check existing files in target directory
```

**决策 checklist**（在任务 spec 中记录）：
- [ ] 输出格式（实体文件 / analysis.md / 技术报告 / survey）？
- [ ] 来源层级（1st papers / 2nd media / mixed）？
- [ ] 核心文献确认（DOI / arXiv ID / PMID）
- [ ] 搜索关键词在不同引擎上验证

---

## Stage 2: Source Acquisition

**下载 + 提取文本**：

```
source list → batch download → PDFs/HTML → text extraction → plain text
```

**通用获取策略**（按优先级）：

| 来源 | 获取方式 | Fallback |
|------|----------|----------|
| arXiv | `arxiv.org/pdf/<ID>` via curl | abstract page text |
| DOI | DOI API + PDF link | Crossref metadata |
| PubMed | PMC OAI API | PubMed abstract |
| 网页 | web_fetch / readability | cached version |
| 微信公众号/CSDN | 专用 fetch 工具 | manual copy |

**组织方式**：
```
sources/
├── <source-id>.pdf
├── <source-id>.txt
└── sources_index.json    # id → title/authors/DOI/url
```

---

## Stage 3: Structured Note First

**先写结构化笔记，再写分析文档**。

结构化笔记包含：
- YAML frontmatter / 元数据（name, sources, tags, last_updated）
- 核心概述
- 技术架构/系统组成（必要时用 ASCII 图）
- 关键参数/指标表格
- 时间线/版本演进
- Reference（格式一致）

**匹配目标目录已有文件的格式**（分析同目录下模板文件）。

---

## Stage 4: Parallel Extraction

对每篇核心文献，用 `task()` 子任务提取：

```
Input:  source text (~50k chars)
Output: structured JSON:
{
  "source_id": "2512.07182",
  "key_findings": [
    {"topic": "Architecture", "claim": "具体断言", "evidence": "Section 2.1"}
  ],
  "parameters": [
    {"name": "参数名", "value": "具体值", "condition": "测量条件"}
  ],
  "citations_needed": ["引用内容"]
}
```

一次 parallel_tasks 调度 3-5 个子任务并行。每个子任务处理一篇文献。

---

## Stage 5: Integration

将子任务结果合并到最终文档：

```
final_doc 结构：
├── 1 系统/领域综述
├── 2 核心技术/架构细节（含多源交叉对比表格）
├── 3 性能/指标/评估（定量对比）
├── 4 跨文献发现（独特性贡献对比）
├── Appendix: citation 对照表
└── 引用审计记录（最后写）
```

**合并规则**：
- 同一参数在不同来源有差异 → **必须标注说明**
- 所有 `[citation:N]` 在写入时就标记来源 ID
- 不同来源类型（论文 vs 官方文档 vs 媒体）的区分标记

---

## Stage 6: Content Citation Audit

**核心原则：核对断言与原文的一致性，不是数编号。**

对最终文档的每条 `[citation:N]`：
1. 提取该编号对应的上下文断言（数值/语义）
2. 打开原文定位相关段落
3. 核对一致性
4. 发现偏差 → **修正并标注变更**

**审查记录格式**（写入文档末尾）：

```
---
引用内容一致性审查记录：

[citation:2]
  - "具体数值 X" → 原文 Section Y: "Z" ✓
  - ...（逐条列明）

汇总：N 条引用，M 项断言，0 处偏差
审查人：xxx | 日期：YYYY-MM-DD
---
```

**输出文件**：最终文档（含审计记录）+ 同步更新结构化笔记的 source 引用。

---

## Quick Start

```
1. 用户："调研 XX 技术"
2. 创建 .autoresearch/<task-id>/
3. Stage 1: 并行确认需求 + 搜索学术/网络来源
4. Stage 2: 下载核心文献 + 提取文本
5. Stage 3: 检查目标目录下格式模板 → 创建结构化笔记
6. Stage 4: parallel_tasks 提取关键信息
7. Stage 5: 合并写入最终文档
8. Stage 6: 内容审计 → 追加审计记录
```

## Error Handling

| 问题 | 处理 |
|------|------|
| 中文搜索分词失效 | 换英文 query + 限定站点 |
| PDF 下载限制 | 改用 HTML abstract / 第三方镜像 |
| 网站反爬 | 用 archive.org / Google cache |
| 来源间数据矛盾 | 文档中标注差异，不单取一方 |
| 专利搜索 | Google Patents / 各国专利局（需手动） |
