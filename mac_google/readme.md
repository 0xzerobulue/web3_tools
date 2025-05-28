# Chrome 多实例管理工具（macOS）

本项目包含两个 Bash 脚本：

* `open_G.sh`：用于打开多个带独立用户数据目录的 Google Chrome 实例
* `close_G.sh`：用于关闭指定范围内的 Chrome 实例

适用于在 macOS 上模拟多个独立浏览器环境（如测试、教学或自动化任务）。

---

## 📂 文件说明

| 文件名          | 描述                                        |
| ------------ | ----------------------------------------- |
| `open_G.sh`  | 启动多个 Chrome 实例，每个实例使用独立的用户数据目录，并显示不同的编号页面 |
| `close_G.sh` | 根据编号范围关闭对应的 Chrome 实例                     |

---

## ✅ 使用前准备

1. 确保你的 macOS 系统已安装 \[Google Chrome]。
2. 确保终端有执行脚本的权限：

   ```bash
   chmod +x open_G.sh close_G.sh
   ```

---

## 🚀 脚本使用说明

### `open_G.sh`

#### 启动单个 Chrome 实例：

```bash
./open_G.sh 3
```

> 将使用 `$HOME/Chrome_Profiles/Profile_3` 作为 `--user-data-dir`，并显示“浏览器 3”页面。

#### 启动多个 Chrome 实例（最大支持 10 个）：

```bash
./open_G.sh 1 5
```

> 依次启动 Profile\_1 到 Profile\_5 的 5 个 Chrome 实例，每个实例打开一个编号网页。

#### 参数限制：

* 起始编号必须 ≤ 结束编号
* 总数不得超过 10 个（防止系统卡顿）

---

### `close_G.sh`

#### 关闭单个实例：

```bash
./close_G.sh 3
```

#### 关闭多个实例：

```bash
./close_G.sh 1 5
```

> 查找使用 `$HOME/Chrome_Profiles/Profile_N` 的 Chrome 进程并关闭。

---

## 📁 用户数据目录结构

所有 Chrome 实例将使用自定义目录：

```
~/Chrome_Profiles/
├── Profile_1/
├── Profile_2/
├── ...
```

每个目录作为 Chrome 的 `--user-data-dir` 参数，从而实现会话、缓存、插件等数据完全隔离。

---

## 🛠️ 依赖

* macOS
* Google Chrome（默认应用名为 `"Google Chrome"`）
* [`jq`](https://stedolan.github.io/jq/)（用于 URL 编码）

安装 `jq`（如未安装）：

```bash
brew install jq
```

---

## 🧹 注意事项

* 打开的页面使用 `data:text/html` 协议显示编号标题，适合快速验证实例。
* 建议不要同时打开超过 10 个实例，避免资源消耗过大。
* 如需关闭异常挂起的 Chrome 实例，可手动运行 `kill` 或 `kill -9`。

---

## 📄 许可

MIT License

---

如果你需要支持更多功能，比如命令行参数指定网页内容、自定义 Chrome 路径等，也可以继续扩展这两个脚本。如需我帮你扩展说明也可以告诉我。
