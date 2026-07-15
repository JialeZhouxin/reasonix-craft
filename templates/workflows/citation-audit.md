# Workflow: 引用一致性审计

适用于分析/综述 Markdown：保证「正文引用 ↔ Reference 条目 ↔ 原文含义」一致。

## 目标

1. 无 orphan：正文 `[citation:N]` 在 Reference 都有定义  
2. 无 unused：Reference 条目至少被正文用一次  
3. **语义一致**：数值、条件、措辞不与原文冲突  

## 步骤

### 1. 自动化缺口（若项目有脚本）

```bash
# 示例：项目内 gen_sidebar.py
python scripts/gen_sidebar.py <file>.md --audit
```

记录 `orphan_refs` / `unused_refs`。

### 2. 修结构缺口

- orphan → 补 Reference 或改正文编号  
- unused → 删条目或在正文真正使用  
- 条目格式统一（作者、标题、出处、DOI/URL）

### 3. 内容一致性（不可跳过）

对每个 `[citation:N]`：

1. 抽出其支撑的断言  
2. 打开对应论文/来源定位段落  
3. 核：数字、单位、实验条件、是否被过度泛化  
4. 偏差 → 改文或改引用；推测性表述降级标注  

### 4. 再跑审计

结构清零后，再扫一遍语义。

### 5. （可选）同步 HTML

若站点从 MD 生成 HTML，按项目 skill（如 `html-sync-from-md`）更新 nav/引用块。

## 审查记录模板

```text
引用内容一致性审查记录：
[citation:N]
  - 断言："..."
  - 原文：... → 一致 / 已修正 / 无法核实
汇总：X 条引用，Y 项断言，Z 处修正
审查人： | 日期：
```

## 完成定义

- [ ] orphan/unused = 0  
- [ ] 核心参数已交叉或已标注差异  
- [ ] 审查记录已写入文档或旁路日志  
