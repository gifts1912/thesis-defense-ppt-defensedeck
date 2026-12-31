# Thesis Defense PPT & Slides · DefenseDeck

Thesis defense PPT and academic slides: turn a Word dissertation or thesis into an editable PowerPoint presentation (.pptx) for defense, proposal or group meeting with school templates, figures and speaker notes locally.

![Review a Word study as slides with confidence intervals and speaker notes](https://www.zhiyuanv.com/gifs/demo-defensedeck-en.gif)

Adapted from <a href="https://doi.org/10.1371/journal.pone.0278490">Bakour et al., PLOS ONE (2022)</a> under <a href="https://creativecommons.org/licenses/by/4.0/">CC BY 4.0</a>.

## Features

- Plan the pages from your speaking time for a bachelor's, master's or doctoral defense, a proposal, a mid-term review or a group meeting
- Carry over the thesis's own figures and equations, and rebuild its tables as native PowerPoint tables
- Check numbers and technical names on the slides against the thesis, and send back what is not there
- Use your school's .pptx or .potx template, or a built-in academic theme
- Preview each slide, edit the text in place, drag pages into order, then export an editable PPTX with speaker notes and suggested times
- Get a script and a list of likely committee questions as a Word file; files are processed on your computer

Planning, previewing and editing four slides are free. Viewing and exporting your own full deck needs Pro; each thesis can be exported twice as a 4-slide trial first. The built-in example always exports in full. Digital product: no change-of-mind refunds after payment, except where required by law.

# 论文答辩PPT与开题报告PPT · DefenseDeck

论文答辩PPT与开题报告PPT：毕业设计与学位论文转PPT，把Word做成可编辑论文PPT与组会PPT；按时长做PPT生成、套学校模板、原样搬图表公式核对数字并附答辩讲稿与答辩问题；本机处理。

## 能做什么

- **读论文**：读 Word 论文（.docx）或 Markdown 大纲，认出题目、作者、导师、摘要、各级章节、图（含一条题注下的几张分图、裁剪过的图、用无框表格排的图）、表（含合并单元格）、独立公式和参考文献。论文本身不会被改动。
- **按时长排页**：本科、硕士、博士答辩，开题、中期、组会各有自己的结构；正文约每分钟 0.85 页，留出一两分钟机动。每页有建议用时，讲稿念起来会不会超时直接看得到。
- **图表公式原样搬**：要求“图表都放进去”时，按论文顺序全部排好，时间不够就把两张小图表并在一页；图按原比例放大；表格重建成 PPT 的原生三线表，对比表里“本文……”那一行自动加粗；公式是能双击编辑的原生公式。
- **数字和论文核对**：模型写的标题、要点、讲稿里，带小数、百分号或两位以上的数字，以及英文术语、引号里的词，都要能在论文里找到，否则退回重写。你自己改的内容只提醒，不拦。
- **套学校模板**：给一份 .pptx 或 .potx，用它的母版、版式、校徽和字体，原来的示例页自动去掉；没有模板时有四套内置学术主题。
- **侧栏里改**：逐页预览（位置和字号与导出一致），点文字就能改，拖动缩略图调顺序，加页、删页、加图表，能撤销。
- **导出**：`<论文>-答辩.pptx`，文字、表格、公式都能在 PowerPoint 和 WPS 里改，每页备注带讲稿和建议用时；另有一份 Word，放逐页讲稿和可能被问的问题。写出后重新打开逐项检查；再次导出会更新自己上次写的文件，你在 PowerPoint 或 WPS 里改过的那份不会被覆盖，新的另起名字。

## 模型做什么、插件做什么

插件不调用任何模型。读论文、排页、放图表、套模板、核对、导出都由插件按规则做；把原文压缩成要点、写讲稿、想问题，由你正在用的模型做，每批只拿到要写的那几页对应的论文段落。没有模型也能用：插件会先从论文里摘一版草稿，你在页面上自己改。

## 免费和 Pro

排页、模型写内容、4 页的预览与修改和问题清单都免费，不用登录。查看和导出自己论文的完整 PPT 和讲稿文档需要 Pro（一次买断）。数字商品，付款后不支持无理由退款。开通前，每篇论文可以免费试导出 2 次，每次 4 页，用来确认模板套得对、在自己的电脑上能改。内置示例始终可以完整导出。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| DeepSeek Harness | 插件包 `dsh-thesis-defense-ppt-defensedeck`：对模型说“把论文做成 10 分钟的答辩 PPT”；右侧栏页面；`/defensedeck thesis=<论文> minutes=10` 指令 |
| Cursor、Claude Code、Codex | 登记 MCP 服务后对模型说同样的话。工具：`prepare_defense_deck`、`submit_deck_slides`、`get_deck_batch`、`edit_defense_deck`、`export_defense_deck`、`inspect_ppt_template`、`open_defensedeck_panel` |
| VS Code | 点状态栏的 DefenseDeck 打开本机页面 |
| 命令行 | 见下 |

```sh
defensedeck demo --out 示例.pptx                                             # 用虚构示例跑一遍
defensedeck prepare --thesis 论文.docx --scenario master --minutes 15 --figures all --template 学校模板.pptx --json
defensedeck submit --job <编号> --answers answers.json --export --json      # 交每页内容（- 表示从标准输入读），全部通过就接着导出
defensedeck plan --job <编号>                                               # 每页是什么、放了哪张图表、没用到的图表
defensedeck edit --job <编号> --move p5 --to 7                              # 调顺序；--remove、--figure f3 [--beside p9]、--table t2、--undo、--replan
defensedeck export --job <编号> [--out 输出.pptx] --json                    # 写出 PPTX 和讲稿并回读检查
```

## 局限

- 只读 .docx 和 Markdown。旧版 .doc / .wps 请另存为 .docx；PDF 里的图、表、公式拆不出来，不支持。
- 在 Word 里直接画的图表、形状和 SmartArt 不是图片，搬不过去，会提醒你另存为图片。EMF / WMF 矢量图能导出，但页面上看不到预览。
- Markdown 里的 LaTeX 公式只给模型看，不放进幻灯片。
- 设计直接画在幻灯片上、没有版式的模板，标题和正文会用普通文本框来放，页面会说明。WPS 的 .dps / .dpt 请另存为 .pptx。
- 页面预览用本机字体画，个别行的换行位置可能和 PowerPoint 差一两个字。
- 不代写论文内容，不保证答辩结果。讲之前请逐页对照论文检查。

## 隐私

文件在本机读取和生成。交给模型的是要写的那几页对应的论文段落、图题和表格；封面上的姓名、导师不在里面。任务存在本机 `~/.defensedeck/jobs/`，最多保留最近 20 份。

同意帮助改进后，插件会自动上报使用次数、运行环境、模板和论文规模区间、生成及导出结果、模型名称、请求的推理强度与脱敏错误码。改进报告不包含论文正文、幻灯片、文件名或路径。可随时在隐私设置中退出，退出后会清空待发统计。

If you opt in, the plugin shares usage counts, environment and input size ranges, model and reasoning settings, generation and export outcomes, and error codes. Reports exclude document text, slides, filenames and paths. Leaving in Privacy clears pending statistics.

## Install

### DeepSeek Harness

```bash
dsh plugin --profile web add dsh-thesis-defense-ppt-defensedeck
```

### Claude Code, Codex and Cursor

```bash
npx -y thesis-defense-ppt-defensedeck-mcp@latest install
```

The same program also runs as `defensedeck mcp` after install. Files stay on this computer.

## Example

Open the product page for a worked example and the current version: https://zhiyuanv.com/defensedeck.html

```bash
defensedeck --help
```

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Content Repurpose & Cross-Post · CrossPost](https://github.com/gifts1912/multi-platform-content-repurpose-crosspost)** — 一稿多发与公众号转小红书 · CrossPost
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
