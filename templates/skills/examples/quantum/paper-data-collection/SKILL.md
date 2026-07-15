---
name: paper-data-collection
description: Parallel search across arXiv/CrossRef/Google Scholar/Wikipedia for company-specific photonic quantum computing papers. Download PDFs, build sources_index.json citation map, tag source tiers (1st/2nd/3rd). Use when researching a new quantum computing company or technology route's paper portfolio.
---

---
name: paper-data-collection
description: Parallel search across arXiv/CrossRef/Google Scholar/Wikipedia for company-specific photonic quantum computing papers. Download PDFs, build sources_index.json citation map, tag source tiers. Use when researching a new quantum computing company or technology route.
---

# Paper & Data Collection

## 工作流

### Phase 1: 并行搜索

```
公司名 + 技术关键词 → [arXiv / CrossRef / Google Scholar / Wikipedia / 行业媒体] → 论文列表
```

**搜索策略**（按优先级递减）：

| 来源 | 搜索什么 | 定位 |
|------|---------|------|
| arXiv | 核心论文全文 + 参考文献列表 | 1st 来源首选 |
| Google Scholar | 引用量、相关论文、注意 Nature paywall | 1st 来源定位 |
| Wikipedia | 公司时间线、融资、设施、公开路线图 | 2nd 来源 |
| Semiconductor Engineering | 晶圆代工、良率、供应链 | 1st 行业分析 |
| 公司官网 (via `web_fetch`)| 技术白皮书、性能指标 | 1st 来源 |

**使用 `parallel_tasks` 同时搜索多源**，每个搜索任务返回论文标题 + 作者 + DOI/arXiv ID。

### Phase 2: 下载 PDF

```bash
# arXiv 下载
curl -L -o "sources/paper_name.pdf" "https://arxiv.org/pdf/XXXX.XXXXX"

# PMC open access（Nature 论文走 PMC）
web_fetch "https://www.ncbi.nlm.nih.gov/pmc/articles/PMCXXXXX/"
```

**paywall 策略**：
1. arXiv 版本优先
2. Nature PMC open access 其次
3. 用户提供 PDF（写操作让用户知道缺少哪篇）

### Phase 3: 建引用映射表

在团队目录下的 `sources/` 中创建 `sources_index.json`：

```json
{
  "A1": {
    "id": "A1",
    "source": "arXiv:2103.02109",
    "path": "sources/A1_x8.pdf",
    "tier": "1st",
    "title": "Quantum circuits with many photons on a programmable nanophotonic chip",
    "doi": "10.1038/s41586-020-XXXXX"
  }
}
```

同时生成 `sources/README.md` 摘要表，含来源层级和下载状态。

### 关键标记

- **1st 来源**：论文、公司官方技术页
- **2nd 来源**：Wikipedia、IEEE Spectrum、行业报告
- **⚠️ 推测**：无直接来源时使用此标记

### 交付物

- `sources/` 下 PDF 文件
- `sources/sources_index.json`
- `sources/README.md`（论文摘要表）
- `task_spec.md`（记录搜索参数和缺失论文）

### 注意事项

- arXiv API 有速率限制（间隔 3 秒以上）
- Nature paywall 可通过 PMC 绕过（检查 `pmc` 前缀的 DOI）
- 行业新闻（3rd 来源）尽量跳过，优先找原始论文
- 每篇论文确认 DOI 后再建引用映射
