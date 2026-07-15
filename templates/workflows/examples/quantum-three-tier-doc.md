# Workflow 示例: 量子公司三层文档初始化

领域示例。配合 skill `init-three-tier-doc`。

## 目标

为新技术路线/公司搭三层文档，而不是先写成长杂文。

## 目录

```text
{route}/teams/{company}/
├── analysis.md           # 论文深挖
├── principles.md         # 物理原理链
└── {company}-analysis.md # 工程可行性（供应链/成本/竞争）
```

## 步骤

1. **定 route 与 company 目录名**（kebab-case）  
2. **跑/照抄** `init-three-tier-doc` 骨架  
3. **paper-data-collection**：多源检索 → `sources/` + `sources_index.json`，标 1st/2nd/3rd  
4. **先填 analysis.md** 论文级事实（带 citation）  
5. **principles.md** 自下而上机制，链回 analysis 引用  
6. **工程评估文** 只写可溯源的工艺/产能/竞品公开信息  
7. **citation-audit** workflow 收尾  

## 完成定义

- [ ] 三文件存在且 frontmatter/来源字段齐全  
- [ ] 核心指标有引用且已做一致性抽查  
- [ ] 与项目 `AGENTS` 三级来源规范不冲突  

## 非目标

- 不在初始化阶段写新闻流水账  
- 不把 3rd 来源包装成 1st  
