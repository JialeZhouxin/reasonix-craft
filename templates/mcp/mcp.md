# MCP 模板说明

Reasonix 在 `config.toml` 里用 `[[plugins]]` 声明 MCP server。  
`${VAR}` / `${VAR:-default}` 从环境展开；**密钥只进本机 env / `.env`，不进 git**。

## 两档示例

| 文件 | 场景 |
|---|---|
| `mcp.minimal.example.toml` | 记忆 + 网页搜索，日常最小集 |
| `mcp.research.example.toml` | 再加论文检索 + Chrome DevTools |

## 合并方式

1. 打开本机 Reasonix `config.toml`（常见：`%AppData%/reasonix/config.toml`）。
2. 复制需要的 `[[plugins]]` 块到文件中 MCP 区域。
3. 设置环境变量（见下表），**不要**把真实值写进 toml 再提交。
4. 重启 Reasonix / 重载 MCP。

## 环境变量

| 变量 | 谁用 | 说明 |
|---|---|---|
| `PAPER_SEARCH_MCP_UNPAYWALL_EMAIL` | paper-search-mcp | Unpaywall 要求的联系邮箱 |
| （各搜索/模型 key） | 视你启用的 server | 按上游文档命名 |

## 常见坑

- `open-websearch` 若绑固定端口，可能 `EADDRINUSE`：关掉占端口进程或改配置。
- `chrome-devtools-mcp --autoConnect` 需本机 Chrome/DevTools 可连。
- `uvx` / `npx` 需已安装且在 PATH。

## 安全

- 示例里的 email 使用 `${PAPER_SEARCH_MCP_UNPAYWALL_EMAIL}`，**禁止**提交个人邮箱。
- 不把 `credentials`、全局 `.env` 拷进本模板仓。
