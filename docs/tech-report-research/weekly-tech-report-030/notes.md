# 研究筆記

- 任務：weekly-tech-report-030
- 報告日期：2026-12-05
- 時間範圍：2026-11-21 至 2026-12-05
- 使用工具：Claude Code（Sonnet 5.5）擔任主編，負責收斂、撰稿與裁決；四組蒐集代理（`tech-collector`，sonnet）平行蒐集

## 知識庫查閱

任務開始前已讀取 `docs/tech-report-research/knowledge/index.md`，並開啟其中兩份知識檔，其餘由蒐集代理依簡報讀取：

- `parallel-collection.md`：四組分類拆法、候選檔格式、收斂工具與固定檢查、撰稿後稽核的常見錯誤、AI 組盤點 AI 開發工具 Release 與窗內開發者大會
- `window-overlap-dedup.md`：篩選前比對前兩期 `references.md`；系列活動上期已引用其中一場，本期不再引用同系列其他場次

另讀取施工筆記索引 `docs/working-notes-skill/notes/index.md`，命中並開啟兩份筆記（週記流程 agent 化、weekly-tech-report-029 蒐集代理替代與稽核修正），沿用建置腳本為五份任務檔唯一內容來源、共用簡報統一代理規則、代理並行上限 3、撰稿後先產生稽核包再派稽核代理。

## 蒐集方式

依分類拆成四組蒐集代理，四組共用一份簡報（時間窗、權重、前兩期網址清單、候選檔格式、原頁核對規則與回報格式）。本 session 的專案層 `tech-collector` 可直接派工：

- A 組：AI 科技、軟體工程（正式建議 10、淘汰 20）。openai.com 本次以瀏覽器 UA 可取得；INSIDE 文章頁回 403；Microsoft 窗內只有上期已引用的 Ignite 後續彙整；窗內開發者大會為 AWS re:Invent，收開發者端與資安兩則彙整。
- B 組：軟硬體資訊安全、硬體或軟硬整合、網路/伺服器等基礎（正式建議 15、淘汰 21）。nsa.gov 的聯合聲明頁 curl 與 WebFetch 皆 403；Google Cloud 的 `incidents.json` 窗內沒有事故；Red Hat 與 Ubuntu 的 CVE 頁沒有公布日期，Linux 漏洞改用 iThome 為來源。
- C 組：金融科技、醫療科技、運輸物流（正式建議 15、淘汰 9；醫療科技補搜 11 輪）。FAA 與 NHTSA 新聞頁回 403；TFDA 新聞列表最新只到 9 月；搜尋引擎對窗內事件命中率低，多數靠官方 RSS 找到。
- D 組：房地產與室內外裝潢、現場表演藝術、影視音樂、其他領域科技應用突破（正式建議 20、淘汰 18；房地產補搜約 9 輪、表演藝術約 10 輪、影視音樂約 9 輪、其他領域約 7 輪）。內政部頁面需帶 cookie 並間隔請求；Netflix Tech Blog 原頁回 403，內文取自同站 RSS。

並行上限為 3 組，D 組在 C 組完成後才啟動。四組皆使用 curl 回原頁取日期，未使用搜尋結果日期。收斂以 `scripts/converge-weekly-tech-report-candidates.py` 依 `order.txt` 編號正式條目、剔除撰稿欄位、檢查摘要字數與時間窗，結果正式 60 筆、淘汰 66 筆，零錯誤。

## 主編複審的取捨

代理正式建議 60 筆全數採用，沒有降級也沒有補入。逐筆讀過備註：

