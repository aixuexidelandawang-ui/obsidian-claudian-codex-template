# Obsidian Claudian + Codex 配置模板

这是一个给 Obsidian vault 使用的 Claudian + Codex 最小配置模板。

适合想把 Codex 接入 Obsidian 写作、整理资料、改稿、生成播客脚本或做知识库协作的人。模板只包含配置文件，不包含个人 vault 内容、会话记录、API key，也不包含 Claudian 插件本体。

## 你需要先准备

1. 安装 Obsidian 桌面版。
2. 安装 Codex CLI，并确认终端里可以运行：

```bash
codex --version
```

3. 在 Obsidian 的社区插件市场安装并启用 Claudian。

## 使用方法

1. 下载这个仓库。
2. 打开你的 Obsidian vault 根目录。
3. 把本仓库里的 `.obsidian` 和 `.claudian` 两个文件夹复制到你的 vault 根目录。
4. 如果系统提示是否合并文件夹，选择合并。
5. 重启 Obsidian。
6. 打开 Claudian，默认 provider 应该是 `Codex`，默认模型是 `gpt-5.4`。

## 配置内容

模板会设置：

- Claudian 默认使用 `codex` provider
- 默认模型为 `gpt-5.4`
- Codex safe mode 为 `workspace-write`
- 推理强度为 `high`
- 不写死任何本机 Codex 路径
- 不包含任何 API key
- 不包含任何历史对话

## 如果 Obsidian 找不到 Codex

如果你从 Dock 或 Finder 打开 Obsidian，插件可能找不到终端里的 `codex` 命令。

解决方法：

1. 在终端运行：

```bash
which codex
```

2. 复制输出路径，例如：

```text
/opt/homebrew/bin/codex
```

3. 在 Obsidian 里打开 Claudian 设置。
4. 找到 Codex CLI path，填入上面的完整路径。
5. 重启 Obsidian。

## 不要上传这些内容

如果你要基于这个模板做自己的分享，注意不要上传：

- `.claudian/sessions/`
- 任何论文正文、PDF、参考文献或私人笔记
- `OPENAI_API_KEY`
- `ANTHROPIC_API_KEY`
- 代理地址、私有服务器地址
- 写死的本机路径，比如 `/Users/你的用户名/...`

## 常见问题

### 必须安装 Claude Code 吗？

不需要。这个模板默认走 Codex provider。

### 为什么仓库里没有 Claudian 的 `main.js`？

Claudian 是第三方插件。为避免插件许可和版本问题，这个仓库只提供配置模板。请在 Obsidian 社区插件市场安装 Claudian 插件本体。

### 模型可以换吗？

可以。在 Claudian 设置里切换 Codex 模型即可。这个模板默认使用 `gpt-5.4`。
