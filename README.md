# Obsidian Claudian + Codex 论文阅读仓库模板

这是一个给 Obsidian vault 使用的共享论文阅读模板。下载后，按复制文件夹的方式放进你的 Obsidian 仓库，再安装一次内置的 `paper` skill，就可以在 Claudian 里用 Codex 处理论文。

模板包含：

- Obsidian 启用 Claudian 的基础配置
- Claudian 默认使用 Codex provider 的配置
- 一个可直接安装的 Codex `paper` skill
- 开箱即用的论文目录结构：`论文pdf/`、`笔记/`、`笔记/html/`
- vault 级 `AGENTS.md`，让 Codex 知道论文输入和输出目录

## 你需要先准备

1. 安装 Obsidian 桌面版。
2. 在 Obsidian 社区插件市场安装并启用 Claudian。
3. 安装 Codex CLI，并确认终端里可以运行：

```bash
codex --version
```

## 一次配置步骤

### 1. 下载这个仓库

可以从 GitHub 下载 ZIP，也可以用 git clone。

### 2. 复制到你的 Obsidian vault

打开下载后的文件夹，把下面这些内容复制到你的 Obsidian vault 根目录：

```text
.obsidian/
.claudian/
.codex/
AGENTS.md
install-paper-skill.sh
论文pdf/
笔记/
```

如果系统提示是否合并文件夹，选择合并。

### 3. 安装内置 paper skill

打开 macOS 的“终端”应用，然后输入下面的命令。

先进入你的 Obsidian vault 根目录。把下面的路径换成你自己的 vault 路径：

```bash
cd "/Users/你的用户名/Documents/你的Obsidian仓库"
```

如果你的 vault 就是刚复制好的这个模板目录，可以输入：

```bash
cd "/Users/lunatic-lazy/Desktop/obsidian-claudian-codex-template"
```

然后运行安装脚本：

```bash
./install-paper-skill.sh
```

这个脚本会把仓库里的：

```text
.codex/skills/paper/
```

复制到：

```text
~/.codex/skills/paper/
```

如果你不想运行脚本，也可以手动复制：

```text
你的 vault/.codex/skills/paper  ->  ~/.codex/skills/paper
```

### 4. 重启 Obsidian

重启后打开 Claudian。默认 provider 应该是 `Codex`，默认模型是 `gpt-5.4`。

## 日常使用

### 批量处理 PDF

把 PDF 放进：

```text
论文pdf/
```

然后在 Claudian 里输入：

```text
/paper inbox
```

输出会生成到：

```text
笔记/
├── Author-YYYY-keyword.md
└── html/
    └── Author-YYYY-keyword.html
```

Markdown 笔记适合在 Obsidian 里阅读和链接，HTML 文件适合在浏览器里看双栏精读批注。

### 精读单篇 PDF

```text
/paper read 论文pdf/你的论文.pdf
```

### 搜索论文

```text
/paper find "cognitive load LLM"
/paper find "检索增强生成" --top 10
```

### 生成引用

```text
/paper cite [[Author-YYYY-keyword]]
```

## 默认 paper 配置

默认配置写在 vault 根目录的 `AGENTS.md`：

```text
paper_vault_dir: .
paper_pdf_inbox: 论文pdf
paper_notes_dir: 笔记
paper_html_dir: 笔记/html
paper_output_mode: dual
paper_annotation_lang: zh
paper_output_dir: 笔记
```

如果你想换目录，只需要改 `AGENTS.md` 里的这些路径。

## 如果 Obsidian 找不到 Codex

如果 Claudian 里没有 Codex 选项，或者选择 Codex 后运行失败，通常是 Obsidian 找不到 `codex` 命令。每台电脑的 Codex 路径都可能不同，不要直接照抄别人的 `/opt/homebrew/bin/codex`。

### macOS

1. 打开“终端”应用。
2. 输入：

```bash
which codex
```

3. 如果终端输出了一行路径，把它完整复制下来。

常见输出可能是：

```text
/opt/homebrew/bin/codex
```

也可能是：

```text
/usr/local/bin/codex
```

或者其他路径。以你自己电脑的输出为准。

4. 打开 Obsidian 设置。
5. 找到 Claudian 设置。
6. 找到 `Codex CLI path`。
7. 粘贴刚才 `which codex` 输出的完整路径。
8. 重启 Obsidian。

如果 `which codex` 没有任何输出，说明这台 Mac 还没有安装 Codex CLI，或者 Codex 没有被加入终端 PATH。先安装好 Codex CLI，再重新运行 `which codex`。

### Windows

1. 打开“命令提示符”或 PowerShell。
2. 输入：

```powershell
where codex
```

3. 如果输出了一行或多行路径，复制其中指向 `codex` 可执行文件的完整路径。

常见输出可能类似：

```text
C:\Users\你的用户名\AppData\Roaming\npm\codex.cmd
```

也可能是其他位置。以你自己电脑的输出为准。

4. 打开 Obsidian 设置。
5. 找到 Claudian 设置。
6. 找到 `Codex CLI path`。
7. 粘贴刚才 `where codex` 输出的完整路径。
8. 重启 Obsidian。

如果 `where codex` 提示找不到文件，说明这台 Windows 电脑还没有安装 Codex CLI，或者 Codex 没有被加入 PATH。先安装好 Codex CLI，再重新运行 `where codex`。

### 怎么确认已经切到 Codex

重启 Obsidian 后，打开 Claudian：

- 如果底部模型显示 `Haiku`、`Sonnet` 或 `Claude`，说明还在 Claude provider。
- 点击模型名称，切换到 `Codex` provider。
- 模型选择 `gpt-5.4` 或你能看到的 GPT 模型。
- Effort 可以保持 `High`。

## 仓库里各文件夹的作用

```text
.obsidian/                 Obsidian 插件启用配置
.claudian/                 Claudian 的 Codex 默认配置
.codex/skills/paper/       随仓库分发的 paper skill 安装源
论文pdf/                    PDF 收件箱
笔记/                       Obsidian Markdown 论文笔记
笔记/html/                  浏览器 HTML 精读页
AGENTS.md                  Codex 项目级说明和 paper 默认配置
install-paper-skill.sh     Mac/Linux 一键安装 paper skill 脚本
```

## 不要上传这些内容

如果你要把这个仓库公开分享，注意不要上传：

- `.claudian/sessions/`
- 任何 API key
- `.env`
- 私人代理地址、私有服务器地址
- 写死的本机路径，比如 `/Users/你的用户名/...`
- 未确认版权允许分享的 PDF、论文正文或私人资料

仓库默认已经忽略 `论文pdf/` 里的 PDF 文件。

## 常见问题

### 必须安装 Claude Code 吗？

不需要。这个模板默认走 Codex provider。

### 为什么仓库里没有 Claudian 的 `main.js`？

Claudian 是第三方插件。为避免插件许可和版本问题，这个仓库只提供配置模板。请在 Obsidian 社区插件市场安装 Claudian 插件本体。

### paper skill 在哪里？

仓库内置在：

```text
.codex/skills/paper/
```

运行 `./install-paper-skill.sh` 后，它会被复制到 Codex 默认读取的：

```text
~/.codex/skills/paper/
```

### 模型可以换吗？

可以。在 Claudian 设置里切换 Codex 模型即可。这个模板默认使用 `gpt-5.4`。
