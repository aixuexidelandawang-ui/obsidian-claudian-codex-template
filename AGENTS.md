# Obsidian Paper Reading Vault

This vault is configured for shared academic paper reading with Obsidian, Claudian, Codex, and the bundled `paper` skill.

## Working Style

- Treat this directory as an Obsidian vault.
- Keep source PDFs in place. Do not move, rename, or delete them unless the user explicitly asks.
- Prefer Chinese annotations by default.
- When the user asks to process papers, use the bundled `paper` skill.

## Paper Skill Config

paper_vault_dir: .
paper_pdf_inbox: 论文pdf
paper_notes_dir: 笔记
paper_html_dir: 笔记/html
paper_output_mode: dual
paper_annotation_lang: zh
paper_output_dir: 笔记

## Default Paper Workflow

- Put PDFs into `论文pdf/`.
- Run `/paper inbox` in Claudian or Codex.
- Markdown notes are created in `笔记/`.
- Browser-readable HTML reading pages are created in `笔记/html/`.