- 第三方媒體的數字與背景已由代理隔離在備註，摘要未沿用（例如 iThome 的 OpenAI 與 Anthropic 報導中的歐洲與中國批評背景、iThome 的 Spring AI Agent 版號 0.8.0 只見於該頁、Meta Muse Charm 原頁寫本週稍早已先經 Muse 販售而不可寫成首賣）。
- 編號順序調整：B 組代理原順序為資安、網路、硬體，收斂時改為資安、硬體、網路，使參考資料編號與報告的分類順序一致（ref-11 至 15 資安、16 至 20 硬體、21 至 25 網路）。
- 原始標題：B、C、D 三組代理把原頁標題放在條目標題，繁體中文標題放在「標題」欄；收斂時以 `overrides.tsv` 補上「原始標題」欄，參考資料表一律使用原頁 H1。收斂腳本原本只輸出候選檔已有的欄位，補了一行讓 overrides 新增的欄位也寫入輸出。
- 後量子與 AWS 的連動脈絡：ref-11（中央社綜合外電）、ref-13（Cloudflare）與 ref-15（AWS 資安彙整）並存，事實分屬聯合呼籲、Cloudflare 時程與 AWS 產品發布，不算重複；AWS 12 月 2 日的後量子短文與 Cloudflare 12 月 1 日的姊妹篇列淘汰備援。

各組淘汰候選中標註「建議交由他組」的來源已檢視，維持淘汰（例如英國 AISI 測試中 OpenAI 模型的中央社報導、ECB Vujčić 的 AI 演講、輝達太空資料中心）。

## 跨期去重

本期窗期與上一期（2026-11-28 期，窗 2026-11-14 至 2026-11-28）重疊 2026-11-21 至 2026-11-28 共 8 天。以 `tech/2026-11-28/references.md` 與 `tech/2026-11-07/references.md` 的網址比對，60 筆正式來源沒有重複網址。各組列為「上一期已引用」的淘汰項：CISA 11 月 25 日的 KEV、nginx 2026 年歸檔頁、OpenSSL 11 月 17 日預告（本期改收 12 月 1 日正式公告）、GitHub `pull_request_target` 提醒、FDA 乳癌賀爾蒙新藥、udn 智慧建築標章 2,450 件、P!nk 的 Sphere 加場、CMU 對英國禁令的同事件報導（本期收 GOV.UK 一手頁面）。

## 逐筆查核

- 正式來源 60 筆皆由代理 curl 到 HTTP 200 並存檔（Netflix 為 RSS 全文），日期取 JSON-LD、meta 或頁面日期列；更新註記與 dateModified 不作發布日
- 擋抓取或轉述的來源：nsa.gov 回 403，以中央社與 Cloudflare 轉述為準；Netflix Tech Blog 原頁回 403；Intel Newsroom 與台積電官網本期未取得
- 日期特例見報告的資料限制段（Gemini 4 Live 的 RSS 與原頁日期不符、AWS 開發者彙整的 PST 與 UTC 差一天、民國日期等）

## 分類補搜

- 醫療科技：11 輪（FDA 11 月核准、TFDA 與衛福部、NASA 基礎模型、醫療科技展、基因與細胞療法三期結果、FDA 清除 AI 醫材、Nature Medicine／NEJM／Lancet、EDITH、Beam ASH、腦機介面與醫材核准）
- 房地產與室內外裝潢：約 9 輪；營建 3D 列印窗內找不到一手來源（ICON 與 3DPI 都在 11 月 17 日，窗外）
- 現場表演藝術：約 10 輪；兩廳院與國表藝窗內沒有科技類新聞
- 影視音樂：約 9 輪；沒有找到文化部窗內的影視政策新聞稿

## 撰稿後逐筆稽核

以 `scripts/audit-weekly-tech-report-sources.sh` 抓取正式來源，並用 `scripts/build-weekly-tech-report-audit-packets.sh` 建立 60 份稽核包；三組稽核代理分別檢查 ref-1 至 20、21 至 40、41 至 60。修正 ref-18、20、21、28、30、31、32、33、34、45、46、51 的範圍、時態、歸因與推論強度；ref-34 改用具有 `datePublished` 的 NIHR Cambridge BRC 一手頁；ref-52 原頁仍回 403，標題、日期與全文維持以同站 RSS 核對並揭露限制。

補搜 12 分類後，另以官方與權威來源交叉檢查 Android 17、AMD Versal RF、ECB 數位歐元標準及 SMART 超音波材料等窗內事件；未發現重要性明顯高於同分類既有正式來源者，因此不新增來源。
