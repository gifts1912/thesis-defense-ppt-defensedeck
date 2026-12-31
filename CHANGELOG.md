# Changelog

## 0.1.18 — 2026-12-31

从 DeepSeek Harness 左侧栏直接打开 DefenseDeck，在主区域使用，点“返回对话”即可回到会话。原来的右侧栏入口继续保留。

Open DefenseDeck from the DeepSeek Harness left sidebar and return to chat from the main panel. The right sidebar remains available.

## 0.1.17 — 2026-12-31

- 在支持的 Harness 工作区，可将上传论文生成的演示文稿直接保存到工作区。写入失败后可重试，默认仍为下载。
- Save presentations made from uploads directly to a supported Harness workspace. Retry a failed save or keep the default browser download.

- 可在首次打开工作台时选择是否帮助改进，之后可随时在隐私设置中退出。新增对模型响应、文件写入、导出校验失败的诊断，连接恢复后会补发已授权的脱敏统计。
- Choose whether to share diagnostics when opening the workbench. You can leave in Privacy. Diagnostics distinguish model response, storage and export verification errors and retry delivery after a connection failure.

## 0.1.16 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.15 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.14 - 2026-12-30

- Restore a website purchase directly from the account page and handle interrupted checkout.

## 0.1.13 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## 0.1.12 (2026-12-29)

- Keep comparison groups, effect estimates and confidence intervals together in results slides and speaker notes.

## 0.1.11 (2026-12-29)

- Upgrade bilingual ASO display name, search keywords, real-UI documentation, and DeepSeek Harness integration metadata.

## 0.1.10 (2026-12-29)

- Clarify the 24-hour window for syncing a website purchase in the original browser. Linked accounts can still sign in later.

## 0.1.9 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.8 (2026-12-26)

- Billing & Account UI: Remove legacy 7-day refund copy and in-plugin refund button across web panels, paywall banners, and skill guides.

## 0.1.7 (2026-12-25)

- DeepSeek Harness desktop app: syncing a purchase made on the website now opens the browser with one click, instead of showing a link to click again.

## 0.1.6 (2026-12-25)

- DeepSeek Harness: the "+" page in the right sidebar now has a card for this plugin that says what it does; a click opens the plugin.
- DeepSeek Harness: when a session moves into a Git worktree, the plugin follows it there.
- DeepSeek Harness: introductions from several Yunfan plugins now share one card that leaves by itself and shows in at most two starts, instead of a strip per plugin.
- Pro purchases made on the website can be synced into the plugin with one click, and members are counted correctly.

## 0.1.5 (2026-12-24)

Tested with ten real theses and proposals and six real school templates, and fixed what went wrong:

- School templates whose design is drawn on the slides, not in the layouts, now keep it: cover, content and closing slides are built on the template's own slides, with the sample text removed. White titles no longer end up on a white background, and the preview matches the export.
- More theses are read correctly: English theses with "CHAPTER ONE" or "1.0" headings, reports that use only lower heading levels, proposals written as one big form, cover pages without colons, and tables continued on the next page. A single huge picture no longer stops the whole file from being read, and files up to 1 GB are accepted.
- Slides are planned better: architecture diagrams and result charts come before screenshots, requirements analysis is treated as part of the approach, and in short talks related work shares a slide with the background.
- Draft bullets are whole statements, no longer half sentences, and are not repeated on several slides. English sentences are shortened only by leaving words out: numbers and negations are never dropped.
- Word files converted from PDF, which have no headings and run a whole page together, are now read into chapters with their figures and references.
- A place name or a sentence from the declaration is no longer taken as the thesis title. If no title can be found, the file name is used and the page says so.
- Text on the closing slide is larger in templates that have a small text box with decorations around it (19 pt became 28 pt in one real template).
- Result curves are chosen for the slides more often in English theses.
- Exporting again while the last deck is open in PowerPoint no longer makes it show "Repaired". On Windows, where an open file cannot be replaced, the new deck is saved under a numbered name.
- Names such as Raft or Redis that are not in the thesis are now rejected in Chinese decks. Before, only names with several capitals or digits were checked.

## 0.1.4 (2026-12-23)

- Fixed: when an AI agent ran this tool from a conversation, the anonymous usage count was not sent. Nothing is sent from Claude, as before.

## 0.1.3 (2026-12-23)

- Recommendations of our other tools look the same everywhere: one card with an icon, a title and a line of text. A click anywhere on the card opens the product's page.
- If signing in cannot be finished after the code was accepted, the message now says to ask for a new code instead of blaming the mail service.
- NoteHandoff is described as a notes app for everyone, not only developers.

## 0.1.2 (2026-12-22)

- The Pro window is shorter: it no longer links to the page of the plugin you already have.
- New users see one recommendation of NoteHandoff, our free AI notes app, the first time they open the panel. It appears once per computer, and "don't recommend this" turns it off.
- Recommendations of NoteHandoff share one card design.

## 0.1.1 (2026-12-22)

- Signing in to Pro now works where the home folder cannot be written, such as inside a sandboxed agent. The sign-in is kept in a temporary folder or in memory instead, and the panel says that you may need to sign in again later.

## 0.1.0 (2026-12-21)

- First public release. Turns a thesis (.docx) or a Markdown outline into defense slides: pages planned from the speaking time, the thesis's own figures, tables and equations, your school's PowerPoint template or a built-in theme, a check of every number against the thesis, and an editable PPTX with speaker notes plus a Word file with the script and likely questions. Files are processed on your computer.
- All figures and tables of the thesis can be placed on request; two small ones share a slide when time is short, and DefenseDeck warns when there are more slides than minutes.
- In VS Code the files are saved next to the thesis and one click shows them in their folder. Exporting again updates the same files unless you edited them.
