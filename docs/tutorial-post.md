# 教学帖草稿：把 Codex 接进 Obsidian，让它直接帮你写作和整理资料

## 这个教程适合谁

如果你平时用 Obsidian 写稿、整理论文、做播客脚本、拆书或管理资料库，这个配置可以让 Codex 直接在你的 vault 里工作。

它能做的不是简单聊天，而是：

- 读取当前 vault 里的笔记
- 帮你整理目录和材料
- 改写、扩写、提炼内容
- 生成播客大纲、逐字稿和选题脚本
- 在你的授权范围内创建或修改 Markdown 文件

## 效果图建议

配图 1：Obsidian 里打开 Claudian 侧边栏。

配图 2：Claudian 设置页里选择 Codex。

配图 3：让 Codex 根据资料生成播客大纲。

配图 4：Codex 在 vault 里新建或修改 Markdown 文件。

## 第一步：安装 Codex CLI

先确认电脑里能运行 Codex：

```bash
codex --version
```

如果没有安装，需要先安装 Codex CLI。

## 第二步：安装 Claudian

在 Obsidian 里：

1. 打开设置。
2. 进入社区插件。
3. 搜索 Claudian。
4. 安装并启用。

## 第三步：下载配置模板

下载这个 GitHub 仓库，然后把里面的两个文件夹复制到你的 vault 根目录：

```text
.obsidian
.claudian
```

复制时选择合并文件夹。

## 第四步：重启 Obsidian

重启后打开 Claudian，它默认会使用 Codex provider，模型是 `gpt-5.4`。

## 如果找不到 Codex

有些 Mac 用户从 Dock 打开 Obsidian 时，插件找不到终端里的 `codex`。

这时在终端运行：

```bash
which codex
```

把输出路径填到 Claudian 的 Codex CLI path 里。

## 推荐的第一个提示词

```text
请先阅读这个 vault 的目录结构，不要修改文件。然后告诉我这里有哪些材料，适合整理成哪些播客选题。
```

确认它理解 vault 后，再让它开始写：

```text
基于当前资料，帮我设计一期 12 分钟播客的结构。要求有开头钩子、三段主体、结尾观点和标题备选。
```

## 安全提醒

不要把自己的 `.claudian/sessions/` 上传到网上，里面可能有历史对话。

不要上传 API key、论文全文、私人笔记和任何未授权材料。

