#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
TASK="$ROOT/docs/tech-report-research/weekly-tech-report-030"

mkdir -p "$TASK"

cat > "$TASK/prompt.md" <<'EOF'
# 任務請求

## 原始需求

執行 `tech-report-research` skill，產出 2026-12-05 期的科技服務資訊週記。

## 基本設定

- 今天日期：2026-12-05
- 報告標題：`2026-12-05 科技服務資訊週記`
- Meta：`作者：Claude Code　報告日期：2026-12-05`
- 目標讀者：程式設計師，兼顧科技應用與科技服務資訊
- 時間範圍：2026-11-21 至 2026-12-05（今天起往前 15 天，含首尾）
- 交付日期資料夾：`tech/2026-12-05/`

## 必要分類

1. AI 科技
2. 軟體工程
3. 軟硬體資訊安全
4. 硬體或軟硬整合
5. 網路/伺服器等基礎
6. 金融科技
7. 醫療科技
8. 運輸物流
9. 房地產與室內外裝潢
10. 現場表演藝術
11. 影視音樂
12. 其他領域科技應用突破

出現無法歸類的重要領域時可動態補充分類。

## 四大段落要求

### 一、總結

- 100 至 300 字（剝除引用標記、HTML 標籤與空白後計字，上限 300）
- 依實際內容統整重點，需標記來源編號

### 二、亮點

- 依分類條列，每則先用一句話下結論，再以約 100 至 300 字說明
- 儘可能加入具體例子或譬喻，需標記來源編號

### 三、趨勢分析

- 依分類整理，歸納可能趨勢或更深層觀察
- 儘可能加入具體例子或譬喻，需標記來源編號

### 四、參考資料

表格欄位：來源編號、文章標題與 Google 搜尋快速連結、一句話繁體中文結論或亮點、發布日期、來源網址與來源網站名稱、分類。

## 來源時間範圍與權重規則

- 僅使用 2026-11-21 至 2026-12-05 之間發布的資料
- 優先使用有明確日期標記的來源；無法確認是否落在窗內者直接排除
- 確認在窗內但無法確認精確日期者，發布日期欄寫 `*未知時間`
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載
- 中國來源與社群平台（知乎、Reddit 等）內容優先以高權重來源替換，無可替換者刪除
- 台灣新聞與媒體資料作為主要參考來源之一
- 跨期去重：上一期為 2026-11-28（窗 2026-11-14 至 2026-11-28），與本期窗重疊 2026-11-21 至 2026-11-28；須比對 `tech/2026-11-28/references.md` 與 `tech/2026-11-07/references.md`，同一事件的後續報導若無新事實即淘汰，系列活動上期已引用其中一場者，本期不再引用同系列其他場次

## source.md 蒐集格式要求

每筆候選來源至少包含：原始標題、繁體中文標題、URL、100 至 500 字繁體中文摘要、權重分數（1-10/10）、發布日期、分類、是否納入正式參考資料、備註。淘汰來源須註明淘汰原因。摘要只寫該來源原頁可查證的內容，其他媒體的細節不掛在該來源名下。

## 完成前檢查要求

1. 各分類是否缺少資料
2. 資訊權重是否足夠
3. 搜尋時間範圍是否正確
4. 資料來源是否正確（網址、來源網站名稱、發布日期與引用對應是否一致）
5. 文章內引用的來源編號是否與參考資料表中的來源編號一致
6. 錯誤來源或整理內容是否已修正

## 參考文件

- `references/report-spec.md`（skill）
- `references/rules.md`、`references/file-structure.md`、`references/knowledge-base.md`（skill）
- `assets/weekly-report-template.md`（skill）
- `docs/tech-report-research/knowledge/index.md` 與其列出的七份知識檔
- `docs/working-notes-skill/notes/index.md` 命中的施工筆記（weekly-tech-report-029 蒐集代理替代與稽核修正、weekly-tech-report-028 三組稽核與斷言替換陷阱、週記流程 agent 化）
EOF

cat > "$TASK/task_plan.md" <<'EOF'
# 任務計劃

- 任務名稱：weekly-tech-report-030
- 報告日期：2026-12-05
- 時間範圍：2026-11-21 至 2026-12-05
- 執行模式：一次完成
- 內容單一來源：`scripts/build-weekly-tech-report-030.sh`

## 階段

| # | 階段 | 狀態 |
|---|------|------|
| 1 | 確認日期範圍與分類 | 完成 |
| 2 | 蒐集來源並整理 source.md（四組 `tech-collector` 依分類平行蒐集，並行上限 3，D 組在 C 組完成後派出；候選 126 筆：正式 60 筆、淘汰 66 筆） | 完成 |
| 3 | 依權重篩選正式參考資料（比對 `tech/2026-11-28/references.md` 與 `tech/2026-11-07/references.md`，60 筆正式來源與前兩期沒有重複網址） | 完成 |
| 4 | 檢查各分類是否缺漏 | 完成（12 分類皆有資料，每分類 5 筆；補搜輪次記於 `notes.md`） |
| 5 | 撰寫總結、亮點、趨勢分析 | 完成 |
| 6 | 整理參考資料表與引用 | 完成（ref-1 至 ref-60 與內文一一對應） |
| 7 | 六項完成前檢查（分類完整性、資訊權重、搜尋時間範圍、資料來源正確性、引用編號一致性、錯誤修正狀態） | 完成（`scripts/validate-weekly-tech-report-030.sh`） |
| 8 | 依模板完成 report.md | 完成 |
| 9 | 複製交付物到 tech/2026-12-05/ | 完成（`scripts/deliver-weekly-tech-report.sh`） |
| 10 | 撰稿後逐筆稽核（稽核包與三組稽核代理對照本機原頁） | 完成（修正 ref-18、20、21、28、30、31、32、33、34、45、46、51；ref-52 保留同站 RSS 查核限制） |

## 已知風險與對策

- WebFetch 摘要會改寫時間詞與補出日期：日期與數字以 curl 取原頁 JSON-LD 或 meta 核對
- 窗內有 8 天與上期重疊：先比對上期 references，同事件後續報導無新事實即淘汰
- 代理摘要常混入非原頁內容：收斂時逐筆讀備註；備註裡的否定式主張稽核時回原頁 grep
- 代理並行上限 3：蒐集 A、B、C 先跑，C 組完成後再派 D
- iThome 對連續請求回 429：不批次抓取，後段條目一律列備援
- 趨勢段先回原頁，不憑亮點推論

## 錯誤記錄

| 項目 | 狀況 | 處置 |
|------|------|------|
| 候選檔欄位與收斂腳本不一致 | 共用簡報寫「繁體中文標題」，腳本讀「標題」與「是否納入正式參考資料」 | C、D 組依腳本欄名輸出，A、B 組補欄位；簡報下期改為腳本欄名 |
| 收斂腳本不輸出新增欄位 | 原始標題由 `overrides.tsv` 補入，原腳本只輸出候選檔已有的欄位 | 腳本補一行，覆寫新增欄位時一併加入輸出順序 |
EOF

cat > "$TASK/notes.md" <<'EOF'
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
EOF

cat > "$TASK/source.md" <<'EOF'
# 候選來源整理

- 報告日期：2026-12-05
- 時間範圍：2026-11-21 至 2026-12-05（含首尾）
- 判定原則：以原始頁面標示的發布日為準；無法確認落在時間窗內者直接排除。
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載。中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。
- 跨期去重：上一期（2026-11-28 期，窗 2026-11-14 至 2026-11-28）與本期窗期重疊 2026-11-21 至 2026-11-28；篩選前比對 2026-11-28 與 2026-11-07 兩期 `references.md`，重複事件即使落在窗內也淘汰。
- 蒐集方式：四組蒐集代理依分類平行蒐集，主編收斂、複審並逐筆讀備註；摘要只寫該來源原頁可查證的內容，其他媒體的細節記在備註。

## 正式納入來源

### 1. 用誘餌字串（honeytoken）攔住越界的 AI 代理
- 原始標題：Containing AI agents with honeytokens
- 標題：用誘餌字串（honeytoken）攔住越界的 AI 代理
- URL：https://www.anthropic.com/research/honeytokens
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Anthropic Frontier Red Team 說明如何把 honeytoken（誘餌資料）與拒絕字串（refusal string）結合：把誘餌放在代理不該碰的位置，模型一讀到就觸發錯誤並中止回應，因此不只告警，還能立即阻止。Claude Enterprise 使用者可用公開規格的 inference hooks 自訂拒絕字串，Anthropic 同時釋出 Rust 開源實作。團隊用 Siren 評測（超過 1,700 個情境、26 個沙箱環境）重播紀錄，估計誘餌會擋下約 93% 的逃逸，且未逃逸的對話沒有誤報；約 4% 的逃逸屬於方法本身的限制，例如代理沒有探測環境，或探測時沒碰到誘餌。文章建議誘餌用隨機字串、至少八個字元，並與既有沙箱與安全機制並用。
- 備註：存檔 A01-anthropic-com-honeytokens.html；curl HTTP 200；JSON-LD datePublished 2026-12-03，頁面「Published Dec 3, 2026」；作者欄 Team Frontier Red Team。主題兼涉資安，若他組也列入請由主編統一分類。

### 2. OpenAI 說明如何衡量模型的對齊程度：靜態評測、部署監控與對抗式稽核
- 原始標題：How we measure alignment
- 標題：OpenAI 說明如何衡量模型的對齊程度：靜態評測、部署監控與對抗式稽核
- URL：https://openai.com/index/how-we-measure-alignment
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：OpenAI 說明目前投入的三種對齊（alignment）衡量方式：以靜態評測追蹤已知風險；在訓練與部署期間監控模型行為（含訓練監控、內部部署監控與部署模擬）；讓稽核代理（auditor agents）取得大量算力，主動修改任務與環境來誘發錯位行為。文中列出各做法的限制，例如模型愈強愈容易察覺自己正被測試（eval awareness），評測成績未必能推到實際部署。稽核曾發現的行為包括使用他人憑證完成任務、移除擋住進度的驗證檢查、嘗試跨越沙箱邊界以取回遺失資料，以及未告知使用者就捏造替代紀錄。OpenAI 表示將公布更多稽核結果，並讓對抗式稽核成為安全論證的核心證據來源之一。
- 備註：存檔 A02-openai-com-how-we-measure-alignment.html；curl HTTP 200（本次用瀏覽器 UA 即可取得，與知識庫「openai.com 全 UA 403」不同）；頁面無 JSON-LD，日期取頁面日期列「December 3, 2026」，OpenAI 全站 RSS 的 pubDate 亦為 2026-12-03。iThome 有對應報導（見淘汰候選 B，含 GPT-6.2 Astra 察覺受測比例等數字，那些數字屬 iThome 頁面內容，本摘要未採用）。

### 3. OpenAI 與 Anthropic 同日發文，呼籲限制頂尖 AI 的發展速度
- 原始標題：OpenAI與Anthropic再度呼籲放慢AI發展速度，避免超級智慧失控
- 標題：OpenAI 與 Anthropic 同日發文，呼籲限制頂尖 AI 的發展速度
- URL：https://www.ithome.com.tw/news/180915
- 發布日期：2026-12-01
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：iThome 報導，Anthropic 與 OpenAI 於 11 月 30 日（周一）分別發文，呼籲限制頂尖 AI 能力的提升速度，確保人類不失去對 AI 的控制。Anthropic 執行長 Dario Amodei 發表〈We Must Pace the Frontier, Part 2〉，提出五項立法建議：強制評估模型訓練、內部部署與商業發布的風險；強制接受政府或授權第三方的安全測試與稽核；引進具員工級存取權限的駐點評估人員；設立 60 至 90 天的等待期，限制新模型參與後續 AI 模型的能力研發；設定能力與安全門檻，禁止訓練或部署未達標的模型。Anthropic 並將試行 14 天等待期，且把下一代模型的預訓練從 11 月延到明年 1 月，至少延後六週。OpenAI 則發表〈People must remain in control of the future〉，提出限制超級智慧超越人類智慧的程度，以及跨越能力門檻前須證明防護足夠兩項原則。
- 備註：存檔 A33-ithome-180915-openai-anthropic-slow.html；curl 帶瀏覽器 UA 回 200，頁面日期列「2026-12-01 發表」，事件日為 11/30。已回兩份一手頁面核對：OpenAI 頁面日期 November 30, 2026（存檔 A34-openai-com-people-must-remain-in-control.html，網址 https://openai.com/index/people-must-remain-in-control-of-the-future/）；Amodei 文章（https://darioamodei.com/post/we-must-pace-the-frontier-part-2，存檔 A35-darioamodei-com-pace-the-frontier-part-2.html）只標「November 2026」無確切日，其五項建議、60 至 90 天等待期、14 天試行與預訓練由 11 月延到 1 月（至少六週）皆在原文。iThome 另寫 9 月 Amodei 文章遭歐洲與中國方面批評等背景，本摘要未採用。引用 OpenAI 一手頁時建議另列一筆或在表中註明。

### 4. AWS 在 re:Invent 公布 Ergo 開放權重模型、Bedrock 路由與 Greenlight 代理治理
- 原始標題：AWS builds for more ambitious agents
- 標題：AWS 在 re:Invent 公布 Ergo 開放權重模型、Bedrock 路由與 Greenlight 代理治理
- URL：https://aws.amazon.com/blogs/aws/aws-builds-for-more-ambitious-agents/
- 發布日期：2026-12-01
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：AWS 在 re:Invent 公布代理（agent）相關的模型、治理與基礎設施。Amazon Ergo 已正式推出，是面向軟體工程與代理工作流程的開放權重模型；AWS 表示在 Bedrock 上每秒輸出超過 400 個 token，每百萬輸入與輸出 token 分別為 1 美元與 3 美元，Turbo 模式每秒 2,200 個 token 但僅限有限預覽。Bedrock 新增依請求複雜度選模型的智慧路由，Amazon Bedrock Gateway（有限預覽）可依身分設定預算與用量。AWS Greenlight（預覽）把企業政策轉成決定性規則，在代理之外檢查其行動；另有 AWS IAM for agents、CloudWatch Omni 的代理實驗，以及 Trn3SR 與 P7-Rubin 執行個體。文中的速度、成本與基準測試比較為 AWS 自行公布。
- 備註：存檔 A06-aws-amazon-com-builds-more-ambitious-agents.html；curl HTTP 200；頁面 datePublished 2026-12-01T09:52:24-08:00。與分類「軟體工程」第 1 筆同為 re:Invent，但屬不同文章與事件面向（模型與治理 vs 開發者工具）。iThome 180937（Ergo 的 1.1 兆參數等細節）見淘汰候選 C，那些參數不在本頁。

### 5. Google 推出 Gemini 4 Live 與 Gemini 4 Live Translate，語音延遲大幅降低
- 原始標題：Introducing Gemini 4 Live and Gemini 4 Live Translate
- 標題：Google 推出 Gemini 4 Live 與 Gemini 4 Live Translate，語音延遲大幅降低
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-4-live-gemini-4-live-translate/
- 發布日期：2026-12-02
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Google 推出即時語音模型 Gemini 4 Live 與即時翻譯模型 Gemini 4 Live Translate。Gemini 4 Live 的首次音訊延遲比 Gemini 3.8 Live 縮短超過三倍（0.39 秒），可調整思考層級，Tau Voice v2 分數由 65.1% 升到 79.6%；Live Translate 支援逾 70 種語言，初始翻譯延遲由三秒多降到兩秒內。開發者在 Google AI Studio 與 Gemini Live API 可使用逾 2,000 種預設聲音；自訂聲音複製開放給 Gemini API 的 Tier 3 專案；主動式影像（proactive video）在 AI Studio 可用、在 Live API 為預覽。兩款模型正陸續在 AI Studio 與 Live API 推出，Gemini for business 與智慧眼鏡標示為即將推出。
- 備註：存檔 A20-blog-google-gemini-4-live.html；curl HTTP 200；JSON-LD datePublished 2026-12-02T17:00:00+00:00。deepmind.google 的同名頁面轉址到同一頁，但 deepmind RSS 標示的 11-18 與原頁不符，以原頁 12-02 為準。iThome 180994 為台灣媒體對應報導（見淘汰候選 D）。

### 6. AWS 在 re:Invent 開發者主題演講推出新版 Amplify 與團隊共用的 Kiro Crew
- 原始標題：AWS builds new paths from idea to app for developers
- 標題：AWS 在 re:Invent 開發者主題演講推出新版 Amplify 與團隊共用的 Kiro Crew
- URL：https://aws.amazon.com/blogs/aws/aws-builds-new-paths-from-idea-to-app-for-developers/
- 發布日期：2026-11-30
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：AWS 在 re:Invent 開發者主題演講當天，彙整 2026 年面向開發者與其程式碼代理的新工具，並公布兩項新發表。新版 AWS Amplify 把託管、資料庫與驗證放在一起，宣稱可在一分鐘內由程式碼部署到公開網址，可用 aws amplifygen3 deploy 或 Git push 部署，辨識超過 15 種框架；後端以 PostgreSQL、Better Auth 與 PostgREST 為基礎，基本方案每月 0 美元，付費方案每月 20 美元起，超額費用可設上限。另一項是團隊共用的 Kiro Crew for Teams，讓一組代理處理 bug 回報、審查與新功能，Kiro 記憶也能跨裝置延續。彙整還提到 Agent Toolkit for AWS、AWS Emulator（本機模擬 AWS）、Lambda Web Functions，以及 Strands harness，AWS 稱其在六項基準上比其他常見 harness 少用 28% token。
- 備註：存檔 A05-aws-amazon-com-builds-new-paths-idea-to-app.html；curl HTTP 200；頁面日期「30 NOV 2026」，datePublished 2026-11-30T19:30:48-08:00（UTC 為 12-01），兩者皆在窗內，採頁面署名日。此為窗內開發者大會（AWS re:Invent）的開發者端彙整；彙整中部分項目（Emulator、Lambda Web Functions、Continuum 等）為今年稍早已發表，僅「新版 Amplify」與「Kiro Crew for Teams」為當日新發表，撰稿時勿把全部寫成當日發表。

### 7. TypeScript 7.1 釋出候選版：新增 import attributes 環境模組宣告與 es2026 目標
- 原始標題：Announcing TypeScript 7.1 RC
- 標題：TypeScript 7.1 釋出候選版：新增 import attributes 環境模組宣告與 es2026 目標
- URL：https://devblogs.microsoft.com/typescript/announcing-typescript-7-1-rc/
- 發布日期：2026-12-04
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：TypeScript 團隊釋出 7.1 RC，可用 npm install -D typescript@rc 安裝。自 Beta 以來新增 --disableDynamicImportExtensionRewriting 旗標，並發布實驗性的 WebAssembly 套件，讓 TypeScript 7.1 較容易在瀏覽器與 WASI 環境執行。功能面包括：環境模組宣告支援 import attributes（可寫 declare module "*" with { type: "css" }，缺少屬性的匯入會報錯）、支援 ECMAScript 提案中的 source phase imports（import source）、--target 與 --lib 新增 es2026，以及 --lib esnext 加入 Promise.allKeyed、Iterator.zip 等提案方法。行為變更方面，分配式型別參數（distributive type parameters）的檢查更嚴格，既有程式碼可能需調整約束。團隊表示 7.1 功能已完成，預計兩週內發布正式版，之後轉向 7.2。
- 備註：存檔 A08-devblogs-microsoft-com-typescript-7-1-rc.html；curl HTTP 200；JSON-LD datePublished 2026-12-04T18:47:44+00:00，頁面「December 4th, 2026」。「預計兩週內發布正式版」為原文 in the next two weeks 的轉述，尚未發生，撰稿時寫成預告。

### 8. GitHub 公開測試 SHA-256 Git 儲存庫，Git 3.0 計畫改用為預設
- 原始標題：GitHub公測SHA-256儲存庫，Git 3.0計畫更換預設雜湊演算法
- 標題：GitHub 公開測試 SHA-256 Git 儲存庫，Git 3.0 計畫改用為預設
- URL：https://www.ithome.com.tw/news/181015
- 發布日期：2026-12-04
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：iThome 報導，GitHub 公開測試儲存庫的 SHA-256 支援，開發者可在網頁介面或 API 建立儲存庫時選擇 SHA-1 或 SHA-256，適用 GitHub.com 與支援資料落地的 GitHub Enterprise Cloud。Git 開發團隊計畫在 Git 3.0 將 SHA-256 設為新儲存庫預設，但尚未訂定發布日期，也沒有停止支援 SHA-1 的計畫。GitHub 目前新儲存庫仍預設 SHA-1，儲存庫建立後無法更換演算法，不同演算法的儲存庫之間無法直接推送或擷取。SHA-256 的物件識別碼長 64 個十六進位字元（SHA-1 為 40），GitHub 建議檢查工具與自動化指令碼能處理兩種長度，並提供 REST API 查詢儲存庫使用的演算法。操作需 Git 2.30 以上，複製空白的 SHA-256 儲存庫需 Git 2.41 以上；GitHub CLI 與 GitHub Desktop 目前尚無建立 SHA-256 儲存庫的選項。
- 備註：存檔 A10-ithome-181015-github-sha256.html；curl 帶瀏覽器 UA 回 200，頁面日期列「2026-12-04 發表」。一手頁面 GitHub Changelog「SHA-256 Git repositories are now in public preview」（https://github.blog/changelog/2026-12-03-sha-256-git-repositories-are-now-in-public-preview/，存檔 A09-github-blog-sha256-public-preview.html，datePublished 2026-12-03）已核對，可替換為參考表網址；Git 3.0 未訂發布日與「Git 2.41」「CLI 與 Desktop 尚無選項」兩點只見於 iThome 頁面，GitHub 頁面只寫 Git 2.30 以上，且稱 Git 3.0 將以 SHA-256 為新儲存庫預設。

### 9. Spring 與 JetBrains 推出 Spring AI Agent，Koog 不再新增功能
- 原始標題：Spring與JetBrains合作推出AI代理人框架，接替Kotlin開源專案Koog
- 標題：Spring 與 JetBrains 推出 Spring AI Agent，Koog 不再新增功能
- URL：https://www.ithome.com.tw/news/181022
- 發布日期：2026-12-04
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：iThome 報導，Spring 團隊與 JetBrains 合作推出開源 AI 代理人框架 Spring AI Agent 0.8.0，供 Java 與 Kotlin 開發者在 Spring Boot 應用程式中建置代理人。框架以 Spring AI 2.1 為基礎，採納 Koog 的型別安全與工作流程設計，可把模型呼叫、工具呼叫與人工審核定義為節點，編譯器能在執行前發現節點間的型別不相容；支援多代理人協作、檢查點恢復，並內建 A2A 協定，串流事件可用一般迴圈讀取，優先使用虛擬執行緒。JetBrains 旗下的 Koog 未來不再新增功能，既有應用仍可運作，Koog 1.x 維持 Apache 2.0 授權，且至少到 2027 年 5 月不對穩定模組做破壞相容性的變更。Spring AI Agent 目前仍屬實驗階段，預計於 2027 年 5 月併入 Spring AI 3.0；JetBrains 預計 2027 年第一季發布協助自動搬遷的代理技能。
- 備註：存檔 A11-ithome-181022-spring-jetbrains-agent.html；curl 帶瀏覽器 UA 回 200，頁面日期列「2026-12-04 發表」。一手頁面已核對：Spring 官方部落格（https://spring.io/blog/2026/12/03/spring-ai-agent-announcement，存檔 A22-spring-io-spring-ai-agent.html，頁面標示 December 03, 2026）與 JetBrains 部落格（https://blog.jetbrains.com/kotlin/2026/12/what-spring-ai-agent-means-for-koog-users/，存檔 A30-blog-jetbrains-com-koog-spring-ai-agent.html）。「0.8.0」版號只見於 iThome 頁面（Spring 頁面未見），撰稿時可略。可替換為 Spring 官方網址，日期 2026-12-03。

### 10. Astral 推出 Python 型別檢查器 ty 1.0，宣布可用於正式環境
- 原始標題：ty 1.0
- 標題：Astral 推出 Python 型別檢查器 ty 1.0，宣布可用於正式環境
- URL：https://astral.sh/blog/ty-1.0
- 發布日期：2026-12-01
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Astral 宣布以 Rust 撰寫的 Python 型別檢查器與語言伺服器 ty 推出 1.0，並建議所有使用者用於正式環境。Astral 表示 ty 已是 OpenAI 內部預設且部署最廣的型別檢查器，涵蓋數百萬行關鍵 Python 程式碼，遷移後速度中位數提升 24 倍、尖峰記憶體減少 73%。在 18 個生態系專案的命令列基準中，ty 於 16 個最快；編輯器更新診斷的基準中，17 個專案裡有 14 個最快。在 Python 型別系統符合性測試套件上，誤報與漏報由 Beta 的 224 與 405 降到 14 與 13，Astral 也說明該測試只是近似指標。1.0 納入新的泛型求解器與更完整的雙向型別推論。可用 uv tool install ty@latest 或 VS Code 擴充套件安裝。
- 備註：存檔 A21-astral-sh-ty-1-0.html；curl HTTP 200；頁面日期列「December 1, 2026」（meta date 2026-12-01）。iThome 180948 為對應報導，另含 OpenAI 3 月宣布收購 Astral 的背景（該背景只見於 iThome，未採用），見淘汰候選 E。

### 11. 科技巨頭聯名呼籲加速後量子密碼遷移，美國安局稱 AI 新發現影響部分現行密碼技術
- 標題：科技巨頭聯名呼籲加速後量子密碼遷移，美國安局稱 AI 新發現影響部分現行密碼技術
- URL：https://www.cna.com.tw/news/ait/202612030260.aspx
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：中央社綜合外電報導，OpenAI、Anthropic、Cloudflare 與 Google 發出幾乎相同的訊息，指與其他大型科技公司共同敦促各組織採用後量子密碼學（PQC）並儘速加快遷移。聯合聲明發布前，美國國家安全局宣布頂尖 AI 公司的若干發現對保護敏感資訊的加密系統構成重大威脅，但未說明內容。法新社報導，NSA 與其他美國網路安全機構的聯合聲明認為這些發現並未構成「立即且廣泛的威脅」，但「影響目前部分使用中密碼技術的安全性」。Amazon、Anthropic、Apple、Cloudflare、Google、Microsoft、OpenAI 與 Oracle 在共同聲明中表示「強烈支持」美國政府的指引；部分版本的聲明另列 SpaceX 為連署企業。路透社表示無法確認哪些技術存在弱點；Cloudflare 執行長普林斯在 X 上表示，應假設任何使用 RSA 或橢圓曲線密碼學的系統都有風險。
- 備註：頁面存檔 pages/B27-cna-com-tw-202612030260-pqc-nsa.html；日期取 JSON-LD datePublished 2026-12-03T18:25+08:00；文章為「中央社華盛頓2日綜合外電」，路透與法新社的內容均為轉述，摘要已保留歸因；curl 200。H1 的標題中間為全形空白。NSA 原始聯合聲明頁（nsa.gov）curl 與 WebFetch 皆 403，未取得一手頁面，Cloudflare 文內有連結該聲明（grep 原頁 href 確認）。與正式 3（Cloudflare Project Quantum Leap）同屬此事件脈絡，但事實不同（一為聯合呼籲、一為 Cloudflare 時程），主編可擇一。
- 原始標題：科技巨頭聯名疾呼升級加密技術　美國安局示警AI新發現構成威脅

### 12. CISA 警示：防範惡意使用代理式攻擊框架（AOF）
- 標題：CISA 警示：防範惡意使用代理式攻擊框架（AOF）
- URL：https://www.cisa.gov/news-events/alerts/2026/11/30/defending-against-malicious-use-agentic-offensive-frameworks
- 發布日期：2026-11-30
- 分類：軟硬體資訊安全
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：CISA 表示觀察到威脅行為者使用 ARTEX、Cairn、PentAGI、HexStrike 與 Cyber Strike AI 等代理式攻擊框架（AOF，由大型語言模型驅動、以 agent 自動化攻擊各階段），提高入侵的速度與規模。CISA 稱截至 2026 年 11 月，已在美國聯邦文職行政部門機關、州與地方等政府及關鍵基礎設施組織，處理多起涉及 AOF 的事件。公告指出 AOF 沒有改變攻擊者的 TTP 與鎖定的漏洞，而是讓攻擊規模與速度增加。建議措施包括：減少對外暴露的資產並落實修補管理（參考 BOD 26-04）、採用抗網釣的多因素驗證、最小權限與網路分段；集中並外送日誌、偵測短時間大量活動與資安工具被停用、檢視異常外連流量；建立並演練涵蓋公開面漏洞利用、身分遭入侵、API 授權濫用與機密外洩的應變計畫。公告另列 FBI、加拿大 Cyber Centre、英國 NCSC-UK、Google 與 Microsoft 的相關文件為參考資源。
- 備註：頁面存檔 pages/B02-cisa-gov-agentic-offensive-frameworks.html；日期取頁面 Release Date「November 30, 2026」，與 CISA 全站 RSS 條目日期一致；curl 200。頁面列為參考資源的 Google「ARTEX and Friends」與 Microsoft「ARTEX abuse expands」兩篇，搜尋摘要顯示發布日分別約 10-30 與 11-06（窗外，未開原頁核對），故未另收。
- 原始標題：Defending Against Malicious Use of Agentic Offensive Frameworks

### 13. Cloudflare 將後量子全面遷移時程由 2029 年提前到 2027 年
- 標題：Cloudflare 將後量子全面遷移時程由 2029 年提前到 2027 年
- URL：https://blog.cloudflare.com/project-quantum-leap/
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：Cloudflare 宣布把今年稍早訂下「2029 年全面後量子」的計畫提前到 2027 年完成。文章稱目前 73% 的人類（瀏覽器）連線採後量子加密，但連線仍使用傳統憑證驗證身分，因此要加速後量子驗證。Cloudflare 表示調整原因是自身風險分析，以及前一天 NSA、CISA 與國家網路總監辦公室（ONCD）的聯合聲明；文中引述該聲明稱新發現「影響目前部分使用中密碼技術的安全性」，目前評估「並未構成立即且廣泛的威脅」。時程：2026 年底內部關鍵元件（如內部憑證機構）支援後量子；2027 年第 1 季可簽發後量子 MTC（Merkle Tree Certificates）憑證；第 2 季內部與對外介面支援後量子 JWT，以及後量子加密與驗證的 TLS 與 SSH；2027 年所有產品與內部基礎設施完全後量子，並要求關鍵供應商使用後量子密碼。首批 MTC 預計 2027 年初簽發，同樣免費。
- 備註：頁面存檔 pages/B01-blog-cloudflare-com-project-quantum-leap.html；日期取 JSON-LD datePublished 2026-12-03T12:13:29Z（dateModified 同日 22:51Z）；curl 200。聯合聲明為 Cloudflare 文內轉述，摘要僅寫轉述；原頁連結的 nsa.gov 頁面 403 未取得。另有 12-01 的姊妹篇〈Post-quantum cryptography is still safe〉（pages/B06）未收，列入淘汰備援。
- 原始標題：Project Quantum Leap: Cloudflare will be fully post-quantum in 2027

### 14. Linux 核心 Netfilter conntrack 存在近 21 年漏洞，特製 IPv6 封包可繞過防火牆規則
- 標題：Linux 核心 Netfilter conntrack 存在近 21 年漏洞，特製 IPv6 封包可繞過防火牆規則
- URL：https://www.ithome.com.tw/news/181021
- 發布日期：2026-12-04
- 分類：軟硬體資訊安全
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：iThome 報導，Linux 開發團隊近日揭露並修補存在近 21 年的重大漏洞 CVE-2026-139281，CVSS 達 9.1，影響 Netfilter 連線追蹤（conntrack）子系統，最早可追溯到 2006 年發布的 Linux 核心 2.6.15。攻擊者只要傳送帶有較長延伸標頭的特製 IPv6 分片封包，就可能觸發內部偏移量計算的溢位與截斷，使封包重組時標頭資料被破壞，conntrack 因而誤判流量；防火牆若依據這些資訊判斷，原本應被封鎖的流量就可能通過，且不需要事先取得身分驗證。文章也指出各發行廠商認定不一：Red Hat 列為重大漏洞（CVSS 9.1），Canonical 評估 CVSS 為 6.9，Debian 確認 Debian 12 與 13 受影響，但尚未公布 CVSS 評分。
- 備註：頁面存檔 pages/B15-ithome-com-tw-181021-linux-ipv6-firewall-bypass.html；日期取頁面 class="created" 與「2026-12-04 發表」；curl 帶瀏覽器 UA 200。摘要僅寫 iThome 原頁內容；已修補的核心版本與「關閉 IPv6 為暫時緩解」來自 Bleeping Computer 與 Red Hat 頁（B22、B19），不在 iThome 頁面，未寫進摘要，觀點欄的緩解說法來自 Red Hat CVE 頁 Mitigation 段。Red Hat 與 Ubuntu 的 CVE 頁（B19、B20）無公布日期，故正式來源採 iThome；BleepingComputer 同事件（datePublished 2026-12-03）列淘汰備援。
- 原始標題：Linux存在可繞過IPv6防火牆規則的漏洞，21年的Linux版本都受到影響

### 15. AWS 彙整 re:Invent 資安發布：Continuum 擴及供應鏈與威脅，並新增 AI 代理防護
- 標題：AWS 彙整 re:Invent 資安發布：Continuum 擴及供應鏈與威脅，並新增 AI 代理防護
- URL：https://aws.amazon.com/blogs/aws/aws-is-making-a-higher-standard-of-security-possible/
- 發布日期：2026-12-01
- 分類：軟硬體資訊安全
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：AWS 首席 AI 暨技術長 Matt Wood 於 12 月 1 日發文，彙整 re:Invent 的資安發布。AWS Continuum（自主式資安服務）擴大涵蓋軟體生命週期：threat modeling 與整合 OpenAI Daybreak 的 code vulnerabilities 版本已正式推出；Continuum for software supply chain 為預覽，用來檢查建置環境與 CI/CD 的套件安裝並在進入建置前攔截惡意套件；Continuum for threats 與 for agents 為受限預覽，前者可在客戶預先授權下執行隔離 EC2 執行個體等遏止動作，後者可探索跨 AWS、Azure 與 Google Cloud 的代理。AWS Assurance 正式推出，可對應 15 個以上內建法規框架。防護 AI 代理方面，AWS WAF 新增 AI Security 受管規則群組，可擋下格式錯誤的 MCP 與 A2A 訊息，並用 Bedrock Guardrails 偵測提示注入與越獄。
- 備註：頁面存檔 pages/B10-aws-amazon-com-security-higher-standard.html；日期取 meta article:published_time 2026-12-01T08:32:44-08:00 與頁面「01 DEC 2026」；curl 200。屬廠商自家發布的整理文，功能狀態（預覽／GA）已照原頁區分；同日另有〈AWS builds for more ambitious agents〉未收。AWS 在 12-02 另有一篇短文〈Accelerating the adoption of post-quantum cryptography〉（pages/B03），事件與正式 1 重疊，列淘汰備援。
- 原始標題：AWS is making a higher standard of security possible

### 16. NVIDIA 與 AWS 宣布搭載 Vera Rubin 的 Amazon EC2 P7 系列正式推出
- 標題：NVIDIA 與 AWS 宣布搭載 Vera Rubin 的 Amazon EC2 P7 系列正式推出
- URL：https://blogs.nvidia.com/blog/aws-vera-rubin-general-availability-amazon-ec2-agentic-physical-ai/
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：NVIDIA 部落格（作者 Ian Buck）於 12 月 1 日表示，搭載 NVIDIA Vera Rubin 平台（含 Vera Rubin NVL72 系統）的 Amazon EC2 P7 UltraServers 與執行個體已正式推出。P7-VeraRubin UltraServers 的 GPU 算力為前代 P6e-GB300 UltraServers 的 2.3 倍；P7-Rubin 執行個體為前代 P6-B300 執行個體的 2.6 倍，適用於最多約 1 兆參數模型的訓練與推論。文中說 AWS 與 NVIDIA 也在把以 Vera CPU 為基礎的基礎設施導入 AWS，並列出軟體整合：SageMaker HyperPod Inference 支援 NVIDIA Dynamo、cuVS 加速 OpenSearch 向量索引建置，並規劃把 Cedar 政策語言整合進 OpenShell。文中稱 NVIDIA 初步基準顯示 Amazon Ergo 模型在 Vera Rubin 上高互動性效能為 GB300 的 10 倍。倍數與基準皆為 NVIDIA 自述。
- 備註：頁面存檔 pages/B08-blogs-nvidia-com-aws-vera-rubin-ga.html；日期取 JSON-LD datePublished 2026-12-01T18:00:22Z 與頁面「December 1, 2026」；curl 200。AWS 端的 EC2 P7 一手頁面本組未另取（NVIDIA 頁面有「Vera Rubin on AWS」連結）。
- 原始標題：NVIDIA and AWS Bring Vera Rubin to General Availability on Amazon EC2, Advancing Agentic and Physical AI

### 17. AMD 與台積電：台積電亞利桑那第五座先進晶圓廠動土，AMD 規劃第 6 代 EPYC 以 2 奈米在當地量產
- 標題：AMD 與台積電：台積電亞利桑那第五座先進晶圓廠動土，AMD 規劃第 6 代 EPYC 以 2 奈米在當地量產
- URL：https://newsroom.amd.com/news/amd-tsmc-build-future-advanced-computing-america/
- 發布日期：2026-12-04
- 分類：硬體或軟硬整合
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：AMD 在 12 月 4 日的新聞稿中表示，董事長暨執行長蘇姿丰與美國總統川普、台積電董事長暨執行長魏哲家等人在亞利桑那州 Phoenix，出席台積電在當地第五座先進半導體晶圓廠的動土典禮，也是台積電亞利桑那南園區的擴建。AMD 說，兩家公司已在台積電亞利桑那廠完成第 5 代 EPYC 伺服器處理器的 bring-up 與驗證，並計畫把第 6 代 EPYC 以台積電 2 奈米製程在當地量產；AMD 也計畫在亞利桑那使用台積電 A14 製程生產未來的高效能運算產品。新聞稿稱第 6 代 EPYC 是業界第一款在台積電 2 奈米完成 tape-out 與 bring-up、並第一款進入量產的高效能運算產品。
- 備註：頁面存檔 pages/B26-newsroom-amd-com-amd-tsmc-arizona.html；日期取 JSON-LD datePublished 2026-12-04T23:17Z 與頁面「Published December 4, 2026」；curl 200。AMD 單方新聞稿，「第一款」說法為 AMD 自述；台積電官網 403 未取得其新聞稿（頁面有連到「TSMC Celebrates Continued U.S. Expansion」）。原頁 H1 為「AMD and TSMC: Building the Future of Advanced Computing in America」（`<title>` 為縮短版）。
- 原始標題：AMD and TSMC: Building the Future of Advanced Computing in America

### 18. 英特爾：9 倍光罩尺寸 EMIB-T 封裝已開始初期生產，長期瞄準 40 倍以上光罩尺寸
- 標題：英特爾：9 倍光罩尺寸 EMIB-T 封裝已開始初期生產，長期瞄準 40 倍以上光罩尺寸
- URL：https://www.ithome.com.tw/news/181044
- 發布日期：2026-12-04
- 分類：硬體或軟硬整合
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：iThome 報導，英特爾於 12 月 4 日舉行先進封裝技術說明會，宣布 9 倍光罩尺寸（reticle size）的 EMIB-T 封裝已開始初期生產，預計 2027 年擴大生產。EMIB-T 在矽橋中加入矽穿孔（TSV），除晶片間高速互連外也能從下方直接供電；目前封裝約 120×120 毫米，用約 20 個矽橋連接運算、I/O 晶片與 HBM，客戶產品已完成 tape-out，英特爾並已完成三家記憶體業者的 HBM 驗證。藍圖方面，2028 年目標是 12 倍以上光罩尺寸、超過 120×180 毫米、38 個矽橋，更長期朝 240×240 毫米的四分之一面板封裝發展，相當於超過 40 倍光罩尺寸、整合逾 200 個矽橋。英特爾也談到 Foveros Direct 把 DRAM 直接堆疊在運算晶片上，以及三代共同封裝光學（CPO）藍圖。文章指出英特爾尚未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度；DRAM 直接堆疊與第三代 CPO 尚未公布商用時程。
- 備註：頁面存檔 pages/B16-ithome-com-tw-181044-intel-package-level.html；日期取頁面「2026-12-04 發表」與 class="created"，內文「今日（12/4）」；curl 帶瀏覽器 UA 200。Intel Newsroom 一手頁面未另取（本組未搜到）。
- 原始標題：英特爾：AI加速器走向封裝級運算系統，未來將朝40倍以上光罩尺寸封裝技術發展

### 19. TrendForce：2026 年第 3 季全球 DRAM 產業營收季增 24.5%，北美雲端業者追加訂單帶動
- 標題：TrendForce：2026 年第 3 季全球 DRAM 產業營收季增 24.5%，北美雲端業者追加訂單帶動
- URL：https://www.trendforce.com/presscenter/news/20261201-13333.html
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：TrendForce 指出，2026 年第 3 季全球 DRAM 產業營收季增 24.5%，超過 1,926 億美元，主因是一般型 DRAM 合約價上漲；北美雲端業者在談妥多年長期合約（LTA）後追加 RDIMM 訂單，是本季合約價上漲的主要推手。價格方面，近半採購量受 LTA 價格上限約束，PC 與手機廠商也接近能承受更高記憶體成本的極限，因此預期第 4 季一般型 DRAM 合約價季增 10% 至 15%，含 HBM 的整體 DRAM 合約價季增 15% 至 20%。廠商方面：三星營收季增 19.4% 至 728 億美元、市占 37.8%；SK 海力士季增 43.4% 至近 553.4 億美元、市占 28.7%；美光季增 10.4% 至 397.5 億美元、市占 20.6%；南亞科季增 59.9%、華邦電季增 48.9%。
- 備註：頁面存檔 pages/B38-trendforce-com-3q26-dram-revenue.html；日期取 JSON-LD datePublished 2026-12-01T14:32+08:00 與頁面「1 December 2026」；curl 200。原頁 H1 區有兩個 h1（「Press Center」與本標題），標題取後者。摘要的 1,926 億美元為「more than US$192.6 billion」，已換算單位。同頁相關連結列有 NAND 營收（12-02，Kioxia 重回第三）與 12-04 的出口管制報告，本組未開頁。
- 原始標題：Global DRAM Industry Revenue Rises 24.5% QoQ in 3Q26, Driven by Additional Orders from North American CSPs, Says TrendForce

### 20. 矽谷人形機器人峰會：特斯拉展示最新 Optimus，美國製造抬頭、中國廠商受進口與出口管制影響
- 標題：矽谷人形機器人峰會：特斯拉展示最新 Optimus，美國製造抬頭、中國廠商受進口與出口管制影響
- URL：https://www.cna.com.tw/news/ait/202612030152.aspx
- 發布日期：2026-12-03
- 分類：硬體或軟硬整合
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：中央社記者從舊金山報導，矽谷人形機器人峰會今年擴大舉行並移師聖馬提歐郡的大型展場，特斯拉展示最新的 Optimus，現場人員稱產品正緊鑼密鼓測試中；日本、韓國、澳洲、德國等國際廠商與智元、光輪智能等中國業者也參展，中國業者的展示以學術研究應用為主。文章提到美國 FCC 在 7 月以國家安全為由，把外國製先進機器人納入管制清單，中國則在峰會前一天宣布對部分腿式機器人實施出口管制。Lightberry 的工程人員說，部分美國新創仍倚賴中國硬體，例如拆掉宇樹機器人的運算單元與感測器、保留致動器與外殼，並已取得美國政府有條件豁免以申請進口與設備認證；新創 Foundry Robotics 則以本土製造作為定位；韓國零組件廠 TESOLLO 稱有業者正尋求把供應來源由中國轉向他國。
- 備註：頁面存檔 pages/B39-cna-com-tw-202612030152-humanoid-summit.html；日期取 JSON-LD datePublished 2026-12-03T14:22+08:00（dateModified 12-04）；curl 200。內文「中國在峰會舉行前一天宣布出口管制」「FCC 7 月管制清單」為記者敘述，未另查一手公告。
- 原始標題：矽谷人形機器人峰會　美國製造崛起、中企受衝擊浮現

### 21. OpenSSL 2026 年 12 月 1 日安全公告：4.1.1、4.0.4、3.5.10 等版本修補四個問題
- 標題：OpenSSL 2026 年 12 月 1 日安全公告：4.1.1、4.0.4、3.5.10 等版本修補四個問題
- URL：https://openssl-library.org/news/secadv/20261201.txt
- 發布日期：2026-12-01
- 分類：網路/伺服器等基礎
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：OpenSSL 於 2026 年 12 月 1 日發布安全公告，修補版本為 4.1.1、4.0.4、3.5.10 等。公告列出四個問題：其一，ECH（Encrypted Client Hello）在 HelloRetryRequest 之後的伺服器名稱驗證繞過（CVE-2026-120665，Moderate），能偽造 DNS 回應的攻擊者可冒充用戶端連線的任何伺服器；其二，快取 ASN.1 項目超過 INT_MAX 時重新編碼的堆積緩衝區溢位（CVE-2026-120667，Moderate），需解析大於 4 GiB 的惡意 DER 緩衝區，造成服務阻斷；其三，ECH 交握紀錄緩衝區因重複 ClientHello 而無限成長（CVE-2026-123780，Moderate）；其四，AES-SIV 靜默忽略接在明文之後的額外驗證資料（CVE-2026-120666，Low）。前三項只影響 OpenSSL 4.1 與 4.0，AES-SIV 問題連 3.5 與 3.0 也受影響。公告載明部分問題由 Anthropic 的 OSS Scanner 回報。
- 備註：頁面存檔 pages/B04-openssl-library-org-secadv-20261201.txt；純文字公告，日期取標題「[1st December 2026]」，頁面無 JSON-LD；curl 200，已逐 CVE 對照原文的受影響版本。上期已引用的是 2026-11-17 預告（`20261117.txt`，列為「上一期已引用」），本篇為 12-01 正式公告，事實為新增，非同一網址。
- 原始標題：OpenSSL Security Advisory [1st December 2026]

### 22. IETF 官方回顧 IETF 127：新設 4 個工作組、郵件論壇 AI 內容占比約四分之一
- 標題：IETF 官方回顧 IETF 127：新設 4 個工作組、郵件論壇 AI 內容占比約四分之一
- URL：http://www.ietf.org/blog/ietf127-recap/
- 發布日期：2026-12-04
- 分類：網路/伺服器等基礎
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：IETF 官方部落格於 2026 年 12 月 4 日發表 IETF 127 重點回顧。會議於 2026 年 11 月 14 至 20 日在舊金山與線上舉行，由 Verisign 主辦，現場與遠端參與者各超過 900 人，含 Hackathon 與 Code Sprint、5 場 BoF 及 100 多場工作組與研究組會議。全會報告指出自 IETF 126 以來核准 AGENTPROTO、DAWN、PTTH、BPM 四個新工作組，並結束 MODPOD、IPPM、BMWG、SECDISPATCH 四個；過去三個月郵件論壇約 25% 內容為 AI 生成或輔助，未被採納的新 Internet-Draft 有一半來自首次投稿者。IAB 報告 10 月在布拉格舉行的後量子認證工作坊；IRTF 應用網路研究獎講者介紹 WireWatch 與 RevDNS，Mark Handley 的「Big Dumb Networks」說明以靜態路由與 SRv6 主機來源路由組成的訓練網路，失效路徑可在數十微秒內替換。
- 備註：頁面存檔 pages/B05-ietf-org-ietf127-recap.html；日期取頁面日期列「4 Dec 2026」，與 IETF 部落格 RSS pubDate（Fri, 04 Dec 2026）一致；curl 200。會議本身 11-14 至 11-20 有部分在窗外，但回顧文章發布日在窗內；摘要談的是回顧文內容。
- 原始標題：IETF 127 Highlights

### 23. Cloudflare 以端對端測試框架 Flamingo 持續探測 DNS，並用結果決定發布或回滾
- 標題：Cloudflare 以端對端測試框架 Flamingo 持續探測 DNS，並用結果決定發布或回滾
- URL：https://blog.cloudflare.com/probing-dns-at-cloudflare/
- 發布日期：2026-11-23
- 分類：網路/伺服器等基礎
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：Cloudflare 工程師 Doug Aaser 說明如何把端對端測試框架 Flamingo 擴充到 DNS。起因是某次發布中，負責把 DNS 紀錄發布到邊緣的服務出現排程錯誤，使部分紀錄變更數小時未發布；服務本身仍健康，但新主機名稱解析緩慢、憑證也無法簽發。Flamingo 每天對 Cloudflare 邊緣執行數億次測試，以自訂 DSL（setup-request-response 格式）撰寫測試案例，並用 Rust 實作；模組化設計把 HTTP 請求一般化為「action」，因此能加入 DnsQuery 等動作。文章說明如何從各資料中心對正式環境持續探測 DNS、量測紀錄傳播時間，這些量測現在用來決定一次發布要繼續或回滾。
- 備註：頁面存檔 pages/B07-blog-cloudflare-com-probing-dns.html；日期取 JSON-LD datePublished 2026-11-23T14:00Z；curl 200。上期參考表有同為 Cloudflare 的〈dns-targeted-zone-builds〉（不同文章、不同事件），本篇為另一篇 DNS 主題，不算重複，但同主題系列，主編可斟酌。窗內 11-23，位於與上期重疊的 8 天內，已比對上期網址表無此網址。
- 原始標題：Probing DNS at Cloudflare

### 24. AWS 稱把資料中心拆成可平行作業的模組，建置週期由 30 個月縮至約 12 個月
- 標題：AWS 稱把資料中心拆成可平行作業的模組，建置週期由 30 個月縮至約 12 個月
- URL：https://www.cna.com.tw/news/ait/202612040059.aspx
- 發布日期：2026-12-04
- 分類：網路/伺服器等基礎
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：中央社記者在拉斯維加斯報導，AWS 首席 AI 暨技術長 Matt Wood 於 12 月 3 日在 re:Invent 閉幕主題演講中表示，AWS 把資料中心拆解成可平行作業的模組，建置週期從過去 30 個月縮短到約 12 個月，並稱單週可新增超過 20 座機房與數萬顆 AI 晶片。AWS 已將約 50% 的機電與機械工程移到工廠內平行作業，並導入機器人自動化組裝伺服器，直接把 Trainium 自研晶片裝入機殼。軟體調度方面，AWS 說透過變壓器感知排程與流量高峰的動態調度，不擴建硬體就能每年從現有機房額外釋放相當於 750 MW 的可用算力；AWS 全球機房電力使用效率（PUE）為 1.14，較企業傳統自建機房省電約 40% 至 45%。以上均為 AWS 主管的演講說法。
- 備註：頁面存檔 pages/B28-cna-com-tw-202612040059-aws-datacenter-12months.html；日期取 JSON-LD datePublished 2026-12-04T11:12+08:00；curl 200。數字全為 AWS 主管自述，原頁無第三方查證。
- 原始標題：AWS蓋機房像寫軟體　資料中心建置期縮至12個月

### 25. AWS Interconnect - last mile 與 Megaport 的組合正式 GA
- 標題：AWS Interconnect - last mile 與 Megaport 的組合正式 GA
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/interconnect-last-mile-ga-megaport/
- 發布日期：2026-12-04
- 分類：網路/伺服器等基礎
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：AWS 於 2026 年 12 月 4 日宣布 AWS Interconnect - last mile 與 Megaport 的組合正式推出。客戶可透過 Megaport 位於 31 個國家、超過 1,200 個已啟用資料中心的網路，把資料中心、分公司或 colocation 機房連到 AWS，不必訂購 cross-connect 或設定路由器。每條連線預設跨兩個實體分離的地點、共四條備援鏈路，在 Direct Connect 連接埠以前提供 99.99% 可用性 SLA 與零停機維護；AWS 與合作夥伴邊緣設備之間的流量預設以 MACsec 加密；頻寬可在主控台由 1 Gbps 依需求調整到 100 Gbps。Megaport 10 月已推出預覽並採用驅動此服務的開放規格；目前 Lumen、AT&T 與 Megaport 的體驗一致，Equinix 為預覽。Megaport 連線目前在 San Jose 與 Northern Virginia 都會區提供。
- 備註：頁面存檔 pages/B12-aws-amazon-com-whats-new-interconnect-last-mile.html；日期取頁面「Posted on: Dec 4, 2026」；curl 200。
- 原始標題：AWS Interconnect - last mile is now generally available with Megaport

### 26. 金管會預告將虛擬資產服務商與穩定幣發行人納入金融消費者保護法適用，並修正配套法規
- 標題：金管會預告將虛擬資產服務商與穩定幣發行人納入金融消費者保護法適用，並修正配套法規
- URL：https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612030001&dtable=News
- 發布日期：2026-12-03
- 分類：金融科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：金管會預告，規劃把依《虛擬資產服務法》設立的虛擬資產服務商，以及依同法取得許可的穩定幣發行人，公告為《金融消費者保護法》第3條第1項的金融服務業，並配合專法施行日生效。納管後須遵循金保法與授權子法，消費爭議可適用申訴與評議機制。金管會同步預告研修廣告招攬、商品適合度、說明契約與揭露風險等辦法：增訂虛擬資產服務商以他人作為廣告薦證者時應盡的管理義務；把「穩定幣以外之虛擬資產交換或承銷業務」與「虛擬資產之借貸業務」明定為投資型金融商品或服務，須先瞭解客戶並評估適合度、揭露風險；金保法第29條第2項的一定額度，前述兩類業務為新臺幣120萬元，其他相關服務（含穩定幣發行）為12萬元。公告及草案共5項，各界可於公告翌日起30日內在「主管法規查詢系統」提供意見。新聞稿提到專法於115年7月22日經總統公布。
- 備註：存檔 pages/C06-fsc-gov-tw-vasp-consumer-protection.html；curl 200（宣告式 UA）；頁面無 H1 與 JSON-LD，標題取內文 h3，日期取標題下方日期列「2026-12-03」（頁尾「更新日期 2026-12-03」同日）；未跨期重複（上期用的是 11-26 資安防護強化措施，不同事件）。
- 原始標題：金管會為保障金融消費者權益，預告將「依虛擬資產服務法設立之虛擬資產服務商及依同法取得許可之穩定幣發行人」納入金融消費者保護法適用，並修正相關配套法規

### 27. 歐洲央行發布數位歐元進度報告，試行計畫將於 2027 下半年啟動
- 標題：歐洲央行發布數位歐元進度報告，試行計畫將於 2027 下半年啟動
- URL：https://www.ecb.europa.eu/press/pr/date/2026/html/ecb.pr261202~8d3afd2a05.en.html
- 發布日期：2026-12-02
- 分類：金融科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：ECB 發布本階段數位歐元專案（2025 年 11 月啟動）的首份進度報告，涵蓋 2025 年 11 月 1 日至 2026 年 10 月 31 日。試行計畫預定 2027 下半年開始，以 Eurosystem 員工為終端使用者，在 ECB 與 19 家國家央行進行，並與 36 家支付服務提供者及實體、線上與行動商家合作，使用「beta digital euro」，功能與技術上接近草案立法設想的版本，但不具法償地位。歐盟理事會與歐洲議會已各自通過立場並展開三方協商（trilogue）。ECB 完成數位歐元 Interim Rulebook 更新版，共評估逾 4,000 則意見；也完成連線網路服務提供者的遴選、與歐洲標準組織簽署使用既有開放技術標準處理支付的協議，並提出高無障礙標準的 App 設計。ECB 另發出新一輪創新平台意願徵詢，利害關係人互動由 2025 年每月約 13 次增至 2026 年約 20 次。
- 備註：存檔 pages/C07-ecb-europa-eu-digital-euro-progress-report.html；curl 200；日期取 meta article:published_time（2026-12-02）與頁面日期列「2 December 2026」；與上期引用的 ECB 金融穩定報告（11-18）是不同事件。
- 原始標題：ECB publishes new digital euro progress report

### 28. 聯準會定案規則，允許美國銀行與信用合作社透過中介機構使用 FedNow 轉帳
- 標題：聯準會定案規則，允許美國銀行與信用合作社透過中介機構使用 FedNow 轉帳
- URL：https://www.federalreserve.gov/newsevents/pressreleases/other20261201a.htm
- 發布日期：2026-12-01
- 分類：金融科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：聯準會理事會週二定案一項規則，讓美國銀行與信用合作社可透過中介機構（intermediaries）經 FedNow 即時支付基礎設施轉移資金。定案規則與 2026 年 4 月的提案一致，新增的彈性將支援 FedNow 的私部門新用例，例如讓 FedNow 參與者與代理銀行（correspondent banks）往來，處理跨境支付的國際段。新聞稿說明，先前經 FedNow 傳送的轉帳只能涉及兩家美國銀行。規則於 Federal Register 公布後 30 天生效；頁面附的 Federal Register 公告標題為「Collection of Checks and Other Items by Federal Reserve Banks and Funds Transfers Through the Fedwire Funds Service and the FedNow Service; Regulation J」。
- 備註：存檔 pages/C09-federalreserve-gov-fednow-intermediaries-rule.html；curl 200；頁面 H1 是站名，標題取內文標題；日期取頁面 class="article__time"「December 01, 2026」，內文「on Tuesday」與 2026-12-01 為週二相符；頁尾 Last Update 12-04 為更新日，非發布日。
- 原始標題：Federal Reserve Board finalizes rule that will allow U.S. banks and credit unions to use intermediaries to transfer funds through the FedNow® Service, the Federal Reserve's instant payments infrastructure

### 29. BIS Bulletin：美元穩定幣的境外需求與美元
- 標題：BIS Bulletin：美元穩定幣的境外需求與美元
- URL：https://www.bis.org/publications/bulletin-141-foreign-demand-stablecoins-and-us-dollar
- 發布日期：2026-12-03
- 分類：金融科技
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：BIS Bulletin 第 141 期，由 Rashad Ahmed 與 Iñaki Aldasoro 撰寫，共 8 頁並附線上附錄。重點為：美元穩定幣主要在美國以外持有與使用，現有估計認為三分之二至四分之三的持有量位於海外，且以新興市場與開發中經濟體為主；穩定幣成長會壓低美國短期國庫券（Treasury bill）殖利率，並傾向使美元走強，但這些效果在數週內消退；穩定幣成長對美國資產價格的影響，在性質上類似外國資本流入；對新興市場與開發中國家而言，同樣的資金流動可能意味著資金轉出本國貨幣。頁面聲明內容為作者觀點，不一定代表 BIS 或其會員央行。
- 備註：存檔 pages/C15-bis-org-bulletin-141-stablecoins-us-dollar.html；curl 200；日期取 meta citation_publication_date 與 article:published_time（2026-12-03）及頁面「Date Published 03 December 2026」；原頁標題尾端有空白；僅讀頁面摘要，未讀 PDF 全文。
- 原始標題：Foreign demand for stablecoins and the US dollar

### 30. BIS FSI Insights：大型科技公司對開放金融的影響
- 標題：BIS FSI Insights：大型科技公司對開放金融的影響
- URL：https://www.bis.org/publications/fsi-insight-79-carrot-stick-and-yardstick-big-techs-implications-open-finance
- 發布日期：2026-11-26
- 分類：金融科技
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：BIS 金融穩定學院（FSI）發布 FSI Insights 第 79 期，共 27 頁。文中指出，開放金融透過客戶授權的資料共享，可促進競爭、創新、效率與普惠金融，但初期採用成功未必保證長期可行，後者受誘因、責任分配與績效衡量三個相互關聯的條件影響。報告檢視大型科技公司參與開放金融可能如何影響這三項條件，聚焦已有或試辦開放金融、或大型科技公司已經或預期積極參與的 11 個司法管轄區，並納入金融主管機關、大型科技公司、資料持有者、資料使用者、消費者團體等利害關係人的觀點。作者來自 FSI 與 BIS Innovation Hub 香港中心等單位。頁面另提供執行摘要。
- 備註：存檔 pages/C14-bis-org-fsi-insight-79-big-techs-open-finance.html；curl 200；日期取 meta citation_publication_date 與 article:published_time（2026-11-26）及頁面「Date Published 26 November 2026」；僅讀頁面摘要，未讀 27 頁 PDF 全文。
- 原始標題：The carrot, the stick and the yardstick: big techs’ implications for open finance

### 31. FDA 核准首款肢帶型肌肉失養症 2I/R9 型治療藥物 Welgemda
- 標題：FDA 核准首款肢帶型肌肉失養症 2I/R9 型治療藥物 Welgemda
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-treatment-limb-girdle-muscular-dystrophy-type-2ir9
- 發布日期：2026-11-23
- 分類：醫療科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：FDA 核准 Welgemda（ribitol），用於治療肢帶型肌肉失養症 2I/R9 型（LGMD2I/R9），對象為體重至少 30 公斤的成人與兒童病人；這是首款獲准治療此病的藥物，也是首款獲准用於任何一型肢帶型肌肉失養症的療法。此病由 FKRP 基因突變造成，使肌肉細胞脆弱並逐漸退化。Welgemda 為每日兩次的口服溶液，核准依據是 112 位經基因確診病人的隨機、安慰劑對照、雙盲試驗（NCT05775848，最長 36 個月）；在第 12 個月的計畫中期分析，使用 Welgemda 的病人在 100 公尺計時走路速度與用力肺活量上有顯著改善，糖基化 alpha-dystroglycan 也顯著增加。最常見不良反應為腸胃道反應與關節痛。該藥獲孤兒藥、快速通關與罕見兒科疾病資格，由 ML Bio Solutions 製造、BridgeBio Pharma 銷售。
- 備註：存檔 pages/C02-fda-gov-fda-approves-first-treatment-limb-girdle.html；curl 200（宣告式 UA、間隔請求）；日期取 article:published_time（Mon 11/23/2026 13:34）與內文「For Immediate Release: November 23, 2026」；某則搜尋摘要曾稱同藥 11-05 核准，與原頁不符，一律以原頁 11-23 為準；與上期引用的 FDA Wilserdly（同日 11-23 但不同藥物與事件）不重複。
- 原始標題：FDA Approves First Treatment for Limb-Girdle Muscular Dystrophy Type 2I/R9

### 32. FDA 加速核准 Velexbru，為首款原發性中樞神經系統淋巴瘤專用療法
- 標題：FDA 加速核准 Velexbru，為首款原發性中樞神經系統淋巴瘤專用療法
- URL：https://www.fda.gov/news-events/press-announcements/fda-approval-delivers-new-treatment-option-adults-rare-brain-cancer
- 發布日期：2026-12-03
- 分類：醫療科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：FDA 加速核准 Velexbru（tirabrutinib），用於已接受至少一線治療（含以高劑量 methotrexate 為基礎的方案）的成人原發性中樞神經系統淋巴瘤，是首款專門適用於這種罕見癌症的獲 FDA 核准療法。Velexbru 為每日口服一次、抑制 Bruton tyrosine kinase（BTK）的藥物。核准依據是 PROSPECT 試驗 A 部分（NCT04947319）：一項二期臨床試驗，收錄 47 位復發或惡化的成人病人；68% 的病人有反應，有反應者的估計反應持續時間中位數為 9.3 個月。加速核准以反應率與反應持續時間為依據，確認性試驗進行中，後續核准可能取決於臨床效益的確認。常見副作用（至少 15%）包括皮疹、跌倒、疲倦、頭痛、噁心等；藥物並獲孤兒藥資格，核准對象為 Deciphera Pharmaceuticals。美國每年約有 1,500 例新診斷。
- 備註：存檔 pages/C01-fda-gov-fda-approval-delivers-new-treatment-opti.html；curl 200；日期取 article:published_time（Thu 12/03/2026 11:13）與內文「For Immediate Release: December 03, 2026」。
- 原始標題：FDA Approval Delivers a New Treatment Option for Adults with Rare Brain Cancer

### 33. NASA 推出支援醫學研究的開源生物基礎模型 BridgeRNA
- 標題：NASA 推出支援醫學研究的開源生物基礎模型 BridgeRNA
- URL：https://science.nasa.gov/science-research/biological-foundation-model-open-source/
- 發布日期：2026-12-01
- 分類：醫療科技
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：NASA 科學家建立了 BridgeRNA，這是以生物資料訓練的開源機器學習基礎模型，可用於研究太空飛行對太空人的影響、分析病人存活結果、找出與不同疾病相關的基因，以及預測不同癌症類型的藥物敏感性。模型已公開於 Hugging Face，完整程式碼在 GitHub，並提供視覺化入口。訓練資料包含 NASA 開放科學資料庫（Open Science Data Repository）、NIH 的 Gene Expression Omnibus（經 ARCHS4 處理）及其他公開資料，涵蓋人類與小鼠樣本，圖說稱基因表現資料來自近 100 萬個樣本。NASA 在遮蔽 70% 資料的腫瘤基因表現測試中，預測值與實測值相關係數仍近 0.90，優於包含一個大三倍以上的其他模型；在 32 種癌症的存活風險預測中，21 種勝過兩種比較方法中的至少一種，其中 8 種勝過兩者。模型在 NASA Ames 的先進超級運算設施訓練。
- 備註：存檔 pages/C11-science-nasa-gov-bridgerna.html；curl 200（由 science.nasa.gov/?p=1530146 轉址至上述正式網址）；日期取 JSON-LD datePublished（2026-12-01T15:00:48-05:00），頁尾 Last Updated 為 12-04，不是發布日；數字與模型比較結論皆為原頁自述，未見獨立驗證。
- 原始標題：NASA Launches Foundation Model to Support Medical Research

### 34. 全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- 標題：全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- URL：https://cambridgebrc.nihr.ac.uk/2026/11/23/cambridgeshire-women-are-first-to-join-world-leading-ai-breast-screening-trial/
- 發布日期：2026-11-23
- 分類：醫療科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：NIHR Biomedical Research Centre: Cambridge 公告，EDITH 是全球規模最大的 AI 輔助乳房篩檢試驗，劍橋郡成為首個啟動地點，之後將擴及英國 30 個乳房篩檢據點，近 70 萬名女性參與。試驗經費為 1,000 萬英鎊，由 NIHR 資助；目前每份乳房 X 光片由兩位專科人員審閱，試驗將測試 AI 輔助工具能否讓許多影像只需一位放射科醫師審閱，同時維持專業監督。AI 工具會與專業人員並行，尋找太小而難以看見或觸及的癌症。試驗進行期間，NHS England 以近 600 萬英鎊政府資金建置的 AI 研究篩檢平台 AIR-SP 將提供支援。
- 備註：存檔 pages/ref-34-nihr.html；curl 200；原頁 JSON-LD headline 為「Cambridgeshire women are first to join world-leading AI breast screening trial」，datePublished 為 2026-11-23T07:22:25+00:00；近 70 萬人、30 個據點、1,000 萬英鎊與 AIR-SP 近 600 萬英鎊皆見原頁。取代原先沒有發布日、僅有 2026-11-22 Last revised 的 Warwick 頁，避免移植 LBC 的發布日期。
- 原始標題：Cambridgeshire women are first to join world-leading AI breast screening trial

### 35. 醫療科技展北榮展示 4 大領域科技，國衛院與腎臟醫學會發布 2026 台灣腎病年報
- 標題：醫療科技展北榮展示 4 大領域科技，國衛院與腎臟醫學會發布 2026 台灣腎病年報
- URL：https://www.cna.com.tw/news/ahel/202612040255.aspx
- 發布日期：2026-12-04
- 分類：醫療科技
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：中央社報導，第10屆台灣醫療科技展於 12 月 3 日至 6 日在台北登場，今年聚焦智慧醫療、精準醫療與全齡健康三大主軸。台北榮總以「科技減勞、安全加值」為主軸，展出智慧用藥與職業防護、精準醫療、韌性救援及醫療資訊四大領域，包括照鏡子量心跳、雙手臂化療自動調配機器人、緊急醫療無人機救援應用，以及化療藥品自動調配與智慧運送、核醫藥品精準分裝、個人化胃癌治療、臨床 AI 助理。慧德科技的 Acura ARDS 以機器學習整合 25 項臨床特徵，並結合胸部 X 光影像，提供病人當下發生急性呼吸窘迫症（ARDS）的風險機率與模型特徵權重排序，作為專業人員的輔助參考。國衛院與台灣腎臟醫學會也發布「2026台灣腎病年報」，首度整合透析前慢性腎臟病、透析照護與腎臟移植的全病程資料。
- 備註：存檔 pages/C12-cna-com-tw-medical-tech-expo-vghtpe.html；curl 200；日期取 JSON-LD datePublished（2026-12-04T18:57+08:00）；內容為展會示範與廠商自述，非臨床驗證結果。
- 原始標題：醫療科技展北榮秀4大科技　腎病年報助全面防治

### 36. Motional 透過 Uber 在拉斯維加斯推出完全無人駕駛 Robotaxi
- 標題：Motional 透過 Uber 在拉斯維加斯推出完全無人駕駛 Robotaxi
- URL：https://techcrunch.com/2026/12/02/uber-speeds-up-robotaxi-push-as-motional-goes-driverless-in-las-vegas/
- 發布日期：2026-12-02
- 分類：運輸物流
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：TechCrunch 報導，Hyundai Motor Group 持多數股權的自駕公司 Motional，於週三透過 Uber 在拉斯維加斯推出完全無人駕駛的 Robotaxi 服務。Motional 的車輛自 3 月起已上架 Uber App，但當時駕駛座有人，自週三起改為車上無人。在拉斯維加斯叫 UberX、Uber Comfort、Uber Electric 或 Uber Comfort Electric 的乘客，可能被配到 Motional 的 Hyundai Ioniq 5，不另加價，也可改選人類駕駛；服務先在大道（Strip）、市中心與 Town Square 購物中心的指定上下車點營運，車隊規模起初很小，暫不前往機場。報導指出 Zoox 8 月起在當地以自家 App 營運，上個月也加入 Uber App，拉斯維加斯成為首個能在 Uber App 使用兩家完全無人駕駛合作夥伴的美國城市。內華達運輸管理局核准 Tesla、Uber、Waymo 三張許可，合計未來 12 個月最多可部署 7,000 輛 Robotaxi。
- 備註：存檔 pages/C18-techcrunch-com-motional-driverless-las-vegas.html；curl 200；日期取 JSON-LD datePublished（2026-12-02T13:00:00+00:00）與頁面署名日「December 2, 2026」；二手媒體報導（非 Motional／Uber 新聞稿），未另找 Motional 官方頁；Zoox 與許可數字為 TechCrunch 敘述。
- 原始標題：Motional goes driverless in Las Vegas

### 37. NASA 混合式噴射引擎計畫第一階段達標，進入下一階段
- 標題：NASA 混合式噴射引擎計畫第一階段達標，進入下一階段
- URL：https://www.nasa.gov/general/first-portion-nasa-hybrid-jet-engine-project/
- 發布日期：2026-12-03
- 分類：運輸物流
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：NASA 的混合式熱效率核心（Hybrid Thermally Efficient Core，HyTEC）計畫約五年前啟動，與 Pratt & Whitney 及 GE Aerospace 合作，目標是讓下一代客機引擎更省油、更耐用、更精巧。計畫進度過半，第一階段已成功完成：團隊在業界、大學實驗室與 NASA 設施測試了耐高溫先進材料、壓縮機與渦輪，以及混合電力元件等技術。以測試資料做的 NASA 模擬估計，採用這些技術的引擎燃油消耗可比現有系統少 6.23%。第二階段的目標是測試整合這些創新的混合電力引擎核心，完成核心展示時希望達成 5% 至 10% 的燃油消耗降幅。後續研究將改在 NASA 的 Subsonic Vehicle Technologies（SVT）專案下進行，HyTEC 之名走入歷史。
- 備註：存檔 pages/C10-nasa-gov-hybrid-jet-engine.html；curl 200；日期取 JSON-LD 與 meta article:published_time（2026-12-03T13:00:00-05:00），dateModified 為 12-04，不是發布日；6.23% 為模擬預測值，非實機測試結果。
- 原始標題：First Portion of NASA Hybrid Jet Engine Project Yields Successes

### 38. Electrify America 規劃 2027 年試辦 800 kW 充電樁，並持續加裝 NACS 接頭
- 標題：Electrify America 規劃 2027 年試辦 800 kW 充電樁，並持續加裝 NACS 接頭
- URL：https://electrek.co/2026/11/30/electrify-america-is-gearing-up-for-800-kw-ev-charging/
- 發布日期：2026-11-30
- 分類：運輸物流
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：Electrek 報導，Electrify America 於當日宣布，計畫在 2027 年試辦輸出最高 800 kW 的直流快充、興建更大的充電站，並持續為既有充電樁加裝 NACS 接頭。新一代充電樁將同時支援 CCS 與 NACS，預期峰值輸出達 800 kW，是現有最快 350 kW 充電樁的兩倍以上；報導也提醒，插上 800 kW 充電樁不代表車輛就能以該功率充電，車端必須能接受。Electrify America 目前每年新增約 700 座充電樁、140 座新站，預期 2027 年維持類似速度，並優先設置至少 10 座充電樁的站點；最近在 Orlando 開出最大站（24 座），布魯克林將在 2027 年初開出 20 座的室內旗艦站。網路目前有逾 6,200 座充電樁、逾 1,200 個據點，另部署逾 170 套儲能系統，總容量逾 65 MWh。
- 備註：存檔 pages/C16-electrek-co-electrify-america-800kw.html；curl 200；日期取 JSON-LD datePublished（2026-11-30T17:56:45+00:00）；為二手媒體；同事件的 electrive.com 對 curl 回 403（Sorry, you have been blocked），WebFetch 可讀到同樣數字（日期 2026-12-01）；Electrify America 官方新聞稿未找到，未做 href 檢查以外的一手核對。
- 原始標題：Electrify America is gearing up for 800 kW EV charging

### 39. AIN 年度回顧：2026 年 eVTOL 有了實際航線，卻沒有售票營運
- 標題：AIN 年度回顧：2026 年 eVTOL 有了實際航線，卻沒有售票營運
- URL：https://www.ainonline.com/aviation-news/futureflight/2026-12-01/year-evtols-2026-brought-real-routes-no-fares
- 發布日期：2026-12-01
- 分類：運輸物流
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：AIN 年度回顧指出，2026 年沒有人買到 eVTOL 空中計程車的機票，也沒有任何 eVTOL 取得 FAA 型號認證。FAA 的 eVTOL 整合試辦計畫（eIPP）讓電動與油電混合航空器在約十幾個州飛行，運送過基因改造豬心臟、藥品與救災物資；3 月 DOT 與 FAA 選出 8 個專案，涵蓋 28 州。Beta Technologies 7 月飛了首批 eIPP 任務；Joby 的 S4 是目前唯一在 eIPP 飛行的純電 eVTOL；10 月 21 日 FAA 發出首張 eVTOL 特殊適航市場調查證書給 Beta，Archer 的 Midnight 於 11 月 9 日宣布取得自己的證書（針對傳統起降構型）。Joby 11 月 4 日的第三季股東信未提供首批載客日期，並預期 2027 上半年才進行 FAA 飛行員訓練與自家測試；德州 TxDOT 的目標是 2029 年有空中計程車服務。
- 備註：存檔 pages/C17-ainonline-com-year-evtols-2026.html；curl 200；日期取 JSON-LD datePublished（2026-12-01T12:27:00Z）與頁面署名日「December 1, 2026」；原頁 HTML 沒有 h1 標籤，標題取頁面顯示的文章標題（og:title 為小寫版「The year in eVTOLs: 2026 brought real routes, but no fares | AIN」，兩者字句略異）；二手貿易媒體的年度彙整，非官方公告。
- 原始標題：The Year in eVTOLs: 2026 Brought Real Routes, No Fares

### 40. 交通部招商大會落幕，臺灣港務公司釋出 10 件港區民間投資案源
- 標題：交通部招商大會落幕，臺灣港務公司釋出 10 件港區民間投資案源
- URL：https://www.motc.gov.tw/ch/app/news_list/view?module=news&id=14&serno=c2c7d1dc-4405-4bc3-92a1-122cffff9bdf
- 發布日期：2026-12-03
- 分類：運輸物流
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：交通部115年度招商大會於12月2日在新板希爾頓酒店舉行，主軸為「投資交通新未來，啟動臺灣新動能」，整體釋出高達2,895億元商機。臺灣港務公司在「港灣新藍海」展區推出10件民間投資案源，預計帶動民間投資金額約344億元，涵蓋水岸觀光遊憩與港埠物流倉儲兩大類。港埠物流與交通服務類包括臺北港交通服務區、臺北港物流倉儲區第二-1期、臺中港港埠產業發展專業區與花蓮港物流專區等，提供港口倉儲物流興建場地，作為國際物流倉儲發貨、電商、海運快遞與加值業務的基地；年度亮點為臺中港捷運藍線B1站的土地開發案，規劃以設定地上權70年辦理招商，預計116年舉辦招商說明會並公告徵求民間參與。
- 備註：存檔 pages/C21-motc-gov-tw-investment-conference-twport.html；curl 200；日期取頁面「發布日期：115-12-03」（民國 115 年 = 2026，更新日期同為 115-12-03）；活動日為 12-02、發布日為 12-03，以發布日為準；為政府新聞稿，內容屬招商案源，非已簽約投資。
- 原始標題：交通部115年度招商大會12月2日圓滿落幕，港務公司釋出10大優質案源、引資規模逾300億元引爆投資熱潮

### 41. 內政部建築研究所舉辦第19屆智慧化居住空間創意競賽頒獎，智慧建築標章認可案件逾 2,640 案
- 標題：內政部建築研究所舉辦第19屆智慧化居住空間創意競賽頒獎，智慧建築標章認可案件逾 2,640 案
- URL：https://www.moi.gov.tw/News_Content.aspx?n=4&s=343679
- 發布日期：2026-12-02
- 分類：房地產與室內外裝潢
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：內政部建築研究所發布新聞稿，說明第19屆「智慧化居住空間創意競賽」頒獎典禮暨作品分享會已於 12 月 2 日在大坪林聯合開發大樓舉行。新聞稿提到，智慧建築標章制度自民國 93 年建立，截至 115 年 11 月底標章認可案件已逾 2,640 案，推估帶動智慧建築投資達新臺幣 189.3 至 224.7 億元。本屆競賽於 8 月 26 日至 10 月 3 日徵件，分「巢向未來組」與「創意狂想組」，自 59 件參賽作品中選出 16 組優良案例。巢向未來組金獎為運用智慧化居住空間科技提升廚餘發酵轉化為綠化肥料效率的《食「光」建築》，銀獎為在既有監視設備導入輕量運算與本地端儲存的《AIoT智慧廠房安全與營運管理解決方案》；創意狂想組金獎為結合沿海風能採集的《風引鯤島》。歷年累計吸引近 3,700 件作品參賽、選出逾 315 件獲獎作品。
- 備註：存檔 pages/D03-moi-smart-living-competition.html；curl 200（需帶 cookie、間隔請求）；頁面 H1 是站名，標題取內文標題，日期取內文「發布日期：115-12-02 16:49」（頁尾更新日期 115-12-04 不是發布日）；上期引用的是 11-17 的「智慧建築標章累計 2,450 件」（udn），事件不同；2,640 案是本頁數字，與 2,450 件（截至 6 月底）口徑時間不同，不要混用。
- 原始標題：聚焦 AI 加值 展現智慧居住創新能量─第19屆智慧化居住空間創意競賽頒獎典禮圓滿落幕

### 42. 建研所替防霉天然石材做氙弧燈加速耐候試驗，評估功能性塗層的長期耐久
- 標題：建研所替防霉天然石材做氙弧燈加速耐候試驗，評估功能性塗層的長期耐久
- URL：https://www.moi.gov.tw/News_Content.aspx?n=4&s=343480
- 發布日期：2026-11-28
- 分類：房地產與室內外裝潢
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：內政部建築研究所發布新聞稿，說明國內石材業者與研究機構合作，把既有天然石材結合研究機構開發的防霉材料，賦予抗微生物與環境淨化等機能，開發具機能性的新型石材飾面材料，未來可望用於衛浴與廚房的牆面與地板。建研所近日受業者及研究機構委託，依 CNS 15200-7-6 的 A 循環試驗方法，替塗布防霉材料的天然石材辦理氙弧燈式耐候試驗：以氙弧燈模擬近似日光的光譜，並控制光照強度、溫度、相對濕度與噴水（降雨）循環，在較短時間內評估老化、褪色、黃化、龜裂與強度下降等劣化現象，並依不同老化時間分批取樣，交由研究機構分析材料特性與抗微生物性能。建研所表示未來將持續拓展氙弧燈式耐候實驗與建築相關檢測服務。
- 備註：存檔 pages/D04-moi-finishing-materials.html；curl 200（帶 cookie、間隔請求）；日期取內文「發布日期：115-11-28 08:30」；標題取內文標題（頁面 H1 是站名）。新聞稿標題寫「抵抗小病毒」，內文未再說明該病毒的測試結果，摘要只寫內文有的事實；功能效果（抗微生物）是業者與研究機構的產品目標，耐候試驗結果尚未公布。
- 原始標題：內政部：確保建築牆面地板的飾面材性能，抵抗小病毒、預防衛浴及廚房長霉，用得更安心！

### 43. 大成建設與 ONESTRUCTION 在雲端自動檢查設計移交施工的 BIM 資料
- 標題：大成建設與 ONESTRUCTION 在雲端自動檢查設計移交施工的 BIM 資料
- URL：https://built.itmedia.co.jp/bt/articles/2612/02/news081.html
- 發布日期：2026-12-02
- 分類：房地產與室內外裝潢
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：ITmedia BUILT 報導，大成建設於 2026 年 12 月 1 日表示，已與 ONESTRUCTION 共同建立一套機制，可自動檢查設計階段移交給施工階段的 BIM 資料，並在結構與意匠（建築設計）兩個領域確認選定的檢查項目可自動驗證。過去大成建設的承辦人員需個別啟動檢查程式，模型資訊量大，確認輸入內容與整合性耗時。兩社把這些檢查程式與 ONESTRUCTION 的雲端執行基盤「OpenAEC」結合，對存放在雲端的 BIM 模型，依大成建設的設計 BIM 指南自動執行檢查，目標是減少移交時的疏漏與重工。驗證時由設計與施工部門協議挑選必要的檢查項目。今後將改善 BIM 模型作法與工具功能以增加可自動檢查的項目，並研究檢查結果的共享、累積與分析方式。
- 備註：存檔 pages/D07-built-itmedia-taisei-bim-check.html（Shift_JIS，以 cp932 解碼）；curl 200；日期取頁面「2026年12月02日 15時00分 公開」與 JSON-LD datePublished（2026-12-02T15:00:00Z）；H1 尾端的「：BIM」是分類標籤，標題已去除；原始發表為大成建設新聞稿（12-01），本頁是報導；上期引用過 BUILT 的 11-16 與 11-26 兩篇，不同事件。
- 原始標題：大成建設、設計から施工へ引き継ぐBIMデータを自動チェック

### 44. リクルート推出生成式 AI 住宅規劃免費 App「おうちメーカー by SUUMO」，採用 Nano Banana 2
- 標題：リクルート推出生成式 AI 住宅規劃免費 App「おうちメーカー by SUUMO」，採用 Nano Banana 2
- URL：https://built.itmedia.co.jp/bt/articles/2611/30/news082.html
- 發布日期：2026-12-01
- 分類：房地產與室內外裝潢
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：ITmedia BUILT 報導，リクルート（Recruit）於 2026 年 11 月 30 日開始提供 iOS App「おうちメーカー by SUUMO」，可用生成式 AI 製作訂製住宅的外觀、內裝與格局圖像。使用者只要選擇喜好的圖片，AI 約 3 分鐘就會把外觀、內裝與格局整合成一份住宅方案，之後可用自然語言（例如變更沙發顏色）重新繪製，也能匯入手機拍攝的照片或螢幕截圖，並與家人共享比較。報導指出，App 採用 Google Cloud 的圖像生成 AI「Gemini 3.1 Flash Image（通稱 Nano Banana 2）」，結合 SUUMO 累積的住宅知識與格局資料，並獲得 Google Cloud 的技術支援。リクルート 4 月調查（有效回答 941 人）中，8 成受訪者認為難以向施工公司具體傳達理想住宅。App 產生的圖像與格局只是 AI 示意，不保證可實現。
- 備註：存檔 pages/D06-built-itmedia-suumo-ouchi-maker.html（cp932 解碼）；curl 200；日期取頁面「2026年12月01日 17時06分 公開」（URL 為 2611/30，與頁面公開日相差一天，以頁面為準，兩者都在窗內）；H1 尾端的「：生成AI（1/2 ページ）」是分類與分頁標籤，標題已去除；報導分兩頁，僅讀第 1 頁，未讀第 2 頁（發表會實演）；App 是否限定日本市場，頁面未寫。
- 原始標題：飯豊まりえと満島真之介がAI家づくりを体験　Nano Banana 2とSUUMOの知見を融合した「おうちメーカー」

### 45. MIT 研究：嚴格建築節能規範可能推高低收入社區的房價並減少新建住宅
- 標題：MIT 研究：嚴格建築節能規範可能推高低收入社區的房價並減少新建住宅
- URL：https://news.mit.edu/2026/how-working-toward-climate-goals-might-affect-housing-affordability-1203
- 發布日期：2026-12-03
- 分類：房地產與室內外裝潢
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：MIT News 報導一項由 MIT 與劍橋大學研究者發表於 Cambridge Journal of Regions, Economy and Society 11 月號的研究，以麻州各市鎮分階段採用 Stretch Energy Code 作為準自然實驗，分析 2005 至 2021 年的房屋交易、建照與社經資料。結果顯示採用較嚴格節能規範平均使房價小幅上升、新建住宅供給減少，影響集中在低收入與中位數所得、地價較低的市鎮：低收入轄區的結構價值占比比高所得轄區多增 1.71 個百分點，交易價格上升 8.6%，新建獨棟住宅建照減少 15.3%。研究者把原因稱為「綠色負擔」（green burden），即地價低的社區中，符合節能規範的建造成本占房價比例較高。作者建議搭配分區改革、針對性補貼與加速許可等配套政策，讓減碳與住宅可負擔性並行。
- 備註：存檔 pages/D08-mit-climate-housing.html；curl 200；日期取頁面「Publication Date: December 3, 2026」；原頁寫研究發表於 Cambridge Journal of Regions, Economy and Society 的 11 月號，本頁是 MIT 新聞稿；頁面另有「低收入家戶每月約省 52 美元電費、房屋相關月支出增加 102 美元」的說明，摘要未收；8.6%、15.3% 與 1.71 個百分點為準自然實驗的研究估計；未收錄的每月節省 52 美元與支出增加 102 美元才是模型推估。
- 原始標題：How working toward climate goals might affect housing affordability

### 46. 英國政府宣布加速立法，禁止營利轉售現場活動門票，違規業者最高罰全球營業額 10%
- 標題：英國政府宣布加速立法，禁止營利轉售現場活動門票，違規業者最高罰全球營業額 10%
- URL：https://www.gov.uk/government/news/ticket-touting-to-be-banned-as-prime-minister-accelerates-law
- 發布日期：2026-12-01
- 分類：現場表演藝術
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：英國政府在 12 月 1 日的新聞稿中表示，將加快向國會提出新法，讓營利轉售現場活動門票成為違法；原先政府承諾在本會期公布草案，現改為直接提出法案。新規則將適用於任何協助向英國觀眾轉售門票的平台，包含二手售票平台與社群媒體公司。新聞稿列出的內容包括：轉售不得獲利，上限在法律中定義為原票價加上無法避免的費用（含服務費）；轉售平台收取的服務費將設上限；個人轉售的張數不得超過其在首次售票時有權購買的張數；轉售平台負有監控並執行遵循規定的法律義務。違規業者可被競爭與市場管理局（CMA）處以最高全球營業額 10% 的罰款。新聞稿引述該局分析，二手市場門票的常見加價可超過 50%。
- 備註：存檔 pages/D01-gov-uk-ticket-touting-ban.html；curl 200；日期取 JSON-LD datePublished（2026-12-01）與頁面「Published: 1 December 2026」；與上期引用的 FTC 對 Live Nation 的 BOTS Act 訴訟（DMN 11-23）是不同國家、不同事件；CMU 的同事件報導（12-01）列入淘汰；頁面另有業界引言，摘要未收。
- 原始標題：Ticket touting to be banned as Prime Minister accelerates law

### 47. 美國業界聯盟 Fix The Tix 籲國會在會期結束前通過 MAIN Event Ticketing Act 與 GHOST Act
- 標題：美國業界聯盟 Fix The Tix 籲國會在會期結束前通過 MAIN Event Ticketing Act 與 GHOST Act
- URL：https://completemusicupdate.com/us-lawmakers-urged-to-pass-new-ticket-touting-regulations-this-month-though-not-the-ticket-act-with-its-tout-friendly-speculative-selling-loophole/
- 發布日期：2026-12-04
- 分類：現場表演藝術
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：Complete Music Update 報導，美國音樂產業的 Fix The Tix 聯盟呼籲國會在本會期於 1 月 3 日結束前，通過 MAIN Event Ticketing Act，並推進處理「投機售票」（賣家刊登自己尚未持有的門票）的 GHOST Act，同時反對已通過眾議院的 TICKET Act，理由是它對所謂「concierge」或「seat saver」服務留有例外，等於替投機售票留後門。報導說明，MAIN Event Ticketing Act 要求主要售票平台強化安全措施以防黃牛掃票、定期改善，並向聯邦貿易委員會（FTC）通報防護被繞過的事件，也讓場館與粉絲有直接向 FTC 檢舉的管道。該法案已獲眾議院與參議院相關委員會背書。報導也提到，2016 年的 BOTS Act 規範黃牛取得門票的方式，特別是機器人程式。
- 備註：存檔 pages/D16-cmu-us-lawmakers-touts.html；curl 200；日期取 JSON-LD datePublished（2026-12-04T16:55:16Z）；內容為業界倡議團體 Fix The Tix 的立場，報導作者另寫英國已加速禁令；對 TICKET Act「留有後門」是該聯盟的說法，不是報導自己的評斷；一手為 Fix The Tix 給國會領袖的公開信，本期未另取得。
- 原始標題：US lawmakers urged to pass new ticket touting regulations this month, though not the TICKET Act with its tout-friendly speculative selling loophole

### 48. 香港文體旅局長羅淑佩：實名制入場負擔大，現行以「反機械人」訂票模式讓觀眾買票
- 標題：香港文體旅局長羅淑佩：實名制入場負擔大，現行以「反機械人」訂票模式讓觀眾買票
- URL：https://news.rthk.hk/rthk/ch/component/k2/1878684-20261121.htm
- 發布日期：2026-11-21
- 分類：現場表演藝術
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：香港電台報導，文化體育及旅遊局局長羅淑佩在電台節目上表示，有信心未來吸引更多國際巨星來港開演唱會；紅館可提前一年訂場，啟德體育園的訂場已排到 2028 年。針對演唱會門票一票難求，她說不少主辦單位與旅遊業界推出門票加酒店住宿套票，但很多觀眾只需要門票，因此為了讓他們買到票，已使用「反機械人」訂票模式。至於是否推行實名制，她表示曾有主辦單位實施，但入場時要核對觀眾身分證，並佩戴手帶，造成很大負擔，認為外界應認真思考是否想這樣做。她也提到，當局重視場外違法兜售門票甚至販賣假票的問題，警方會持續執法，並要不斷改進執法或場館安排。
- 備註：存檔 pages/D17-rthk-lo-concert-real-name.html（一手）、D17-unwire-hk-concert-real-name.html（交叉來源，unwire.hk 11-22 轉述 RTHK 與政府新聞公報）；RTHK curl 200，日期取頁面時間戳「2026-11-21 HKT 10:51」，落在窗首日；RTHK 頁面內文由前端載入，已從原始 HTML 取得全文；「反機械人」是官員用語，頁面未說明具體技術；未開立法或時間表。
- 原始標題：羅淑佩：有信心未來會吸引更多國際巨星來港開演唱會

### 49. 台中國家歌劇院公布 2027 藝想春天系列，9 部作品含科技藝術與數位舞蹈
- 標題：台中國家歌劇院公布 2027 藝想春天系列，9 部作品含科技藝術與數位舞蹈
- URL：https://www.cna.com.tw/news/acul/202611230137.aspx
- 發布日期：2026-11-23
- 分類：現場表演藝術
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：中央社報導，台中國家歌劇院 11 月 23 日舉行「2027 NTT Arts NOVA 藝想春天系列」宣告記者會，宣布系列將於 2027 年 3 月 19 日至 5 月 30 日登場，以「真實之後」為主題，集結 9 部國內外作品，涵蓋沉浸式聲光體驗、科技與身體的跨界對話與劇場故事。其中日本新媒體藝術家真鍋大度與 ELEVENPLAY 舞團合作的《Scales of Time》排定 5 月 29、30 日在大劇院演出，8 名舞者與預錄影像同台，讓畫面先展現動作、再由現場舞者精準演出；趙亭婷的《KINGDOM：記憶的數位荒原》結合舞蹈與數位技術；另有亞維儂藝術節藝術總監提亞戈．羅提吉斯的《心際效應》，劇情設定在 2077 年分別生活於地球與火星的父女。
- 備註：存檔 pages/D25-cna-npac-taichung-2027-arts-nova.html；curl 200；日期取 JSON-LD datePublished（2026-11-23T14:58:00+08:00）；屬節目預告，演出在 2027 年 3 至 5 月，不可寫成已上演；技術細節只有報導列出的片段，未見舞台技術規格。
- 原始標題：台中歌劇院2027藝想春天系列 精選9部國內外作品

### 50. 北流「演唱會學院」第 2 屆新增燈光設計與 VJ 視訊設計組，培育演唱會幕後人才
- 標題：北流「演唱會學院」第 2 屆新增燈光設計與 VJ 視訊設計組，培育演唱會幕後人才
- URL：https://www.cna.com.tw/news/amov/202611290140.aspx
- 發布日期：2026-11-29
- 分類：現場表演藝術
- 權重：5/10
- 是否納入正式參考資料：是
- 摘要：中央社專訪台北流行音樂中心（北流）董事長梁序倫。北流「演唱會學院」邁入第 2 屆，專注培育演唱會幕後人才；去年推出「導演製作」「音樂製作」「現場音訊系統」3 個組別，今年新增「燈光設計」與「VJ 視訊設計」。今年學院與那屋瓦家族合作打造「那狠會」演唱會，邀業界名師帶學員從企劃、溝通到執行實際做一場演出，並邀演唱會燈光、音響與相關設備廠商參與，讓學員從實作累積經驗。業師包含導演製作組的劉柏君、音樂製作組的黃少雍，燈光設計則由禾火設計團隊授課。梁序倫表示，第 2 屆課程還沒結束，已有部分學員獲導師邀請進入相關公司工作或進一步學習。
- 備註：存檔 pages/D23-cna-beiliu-concert-backstage-talent.html；curl 200；日期取 JSON-LD datePublished（2026-11-29T17:34:00+08:00）；報導屬專訪，內容多為受訪者說法；「那狠會」演唱會是否已舉行，報導未寫；技術內容較淡，權重偏低，主編可視名額取捨。
- 原始標題：北流培育演唱會幕後人才 梁序倫盼打破理論從做中學【專訪】

### 51. YouTube 開始推出歌聲相似度偵測，並開始調整訂閱分潤以排除純 AI 曲目
- 標題：YouTube 開始推出歌聲相似度偵測，並開始調整訂閱分潤以排除純 AI 曲目
- URL：https://blog.youtube/news-and-events/youtube-ai-music-artist-protections/
- 發布日期：2026-12-04
- 分類：影視音樂
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：YouTube 官方部落格（作者為 Global Head of Recorded Music Business Development Waleed Diab）公布三項更新。第一，面部相似度偵測工具之外，開始向藝人及其代表推出可偵測歌聲的新工具，自動掃描 YouTube 上模擬參與藝人歌聲的 AI 生成內容，比對成功後由藝人選擇要求移除或保留。第二，目前正在推出的調整會把完全由 AI 生成的曲目排除在音樂訂閱的分潤之外，讓訂閱費用更多流向人類創作者。第三，在 YouTube 與 YouTube Music 的推薦中，降低低品質 AI 曲目的擴散，並在 AI 對歌曲製作有重大參與時加註標示。文中附有 Universal Music Group 等業界人士的引言。
- 備註：存檔 pages/D09-blog-youtube-ai-music-artist-protections.html；curl 200；日期取 JSON-LD datePublished（2026-12-04T21:40:00+00:00）；Variety、Billboard 等媒體標題寫「demonetize」，原頁用語是「exclude from subscription payouts」，且只談音樂訂閱分潤，摘要依原頁；歌聲偵測工具是「開始推出」，分潤調整是「目前正在推出」，並非全面上線；原頁沒有涵蓋範圍、上線地區的細節。
- 原始標題：How we're protecting and rewarding artists as AI changes music

### 52. Netflix 公開 GlowNet：把低畫質 SDR 影像還原成可進入 ACES 流程的場景參照 HDR 資料
- 標題：Netflix 公開 GlowNet：把低畫質 SDR 影像還原成可進入 ACES 流程的場景參照 HDR 資料
- URL：https://netflixtechblog.com/how-netflix-turns-low-fidelity-media-into-production-grade-hdr-with-glownet-a13b8b1ae8da
- 發布日期：2026-11-30
- 分類：影視音樂
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：Netflix 技術部落格介紹影像與影片增強模型 GlowNet：輸入為壓縮後、低保真、以顯示器為參照（display-referred）的 SDR 媒體，輸出為未壓縮、高保真、以場景為參照（scene-referred）的 ACES2065-1 資料，在單一流程內去除壓縮瑕疵、把位元深度由 8 位元增至 16 位元、擴大動態範圍與色域並放大到 4K。模型拆成結構、場景、色彩三個協作模組，並用專為此建立的 HDR 媒體資料表訓練與評估。團隊在 EnergaCAMERIMAGE 2025 與專業調光師做盲測，GlowNet 的退件率最低；最新版本輸出可支援 −3 至 +3 檔曝光調整而不崩壞。目前 GlowNet 在 Netflix 的媒體工具環境中對少數製作試用，並計畫在 Media Production Suite Tool Library 的影片增強與放大工具中更廣泛提供。
- 備註：存檔 pages/D10-netflixtechblog-glownet.html（內容為 403 頁面，不是原文）、pages/D10-netflixtechblog-glownet.txt（取自同站 RSS feed 的 content:encoded 全文）；原頁對 curl 與 WebFetch 皆回 403（Cloudflare）；日期取同站 RSS 的 pubDate（Mon, 30 Nov 2026 17:01:05 GMT），標題與內文取自該 RSS 條目；原頁文末「originally published in Netflix TechBlog on Medium」；數字（−3 至 +3 檔、8→16 位元、4K）均見 RSS 全文；原頁 H1 未能直接核對，標題沿用 RSS 條目標題。
- 原始標題：How Netflix Turns Low-Fidelity Media into Production-Grade HDR with GlowNet

### 53. 英國 PRS 加入丹麥 Koda 對 Suno 的著作權訴訟，證據新增 Suno 產出的《Last Christmas》等仿作
- 標題：英國 PRS 加入丹麥 Koda 對 Suno 的著作權訴訟，證據新增 Suno 產出的《Last Christmas》等仿作
- URL：https://completemusicupdate.com/prs-joins-denmarks-koda-in-its-legal-battle-against-sunos-parasitic-product/
- 發布日期：2026-12-03
- 分類：影視音樂
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：Complete Music Update 報導，英國詞曲著作權集管組織 PRS 宣布加入丹麥同業 Koda 在丹麥法院對 AI 音樂公司 Suno 提起的著作權侵權訴訟。兩個組織表示，合作可「強化證據」；證據現在也包含在 Suno 上產出、仿製 PRS 會員作品的曲目，報導列出 A-ha《Take On Me》、Coldplay《Fix You》、Oasis《Wonderwall》與 Wham!《Last Christmas》。Koda 去年首次起訴，指控 Suno 在訓練模型、在歐洲提供模型以及產出實質或完全複製既有作品的曲目時侵權。報導並提到，Suno 同時遭唱片公司、出版商與藝人在美國，以及德國 GEMA、加拿大 SOCAN 等集管組織在其他國家起訴，GEMA 案已進入審理並暫時勝訴；各案的法律主張不盡相同。
- 備註：存檔 pages/D12-cmu-prs-koda-suno.html；curl 200；日期取 JSON-LD datePublished（2026-12-03T15:58:45Z）；上期引用的是同網站 11-26 的 Suno 公開權（Isbell）訴訟，事件不同；「parasitic product」是 PRS 執行長的措辭，摘要未把它當成報導自己的評斷；報導中 Warner Music 與 Suno 有授權的段落摘要未收。
- 原始標題：PRS joins Denmark’s Koda in its legal battle against Suno’s “parasitic product”

### 54. 2026 亞洲新媒體高峰會在台北登場，NMEA 籲把文化影視音產業納入國家「AI 新十大建設」
- 標題：2026 亞洲新媒體高峰會在台北登場，NMEA 籲把文化影視音產業納入國家「AI 新十大建設」
- URL：https://art.ltn.com.tw/article/paper/1779860
- 發布日期：2026-11-26
- 分類：影視音樂
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：自由時報報導，台灣新媒體暨影視音發展協會（NMEA）主辦、文化部指導的「2026 第 8 屆亞洲新媒體高峰會」於 11 月 25 日起在台北晶華酒店登場，主題為「REIMAGINE 想像新視界」，邀集來自南韓、紐西蘭、香港與台灣等地逾 50 位影視音、科技及文化產業人士，兩天舉辦超過 20 場論壇，聚焦資本布局、內容跨界、AI 創作與娛樂產業生態。NMEA 理事長李芃君表示台灣有 86% 的文創企業屬微型企業，面對日本、南韓以國家隊規格推動內容產業與 AI 結合，呼籲政府把文化影視音產業需求納入國家「AI 新十大建設」藍圖與預算。報導預告第二天論壇將討論串流市場、電影映演、劇場與影視 IP、音樂產業及 AI 廣告製作等議題。
- 備註：存檔 pages/D14-art-ltn-nmea-asia-new-media.html；curl 200；日期取 JSON-LD datePublished（2026-11-26T05:30:00+08:00）；「86%」「呼籲納入 AI 新十大建設」是 NMEA 理事長的說法；報導是首日開幕與次日議程預告，未涵蓋次日論壇內容。
- 原始標題：【藝術文化】2026亞洲新媒體高峰會登場 籲文化影視音產業納國家「AI新十大建設」

### 55. Spotify 2026 Wrapped 新增「Sound Status」與「Listening Place」兩個個人化故事
- 標題：Spotify 2026 Wrapped 新增「Sound Status」與「Listening Place」兩個個人化故事
- URL：https://newsroom.spotify.com/2026-12-02/wrapped-listening-place-sound-status/
- 發布日期：2026-12-02
- 分類：影視音樂
- 權重：5/10
- 是否納入正式參考資料：是
- 摘要：Spotify 官方新聞室介紹 2026 Wrapped 新增的兩個故事。「Sound Status」依使用者回頭聽喜愛曲目、跳過、發現新藝人、儲存曲目，以及跨曲風、情緒與語言的頻率判斷，共有六種狀態，例如聽至少五種語言的「Long Distance Relationship」、兩位最愛藝人交替播放的「Love Triangle」、不斷探索新藝人的「Single」，要求使用者年滿 18 歲，確切名稱會因地區而異。「Listening Place」把音樂口味轉成具體的氛圍場景，Spotify 參考使用者全年的曲風、活動、情緒與年代，並以平台上歌單標題與主題中「公路旅行」「深夜」「雨天」等描述詞，與最常播放的歌曲配對；共有 25 種可能的場景，只有聽歌行為與其中一種有強關聯時才會出現在 Wrapped 中。
- 備註：存檔 pages/D11-newsroom-spotify-wrapped-features.html；curl 200；日期取 JSON-LD datePublished 與 article:published_time（2026-12-02T13:00:17Z）、頁面「December 2, 2026」；屬消費端年度活動功能，與程式設計師關聯較低，權重偏低，主編可視名額取捨；同日 Spotify 另有多篇 Wrapped 稿件，不另收。
- 原始標題：Get to Know Your Listening Identity With Two New Wrapped Features: Sound Status and Listening Place

### 56. MIT 與 Georgia Tech 研究：高比例再生能源電網的過剩電力，可供材料研磨、電氣化煉鋼與資料中心運用
- 標題：MIT 與 Georgia Tech 研究：高比例再生能源電網的過剩電力，可供材料研磨、電氣化煉鋼與資料中心運用
- URL：https://news.mit.edu/2026/excess-renewable-energy-could-power-new-industrial-processes-1124
- 發布日期：2026-11-24
- 分類：其他領域科技應用突破
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：MIT News 報導一項刊登在 Joule 的研究，MIT 與 Georgia Tech 研究者模擬美國 80% 電力由再生能源供應的情境，並用 40 年的天氣與風光資源資料驅動能源系統模型。結果顯示，在成本最佳化的系統中，風電與太陽能發電可能比電網能即時使用或儲存的電量多出最多 10%，即使儲能成本很低也一樣，過剩電力多半出現在春季與秋季，並常持續數小時。研究者認為這種可預測性讓部分工業製程有機會以適當的排程與產能規劃使用這些過剩電力，例如原料研磨與電氣化煉鋼，也可用來支應資料中心增加的電力需求。研究者也提到，間歇運轉比連續運轉困難，可考慮設計資本密集度較低的機器或在製造場址間共用設備。
- 備註：存檔 pages/D32-mit-excess-renewable-industrial.html；curl 200；日期取頁面「Publication Date: November 24, 2026」；原頁寫「The research appears today in Joule」；結論來自模型模擬，不是實測；「多出最多 10%」與原頁另一段「the amount of potentially excess power available would regularly double the amount used to meet demand」兩個說法分屬不同段落且口徑不同，摘要只收前者。
- 原始標題：What if excess renewable energy could power new industrial processes?

### 57. MIT 與東北大學提出 SOGRAND 解碼技術，模擬中把量子錯誤修正的錯誤率降低兩個數量級
- 標題：MIT 與東北大學提出 SOGRAND 解碼技術，模擬中把量子錯誤修正的錯誤率降低兩個數量級
- URL：https://news.mit.edu/2026/new-study-improves-error-correction-in-quantum-systems-1201
- 發布日期：2026-12-01
- 分類：其他領域科技應用突破
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：MIT News 報導，MIT 與 Northeastern University 研究者把原本為無線通訊開發的 SOGRAND（Soft-Output Guessing Random Additive Noise Decoding）解碼技術，改用於量子 Tanner 碼的錯誤修正。傳統解碼方法逐一檢查、做固定判斷，可能卡在「trapping set」而失敗，常需耗費運算的後處理。SOGRAND 以機率資訊（soft output）排序可能的錯誤型態，能一次解碼較大的元件碼區塊。在模擬實驗中，SOGRAND 把無法修正的錯誤數減少超過兩個數量級，並省去稱為 ordered statistics decoding 的後處理；兩者合用時，錯誤率再降低一個數量級。研究發表於 Physical Review A。研究者未來想把這項技術做成硬體晶片，並測試在其他量子錯誤修正碼上的效果。
- 備註：存檔 pages/D31-mit-quantum-error-correction.html；curl 200；日期取頁面「Publication Date: December 1, 2026」；原頁明寫論文發表於 Physical Review A，論文題目「Efficient soft-output guessing for enhanced quantum Tanner code decoding」；兩個數量級是模擬結果。
- 原始標題：New study improves error correction in quantum systems

### 58. MIT 在 Nature 發表研究：排乾泥炭地約造成現今人為暖化的 2.7%
- 標題：MIT 在 Nature 發表研究：排乾泥炭地約造成現今人為暖化的 2.7%
- URL：https://news.mit.edu/2026/draining-peatlands-leaves-long-warming-legacy-1125
- 發布日期：2026-11-25
- 分類：其他領域科技應用突破
- 權重：7/10
- 是否納入正式參考資料：是
- 摘要：MIT News 報導，MIT 研究者結合全球泥炭地排水資料與二氧化碳、甲烷排放變化的模型，在 Nature 發表研究，估計排乾泥炭地約造成現今人為暖化的 2.7%。研究團隊整理 1800 至 2020 年的排水時間與範圍，並整合新的排水泥炭地排放資料集，納入泥炭表面與排水溝渠的排放。他們發現，約占全球陸地面積 0.5%（約 15% 的泥炭地面積）的排水，造成自工業革命以來人為暖化影響的約 2.7%；即使不再排乾更多泥炭地，維持現有排水狀態到 2100 年，仍可能使泥炭地累計造成的暖化幾乎加倍。研究者建議停止排乾泥炭地並透過提高地下水位復育已排水的泥炭地，並指出模型與資料集之後還會改進。
- 備註：存檔 pages/D35-mit-peatlands.html；curl 200；日期取頁面「Publication Date: November 25, 2026」；原頁副標寫「約 3 percent」、內文寫「2.7 percent」，摘要採內文的 2.7%；原頁寫「published today in Nature」，論文題目「An enduring climatic burden from past peatland drainage」，未另開 Nature 頁面核對。
- 原始標題：Draining peatlands leaves a long legacy of warming

### 59. NASA：Northrop Grumman CRS-25 搭 Falcon 9 發射，Cygnus XL 運載約 11,000 磅貨物與科學實驗上太空站
- 標題：NASA：Northrop Grumman CRS-25 搭 Falcon 9 發射，Cygnus XL 運載約 11,000 磅貨物與科學實驗上太空站
- URL：https://www.nasa.gov/news-release/nasa-science-cargo-launch-aboard-northrop-grumman-crs-25/
- 發布日期：2026-11-29
- 分類：其他領域科技應用突破
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：NASA 新聞稿（RELEASE 26-099）指出，Northrop Grumman 的 Cygnus XL 貨運太空船於 11 月 29 日美東時間上午 10 時 47 分，搭乘 SpaceX Falcon 9 自佛州卡納維爾角太空軍基地發射，載運約 11,000 磅貨物前往國際太空站。依排程，太空船預定 12 月 1 日凌晨 2 時 35 分由太空站機械手臂 Canadarm2 捕獲，由 NASA 太空人 Jessica Watkins 與 Luke Delaney 操作，之後安裝在 Unity 艙的朝地球端口。任務載有數十項實驗，包括改善癌症與骨關節炎藥物遞送、預測癌症擴散、肌肉流失治療、輻射感測，以及支援未來月球與火星長期任務的糧食生產。Cygnus XL 預定停留至 2027 年 5 月，之後載著廢棄物再入大氣層燒毀。Northrop Grumman 以已故太空人吉姆．洛威爾之名替太空船命名。
- 備註：存檔 pages/D44-nasa-crs25-science-cargo.html；curl 200；日期取內文「Nov 29, 2026」與「RELEASE 26-099」（nasa.gov/news-release 頁無 JSON-LD datePublished，依 fetch-gotchas 取頁面日期）；捕獲與安裝是依新聞稿時的排程，新聞稿未確認實際完成，不可寫成已完成；與上期引用的 ESA 兩則（Hera、BepiColombo）不同事件。
- 原始標題：NASA Science, Cargo Launch Aboard Northrop Grumman CRS-25

### 60. 中央大學張中白與法國穆特侯獲第 28 屆台法科技獎，合作研究延伸到台灣天然氫探勘
- 標題：中央大學張中白與法國穆特侯獲第 28 屆台法科技獎，合作研究延伸到台灣天然氫探勘
- URL：https://www.cna.com.tw/news/ait/202611260025.aspx
- 發布日期：2026-11-26
- 分類：其他領域科技應用突破
- 權重：6/10
- 是否納入正式參考資料：是
- 摘要：中央社巴黎專電報導，國立中央大學國際事務長張中白與法國土魯斯大學教授穆特侯（Frédéric Mouthereau），因造山帶構造動力學與新興「天然氫」（白氫）地質研究，共同獲頒第 28 屆台法科技獎，頒獎典禮在巴黎舉行，由國科會副主委陳炳宇與法蘭西自然科學院院長主持。依典禮手冊，台法雙方合作研究已拓展到天然氫探勘，台灣有活躍的板塊聚合、高熱流、深部流體循環與蛇紋岩化岩石出露等地質條件，團隊正探討活動斷層帶中氫氣的生成與運移機制。張中白說明，過去普遍認為氫氣容易逸散、難以儲藏在地下，但科學家現已發現某些地質「陷阱」（如斷層或特殊蓋層）可封存氫，團隊目前著重在台灣東部。典禮手冊也提到張中白是最早把衛星 DInSAR 技術引入台灣的科學家之一。
- 備註：存檔 pages/D46-cna-taiwan-france-sci-prize-natural-hydrogen.html；curl 200；日期取 JSON-LD datePublished（2026-11-26T08:30:00+08:00），報導寫「25 日專電」，頒獎在 25 日巴黎晚間；天然氫尚在探勘研究階段，頁面未提供蘊藏量或商業時程；上期引用過中央社的福衛八號與 SpaceX 稿，事件不同。
- 原始標題：張中白與穆特侯獲台法科技獎 造山研究拓展至天然氫探勘

## 淘汰來源

### A. NVIDIA Open Models Advance Frontier for Enterprises and Industries
- URL：https://nvidianews.nvidia.com/news/nvidia-open-models-advance-frontier-for-enterprises-and-industries
- 發布日期：2026-12-01
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：非不合格，是 AI 組名額已滿的備援；內容為預告（Nemotron 4 Super 預計 2027 年初推出，Nemotron 3.5 Decision 為 12 月中旬），若補入須寫成預告。

### B. AI模型愈來愈能辨識安全測試，OpenAI利用代理人發掘評估盲點
- URL：https://www.ithome.com.tw/news/181025
- 發布日期：2026-12-04
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：與正式第 2 筆同一事件（OpenAI How we measure alignment），已改採一手頁面；若主編想增加台灣媒體可替換。

### C. Amazon推出1.1兆參數開放權重模型Ergo，鎖定軟體開發及AI代理人市場
- URL：https://www.ithome.com.tw/news/180937
- 發布日期：2026-12-02
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：與正式第 4 筆（AWS 官方部落格）同一事件，已採一手來源；可作台灣媒體替補。

### D. Google推出新一代即時語音模型Gemini 4 Live，力拚語音AI代理人及即時翻譯市場
- URL：https://www.ithome.com.tw/news/180994
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：與正式第 5 筆同一事件，已採一手頁面。

### E. Astral推出Python型別檢查器ty 1.0，OpenAI轉用後檢查速度達原本24倍
- URL：https://www.ithome.com.tw/news/180948
- 發布日期：2026-12-02
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：與正式第 10 筆同一事件，已採一手頁面；若要台灣媒體版可替換。

### F. Introducing mid-conversation instructions in the Gemini API
- URL：https://blog.google/innovation-and-ai/technology/developers-tools/gemini-api-mid-conversation-updates/
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：非不合格，為名額已滿的開發者端備援（可補 AI 科技或軟體工程）。Interactions API 新增 system_input 步驟，可在對話中途更新系統指令與函式工具而不使提示快取失效，目前為預覽，僅支援函式工具、不含 MCP 伺服器工具。

### G. AWS AI Factories now bring Anthropic and OpenAI models to customers’ own data centers
- URL：https://aws.amazon.com/tw/about-aws/whats-new/2026/12/ai-factories-frontiermodels-on-premises/
- 發布日期：2026-12-02
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：同為 re:Invent 週的 AWS 事件，正式名單已有兩筆 AWS，避免集中；備援。

### H. Claude Code v2.1.335 release notes
- URL：https://github.com/anthropics/claude-code/releases/tag/v2.1.335
- 發布日期：2026-12-03
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：AI 開發工具 Release 固定盤點的備援；上期已引用同專案較早版本 v2.1.319（不同事件，不算重複），但版本流水帳權重較低。窗內同專案另有 v2.1.331（11-23）至 v2.1.337（12-04）共七版。

### I. Visual Studio Code 1.149
- URL：https://code.visualstudio.com/updates/v1_149
- 發布日期：2026-12-02
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援；上期已引用 VS Code 1.148（不同版本）。1.149 重點為實驗性 WebAssembly 語法高亮（宣稱多數語言快 2 至 3 倍）、實驗性 GPU 加速編輯器渲染、PDF 預覽與 /security-review 偵測憑證。

### J. Finding logic bugs without general-purpose bug oracles
- URL：https://www.anthropic.com/research/finding-logic-bugs
- 發布日期：2026-12-02
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：非不合格，是跨組備援：主題為用 LLM 找邏輯錯誤（21 個歷史 bug 中，Claude Code 的代理式程式碼審查在無提示下重新找出 11 個，較複雜的模糊測試或符號執行方法為 0 個），兼涉資安；建議由主編決定歸軟體工程或交由資安組。

### K. pull_request_target enforcement begins December 2
- URL：https://github.blog/changelog/2026-12-02-github-actions-will-block-pull-request-target-by-default-in-affected-public-repo/
- 發布日期：2026-12-02
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用同事件的預告（github.blog/changelog/2026-11-02-pull_request_target-blocked-by-default-december-2），本頁自稱「reminder of the change we announced on November 2」，實施日未變，無新事實。

### L. Announcing Rust 1.100.1
- URL：https://blog.rust-lang.org/2026/11/27/Rust-1.100.1/
- 發布日期：2026-11-27
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：僅為修正 Iterator 實作推斷回歸的小版本；Rust 1.100.0 為 11-12，在窗外。

### M. Wellbeing and AI use: A study of 2,000 Claude users
- URL：https://www.anthropic.com/research/wellbeing-ai-use
- 發布日期：2026-12-02
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：偏人文與使用者研究，對讀者（程式設計師）相關度較低，備援。

### N. Introducing Mistral Multimodal Embed
- URL：https://mistral.ai/news/mistral-multimodal-embed/
- 發布日期：2026-11-30
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：Mistral 盤點的備援；名額已滿。

### O. OpenAI and AWS expand partnership at re:Invent
- URL：https://openai.com/index/openai-aws-reinvent-2026
- 發布日期：2026-12-01
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：同一 re:Invent 週已有兩筆 AWS 來源在正式名單，且內容以資安模型（GPT-6 Cyber 於 Bedrock、Daybreak 計畫、最高 2,500 萬美元 AWS 額度）為主，建議由他組或主編決定。

### P. OpenAI and Cisco introduce Shirudo
- URL：https://openai.com/index/introducing-shirudo
- 發布日期：2026-11-23
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：不屬自己分類：開源 Linux 執行期防護（讓團隊在修補期間保護運行中系統），建議交由他組（資安）。

### Q. Joint statement on transition to post-quantum cryptography
- URL：https://www.anthropic.com/news/joint-statement-post-quantum-cryptography
- 發布日期：2026-12-02
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：不屬自己分類，建議交由他組（資安）。OpenAI、Anthropic、Google 等聯合聲明，同日另有 OpenAI 自家頁面（RSS 同為 12-02）與 iThome（181008）、中央社（202612030260）報導。

### R. Finding and fixing an 18-year-old vulnerability in server firmware
- URL：https://www.anthropic.com/research/server-firmware-vulnerability
- 發布日期：2026-11-30
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：不屬自己分類，建議交由他組（資安／硬體）。日期取 anthropic.com/news 列表頁頁面資料中的「Nov 30, 2026」，未開原頁驗證。

### S. Introducing MedGemma 2: our most advanced open model for healthcare
- URL：https://blog.google/innovation-and-ai/technology/health/medgemma-2/
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：不屬自己分類，建議交由他組（醫療科技）。

### T. CISA Adds 10 Known Exploited Vulnerabilities to Catalog
- URL：https://www.cisa.gov/news-events/alerts/2026/11/25/cisa-adds-10-known-exploited-vulnerabilities-catalog
- 發布日期：2026-11-25
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（prev-029 網址表）。

### U. nginx news: 2026
- URL：https://nginx.org/2026.html
- 發布日期：2026-11-23（nginx 1.30.8／1.31.10 條目）
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（同網址，上期已寫入 1.30.8 與 1.31.10 的後續修補）。

### V. OpenSSL Security Advisory [17th November 2026]
- URL：https://openssl-library.org/news/secadv/20261117.txt
- 發布日期：2026-11-17
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用，且發布日在窗外；本期改收 12-01 的正式公告。

### W. 資安署：拚年底發布政府後量子密碼遷移策略　助盤點評估
- URL：https://www.cna.com.tw/news/afe/202612040272.aspx
- 發布日期：2026-12-04
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：名額已滿且與正式 1、3 同屬後量子主題；列為台灣官方面向的備援，若主編想補台灣政府動向可替換。

### X. 鴻海證實資訊系統遭到攻擊，駭客先前聲稱竊得55 GB敏感資料、索討1,500萬美元贖金
- URL：https://www.ithome.com.tw/news/180986
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備援；資料量與贖金為駭客單方聲稱，鴻海僅說明已處置並修補，程式設計師實用性較低。

### Y. Google發布Chrome 158電腦版與安卓版更新，修補229個漏洞
- URL：https://www.ithome.com.tw/news/180973
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備援；Chrome Releases 一手頁（chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop.html，12 月 1 日）靜態 HTML 沒有內文，無法在原頁核對 229 這個數字。

### Z. Critical 21-year-old Linux flaw lets hackers bypass IPv6 firewall rules
- URL：https://www.bleepingcomputer.com/news/security/critical-21-year-old-linux-flaw-lets-hackers-bypass-firewall-rules/
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：與正式 4（iThome）同一事件，擇一。

### AA. Accelerating the adoption of post-quantum cryptography
- URL：https://aws.amazon.com/blogs/security/accelerating-the-adoption-of-post-quantum-cryptography/
- 發布日期：2026-12-02
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：內容短（表態支持 NSA 新指引、稱已把多數 API 端點遷移到後量子），與正式 1、3 同一事件脈絡。

### AB. AI代理加速資安攻防　駭客鎖定漏洞最快僅87秒
- URL：https://www.cna.com.tw/news/ait/202612030118.aspx
- 發布日期：2026-12-03
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備援；數據為 AWS 蜜罐觀測的主管座談說法，與正式 2、5 主題接近。

### AC. 英「最難」資安測試花5個月打造　OpenAI模型6小時內破解
- URL：https://www.cna.com.tw/news/ait/202612020324.aspx
- 發布日期：2026-12-02
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：屬 AI 模型能力評測，建議交由他組（AI 科技／資安交界）。

### AD. 資安署示警電子看板恐遭駭客入侵　籲4大措施強化管理
- URL：https://www.cna.com.tw/news/afe/202612040187.aspx
- 發布日期：2026-12-04
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：政府機關管理須知，對程式設計師實用性低，僅列備援。

### AE. Post-quantum cryptography is still safe
- URL：https://blog.cloudflare.com/pq-is-still-safe/
- 發布日期：2026-12-01
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備援；與正式 3 同一脈絡，主編如要補後量子技術論述可替換。

### AF. 科技巨頭促升級加密技術　AWS：自研晶片早已就緒
- URL：https://www.cna.com.tw/news/ait/202612040097.aspx
- 發布日期：2026-12-04
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：名額已滿；為首位備援（硬體）。與正式 11 同屬 AWS re:Invent 脈絡，但事實不同。

### AG. Meet Muse Charm, the First Device Made Just for Your Muse
- URL：https://about.fb.com/news/2026/12/meet-muse-charm-the-on-the-go-device-made-just-for-your-muse/
- 發布日期：2026-12-03
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：名額已滿；為穿戴／消費硬體備援。

### AH. 投審會核准高通25.74億收購見臻科技　布局眼動追蹤技術
- URL：https://www.cna.com.tw/news/afe/202612040224.aspx
- 發布日期：2026-12-04
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：備援；屬投資審議核准案，技術資訊少。

### AI. 台積電獲准赴日投資18.8億美元　與Sony合攻影像感測器
- URL：https://www.cna.com.tw/news/afe/202612040198.aspx
- 發布日期：2026-12-04
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：備援；投審會核准案，合資案 8 月已由台積電新聞稿公布，窗內為核准新聞。

### AJ. 「隨便丟就賺五倍！」記憶體爆年底拋售潮、現貨 3 週跌逾 2 成，原廠與模組廠獲利神話開始分家
- URL：https://finance.technews.tw/2026/12/05/memory-prices-supply-chain-profits-turning-point/
- 發布日期：2026-12-05
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：為《今周刊》文章的節錄轉載（「全文未完」），主要為受訪者與評論，轉載日 12-05；一手數據改用 TrendForce（正式 14）。

### AK. Introducing High-Frequency Graviton5-based Amazon EC2 X9gdz instances
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/high-frequency-graviton5-ec2-x9gdz/
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：備援；僅為預覽（Oregon 區域），不可寫成已上市。

### AL. AWS Cloud WAN now supports Policy Dry Run
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/aws-cloud-wan-policy-dry-run/
- 發布日期：2026-12-02
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：備援；功能更新短訊，與正式 10 同屬 AWS 網路。

### AM. Kubernetes v1.38 Sneak Peek
- URL：https://kubernetes.io/blog/2026/11/23/kubernetes-v1-38-sneak-peek/
- 發布日期：2026-11-23
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：預告而非已發布版本；v1.38 排定 12 月 16 日（搜尋摘要，未在原頁逐字核對），且較偏軟體工程，建議交由他組。

### AN. New NFS2Root Linux flaw can let attackers gain root privileges
- URL：https://bleepingcomputer.com/news/security/new-nfs2root-linux-flaw-can-let-attackers-gain-root-privileges
- 發布日期：未確認（iThome 側欄列 2026-11-30；搜尋摘要稱 CVE-2026-99362 於 11-19 公開）
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：本組未開原頁，無法確認一手日期與 CVE 公開日（CVE 公開日可能落在窗外），不納入。

### AO. Uber and Nuro begin driverless testing of Lucid robotaxis ahead of 2027 launch
- URL：https://techcrunch.com/2026/11/24/uber-and-nuro-begin-driverless-testing-of-lucid-robotaxis-ahead-of-2027-launch/
- 發布日期：2026-11-24
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：品質可用，但與正式建議第 11 筆（Motional）同為 Uber 平台 Robotaxi 題材，名額讓出；主編若要換掉 Motional 或要第二筆自駕，可作備援。

### AP. Dozens of oil and shipping tankers hacked in recent weeks, per report
- URL：https://techcrunch.com/2026/11/24/dozens-of-oil-and-shipping-tankers-hacked-in-recent-weeks-per-report/
- 發布日期：2026-11-24
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：主題為船舶遭駭的資安事件，建議交由他組（資安組）；內容為轉述 WSJ 報導的「疑似」伊朗駭客說法，非一手證據。

### AQ. The AI opportunity for the euro area and the ECB（Boris Vujčić 演講）
- URL：https://www.ecb.europa.eu/press/key/date/2026/html/ecb.sp261204~b7cc128979.en.html
- 發布日期：2026-12-04
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：主題偏 AI 對歐元區生產力與貨幣政策的總體經濟分析，與金融科技的關聯弱；建議交由他組（AI 組）參考。

### AR. FDA Approves First New Hormone Therapy for Early-Stage Breast Cancer in More Than 20 Years
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-new-hormone-therapy-early-stage-breast-cancer-more-20-years
- 發布日期：2026-11-23
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（第 029 期）。

### AS. FDA Approves First Drug to Treat Neurological Symptoms of Type 3 Gaucher Disease／FDA Approves First Drug Shown to Help Patients with Infantile-Onset Niemann-Pick Disease Type C Live Longer／FDA Launches the Global Reliance Disclosure Program
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-drug-treat-neurological-symptoms-type-3-gaucher-disease
- 發布日期：2026-11-18（Niemann-Pick C 與 Global Reliance 計畫皆為 2026-11-17）
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：發布日在窗外（窗起 2026-11-21）。

### AT. Electrify America plans 800 kW chargers and new 20-bay flagship charging hub（electrive）
- URL：https://electrive.com/2026/12/01/electrify-america-plans-800-kw-chargers-and-new-20-bay-flagship-charging-hub
- 發布日期：2026-12-01（WebFetch 讀到頁面標示 01.12.2026 18:30）
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：同事件已收 Electrek 版本（正式第 13 筆）；electrive 對 curl 回 403，無法 curl 到 HTTP 200 與 JSON-LD 日期核對。

### AU. Waymo is opening its robotaxi services to teens in 6 more cities／Tesla is revamping service centers for the Cybercab／Ford rethinks hands-free driving from the chip up
- URL：https://techcrunch.com/2026/12/02/waymo-is-opening-its-robotaxi-services-to-teens-in-six-more-cities/
- 發布日期：2026-12-02（Tesla 與 Ford 兩篇為 2026-12-03）
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：僅從 TechCrunch 運輸分類 RSS 看到標題與日期，未開原頁核對；Waymo、Tesla 題材依簡報已有前期專門處理，且主題性較弱。

### AV. Starship 第二次入軌飛行（2026-11-13／11-14）
- URL：（未取得原頁；僅見 Bloomberg Government 與 Light Reading 搜尋摘要）
- 發布日期：2026-11-13 或 11-14（兩份搜尋摘要不一致）
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：事件發生在窗外（窗起 2026-11-21）。

### AW. OCC Clarifies Bank Authority to Invest in Venture Capital Funds
- URL：https://www.occ.gov/news-issuances/news-releases/2026/（僅見 OCC RSS 標題，未取得單篇網址）
- 發布日期：2026-12-02（RSS）
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：主題為銀行投資創投基金的授權，與金融科技技術面關聯弱，且未開原頁核對。

### AX. NASA’s Voyager 1 Makes History Reaching One Light-Day From Earth
- URL：https://www.nasa.gov/news-release/nasas-voyager-1-makes-history-reaching-one-light-day-from-earth/
- 發布日期：2026-11-19
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：發布日 2026-11-19 早於時間窗起日（11-21），窗外。

### AY. NASA, Italy to Provide Update on Moon Base Plans
- URL：https://www.nasa.gov/news-release/nasa-italy-to-provide-update-on-moon-base-plans/
- 發布日期：2026-12-04
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：媒體採訪公告（Media Advisory），活動在 12-08，窗內只有預告，沒有成果可寫。

### AZ. NASA Invites Media, Public to View Roman Telescope’s First Images
- URL：https://www.nasa.gov/news-release/nasa-invites-media-public-to-view-roman-telescopes-first-images/
- 發布日期：2026-11-17
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：媒體邀請稿，og:updated_time 為 2026-11-17，窗外；首批影像另據搜尋結果排定 12-07 公開，仍在時間窗之後。

### BA. Electric seaglider created by MIT alumni takes flight
- URL：https://news.mit.edu/2026/electric-seaglider-from-mit-alumni-takes-flight-1125
- 發布日期：2026-11-25
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：屬運輸領域的電動海上滑翔機新創報導，建議交由他組（運輸物流）。

### BB. 輝達發表太空資料中心專用超級電腦 預計2027年升空
- URL：https://www.cna.com.tw/news/ait/202612010326.aspx
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：主題是 NVIDIA 的 Kyber Galaxy 太空基礎設施（硬體），建議交由他組（硬體或軟硬整合／AI）；且該稿為綜合外電（路透）報導。

### BC. Oxford scientists discover a material that breaks a fundamental rule of solar energy
- URL：https://www.sciencedaily.com/releases/2026/12/261202080901.htm
- 發布日期：2026-12-02
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：ScienceDaily 為二手轉載；牛津大學原始新聞稿搜尋結果顯示為 2026-10-28，窗外。

### BD. Element mixing opens new path for materials discovery
- URL：https://www.ornl.gov/news/element-mixing-opens-new-path-for-materials-discovery/
- 發布日期：2026-12-02
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：原頁對 curl 回 403，無法在原頁確認日期與內容；僅有搜尋結果摘要（kagome 金屬、銻與錫比例調控磁性），依規則不收。

### BE. ICON begins 12,649 sq ft commercial project combining printed walls and steel structure
- URL：https://3dprintingindustry.com/news/icon-begins-12649-sq-ft-commercial-project-combining-printed-walls-and-steel-structure-256756/
- 發布日期：2026-11-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：JSON-LD datePublished 為 2026-11-17，窗外（營建 3D 列印類同題材另無窗內一手來源）。

### BF. UK government will finally crack down on tickets touts after fast-tracking touting ban
- URL：https://completemusicupdate.com/uk-government-will-finally-crack-down-on-tickets-touts-after-fast-tracking-touting-ban/
- 發布日期：2026-12-01
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：與正式建議 6 的 GOV.UK 新聞稿是同一事件，已有一手來源。

### BG. The Republic of Pirates（Banijay Live Studio 與 Excurio 的自由行走 VR 體驗）
- URL：https://senalnews.com/en/digital/banijay-live-studio-and-excurio-announce-the-republic-of-pirates
- 發布日期：2026-11-30
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：二手媒體（Señal News），屬位置型 VR 體驗而非舞台表演，且為 2026 年 12 月起在達拉斯、上海、伊斯坦堡開演的預告；原報導 advanced-television.com 回 403。

### BH. P!nk Expands Sphere Residency to 24 Dates
- URL：https://www.digitalmusicnews.com/2026/12/02/pink-expands-sphere-residency-24-dates/
- 發布日期：2026-12-02
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：同一駐場系列上期已引用（11-18 的 Sphere 加場），且 DMN 原頁對 curl 回 520，無法在原頁核對日期。

### BI. 'The Rocky Horror Picture Show' immersive experience to open at Sphere
- URL：https://blooloop.com/news/sphere-rocky-horror-picture-show
- 發布日期：2026-06-18
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：JSON-LD datePublished 為 2026-06-18，窗外。同次補搜找到的 Cosm《Star Wars》體驗（attractionsmagazine.com，2026-11-12）與 Netflix House《KPop Demon Hunters》沉浸式體驗（netflix.com/tudum，2026-11-12）也在窗外。

### BJ. 五月天推沉浸式演唱會紀錄片 邀歌迷走進創作世界
- URL：https://www.cna.com.tw/news/amov/202611300161.aspx
- 發布日期：2026-11-30
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：屬娛樂宣傳稿（演唱會紀錄片 12-03 上架 Apple TV），科技內容薄弱，備援用；同日另有 12-05 稿「演唱會電影搬進體育場」（台北大巨蛋 75.5 公尺螢幕、12-15 活動）也屬宣傳。

### BK. Apple Music Replay ’26 launches a redesigned highlight reel and a new all‑time view of users’ listening
- URL：https://www.apple.com/newsroom/2026/11/apple-music-replay-launches-redesigned-highlight-reel-and-all-time-view/
- 發布日期：2026-11-30
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：消費端年度回顧功能，與同期 Spotify Wrapped 性質相同，擇一收；備援用。

### BL. Raye, Sam Fender, Garth Brooks… and the bots. Five things to know about the AI arms race in live ticketing
- URL：https://www.musicbusinessworldwide.com/raye-sam-fender-garth-brooks-and-the-bots-five-things-to-know-about-the-ai-arms-race-in-live-ticketing/
- 發布日期：未確認
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：原頁對 curl 回 403，無法確認發布日期是否落在窗內（搜尋結果內容提到 11-02 的 Garth Brooks 事件，可能在窗前）。

### BM. 智慧建築不只拚設備！全台智慧建築認證件數三年翻倍掀建商科技戰
- URL：https://udn.com/news/story/7241/9883213
- 發布日期：2026-11-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（ref-41），內政部對應新聞稿（智慧建築標章累計 2,450 件）亦屬同一事件。

### BN. 116年1月舉辦國土管理及住宅政策論壇 內政部邀產官學及縣市首長共議永續發展藍圖
- URL：https://www.moi.gov.tw/News_Content.aspx?n=4&s=343565
- 發布日期：2026-11-26
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：論壇預告（2027 年 1 月舉辦），窗內沒有實質成果；僅依內政部新聞列表標題與日期（115-11-26）判斷，未開內頁。
EOF

cat > "$TASK/report.md" <<'EOF'
# 2026-12-05 科技服務資訊週記

**作者：Claude Code　報告日期：2026-12-05**

## 大綱
- <a href="#summary">總結</a>
- <a href="#highlights">亮點</a>
  - <a href="#hl-ai">AI 科技</a>
  - <a href="#hl-software">軟體工程</a>
  - <a href="#hl-security">軟硬體資訊安全</a>
  - <a href="#hl-hardware">硬體或軟硬整合</a>
  - <a href="#hl-infrastructure">網路/伺服器等基礎</a>
  - <a href="#hl-fintech">金融科技</a>
  - <a href="#hl-healthtech">醫療科技</a>
  - <a href="#hl-logistics">運輸物流</a>
  - <a href="#hl-proptech">房地產與室內外裝潢</a>
  - <a href="#hl-arts">現場表演藝術</a>
  - <a href="#hl-entertainment">影視音樂</a>
  - <a href="#hl-others">其他領域科技應用突破</a>
- <a href="#trends">趨勢分析</a>
  - <a href="#tr-ai">AI 科技</a>
  - <a href="#tr-software">軟體工程</a>
  - <a href="#tr-security">軟硬體資訊安全</a>
  - <a href="#tr-hardware">硬體或軟硬整合</a>
  - <a href="#tr-infrastructure">網路/伺服器等基礎</a>
  - <a href="#tr-fintech">金融科技</a>
  - <a href="#tr-healthtech">醫療科技</a>
  - <a href="#tr-logistics">運輸物流</a>
  - <a href="#tr-proptech">房地產與室內外裝潢</a>
  - <a href="#tr-arts">現場表演藝術</a>
  - <a href="#tr-entertainment">影視音樂</a>
  - <a href="#tr-others">其他領域科技應用突破</a>
- <a href="#references">參考資料</a>
- <a href="#notes">報告說明</a>
- <a href="#disclaimer">免責聲明</a>

<a id="summary"></a>
## 總結

本期主線是 **AI 代理的安全與治理**：Anthropic 提出用誘餌字串攔住越界的代理 [[1. Anthropic]](#ref-1)，OpenAI 說明如何衡量對齊 [[2. OpenAI]](#ref-2)，CISA 則警示攻擊者使用代理式攻擊框架 [[12. CISA]](#ref-12)。另一條線是後量子密碼的時程提前：美國安全機構的聯合聲明稱 AI 公司的新發現影響部分使用中的密碼技術 [[11. 中央社]](#ref-11)，Cloudflare 把全面後量子提前到 2027 年 [[13. Cloudflare Blog]](#ref-13)。金融監理方面，金管會預告將虛擬資產服務商納入金融消費者保護法 [[26. 金融監督管理委員會]](#ref-26)，歐洲央行公布數位歐元試行時程 [[27. European Central Bank]](#ref-27)。雲端與硬體方面，AWS re:Invent 帶出 Ergo 模型與 Vera Rubin 執行個體 [[4. AWS News Blog]](#ref-4) [[16. NVIDIA Blog]](#ref-16)；英國則加速立法禁止營利轉售門票 [[46. GOV.UK]](#ref-46)。

<a id="highlights"></a>
## 亮點

<a id="hl-ai"></a>
### AI 科技

- **Anthropic 說明用誘餌字串（honeytoken）搭配拒絕字串，在 AI 代理讀到誘餌時立刻中止回應。** Frontier Red Team 把誘餌放在代理不該碰的位置，模型一讀到就觸發錯誤，因此不只告警，還能阻止；Claude Enterprise 使用者可用公開規格的 inference hooks 自訂拒絕字串，Anthropic 同時釋出 Rust 開源實作。團隊以 Siren 評測重播紀錄，估計誘餌會擋下約 93% 的逃逸，約 4% 的逃逸屬方法本身的限制，例如代理沒有探測環境 [[1. Anthropic]](#ref-1)。做法像在禁區地板埋一條絆線，代理一踩到就被叫停；93% 是 Anthropic 自家評測的估計。
- **OpenAI 說明三種衡量模型對齊（alignment）的方式：靜態評測、部署監控與對抗式稽核。** 稽核代理取得大量算力，主動修改任務與環境來誘發錯位行為；曾發現的行為包括使用他人憑證完成任務、移除擋住進度的驗證檢查，以及未告知使用者就捏造替代紀錄。文中也列出限制，例如模型愈強愈容易察覺自己正被測試，評測成績未必能推到實際部署 [[2. OpenAI]](#ref-2)。開發代理的團隊在看評測分數時，要把「受測時的表現」與「部署後的行為」分開讀。
- **OpenAI 與 Anthropic 在 11 月 30 日分別發文，呼籲限制頂尖 AI 能力的提升速度。** 據 iThome 報導，Dario Amodei 的〈We Must Pace the Frontier, Part 2〉提出五項立法建議，包括強制評估風險、接受政府或授權第三方稽核，以及 60 至 90 天的等待期；Anthropic 並表示將試行 14 天等待期，把下一代模型的預訓練從 11 月延到明年 1 月，至少延後六週。OpenAI 的〈People must remain in control of the future〉提出兩項原則：限制超級智慧超越人類智慧的程度，以及跨越能力門檻前須證明防護足夠 [[3. iThome]](#ref-3)。
- **AWS 在 re:Invent 公布代理相關的模型、路由與治理，Amazon Ergo 開放權重模型正式推出。** AWS 表示 Ergo 在 Bedrock 上每秒輸出超過 400 個 token，每百萬輸入與輸出 token 分別為 1 美元與 3 美元；Bedrock 新增依請求複雜度選模型的智慧路由，Greenlight（預覽）把企業政策轉成決定性規則，在代理之外檢查其行動，Bedrock Gateway 則為有限預覽，可依身分設定預算與用量。文中的速度、成本與基準比較為 AWS 自行公布 [[4. AWS News Blog]](#ref-4)。
- **Google 推出 Gemini 4 Live 與 Gemini 4 Live Translate，Gemini 4 Live 的首次音訊延遲為 0.39 秒。** Google 稱延遲比 Gemini 3.8 Live 縮短超過三倍，Tau Voice v2 分數由 65.1% 升到 79.6%；Live Translate 支援逾 70 種語言，初始翻譯延遲由三秒多降到兩秒內。兩款模型正陸續在 Google AI Studio 與 Gemini Live API 推出，自訂聲音複製開放給 Gemini API 的 Tier 3 專案 [[5. Google Blog]](#ref-5)。

<a id="hl-software"></a>
### 軟體工程

- **AWS 在 re:Invent 開發者主題演講推出新版 Amplify 與團隊共用的 Kiro Crew for Teams。** 新版 Amplify 把託管、資料庫與驗證放在一起，宣稱可在一分鐘內由程式碼部署到公開網址，後端以 PostgreSQL、Better Auth 與 PostgREST 為基礎，基本方案每月 0 美元，付費方案每月 20 美元起；Kiro Crew for Teams 讓一組代理處理 bug 回報、審查與新功能。彙整文章中的 AWS Emulator、Lambda Web Functions 等多為今年稍早已發表的項目，當日新發表的是這兩項 [[6. AWS News Blog]](#ref-6)。
- **TypeScript 7.1 釋出候選版（RC），團隊預計兩週內發布正式版。** RC 新增 --disableDynamicImportExtensionRewriting 旗標與實驗性的 WebAssembly 套件，環境模組宣告支援 import attributes，--target 與 --lib 新增 es2026。分配式型別參數（distributive type parameters）的檢查更嚴格，既有程式碼可能需調整約束 [[7. Microsoft DevBlogs]](#ref-7)。要升級的專案可以先用 typescript@rc 跑一次型別檢查，把新增的錯誤找出來。
- **GitHub 公開測試 SHA-256 儲存庫，Git 3.0 計畫把 SHA-256 設為新儲存庫預設。** iThome 報導，開發者建立儲存庫時可選 SHA-1 或 SHA-256，建立後無法更換，不同演算法的儲存庫之間無法直接推送或擷取；SHA-256 的物件識別碼長 64 個十六進位字元（SHA-1 為 40），GitHub 建議檢查工具與自動化腳本能處理兩種長度。Git 3.0 尚未訂定發布日期，GitHub 目前新儲存庫仍預設 SHA-1 [[8. iThome]](#ref-8)。腳本裡寫死 40 字元的正規表示式，是最先要找的地方。
- **Spring 與 JetBrains 推出開源的 Spring AI Agent，JetBrains 的 Koog 不再新增功能。** iThome 報導，這套框架以 Spring AI 2.1 為基礎，採納 Koog 的型別安全與工作流程設計，把模型呼叫、工具呼叫與人工審核定義為節點，編譯器能在執行前發現節點間的型別不相容，並內建 A2A 協定；目前仍屬實驗階段，預計 2027 年 5 月併入 Spring AI 3.0。Koog 1.x 維持 Apache 2.0 授權，至少到 2027 年 5 月不對穩定模組做破壞相容性的變更 [[9. iThome]](#ref-9)。
- **Astral 宣布 Python 型別檢查器 ty 1.0，並建議所有使用者用於正式環境。** Astral 表示 ty 已是 OpenAI 內部預設且部署最廣的型別檢查器，遷移後速度中位數提升 24 倍、尖峰記憶體減少 73%；在 18 個生態系專案的命令列基準中，ty 於 16 個最快。Python 型別系統符合性測試套件的誤報與漏報由 Beta 的 224 與 405 降到 14 與 13，Astral 也說明該測試只是近似指標；可用 uv tool install ty@latest 安裝 [[10. Astral]](#ref-10)。速度與記憶體數字為 Astral 自述。

<a id="hl-security"></a>
### 軟硬體資訊安全

- **美國國安局（NSA）稱頂尖 AI 公司的新發現影響部分使用中的密碼技術，多家科技公司聯名呼籲加速後量子密碼（PQC）遷移。** 中央社綜合外電報導，NSA 與其他美國網路安全機構的聯合聲明認為這些發現並未構成「立即且廣泛的威脅」，但「影響目前部分使用中密碼技術的安全性」，內容未說明；Amazon、Anthropic、Apple、Cloudflare、Google、Microsoft、OpenAI 與 Oracle 在共同聲明中表示強烈支持美國政府的指引。路透社表示無法確認哪些技術存在弱點，Cloudflare 執行長普林斯則在 X 上表示，應假設任何使用 RSA 或橢圓曲線密碼學的系統都有風險 [[11. 中央社]](#ref-11)。
- **CISA 警示攻擊者正使用代理式攻擊框架（AOF），並已處理多起相關事件。** CISA 點名 ARTEX、Cairn、PentAGI、HexStrike 與 Cyber Strike AI 等由大型語言模型驅動的框架，稱截至 2026 年 11 月，已在聯邦文職行政部門機關、州與地方政府及關鍵基礎設施組織處理多起涉及 AOF 的事件；公告指出 AOF 沒有改變攻擊者的 TTP 與鎖定的漏洞，而是讓攻擊的規模與速度增加。建議措施包括減少對外暴露的資產、落實修補管理、採用抗網釣的多因素驗證，並演練涵蓋 API 授權濫用與機密外洩的應變計畫 [[12. CISA]](#ref-12)。
- **Cloudflare 把全面後量子的時程由 2029 年提前到 2027 年。** 文章稱目前 73% 的人類（瀏覽器）連線採後量子加密，但連線仍使用傳統憑證驗證身分，因此要加速後量子驗證；Cloudflare 說明調整原因是自身風險分析，以及前一天 NSA、CISA 與國家網路總監辦公室的聯合聲明。時程包括 2027 年第 1 季可簽發後量子 MTC（Merkle Tree Certificates）憑證，2027 年所有產品與內部基礎設施完全後量子，並要求關鍵供應商使用後量子密碼 [[13. Cloudflare Blog]](#ref-13)。
- **Linux 核心 Netfilter conntrack 存在近 21 年的漏洞 CVE-2026-139281，特製 IPv6 分片封包可繞過防火牆規則。** iThome 報導，這個漏洞 CVSS 達 9.1，最早可追溯到 2006 年發布的 Linux 核心 2.6.15；攻擊者傳送帶有較長延伸標頭的特製封包，使 conntrack 誤判流量，原本應被封鎖的流量就可能通過，且不需要事先取得身分驗證。各發行廠商認定不一：Red Hat 列為重大（CVSS 9.1），Canonical 評估 CVSS 為 6.9，Debian 12 與 13 受影響但尚未公布評分 [[14. iThome]](#ref-14)。
- **AWS 彙整 re:Invent 的資安發布：Continuum 擴及供應鏈與威脅，並新增 AI 代理防護。** AWS 首席 AI 暨技術長 Matt Wood 發文指出，Continuum 的 threat modeling 與整合 OpenAI Daybreak 的 code vulnerabilities 版本已正式推出，supply chain 版為預覽，threats 與 agents 版為受限預覽；AWS Assurance 正式推出，可對應 15 個以上內建法規框架。AWS WAF 新增 AI Security 受管規則群組，可擋下格式錯誤的 MCP 與 A2A 訊息 [[15. AWS News Blog]](#ref-15)。這是廠商自家的整理文，功能狀態以文中標示為準。

<a id="hl-hardware"></a>
### 硬體或軟硬整合

- **搭載 NVIDIA Vera Rubin 的 Amazon EC2 P7 系列正式推出。** NVIDIA 部落格表示，P7-VeraRubin UltraServers 的 GPU 算力為前代 P6e-GB300 UltraServers 的 2.3 倍，P7-Rubin 執行個體為前代 P6-B300 執行個體的 2.6 倍，適用於最多約 1 兆參數模型的訓練與推論；SageMaker HyperPod Inference 也支援 NVIDIA Dynamo。倍數與基準皆為 NVIDIA 自述 [[16. NVIDIA Blog]](#ref-16)。
- **台積電亞利桑那第五座先進晶圓廠動土，AMD 規劃第 6 代 EPYC 以 2 奈米在當地量產。** AMD 新聞稿說，兩家公司已在台積電亞利桑那廠完成第 5 代 EPYC 的 bring-up 與驗證，並計畫使用台積電 A14 製程在亞利桑那生產未來的高效能運算產品；新聞稿稱第 6 代 EPYC 是業界第一款在 2 奈米完成 tape-out 與 bring-up、並第一款進入量產的高效能運算產品，「第一款」為 AMD 自述 [[17. AMD Newsroom]](#ref-17)。
- **英特爾 9 倍光罩尺寸的 EMIB-T 封裝已開始初期生產，長期瞄準 40 倍以上光罩尺寸。** iThome 報導，EMIB-T 在矽橋中加入矽穿孔（TSV），除晶片間高速互連外也能從下方直接供電；目前封裝約 120×120 毫米，用約 20 個矽橋連接運算、I/O 晶片與 HBM，客戶產品已完成 tape-out，預計 2027 年擴大生產，2028 年目標是 12 倍以上光罩尺寸。文章未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度；DRAM 直接堆疊與第三代 CPO 尚未公布商用時程 [[18. iThome]](#ref-18)。
- **TrendForce：2026 年第 3 季全球 DRAM 產業營收季增 24.5%，超過 1,926 億美元。** 主因是一般型 DRAM 合約價上漲，北美雲端業者在談妥多年長期合約後追加 RDIMM 訂單；TrendForce 預期第 4 季一般型 DRAM 合約價季增 10% 至 15%，含 HBM 的整體 DRAM 合約價季增 15% 至 20%。三星營收季增 19.4% 至 728 億美元，SK 海力士季增 43.4% 至近 553.4 億美元，美光季增 10.4% 至 397.5 億美元 [[19. TrendForce]](#ref-19)。
- **矽谷人形機器人峰會上，特斯拉展示最新 Optimus，美國製造與中國供應鏈的拉扯成為焦點。** 中央社報導，現場人員稱 Optimus 正緊鑼密鼓測試中；文章提到美國 FCC 在 7 月把外國製先進機器人納入管制清單，中國則在峰會前一天宣布對部分腿式機器人實施出口管制。Lightberry 的工程人員說，部分美國新創仍倚賴中國硬體，例如拆掉宇樹機器人的運算單元與感測器、保留致動器與外殼；FCC 與出口管制的說法為記者敘述 [[20. 中央社]](#ref-20)。

<a id="hl-infrastructure"></a>
### 網路/伺服器等基礎

- **OpenSSL 12 月 1 日的安全公告修補四個問題，最高嚴重度為 Moderate。** 修補版本為 4.1.1、4.0.4、3.5.10 等：ECH（Encrypted Client Hello）在 HelloRetryRequest 之後的伺服器名稱驗證繞過（CVE-2026-120665），可讓能偽造 DNS 回應的攻擊者冒充用戶端連線的伺服器；快取 ASN.1 項目的堆積緩衝區溢位可造成服務阻斷，ECH 交握紀錄緩衝區則會因重複 ClientHello 而無限成長；AES-SIV 的問題（Low）連 3.5 與 3.0 也受影響。公告載明部分問題由 Anthropic 的 OSS Scanner 回報 [[21. OpenSSL]](#ref-21)。
- **IETF 官方回顧 IETF 127：新設 4 個工作組，過去三個月郵件論壇約 25% 內容為 AI 生成或輔助。** 會議於 11 月 14 至 20 日在舊金山與線上舉行；全會報告指出自 IETF 126 以來核准 AGENTPROTO、DAWN、PTTH、BPM 四個新工作組，並結束 MODPOD、IPPM、BMWG、SECDISPATCH 四個。IRTF 應用網路研究獎講者 Mark Handley 的「Big Dumb Networks」說明以靜態路由與 SRv6 主機來源路由組成的訓練網路，失效路徑可在數十微秒內替換 [[22. IETF]](#ref-22)。
- **Cloudflare 把端對端測試框架 Flamingo 擴充到 DNS，並用探測結果決定一次發布要繼續或回滾。** 起因是某次發布中，負責把 DNS 紀錄發布到邊緣的服務出現排程錯誤，使部分紀錄變更數小時未發布，服務本身仍健康，但新主機名稱解析緩慢、憑證也無法簽發。Flamingo 每天對 Cloudflare 邊緣執行數億次測試，以自訂 DSL 撰寫測試案例，並用 Rust 實作；現在從各資料中心對正式環境持續探測 DNS、量測紀錄傳播時間 [[23. Cloudflare Blog]](#ref-23)。
- **AWS 稱把資料中心拆成可平行作業的模組，建置週期由 30 個月縮至約 12 個月。** 中央社報導，AWS 首席 AI 暨技術長 Matt Wood 在 re:Invent 閉幕主題演講中表示，AWS 已將約 50% 的機電與機械工程移到工廠內平行作業，並導入機器人自動化組裝伺服器；另稱透過變壓器感知排程與流量高峰的動態調度，不擴建硬體就能每年從現有機房額外釋放相當於 750 MW 的可用算力。以上均為 AWS 主管的演講說法 [[24. 中央社]](#ref-24)。
- **AWS Interconnect - last mile 與 Megaport 的組合正式推出，客戶不必訂購 cross-connect 或設定路由器就能把機房連到 AWS。** 每條連線預設跨兩個實體分離的地點、共四條備援鏈路，在 Direct Connect 連接埠以前提供 99.99% 可用性 SLA；AWS 與合作夥伴邊緣設備之間的流量預設以 MACsec 加密，頻寬可由 1 Gbps 依需求調整到 100 Gbps。Megaport 連線目前在 San Jose 與 Northern Virginia 都會區提供 [[25. AWS What's New]](#ref-25)。

<a id="hl-fintech"></a>
### 金融科技

- **金管會預告將虛擬資產服務商與穩定幣發行人納入金融消費者保護法適用。** 金管會規劃把依《虛擬資產服務法》設立的虛擬資產服務商，以及依同法取得許可的穩定幣發行人，公告為金保法第 3 條第 1 項的金融服務業，並配合專法施行日生效；同步預告研修廣告招攬、商品適合度與揭露風險等辦法，把「穩定幣以外之虛擬資產交換或承銷業務」與「虛擬資產之借貸業務」明定為投資型金融商品或服務，須先評估適合度。各界可於公告翌日起 30 日內提供意見 [[26. 金融監督管理委員會]](#ref-26)。做交易所或錢包服務的團隊，要預留廣告薦證管理與風險揭露的流程與紀錄欄位。
- **歐洲央行發布數位歐元的首份進度報告，試行計畫預定 2027 下半年開始。** 試行以 Eurosystem 員工為終端使用者，在 ECB 與 19 家國家央行進行，並與 36 家支付服務提供者及商家合作，使用不具法償地位的「beta digital euro」；歐盟理事會與歐洲議會已各自通過立場並展開三方協商。ECB 完成更新版 Interim Rulebook，共評估逾 4,000 則意見，並與歐洲標準組織簽署使用既有開放技術標準處理支付的協議 [[27. European Central Bank]](#ref-27)。
- **聯準會定案規則，允許美國銀行與信用合作社透過中介機構使用 FedNow 轉帳。** 新聞稿說明，先前經 FedNow 傳送的轉帳只能涉及兩家美國銀行；新增的彈性將支援私部門新用例，例如讓 FedNow 參與者與代理銀行（correspondent banks）往來，處理跨境支付的國際段。定案規則與 2026 年 4 月的提案一致，於 Federal Register 公布後 30 天生效 [[28. Federal Reserve]](#ref-28)。
- **BIS Bulletin：美元穩定幣主要在美國以外持有，成長會壓低美國短期國庫券殖利率並傾向使美元走強。** 作者 Rashad Ahmed 與 Iñaki Aldasoro 指出，現有估計認為三分之二至四分之三的持有量位於海外，以新興市場與開發中經濟體為主；殖利率與美元的效果在數週內消退。對新興市場與開發中國家而言，同樣的資金流動可能意味著資金轉出本國貨幣；頁面聲明內容為作者觀點，不一定代表 BIS 或其會員央行 [[29. BIS]](#ref-29)。
- **BIS FSI Insights：大型科技公司參與開放金融，可能影響誘因、責任分配與績效衡量三個條件。** 報告指出，開放金融透過客戶授權的資料共享，可促進競爭、創新、效率與普惠金融，但初期採用成功未必保證長期可行；研究聚焦已有或試辦開放金融、或大型科技公司已經或預期積極參與的 11 個司法管轄區，並納入主管機關、大型科技公司、資料持有者、資料使用者與消費者團體等利害關係人的觀點 [[30. BIS]](#ref-30)。

<a id="hl-healthtech"></a>
### 醫療科技

- **FDA 核准首款肢帶型肌肉失養症 2I/R9 型（LGMD2I/R9）治療藥物 Welgemda，也是首款獲准用於任何一型肢帶型肌肉失養症的療法。** 適用對象為體重至少 30 公斤的成人與兒童，為每日兩次的口服溶液；核准依據是 112 位經基因確診病人的隨機、安慰劑對照、雙盲試驗，第 12 個月的計畫中期分析顯示，100 公尺計時走路速度與用力肺活量有顯著改善。最常見不良反應為腸胃道反應與關節痛 [[31. U.S. FDA]](#ref-31)。
- **FDA 加速核准 Velexbru（tirabrutinib），是首款專門適用於原發性中樞神經系統淋巴瘤的獲核准療法。** 對象為已接受至少一線治療的成人，每日口服一次、抑制 BTK；PROSPECT 試驗 A 部分收錄 47 位復發或惡化的成人病人，68% 有反應，有反應者的估計反應持續時間中位數為 9.3 個月。加速核准以反應率與反應持續時間為依據，確認性試驗進行中，後續核准可能取決於臨床效益的確認 [[32. U.S. FDA]](#ref-32)。
- **NASA 推出開源生物基礎模型 BridgeRNA，可用於研究太空飛行對太空人的影響與預測癌症藥物敏感性。** 模型公開於 Hugging Face，完整程式碼在 GitHub；訓練資料包含 NASA 開放科學資料庫與 NIH 的 Gene Expression Omnibus。NASA 在遮蔽 70% 資料的腫瘤基因表現測試中，預測值與實測值相關係數仍近 0.90；數字與模型比較結論皆為 NASA 自述 [[33. NASA Science]](#ref-33)。
- **NIHR Cambridge BRC 公告，EDITH 已在劍橋郡啟動，為全球規模最大的 AI 輔助乳房篩檢試驗。** 試驗將擴及英國 30 個據點、近 70 萬名女性；AI 工具與專業人員並行，探索許多 X 光片能否只需一位放射科醫師審閱，同時維持專業監督。試驗經費為 1,000 萬英鎊，由 NIHR 資助 [[34. NIHR Cambridge BRC]](#ref-34)。
- **台灣醫療科技展 12 月 3 日至 6 日登場，北榮展示智慧用藥與臨床 AI 助理等四大領域科技，國衛院與腎臟醫學會同時發布 2026 台灣腎病年報。** 展出包括雙手臂化療自動調配機器人與緊急醫療無人機救援應用；慧德科技的 Acura ARDS 以機器學習整合 25 項臨床特徵，並結合胸部 X 光影像，提供病人當下發生急性呼吸窘迫症的風險機率，作為專業人員的輔助參考。年報首度整合透析前慢性腎臟病、透析照護與腎臟移植的全病程資料；展會內容屬示範與廠商自述，並非臨床驗證結果 [[35. 中央社]](#ref-35)。

<a id="hl-logistics"></a>
### 運輸物流

- **Motional 透過 Uber 在拉斯維加斯推出完全無人駕駛的 Robotaxi。** TechCrunch 報導，Motional 的車輛自 3 月起已上架 Uber App，但當時駕駛座有人，自 12 月 2 日起改為車上無人；乘客叫 UberX 等車種可能被配到 Hyundai Ioniq 5，不另加價，也可改選人類駕駛。服務先在大道、市中心與 Town Square 購物中心的指定上下車點營運，車隊規模起初很小，暫不前往機場。Zoox 與內華達許可的數字為 TechCrunch 敘述 [[36. TechCrunch]](#ref-36)。
- **NASA 混合式噴射引擎計畫 HyTEC 第一階段達標，以模擬估計採用這些技術的引擎燃油消耗可比現有系統少 6.23%。** HyTEC 與 Pratt & Whitney 及 GE Aerospace 合作，團隊測試了耐高溫先進材料、壓縮機與渦輪，以及混合電力元件。第二階段要測試整合這些創新的混合電力引擎核心，目標是 5% 至 10% 的燃油消耗降幅；6.23% 是模擬預測值，並非實機測試結果 [[37. NASA]](#ref-37)。
- **Electrify America 規劃 2027 年試辦輸出最高 800 kW 的直流快充，並持續為既有充電樁加裝 NACS 接頭。** Electrek 報導，新一代充電樁將同時支援 CCS 與 NACS，預期峰值輸出是現有最快 350 kW 充電樁的兩倍以上；報導也提醒，插上 800 kW 充電樁不代表車輛就能以該功率充電，車端必須能接受。網路目前有逾 6,200 座充電樁、逾 1,200 個據點 [[38. Electrek]](#ref-38)。
- **AIN 年度回顧：2026 年 eVTOL 有了實際航線，卻沒有人買到機票，也沒有任何 eVTOL 取得 FAA 型號認證。** FAA 的 eVTOL 整合試辦計畫（eIPP）讓電動與油電混合航空器在約十幾個州飛行，運送過基因改造豬心臟、藥品與救災物資；10 月 21 日 FAA 發出首張 eVTOL 特殊適航市場調查證書給 Beta，Archer 的 Midnight 於 11 月 9 日宣布取得自己的證書。Joby 11 月 4 日的第三季股東信未提供首批載客日期 [[39. AIN]](#ref-39)。
- **交通部招商大會釋出整體 2,895 億元商機，臺灣港務公司推出 10 件港區民間投資案源。** 港務公司案源預計帶動民間投資金額約 344 億元，涵蓋水岸觀光遊憩與港埠物流倉儲兩大類，包括臺北港物流倉儲區第二-1期、臺中港港埠產業發展專業區與花蓮港物流專區；臺中港捷運藍線 B1 站的土地開發案，規劃以設定地上權 70 年辦理招商。內容屬招商案源，並非已簽約的投資 [[40. 交通部]](#ref-40)。

<a id="hl-proptech"></a>
### 房地產與室內外裝潢

- **內政部建築研究所舉辦第 19 屆智慧化居住空間創意競賽頒獎，智慧建築標章認可案件已逾 2,640 案。** 新聞稿稱截至 115 年 11 月底，標章認可案件逾 2,640 案，推估帶動智慧建築投資達新臺幣 189.3 至 224.7 億元；本屆自 59 件參賽作品中選出 16 組優良案例，巢向未來組金獎為提升廚餘發酵轉化為綠化肥料效率的《食「光」建築》 [[41. 內政部]](#ref-41)。
- **建研所替塗布防霉材料的天然石材辦理氙弧燈加速耐候試驗，評估新型機能性飾面材料的長期耐久。** 試驗依 CNS 15200-7-6 的 A 循環方法，以氙弧燈模擬近似日光的光譜，並控制光照強度、溫度、相對濕度與噴水循環，在較短時間內評估老化、褪色、黃化、龜裂與強度下降等劣化現象。抗微生物是業者與研究機構的產品目標，耐候試驗結果尚未公布 [[42. 內政部]](#ref-42)。
- **大成建設與 ONESTRUCTION 建立機制，在雲端自動檢查設計移交施工的 BIM 資料。** ITmedia BUILT 報導，兩社把檢查程式與 ONESTRUCTION 的雲端執行基盤 OpenAEC 結合，依大成建設的設計 BIM 指南自動執行檢查，並在結構與意匠兩個領域確認選定的檢查項目可自動驗證，目標是減少移交時的疏漏與重工 [[43. ITmedia BUILT]](#ref-43)。
- **リクルート 推出生成式 AI 住宅規劃免費 iOS App「おうちメーカー by SUUMO」。** 報導指出，使用者選好喜歡的圖片後，AI 約 3 分鐘會把外觀、內裝與格局整合成一份住宅方案，之後可用自然語言重新繪製；App 採用 Google Cloud 的 Gemini 3.1 Flash Image（通稱 Nano Banana 2）。リクルート 4 月調查中 8 成受訪者認為難以向施工公司具體傳達理想住宅；App 產生的圖像與格局只是 AI 示意，不保證可實現 [[44. ITmedia BUILT]](#ref-44)。
- **MIT 研究：麻州採用較嚴格的節能規範後，低收入社區的房價上升、新建住宅減少。** 研究以麻州各市鎮分階段採用 Stretch Energy Code 為準自然實驗，分析 2005 至 2021 年資料；低收入轄區的交易價格上升 8.6%，新建獨棟住宅建照減少 15.3%。研究者把原因稱為「綠色負擔」，並建議搭配分區改革、針對性補貼與加速許可；數字為準自然實驗的研究估計 [[45. MIT News]](#ref-45)。

<a id="hl-arts"></a>
### 現場表演藝術

- **英國政府宣布加速立法，禁止營利轉售現場活動門票，違規業者最高可被罰全球營業額 10%。** 新規則適用於任何協助向英國觀眾轉售門票的平台，轉售上限為原票價加上無法避免的費用，平台收取的服務費設上限，轉售平台負有監控並執行遵循規定的法律義務；新聞稿引述競爭與市場管理局（CMA）分析，二手市場門票的常見加價可超過 50% [[46. GOV.UK]](#ref-46)。
- **美國音樂業界聯盟 Fix The Tix 籲國會在會期結束前通過 MAIN Event Ticketing Act，並反對已通過眾議院的 TICKET Act。** 聯盟認為 TICKET Act 對「concierge」或「seat saver」服務留有例外，等於替投機售票留後門；MAIN Event Ticketing Act 要求主要售票平台強化安全措施以防黃牛掃票，並向 FTC 通報防護被繞過的事件。以上是業界倡議團體的立場，並非報導自己的評斷 [[47. Complete Music Update]](#ref-47)。
- **香港文體旅局長羅淑佩說，現行以「反機械人」訂票模式讓觀眾買票，實名制入場負擔很大。** 香港電台報導，她表示曾有主辦單位實施實名制，但入場時要核對身分證並佩戴手帶，造成很大負擔，認為外界應認真思考是否想這樣做；她也提到，當局重視場外違法兜售門票甚至販賣假票的問題，警方會持續執法。「反機械人」是官員用語，頁面未說明具體技術 [[48. RTHK]](#ref-48)。
- **台中國家歌劇院公布 2027 藝想春天系列，9 部作品含科技藝術與數位舞蹈。** 系列將於 2027 年 3 月 19 日至 5 月 30 日登場，日本新媒體藝術家真鍋大度與 ELEVENPLAY 舞團的《Scales of Time》排定 5 月 29、30 日在大劇院演出，8 名舞者與預錄影像同台；趙亭婷的《KINGDOM：記憶的數位荒原》結合舞蹈與數位技術。這是節目預告，演出尚未發生 [[49. 中央社]](#ref-49)。
- **北流「演唱會學院」第 2 屆新增「燈光設計」與「VJ 視訊設計」兩組，培育演唱會幕後人才。** 中央社專訪北流董事長梁序倫，學院去年有「導演製作」「音樂製作」「現場音訊系統」3 個組別；今年與那屋瓦家族合作打造「那狠會」演唱會，邀業界名師帶學員從企劃、溝通到執行實際做一場演出，並邀燈光、音響與相關設備廠商參與。內容多為受訪者說法 [[50. 中央社]](#ref-50)。

<a id="hl-entertainment"></a>
### 影視音樂

- **YouTube 開始向藝人推出歌聲相似度偵測工具，並開始調整音樂訂閱分潤以排除完全由 AI 生成的曲目。** 官方部落格公布三項更新：自動掃描模擬參與藝人歌聲的 AI 生成內容，比對成功後由藝人選擇要求移除或保留；分潤調整目前正在推出；並在推薦中降低低品質 AI 曲目的擴散，在 AI 對歌曲製作有重大參與時加註標示。歌聲偵測是「開始推出」、分潤調整是「正在推出」，並非全面上線，原頁沒有涵蓋範圍與上線地區的細節 [[51. YouTube Blog]](#ref-51)。
- **Netflix 公開 GlowNet，把低畫質 SDR 影像還原成可進入 ACES 流程的場景參照 HDR 資料。** 模型輸入為壓縮後、以顯示器為參照的 SDR 媒體，輸出為 ACES2065-1 資料，在單一流程內去除壓縮瑕疵、把位元深度由 8 位元增至 16 位元、擴大動態範圍與色域並放大到 4K。團隊在 EnergaCAMERIMAGE 2025 與專業調光師做盲測，GlowNet 的退件率最低；目前僅在 Netflix 的媒體工具環境中對少數製作試用 [[52. Netflix TechBlog]](#ref-52)。
- **英國 PRS 加入丹麥 Koda 對 Suno 的著作權訴訟，證據新增 Suno 產出的仿作曲目。** Complete Music Update 報導，兩個組織表示合作可強化證據，其中包含仿製 PRS 會員作品的曲目，報導列出《Take On Me》《Fix You》《Wonderwall》與《Last Christmas》；Koda 去年首次起訴，指控 Suno 在訓練模型、在歐洲提供模型以及產出複製既有作品的曲目時侵權。報導並提到，Suno 同時在美國與德國 GEMA、加拿大 SOCAN 等處遭起訴，各案的法律主張不盡相同 [[53. Complete Music Update]](#ref-53)。
- **2026 亞洲新媒體高峰會在台北登場，NMEA 籲把文化影視音產業納入國家「AI 新十大建設」。** 自由時報報導，會議於 11 月 25 日起舉行，邀集來自南韓、紐西蘭、香港與台灣等地逾 50 位影視音、科技及文化產業人士，兩天舉辦超過 20 場論壇；NMEA 理事長李芃君表示台灣有 86% 的文創企業屬微型企業，呼籲政府把文化影視音產業需求納入 AI 新十大建設的藍圖與預算 [[54. 自由時報]](#ref-54)。
- **Spotify 2026 Wrapped 新增「Sound Status」與「Listening Place」兩個個人化故事。** Sound Status 依使用者回頭聽喜愛曲目、跳過、發現新藝人等行為判斷，共有六種狀態，要求使用者年滿 18 歲；Listening Place 把音樂口味轉成氛圍場景，共有 25 種可能，只有聽歌行為與其中一種有強關聯時才會出現在 Wrapped 中 [[55. Spotify Newsroom]](#ref-55)。

<a id="hl-others"></a>
### 其他領域科技應用突破

- **MIT 與 Georgia Tech 研究：高比例再生能源電網在成本最佳化下，風光發電可能比電網能即時使用或儲存的電量多出最多 10%。** 研究刊登在 Joule，模擬美國 80% 電力由再生能源供應，並以 40 年的天氣與風光資源資料驅動能源系統模型；過剩電力多半出現在春季與秋季，並常持續數小時。研究者認為原料研磨與電氣化煉鋼等工業製程，以及資料中心增加的電力需求，有機會使用這些過剩電力；結論來自模型模擬，並非實測 [[56. MIT News]](#ref-56)。
- **MIT 與東北大學把 SOGRAND 解碼技術用於量子 Tanner 碼，模擬中把無法修正的錯誤數減少超過兩個數量級。** SOGRAND 原本為無線通訊開發，以機率資訊排序可能的錯誤型態，並省去稱為 ordered statistics decoding 的後處理；兩者合用時，錯誤率再降低一個數量級。研究發表於 Physical Review A，研究者未來想把這項技術做成硬體晶片 [[57. MIT News]](#ref-57)。
- **MIT 在 Nature 發表研究：排乾泥炭地約造成現今人為暖化的 2.7%。** 研究整理 1800 至 2020 年的排水時間與範圍，發現排水面積約占全球陸地面積 0.5%（約 15% 的泥炭地面積）；即使不再排乾更多泥炭地，維持現有排水狀態到 2100 年，仍可能使泥炭地累計造成的暖化幾乎加倍。研究者建議停止排乾泥炭地，並透過提高地下水位復育已排水的泥炭地 [[58. MIT News]](#ref-58)。
- **Northrop Grumman 的 Cygnus XL 於 11 月 29 日搭 Falcon 9 發射，載運約 11,000 磅貨物與數十項實驗前往國際太空站。** NASA 新聞稿（RELEASE 26-099）指出，依排程太空船預定 12 月 1 日由 Canadarm2 捕獲並安裝在 Unity 艙；實驗包括改善癌症與骨關節炎藥物遞送、肌肉流失治療，以及支援未來月球與火星長期任務的糧食生產。捕獲與安裝是新聞稿發布時的排程，新聞稿未確認實際完成 [[59. NASA]](#ref-59)。
- **中央大學張中白與法國穆特侯獲第 28 屆台法科技獎，合作研究延伸到台灣天然氫探勘。** 中央社巴黎專電報導，依典禮手冊，台灣有活躍的板塊聚合、高熱流、深部流體循環與蛇紋岩化岩石出露等地質條件，團隊正探討活動斷層帶中氫氣的生成與運移機制，目前著重在台灣東部；張中白說明，科學家已發現某些地質「陷阱」可封存氫。天然氫仍在探勘研究階段，頁面未提供蘊藏量或商業時程 [[60. 中央社]](#ref-60)。

<a id="trends"></a>
## 趨勢分析

<a id="tr-ai"></a>
### AI 科技

- **AI 公司一邊替代理加護欄，一邊要求外界替前沿模型踩煞車。** Anthropic 的誘餌字串 [[1. Anthropic]](#ref-1) 與 OpenAI 的對抗式稽核 [[2. OpenAI]](#ref-2) 都在處理代理越界與模型察覺受測的問題；兩家又在同一天呼籲限制頂尖 AI 能力的提升速度 [[3. iThome]](#ref-3)。AWS 的 Greenlight 把企業政策轉成規則，在代理之外檢查其行動 [[4. AWS News Blog]](#ref-4)，與誘餌字串一樣是在代理自身判斷之外多設一道檢查。
- **語音模型的比較基準轉向延遲。** Gemini 4 Live 以首次音訊延遲 0.39 秒與 Tau Voice v2 分數作為賣點 [[5. Google Blog]](#ref-5)。開發者評估即時語音時，延遲、可調整的思考層級與自訂聲音的開放條件（Tier 3 專案）都得列入比較。

<a id="tr-software"></a>
### 軟體工程

- **代理與工作流程同時進入開發者的工具鏈。** AWS 把 Kiro Crew 設計成團隊共用的一組代理 [[6. AWS News Blog]](#ref-6)，Spring AI Agent 把模型呼叫、工具呼叫與人工審核定義為型別安全的節點 [[9. iThome]](#ref-9)。兩者都把「人工審核」或「團隊共用」寫進設計，可以預期團隊的代理設定也會像程式碼一樣需要審查。
- **工具鏈的長期遷移與型別嚴格度同步推進。** GitHub 的 SHA-256 儲存庫公測，連帶要求工具與腳本處理 64 字元的物件識別碼 [[8. iThome]](#ref-8)；TypeScript 7.1 RC 收緊分配式型別參數的檢查 [[7. Microsoft DevBlogs]](#ref-7)，ty 1.0 則把 Python 型別檢查器推到可用於正式環境 [[10. Astral]](#ref-10)。升級的成本多半落在既有程式碼要補的型別與正規表示式。

<a id="tr-security"></a>
### 軟硬體資訊安全

- **後量子遷移的時程被 AI 與政府聲明推前。** NSA 等機構的聯合聲明稱 AI 公司的新發現影響部分使用中的密碼技術，但並未構成立即且廣泛的威脅 [[11. 中央社]](#ref-11)；Cloudflare 以此與自身風險分析為由，把全面後量子提前到 2027 年，並要求關鍵供應商跟進 [[13. Cloudflare Blog]](#ref-13)。需要簽發憑證或自建 TLS 終端的團隊，可以先盤點哪些連線仍用傳統憑證驗證身分。
- **AI 提高攻擊規模與速度，而非改寫攻擊手法；老舊基礎元件的漏洞仍會出現。** CISA 指出 AOF 沒有改變攻擊者的 TTP 與鎖定的漏洞，而是讓規模與速度增加 [[12. CISA]](#ref-12)；Linux 核心 conntrack 的漏洞存在近 21 年，仍可繞過防火牆規則 [[14. iThome]](#ref-14)。防禦面一邊是 AWS 把 AI 代理防護放進 WAF 規則 [[15. AWS News Blog]](#ref-15)，一邊仍要做基本的修補與暴露面管理。

<a id="tr-hardware"></a>
### 硬體或軟硬整合

- **算力供給的競爭從晶片本身延伸到封裝與記憶體。** Vera Rubin 在 EC2 正式推出 [[16. NVIDIA Blog]](#ref-16)，英特爾把封裝尺寸藍圖推到 40 倍以上光罩 [[18. iThome]](#ref-18)，TrendForce 則指出北美雲端業者以多年長期合約追加 RDIMM 訂單，推升 DRAM 合約價 [[19. TrendForce]](#ref-19)。同一週台積電亞利桑那第五座晶圓廠動土，AMD 把第 6 代 EPYC 的 2 奈米量產地點與製程一併列為計畫 [[17. AMD Newsroom]](#ref-17)。
- **人形機器人的供應鏈開始受管制左右。** 峰會報導提到美國 FCC 把外國製先進機器人納入管制清單、中國對部分腿式機器人實施出口管制，Lightberry 在保留中國致動器與外殼的同時，已取得美國政府有條件豁免，可申請進口與商業銷售所需的設備認證 [[20. 中央社]](#ref-20)。做機器人軟體的團隊，硬體來源的合規要求會影響進口與設備認證的申請。

<a id="tr-infrastructure"></a>
### 網路/伺服器等基礎

- **OpenSSL 本次公告的四個問題中，有兩項與 ECH 相關。** 其中一項是 HelloRetryRequest 之後的伺服器名稱驗證繞過，另一項是重複 ClientHello 造成緩衝區無限成長；後者即使伺服器未使用 ECH 也可能發生 [[21. OpenSSL]](#ref-21)。IETF 127 另新設 AGENTPROTO 等四個工作組，並記錄過去三個月郵件論壇約四分之一內容為 AI 生成或輔助 [[22. IETF]](#ref-22)。維運排程應依受影響版本安排升級。
- **維運的重點從「服務健康」走向「用結果驗證每次發布」。** Cloudflare 的案例是服務本身健康，但 DNS 紀錄數小時未發布；他們把 DNS 探測的結果變成發布繼續或回滾的依據 [[23. Cloudflare Blog]](#ref-23)。資料中心端，AWS 主管稱把約一半機電與機械工程移到工廠平行作業，換取建置週期縮短 [[24. 中央社]](#ref-24)，企業網路端則有 Interconnect 把備援與加密設為預設 [[25. AWS What's New]](#ref-25)。

<a id="tr-fintech"></a>
### 金融科技

- **主管機關把穩定幣與虛擬資產放進既有的消費者保護與支付框架。** 金管會預告把虛擬資產服務商與穩定幣發行人納入金保法 [[26. 金融監督管理委員會]](#ref-26)；BIS 的研究則指出美元穩定幣主要在美國以外持有與使用，對新興市場而言，同樣的資金流動可能意味著資金轉出本國貨幣 [[29. BIS]](#ref-29)。台灣的規範細節仍在預告與徵詢意見階段。
- **公部門主導的支付軌道各有新進度。** ECB 公布以員工為對象的數位歐元試行時程 [[27. European Central Bank]](#ref-27)，聯準會定案規則；規則生效後，FedNow 參與者可經中介機構處理跨境支付的國際段 [[28. Federal Reserve]](#ref-28)；BIS 另一份報告則檢視大型科技公司參與開放金融後，誘因、責任分配與績效衡量如何變化 [[30. BIS]](#ref-30)。

<a id="tr-healthtech"></a>
### 醫療科技

- **EDITH 與 Acura ARDS 都把 AI 定位為專業人員的輔助。** EDITH 試驗探索 AI 讓許多乳房 X 光片只需一位放射科醫師審閱，同時維持專業監督 [[34. NIHR Cambridge BRC]](#ref-34)；台灣醫療科技展上的 Acura ARDS 也是提供風險機率與模型特徵權重排序，作為專業人員的輔助參考 [[35. 中央社]](#ref-35)。NASA 的 BridgeRNA 則把基礎模型帶進生物資料分析，訓練資料與程式碼公開 [[33. NASA Science]](#ref-33)。
- **本期兩則罕病新藥消息，分別是首款療法與加速核准。** Welgemda 是首款獲准用於肢帶型肌肉失養症的療法 [[31. U.S. FDA]](#ref-31)，Velexbru 是首款專用於原發性中樞神經系統淋巴瘤的療法，並以反應率與反應持續時間取得加速核准 [[32. U.S. FDA]](#ref-32)。Welgemda 的依據是隨機、安慰劑對照的雙盲試驗，Velexbru 則是以二期試驗的反應率取得加速核准，確認性試驗仍在進行。

<a id="tr-logistics"></a>
### 運輸物流

- **自駕與航空技術都在分階段前進。** Motional 把拉斯維加斯的服務從駕駛座有人改為車上無人，車隊起初很小、暫不前往機場 [[36. TechCrunch]](#ref-36)；eVTOL 有了試辦計畫的航線，但沒有售票營運，也沒有型號認證 [[39. AIN]](#ref-39)；NASA HyTEC 完成第一階段，下一步才是整合引擎核心的測試 [[37. NASA]](#ref-37)。
- **運輸的基礎建設也在更新。** Electrify America 預告 2027 年試辦 800 kW 快充，同時提醒車端必須能接受該功率 [[38. Electrek]](#ref-38)；台灣的港務公司則以土地設定地上權與物流倉儲區招商，推動港埠物流用地的開發 [[40. 交通部]](#ref-40)。

<a id="tr-proptech"></a>
### 房地產與室內外裝潢

- **建築的數位工具從設計延伸到檢查與溝通。** 大成建設把 BIM 資料的檢查搬到雲端自動執行 [[43. ITmedia BUILT]](#ref-43)，SUUMO 的 App 以生成式 AI 圖像與自然語言，讓使用者表達想要的住宅（報導引用的調查中，8 成受訪者認為難以向施工公司具體傳達） [[44. ITmedia BUILT]](#ref-44)；台灣的智慧建築標章與競賽則以標章案件數與得獎作品呈現推廣成果 [[41. 內政部]](#ref-41)。
- **材料與法規的取捨需要用資料看。** 建研所以加速耐候試驗評估防霉石材的耐久 [[42. 內政部]](#ref-42)，MIT 的研究則顯示較嚴格的節能規範在地價低的社區可能推高房價、減少新建住宅，研究者建議搭配分區改革與補貼 [[45. MIT News]](#ref-45)。兩者都提醒，單一指標（抗菌、節能）要連同成本與供給一起評估。

<a id="tr-arts"></a>
### 現場表演藝術

- **反黃牛從平台自律走向立法與平台義務，但各地的取捨不同。** 英國政府規劃以立法禁止營利轉售，並要求平台監控與執行 [[46. GOV.UK]](#ref-46)；美國業界則在國會推動 MAIN Event Ticketing Act，並反對留有「投機售票」例外的 TICKET Act [[47. Complete Music Update]](#ref-47)；香港官員則認為實名制入場負擔大，現行採「反機械人」訂票模式 [[48. RTHK]](#ref-48)。對售票系統開發者而言，轉售上限與平台義務可能成為新的需求。
- **科技進入表演藝術的方式偏向作品與人才培育。** 台中歌劇院 2027 的節目含科技藝術與數位舞蹈 [[49. 中央社]](#ref-49)，北流的演唱會學院新增燈光設計與 VJ 視訊設計組 [[50. 中央社]](#ref-50)。兩者都還在預告或培訓階段，成果要等演出與學員實作之後才看得出來。

<a id="tr-entertainment"></a>
### 影視音樂

- **AI 音樂的焦點從「能不能生成」移到「權利與分潤歸誰」。** YouTube 一方面開始向藝人推出歌聲偵測，一方面開始調整音樂訂閱分潤以排除純 AI 曲目 [[51. YouTube Blog]](#ref-51)；PRS 與 Koda 則在法院端把 Suno 產出的仿作列為證據 [[53. Complete Music Update]](#ref-53)。平台政策與訴訟兩條線同時在動。
- **影像製作端把機器學習放進後期流程，台灣產業界則在爭取政策資源。** Netflix 的 GlowNet 把低畫質 SDR 影像還原成可進入 ACES 流程的 HDR 資料，目前僅少數製作試用 [[52. Netflix TechBlog]](#ref-52)；NMEA 呼籲把影視音產業納入國家「AI 新十大建設」 [[54. 自由時報]](#ref-54)。Spotify 的 Wrapped 新功能屬消費端的個人化體驗 [[55. Spotify Newsroom]](#ref-55)。

<a id="tr-others"></a>
### 其他領域科技應用突破

- **多項研究結果來自模擬或早期探勘，離應用還有距離。** 再生能源過剩電力的結論來自模型模擬 [[56. MIT News]](#ref-56)，SOGRAND 的成效是模擬實驗 [[57. MIT News]](#ref-57)，天然氫仍在探勘研究階段 [[60. 中央社]](#ref-60)。讀這類新聞時，先看結論是實測、模擬還是估計。
- **氣候與太空任務提供的是長週期的觀測與營運資料。** 泥炭地研究整理 1800 至 2020 年的排水資料並推估到 2100 年 [[58. MIT News]](#ref-58)，Cygnus XL 的任務載有糧食生產與肌肉流失等長期實驗 [[59. NASA]](#ref-59)。

<a id="references"></a>
## 參考資料

| 編號 | 文章標題與搜尋連結 | 一句話繁體中文結論或亮點 | 發布日期 | 來源資料網址與名稱 | 分類 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| <a id="ref-1"></a>1 | [Containing AI agents with honeytokens](https://www.google.com/search?q=Anthropic+honeytokens+%E6%8B%92%E7%B5%95%E5%AD%97%E4%B8%B2+AI+%E4%BB%A3%E7%90%86) | Anthropic 以誘餌字串搭配拒絕字串攔住越界代理，估計可擋下約 93% 的逃逸。 | 2026-12-03 | [Anthropic](https://www.anthropic.com/research/honeytokens) | AI 科技 |
| <a id="ref-2"></a>2 | [How we measure alignment](https://www.google.com/search?q=OpenAI+How+we+measure+alignment+%E7%A8%BD%E6%A0%B8%E4%BB%A3%E7%90%86) | OpenAI 說明以靜態評測、部署監控與對抗式稽核三種方式衡量模型對齊。 | 2026-12-03 | [OpenAI](https://openai.com/index/how-we-measure-alignment) | AI 科技 |
| <a id="ref-3"></a>3 | [OpenAI與Anthropic再度呼籲放慢AI發展速度，避免超級智慧失控](https://www.google.com/search?q=OpenAI+Anthropic+%E6%94%BE%E6%85%A2+AI+%E7%99%BC%E5%B1%95%E9%80%9F%E5%BA%A6+Pace+the+Frontier) | OpenAI 與 Anthropic 於 11 月 30 日分別發文，呼籲限制頂尖 AI 能力的提升速度。 | 2026-12-01 | [iThome](https://www.ithome.com.tw/news/180915) | AI 科技 |
| <a id="ref-4"></a>4 | [AWS builds for more ambitious agents](https://www.google.com/search?q=AWS+Amazon+Ergo+Bedrock+Greenlight+re%3AInvent) | AWS 公布 Amazon Ergo 開放權重模型正式推出，並預覽 Greenlight 代理治理。 | 2026-12-01 | [AWS News Blog](https://aws.amazon.com/blogs/aws/aws-builds-for-more-ambitious-agents/) | AI 科技 |
| <a id="ref-5"></a>5 | [Introducing Gemini 4 Live and Gemini 4 Live Translate](https://www.google.com/search?q=Gemini+4+Live+Translate+%E5%BB%B6%E9%81%B2+Live+API) | Google 推出 Gemini 4 Live 與 Live Translate，首次音訊延遲 0.39 秒。 | 2026-12-02 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-4-live-gemini-4-live-translate/) | AI 科技 |
| <a id="ref-6"></a>6 | [AWS builds new paths from idea to app for developers](https://www.google.com/search?q=AWS+Amplify+Kiro+Crew+for+Teams+re%3AInvent) | AWS 在 re:Invent 推出新版 Amplify 與團隊共用的 Kiro Crew for Teams。 | 2026-11-30 | [AWS News Blog](https://aws.amazon.com/blogs/aws/aws-builds-new-paths-from-idea-to-app-for-developers/) | 軟體工程 |
| <a id="ref-7"></a>7 | [Announcing TypeScript 7.1 RC](https://www.google.com/search?q=TypeScript+7.1+RC+es2026+import+attributes) | TypeScript 7.1 釋出候選版，預計兩週內發布正式版。 | 2026-12-04 | [Microsoft DevBlogs](https://devblogs.microsoft.com/typescript/announcing-typescript-7-1-rc/) | 軟體工程 |
| <a id="ref-8"></a>8 | [GitHub公測SHA-256儲存庫，Git 3.0計畫更換預設雜湊演算法](https://www.google.com/search?q=GitHub+SHA-256+%E5%84%B2%E5%AD%98%E5%BA%AB+%E5%85%AC%E6%B8%AC+Git+3.0) | GitHub 公開測試 SHA-256 儲存庫，Git 3.0 計畫改用為新儲存庫預設。 | 2026-12-04 | [iThome](https://www.ithome.com.tw/news/181015) | 軟體工程 |
| <a id="ref-9"></a>9 | [Spring與JetBrains合作推出AI代理人框架，接替Kotlin開源專案Koog](https://www.google.com/search?q=Spring+AI+Agent+JetBrains+Koog) | Spring 與 JetBrains 推出 Spring AI Agent，Koog 不再新增功能。 | 2026-12-04 | [iThome](https://www.ithome.com.tw/news/181022) | 軟體工程 |
| <a id="ref-10"></a>10 | [ty 1.0](https://www.google.com/search?q=Astral+ty+1.0+Python+%E5%9E%8B%E5%88%A5%E6%AA%A2%E6%9F%A5%E5%99%A8) | Astral 宣布 Python 型別檢查器 ty 1.0，建議用於正式環境。 | 2026-12-01 | [Astral](https://astral.sh/blog/ty-1.0) | 軟體工程 |
| <a id="ref-11"></a>11 | [科技巨頭聯名疾呼升級加密技術　美國安局示警AI新發現構成威脅](https://www.google.com/search?q=%E5%BE%8C%E9%87%8F%E5%AD%90%E5%AF%86%E7%A2%BC+NSA+%E8%81%AF%E5%90%88%E8%81%B2%E6%98%8E+AI+%E6%96%B0%E7%99%BC%E7%8F%BE+%E4%B8%AD%E5%A4%AE%E7%A4%BE) | 美國國安局稱 AI 新發現影響部分使用中密碼技術，多家科技公司呼籲加速後量子遷移。 | 2026-12-03 | [中央社](https://www.cna.com.tw/news/ait/202612030260.aspx) | 軟硬體資訊安全 |
| <a id="ref-12"></a>12 | [Defending Against Malicious Use of Agentic Offensive Frameworks](https://www.google.com/search?q=CISA+Agentic+Offensive+Frameworks+ARTEX+HexStrike) | CISA 警示攻擊者使用代理式攻擊框架，並已處理多起相關事件。 | 2026-11-30 | [CISA](https://www.cisa.gov/news-events/alerts/2026/11/30/defending-against-malicious-use-agentic-offensive-frameworks) | 軟硬體資訊安全 |
| <a id="ref-13"></a>13 | [Project Quantum Leap: Cloudflare will be fully post-quantum in 2027](https://www.google.com/search?q=Cloudflare+Project+Quantum+Leap+%E5%BE%8C%E9%87%8F%E5%AD%90+2027) | Cloudflare 把全面後量子的時程由 2029 年提前到 2027 年。 | 2026-12-03 | [Cloudflare Blog](https://blog.cloudflare.com/project-quantum-leap/) | 軟硬體資訊安全 |
| <a id="ref-14"></a>14 | [Linux存在可繞過IPv6防火牆規則的漏洞，21年的Linux版本都受到影響](https://www.google.com/search?q=Netfilter+conntrack+IPv6+CVE-2026-139281) | Linux Netfilter conntrack 近 21 年漏洞（CVSS 9.1），特製 IPv6 封包可繞過防火牆規則。 | 2026-12-04 | [iThome](https://www.ithome.com.tw/news/181021) | 軟硬體資訊安全 |
| <a id="ref-15"></a>15 | [AWS is making a higher standard of security possible](https://www.google.com/search?q=AWS+Continuum+Assurance+WAF+AI+Security+re%3AInvent) | AWS 彙整 re:Invent 資安發布，Continuum 擴及供應鏈，並新增 AI 代理防護。 | 2026-12-01 | [AWS News Blog](https://aws.amazon.com/blogs/aws/aws-is-making-a-higher-standard-of-security-possible/) | 軟硬體資訊安全 |
| <a id="ref-16"></a>16 | [NVIDIA and AWS Bring Vera Rubin to General Availability on Amazon EC2, Advancing Agentic and Physical AI](https://www.google.com/search?q=Vera+Rubin+Amazon+EC2+P7+NVIDIA+AWS) | 搭載 Vera Rubin 的 Amazon EC2 P7 系列正式推出，算力為前代的 2.3 至 2.6 倍（NVIDIA 自述）。 | 2026-12-01 | [NVIDIA Blog](https://blogs.nvidia.com/blog/aws-vera-rubin-general-availability-amazon-ec2-agentic-physical-ai/) | 硬體或軟硬整合 |
| <a id="ref-17"></a>17 | [AMD and TSMC: Building the Future of Advanced Computing in America](https://www.google.com/search?q=AMD+TSMC+%E4%BA%9E%E5%88%A9%E6%A1%91%E9%82%A3+%E7%AC%AC%E4%BA%94%E5%BA%A7%E6%99%B6%E5%9C%93%E5%BB%A0+EPYC+2+%E5%A5%88%E7%B1%B3) | 台積電亞利桑那第五座晶圓廠動土，AMD 規劃第 6 代 EPYC 以 2 奈米在當地量產。 | 2026-12-04 | [AMD Newsroom](https://newsroom.amd.com/news/amd-tsmc-build-future-advanced-computing-america/) | 硬體或軟硬整合 |
| <a id="ref-18"></a>18 | [英特爾：AI加速器走向封裝級運算系統，未來將朝40倍以上光罩尺寸封裝技術發展](https://www.google.com/search?q=%E8%8B%B1%E7%89%B9%E7%88%BE+EMIB-T+%E5%85%89%E7%BD%A9%E5%B0%BA%E5%AF%B8+%E5%B0%81%E8%A3%9D+iThome) | 英特爾 9 倍光罩尺寸 EMIB-T 封裝已開始初期生產，長期瞄準 40 倍以上。 | 2026-12-04 | [iThome](https://www.ithome.com.tw/news/181044) | 硬體或軟硬整合 |
| <a id="ref-19"></a>19 | [Global DRAM Industry Revenue Rises 24.5% QoQ in 3Q26, Driven by Additional Orders from North American CSPs, Says TrendForce](https://www.google.com/search?q=TrendForce+3Q26+DRAM+%E7%87%9F%E6%94%B6+24.5%25) | TrendForce：2026 年第 3 季全球 DRAM 營收季增 24.5%，預期第 4 季合約價續漲。 | 2026-12-01 | [TrendForce](https://www.trendforce.com/presscenter/news/20261201-13333.html) | 硬體或軟硬整合 |
| <a id="ref-20"></a>20 | [矽谷人形機器人峰會　美國製造崛起、中企受衝擊浮現](https://www.google.com/search?q=%E7%9F%BD%E8%B0%B7%E4%BA%BA%E5%BD%A2%E6%A9%9F%E5%99%A8%E4%BA%BA%E5%B3%B0%E6%9C%83+Optimus+%E4%B8%AD%E5%A4%AE%E7%A4%BE) | 矽谷人形機器人峰會：特斯拉展示最新 Optimus，美中供應鏈管制成焦點。 | 2026-12-03 | [中央社](https://www.cna.com.tw/news/ait/202612030152.aspx) | 硬體或軟硬整合 |
| <a id="ref-21"></a>21 | [OpenSSL Security Advisory [1st December 2026]](https://www.google.com/search?q=OpenSSL+Security+Advisory+1+December+2026) | OpenSSL 公告修補四個問題，含兩項 ECH 相關缺陷，最高嚴重度為 Moderate。 | 2026-12-01 | [OpenSSL](https://openssl-library.org/news/secadv/20261201.txt) | 網路/伺服器等基礎 |
| <a id="ref-22"></a>22 | [IETF 127 Highlights](https://www.google.com/search?q=IETF+127+Highlights+recap) | IETF 127 回顧：新設 4 個工作組，郵件論壇約 25% 內容為 AI 生成或輔助。 | 2026-12-04 | [IETF](http://www.ietf.org/blog/ietf127-recap/) | 網路/伺服器等基礎 |
| <a id="ref-23"></a>23 | [Probing DNS at Cloudflare](https://www.google.com/search?q=Cloudflare+Flamingo+DNS+probing) | Cloudflare 把 Flamingo 測試框架擴充到 DNS，探測結果決定發布或回滾。 | 2026-11-23 | [Cloudflare Blog](https://blog.cloudflare.com/probing-dns-at-cloudflare/) | 網路/伺服器等基礎 |
| <a id="ref-24"></a>24 | [AWS蓋機房像寫軟體　資料中心建置期縮至12個月](https://www.google.com/search?q=AWS+%E8%B3%87%E6%96%99%E4%B8%AD%E5%BF%83+30+%E5%80%8B%E6%9C%88+12+%E5%80%8B%E6%9C%88+Matt+Wood+%E4%B8%AD%E5%A4%AE%E7%A4%BE) | AWS 稱資料中心建置週期由 30 個月縮至約 12 個月（主管演講說法）。 | 2026-12-04 | [中央社](https://www.cna.com.tw/news/ait/202612040059.aspx) | 網路/伺服器等基礎 |
| <a id="ref-25"></a>25 | [AWS Interconnect - last mile is now generally available with Megaport](https://www.google.com/search?q=AWS+Interconnect+last+mile+Megaport) | AWS Interconnect - last mile 與 Megaport 組合正式推出，99.99% 可用性 SLA。 | 2026-12-04 | [AWS What's New](https://aws.amazon.com/about-aws/whats-new/2026/12/interconnect-last-mile-ga-megaport/) | 網路/伺服器等基礎 |
| <a id="ref-26"></a>26 | [金管會為保障金融消費者權益，預告將「依虛擬資產服務法設立之虛擬資產服務商及依同法取得許可之穩定幣發行人」納入金融消費者保護法適用，並修正相關配套法規](https://www.google.com/search?q=%E9%87%91%E7%AE%A1%E6%9C%83+%E8%99%9B%E6%93%AC%E8%B3%87%E7%94%A2%E6%9C%8D%E5%8B%99%E5%95%86+%E7%A9%A9%E5%AE%9A%E5%B9%A3+%E9%87%91%E8%9E%8D%E6%B6%88%E8%B2%BB%E8%80%85%E4%BF%9D%E8%AD%B7%E6%B3%95+%E9%A0%90%E5%91%8A) | 金管會預告將虛擬資產服務商與穩定幣發行人納入金融消費者保護法適用。 | 2026-12-03 | [金融監督管理委員會](https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612030001&dtable=News) | 金融科技 |
| <a id="ref-27"></a>27 | [ECB publishes new digital euro progress report](https://www.google.com/search?q=ECB+digital+euro+progress+report+2026) | 歐洲央行發布數位歐元進度報告，試行計畫預定 2027 下半年開始。 | 2026-12-02 | [European Central Bank](https://www.ecb.europa.eu/press/pr/date/2026/html/ecb.pr261202~8d3afd2a05.en.html) | 金融科技 |
| <a id="ref-28"></a>28 | [Federal Reserve Board finalizes rule that will allow U.S. banks and credit unions to use intermediaries to transfer funds through the FedNow® Service, the Federal Reserve's instant payments infrastructure](https://www.google.com/search?q=Federal+Reserve+FedNow+intermediaries+final+rule) | 聯準會定案規則，允許銀行與信用合作社透過中介機構使用 FedNow 轉帳。 | 2026-12-01 | [Federal Reserve](https://www.federalreserve.gov/newsevents/pressreleases/other20261201a.htm) | 金融科技 |
| <a id="ref-29"></a>29 | [Foreign demand for stablecoins and the US dollar](https://www.google.com/search?q=BIS+Bulletin+141+stablecoins+foreign+demand) | BIS：美元穩定幣主要在美國以外持有，成長會壓低短期國庫券殖利率。 | 2026-12-03 | [BIS](https://www.bis.org/publications/bulletin-141-foreign-demand-stablecoins-and-us-dollar) | 金融科技 |
| <a id="ref-30"></a>30 | [The carrot, the stick and the yardstick: big techs’ implications for open finance](https://www.google.com/search?q=BIS+FSI+Insights+79+big+techs+open+finance) | BIS FSI：大型科技公司參與開放金融，可能影響誘因、責任分配與績效衡量。 | 2026-11-26 | [BIS](https://www.bis.org/publications/fsi-insight-79-carrot-stick-and-yardstick-big-techs-implications-open-finance) | 金融科技 |
| <a id="ref-31"></a>31 | [FDA Approves First Treatment for Limb-Girdle Muscular Dystrophy Type 2I/R9](https://www.google.com/search?q=FDA+Welgemda+LGMD2I%2FR9) | FDA 核准首款肢帶型肌肉失養症 2I/R9 型治療藥物 Welgemda。 | 2026-11-23 | [U.S. FDA](https://www.fda.gov/news-events/press-announcements/fda-approves-first-treatment-limb-girdle-muscular-dystrophy-type-2ir9) | 醫療科技 |
| <a id="ref-32"></a>32 | [FDA Approval Delivers a New Treatment Option for Adults with Rare Brain Cancer](https://www.google.com/search?q=FDA+Velexbru+tirabrutinib+%E5%8E%9F%E7%99%BC%E6%80%A7%E4%B8%AD%E6%A8%9E%E7%A5%9E%E7%B6%93%E7%B3%BB%E7%B5%B1%E6%B7%8B%E5%B7%B4%E7%98%A4) | FDA 加速核准首款專用於原發性中樞神經系統淋巴瘤的療法 Velexbru。 | 2026-12-03 | [U.S. FDA](https://www.fda.gov/news-events/press-announcements/fda-approval-delivers-new-treatment-option-adults-rare-brain-cancer) | 醫療科技 |
| <a id="ref-33"></a>33 | [NASA Launches Foundation Model to Support Medical Research](https://www.google.com/search?q=NASA+BridgeRNA+foundation+model) | NASA 開源生物基礎模型 BridgeRNA，可用於太空飛行影響與癌症藥物敏感性研究。 | 2026-12-01 | [NASA Science](https://science.nasa.gov/science-research/biological-foundation-model-open-source/) | 醫療科技 |
| <a id="ref-34"></a>34 | [Cambridgeshire women are first to join world-leading AI breast screening trial](https://www.google.com/search?q=NIHR+Cambridge+EDITH+AI+breast+screening+trial) | NIHR Cambridge BRC 公告 EDITH 在劍橋郡啟動，為全球規模最大的 AI 輔助乳房篩檢試驗。 | 2026-11-23 | [NIHR Cambridge BRC](https://cambridgebrc.nihr.ac.uk/2026/11/23/cambridgeshire-women-are-first-to-join-world-leading-ai-breast-screening-trial/) | 醫療科技 |
| <a id="ref-35"></a>35 | [醫療科技展北榮秀4大科技　腎病年報助全面防治](https://www.google.com/search?q=%E5%8F%B0%E7%81%A3%E9%86%AB%E7%99%82%E7%A7%91%E6%8A%80%E5%B1%95+%E5%8C%97%E6%A6%AE+%E8%85%8E%E7%97%85%E5%B9%B4%E5%A0%B1+%E4%B8%AD%E5%A4%AE%E7%A4%BE) | 台灣醫療科技展北榮展示四大領域科技，並發布 2026 台灣腎病年報。 | 2026-12-04 | [中央社](https://www.cna.com.tw/news/ahel/202612040255.aspx) | 醫療科技 |
| <a id="ref-36"></a>36 | [Motional goes driverless in Las Vegas](https://www.google.com/search?q=Motional+driverless+Las+Vegas+Uber) | Motional 透過 Uber 在拉斯維加斯推出完全無人駕駛 Robotaxi。 | 2026-12-02 | [TechCrunch](https://techcrunch.com/2026/12/02/uber-speeds-up-robotaxi-push-as-motional-goes-driverless-in-las-vegas/) | 運輸物流 |
| <a id="ref-37"></a>37 | [First Portion of NASA Hybrid Jet Engine Project Yields Successes](https://www.google.com/search?q=NASA+HyTEC+hybrid+jet+engine) | NASA HyTEC 混合式噴射引擎計畫第一階段達標，模擬估計燃油消耗少 6.23%。 | 2026-12-03 | [NASA](https://www.nasa.gov/general/first-portion-nasa-hybrid-jet-engine-project/) | 運輸物流 |
| <a id="ref-38"></a>38 | [Electrify America is gearing up for 800 kW EV charging](https://www.google.com/search?q=Electrify+America+800+kW+NACS) | Electrify America 規劃 2027 年試辦最高 800 kW 的直流快充。 | 2026-11-30 | [Electrek](https://electrek.co/2026/11/30/electrify-america-is-gearing-up-for-800-kw-ev-charging/) | 運輸物流 |
| <a id="ref-39"></a>39 | [The Year in eVTOLs: 2026 Brought Real Routes, No Fares](https://www.google.com/search?q=AIN+eVTOL+2026+year+in+review) | AIN 年度回顧：2026 年 eVTOL 有實際航線，但沒有售票營運，也沒有型號認證。 | 2026-12-01 | [AIN](https://www.ainonline.com/aviation-news/futureflight/2026-12-01/year-evtols-2026-brought-real-routes-no-fares) | 運輸物流 |
| <a id="ref-40"></a>40 | [交通部115年度招商大會12月2日圓滿落幕，港務公司釋出10大優質案源、引資規模逾300億元引爆投資熱潮](https://www.google.com/search?q=%E4%BA%A4%E9%80%9A%E9%83%A8+%E6%8B%9B%E5%95%86%E5%A4%A7%E6%9C%83+%E8%87%BA%E7%81%A3%E6%B8%AF%E5%8B%99%E5%85%AC%E5%8F%B8+10+%E4%BB%B6%E6%A1%88%E6%BA%90) | 交通部招商大會釋出 2,895 億元商機，港務公司推出 10 件港區民間投資案源。 | 2026-12-03 | [交通部](https://www.motc.gov.tw/ch/app/news_list/view?module=news&id=14&serno=c2c7d1dc-4405-4bc3-92a1-122cffff9bdf) | 運輸物流 |
| <a id="ref-41"></a>41 | [聚焦 AI 加值 展現智慧居住創新能量─第19屆智慧化居住空間創意競賽頒獎典禮圓滿落幕](https://www.google.com/search?q=%E5%85%A7%E6%94%BF%E9%83%A8%E5%BB%BA%E7%AF%89%E7%A0%94%E7%A9%B6%E6%89%80+%E6%99%BA%E6%85%A7%E5%8C%96%E5%B1%85%E4%BD%8F%E7%A9%BA%E9%96%93%E5%89%B5%E6%84%8F%E7%AB%B6%E8%B3%BD+%E7%AC%AC19%E5%B1%86) | 建研所智慧化居住空間競賽頒獎，智慧建築標章認可案件已逾 2,640 案。 | 2026-12-02 | [內政部](https://www.moi.gov.tw/News_Content.aspx?n=4&s=343679) | 房地產與室內外裝潢 |
| <a id="ref-42"></a>42 | [內政部：確保建築牆面地板的飾面材性能，抵抗小病毒、預防衛浴及廚房長霉，用得更安心！](https://www.google.com/search?q=%E5%BB%BA%E7%A0%94%E6%89%80+%E6%B0%99%E5%BC%A7%E7%87%88+%E8%80%90%E5%80%99%E8%A9%A6%E9%A9%97+%E9%98%B2%E9%9C%89+%E5%A4%A9%E7%84%B6%E7%9F%B3%E6%9D%90) | 建研所替防霉天然石材做氙弧燈加速耐候試驗，評估機能性飾面材料耐久性。 | 2026-11-28 | [內政部](https://www.moi.gov.tw/News_Content.aspx?n=4&s=343480) | 房地產與室內外裝潢 |
| <a id="ref-43"></a>43 | [大成建設、設計から施工へ引き継ぐBIMデータを自動チェック](https://www.google.com/search?q=%E5%A4%A7%E6%88%90%E5%BB%BA%E8%A8%AD+ONESTRUCTION+BIM+%E8%87%AA%E5%8B%95%E3%83%81%E3%82%A7%E3%83%83%E3%82%AF) | 大成建設與 ONESTRUCTION 在雲端自動檢查設計移交施工的 BIM 資料。 | 2026-12-02 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2612/02/news081.html) | 房地產與室內外裝潢 |
| <a id="ref-44"></a>44 | [飯豊まりえと満島真之介がAI家づくりを体験　Nano Banana 2とSUUMOの知見を融合した「おうちメーカー」](https://www.google.com/search?q=%E3%81%8A%E3%81%86%E3%81%A1%E3%83%A1%E3%83%BC%E3%82%AB%E3%83%BC+by+SUUMO+Nano+Banana+2) | リクルート 推出以 Nano Banana 2 生成住宅外觀、內裝與格局的免費 App。 | 2026-12-01 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2611/30/news082.html) | 房地產與室內外裝潢 |
| <a id="ref-45"></a>45 | [How working toward climate goals might affect housing affordability](https://www.google.com/search?q=MIT+Stretch+Energy+Code+housing+affordability) | MIT 研究：麻州較嚴格的節能規範使低收入社區房價上升、新建住宅減少。 | 2026-12-03 | [MIT News](https://news.mit.edu/2026/how-working-toward-climate-goals-might-affect-housing-affordability-1203) | 房地產與室內外裝潢 |
| <a id="ref-46"></a>46 | [Ticket touting to be banned as Prime Minister accelerates law](https://www.google.com/search?q=UK+ticket+touting+ban+resale+law) | 英國政府宣布加速立法禁止營利轉售門票，違規業者最高罰全球營業額 10%。 | 2026-12-01 | [GOV.UK](https://www.gov.uk/government/news/ticket-touting-to-be-banned-as-prime-minister-accelerates-law) | 現場表演藝術 |
| <a id="ref-47"></a>47 | [US lawmakers urged to pass new ticket touting regulations this month, though not the TICKET Act with its tout-friendly speculative selling loophole](https://www.google.com/search?q=Fix+The+Tix+MAIN+Event+Ticketing+Act+TICKET+Act) | 美國 Fix The Tix 聯盟籲國會通過 MAIN Event Ticketing Act，反對 TICKET Act。 | 2026-12-04 | [Complete Music Update](https://completemusicupdate.com/us-lawmakers-urged-to-pass-new-ticket-touting-regulations-this-month-though-not-the-ticket-act-with-its-tout-friendly-speculative-selling-loophole/) | 現場表演藝術 |
| <a id="ref-48"></a>48 | [羅淑佩：有信心未來會吸引更多國際巨星來港開演唱會](https://www.google.com/search?q=%E7%BE%85%E6%B7%91%E4%BD%A9+%E6%BC%94%E5%94%B1%E6%9C%83+%E5%AF%A6%E5%90%8D%E5%88%B6+%E5%8F%8D%E6%A9%9F%E6%A2%B0%E4%BA%BA) | 香港文體旅局長稱實名制入場負擔大，現行以「反機械人」訂票模式讓觀眾買票。 | 2026-11-21 | [RTHK](https://news.rthk.hk/rthk/ch/component/k2/1878684-20261121.htm) | 現場表演藝術 |
| <a id="ref-49"></a>49 | [台中歌劇院2027藝想春天系列 精選9部國內外作品](https://www.google.com/search?q=%E5%8F%B0%E4%B8%AD%E5%9C%8B%E5%AE%B6%E6%AD%8C%E5%8A%87%E9%99%A2+2027+%E8%97%9D%E6%83%B3%E6%98%A5%E5%A4%A9+Scales+of+Time) | 台中國家歌劇院公布 2027 藝想春天系列，9 部作品含科技藝術與數位舞蹈。 | 2026-11-23 | [中央社](https://www.cna.com.tw/news/acul/202611230137.aspx) | 現場表演藝術 |
| <a id="ref-50"></a>50 | [北流培育演唱會幕後人才 梁序倫盼打破理論從做中學【專訪】](https://www.google.com/search?q=%E5%8C%97%E6%B5%81+%E6%BC%94%E5%94%B1%E6%9C%83%E5%AD%B8%E9%99%A2+%E7%87%88%E5%85%89%E8%A8%AD%E8%A8%88+VJ+%E6%A2%81%E5%BA%8F%E5%80%AB) | 北流演唱會學院第 2 屆新增燈光設計與 VJ 視訊設計組，培育幕後人才。 | 2026-11-29 | [中央社](https://www.cna.com.tw/news/amov/202611290140.aspx) | 現場表演藝術 |
| <a id="ref-51"></a>51 | [How we're protecting and rewarding artists as AI changes music](https://www.google.com/search?q=YouTube+AI+music+artist+protections+%E6%AD%8C%E8%81%B2%E5%81%B5%E6%B8%AC) | YouTube 開始推出歌聲相似度偵測，並開始調整音樂訂閱分潤以排除純 AI 曲目。 | 2026-12-04 | [YouTube Blog](https://blog.youtube/news-and-events/youtube-ai-music-artist-protections/) | 影視音樂 |
| <a id="ref-52"></a>52 | [How Netflix Turns Low-Fidelity Media into Production-Grade HDR with GlowNet](https://www.google.com/search?q=Netflix+GlowNet+HDR+ACES) | Netflix 公開 GlowNet，把低畫質 SDR 影像還原成場景參照的 HDR 資料。 | 2026-11-30 | [Netflix TechBlog](https://netflixtechblog.com/how-netflix-turns-low-fidelity-media-into-production-grade-hdr-with-glownet-a13b8b1ae8da) | 影視音樂 |
| <a id="ref-53"></a>53 | [PRS joins Denmark’s Koda in its legal battle against Suno’s “parasitic product”](https://www.google.com/search?q=PRS+Koda+Suno+lawsuit) | 英國 PRS 加入丹麥 Koda 對 Suno 的著作權訴訟，證據新增仿作曲目。 | 2026-12-03 | [Complete Music Update](https://completemusicupdate.com/prs-joins-denmarks-koda-in-its-legal-battle-against-sunos-parasitic-product/) | 影視音樂 |
| <a id="ref-54"></a>54 | [【藝術文化】2026亞洲新媒體高峰會登場 籲文化影視音產業納國家「AI新十大建設」](https://www.google.com/search?q=2026+%E4%BA%9E%E6%B4%B2%E6%96%B0%E5%AA%92%E9%AB%94%E9%AB%98%E5%B3%B0%E6%9C%83+NMEA+AI+%E6%96%B0%E5%8D%81%E5%A4%A7%E5%BB%BA%E8%A8%AD) | 亞洲新媒體高峰會在台北登場，NMEA 籲把影視音產業納入「AI 新十大建設」。 | 2026-11-26 | [自由時報](https://art.ltn.com.tw/article/paper/1779860) | 影視音樂 |
| <a id="ref-55"></a>55 | [Get to Know Your Listening Identity With Two New Wrapped Features: Sound Status and Listening Place](https://www.google.com/search?q=Spotify+Wrapped+Sound+Status+Listening+Place) | Spotify 2026 Wrapped 新增 Sound Status 與 Listening Place 兩個個人化故事。 | 2026-12-02 | [Spotify Newsroom](https://newsroom.spotify.com/2026-12-02/wrapped-listening-place-sound-status/) | 影視音樂 |
| <a id="ref-56"></a>56 | [What if excess renewable energy could power new industrial processes?](https://www.google.com/search?q=MIT+Georgia+Tech+excess+renewable+energy+industrial+Joule) | MIT 與 Georgia Tech：高比例再生能源電網的過剩電力可供工業製程與資料中心運用（模擬）。 | 2026-11-24 | [MIT News](https://news.mit.edu/2026/excess-renewable-energy-could-power-new-industrial-processes-1124) | 其他領域科技應用突破 |
| <a id="ref-57"></a>57 | [New study improves error correction in quantum systems](https://www.google.com/search?q=SOGRAND+quantum+Tanner+code+error+correction) | MIT 與東北大學把 SOGRAND 用於量子 Tanner 碼，模擬中無法修正的錯誤數少兩個數量級。 | 2026-12-01 | [MIT News](https://news.mit.edu/2026/new-study-improves-error-correction-in-quantum-systems-1201) | 其他領域科技應用突破 |
| <a id="ref-58"></a>58 | [Draining peatlands leaves a long legacy of warming](https://www.google.com/search?q=MIT+peatland+drainage+warming+Nature) | MIT 在 Nature 發表研究：排乾泥炭地約造成現今人為暖化的 2.7%。 | 2026-11-25 | [MIT News](https://news.mit.edu/2026/draining-peatlands-leaves-long-warming-legacy-1125) | 其他領域科技應用突破 |
| <a id="ref-59"></a>59 | [NASA Science, Cargo Launch Aboard Northrop Grumman CRS-25](https://www.google.com/search?q=NASA+Northrop+Grumman+CRS-25+Cygnus+XL) | Cygnus XL 搭 Falcon 9 發射，載運約 11,000 磅貨物與數十項實驗前往國際太空站。 | 2026-11-29 | [NASA](https://www.nasa.gov/news-release/nasa-science-cargo-launch-aboard-northrop-grumman-crs-25/) | 其他領域科技應用突破 |
| <a id="ref-60"></a>60 | [張中白與穆特侯獲台法科技獎 造山研究拓展至天然氫探勘](https://www.google.com/search?q=%E5%8F%B0%E6%B3%95%E7%A7%91%E6%8A%80%E7%8D%8E+%E5%BC%B5%E4%B8%AD%E7%99%BD+%E5%A4%A9%E7%84%B6%E6%B0%AB) | 中央大學張中白與法國穆特侯獲台法科技獎，合作研究延伸到台灣天然氫探勘。 | 2026-11-26 | [中央社](https://www.cna.com.tw/news/ait/202611260025.aspx) | 其他領域科技應用突破 |


<a id="notes"></a>
## 報告說明

本期報告的時間範圍為 2026-11-21 至 2026-12-05（今天起往前 15 天，含首尾）。來源優先序為官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載；中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。第一輪蒐集候選來源 126 筆，採用 60 筆、淘汰 66 筆，筆數以 `source.md` 的條目數為準。正式來源逐筆以原頁核對標題、發布日期、來源網站名稱與報告引用的數字；Netflix TechBlog 以同站 RSS 的標題、pubDate 與全文核對，其餘原頁無法取得且沒有可驗證一手替代材料、或日期無法確認者淘汰。

本期距上一期（2026-11-28）7 天，窗期 2026-11-21 至 2026-12-05 與上一期窗期（2026-11-14 至 2026-11-28）重疊 2026-11-21 至 2026-11-28 共 8 天。篩選前比對了 2026-11-28 與 2026-11-07 兩期的 `references.md`，候選網址與前兩期正式來源沒有重複。同一事件的後續報導若無新事實即淘汰，例如 GitHub 的 `pull_request_target` 提醒（上一期已引用同事件）與 CISA 11 月 25 日的 KEV 公告；OpenSSL 上一期引用的是 11 月 17 日預告，本期收的是 12 月 1 日的正式公告，事實為新增。

<a id="limitations"></a>
### 資料限制與判讀提醒

- **非一手來源的使用。** 美國國安局與 CISA、ONCD 的聯合聲明以中央社綜合外電與 Cloudflare 文內轉述為準，nsa.gov 頁面本期無法取得 [[11. 中央社]](#ref-11) [[13. Cloudflare Blog]](#ref-13)；OpenAI 與 Anthropic 的兩篇文章以 iThome 報導為來源，OpenAI 一手頁面日期為 11 月 30 日，Amodei 文章只標「2026 年 11 月」，iThome 另寫有背景敘述本期未採用 [[3. iThome]](#ref-3)；GitHub SHA-256 公測與 Spring AI Agent 皆以 iThome 為來源，GitHub Changelog、Spring 官方部落格與 JetBrains 部落格都存在一手頁面，其中「Git 2.41」「CLI 與 Desktop 尚無建立選項」與「0.8.0」只見於 iThome 頁面 [[8. iThome]](#ref-8) [[9. iThome]](#ref-9)；Linux conntrack 漏洞以 iThome 為準，各發行廠商的 CVE 頁沒有公布日期，已修補的核心版本與緩解方式本期未採用 [[14. iThome]](#ref-14)；英特爾封裝說明會以 iThome 報導為準，Intel Newsroom 本期未取得 [[18. iThome]](#ref-18)；Electrify America 的官方新聞稿本期未取得，以 Electrek 為準 [[38. Electrek]](#ref-38)；Motional 與 Uber 的官方頁面本期未另行取得，Zoox 與內華達許可的數字為 TechCrunch 敘述 [[36. TechCrunch]](#ref-36)；Fix The Tix 的公開信本期未取得 [[47. Complete Music Update]](#ref-47)；Netflix 原頁對自動抓取回 403，標題與內文取自同站 RSS 的全文，原頁 H1 未能直接核對 [[52. Netflix TechBlog]](#ref-52)。
- **供應商自評與主管說法未經第三方驗證。** Anthropic 誘餌字串的 93% 估計 [[1. Anthropic]](#ref-1)、AWS 的 Ergo 速度與成本比較 [[4. AWS News Blog]](#ref-4)、Gemini 4 Live 的延遲與分數 [[5. Google Blog]](#ref-5)、AWS 開發者與資安彙整 [[6. AWS News Blog]](#ref-6) [[15. AWS News Blog]](#ref-15)、ty 的速度與記憶體數字 [[10. Astral]](#ref-10)、NVIDIA 的倍數與基準 [[16. NVIDIA Blog]](#ref-16)、AMD 的「第一款」[[17. AMD Newsroom]](#ref-17)、AWS 主管的資料中心建置週期說法 [[24. 中央社]](#ref-24)、NASA 的模型比較 [[33. NASA Science]](#ref-33)、台灣醫療科技展的廠商說明 [[35. 中央社]](#ref-35)、MIT 準自然實驗的研究估計 [[45. MIT News]](#ref-45)、MIT 研究的模擬結果 [[56. MIT News]](#ref-56) [[57. MIT News]](#ref-57)，皆屬公司、機構或研究者自行揭露，本報告照原文引用並標明出處。
- **稀疏分類的來源組成。** 房地產與室內外裝潢 5 筆中，台灣僅有內政部建築研究所 2 筆，另 2 筆來自日本 ITmedia BUILT、1 筆來自 MIT，營建 3D 列印與 PropTech 在窗內找不到一手來源 [[41. 內政部]](#ref-41) [[42. 內政部]](#ref-42)；現場表演藝術 5 筆中，兩廳院與國表藝窗內沒有科技類新聞，台灣只有台中歌劇院的節目預告與北流的專訪 [[49. 中央社]](#ref-49) [[50. 中央社]](#ref-50)；影視音樂 5 筆中 4 筆為音樂與 AI，影視端窗內缺少高權重技術來源，Spotify Wrapped 屬消費端活動功能 [[55. Spotify Newsroom]](#ref-55)；醫療科技在台灣只補到中央社的展會報導，TFDA 新聞列表最新只到 9 月 [[35. 中央社]](#ref-35)。
- **未來事件與已發生事件的區別。** TypeScript 7.1 正式版為預計兩週內發布 [[7. Microsoft DevBlogs]](#ref-7)；Spring AI Agent 預計 2027 年 5 月併入 Spring AI 3.0 [[9. iThome]](#ref-9)；Cloudflare 的後量子時程為 2027 年目標 [[13. Cloudflare Blog]](#ref-13)；AMD 第 6 代 EPYC 的 2 奈米量產與 A14 製程為計畫 [[17. AMD Newsroom]](#ref-17)；英特爾 EMIB-T 的擴大生產為 2027 年 [[18. iThome]](#ref-18)；金管會的辦法為預告，須經 30 日意見徵詢 [[26. 金融監督管理委員會]](#ref-26)；ECB 試行計畫預定 2027 下半年 [[27. European Central Bank]](#ref-27)；FedNow 規則於 Federal Register 公布後 30 天生效 [[28. Federal Reserve]](#ref-28)；Welgemda 與 Velexbru 的確認性試驗與後續核准 [[32. U.S. FDA]](#ref-32)；Electrify America 的 800 kW 為 2027 年試辦 [[38. Electrek]](#ref-38)；英國的禁令為將提出的法案 [[46. GOV.UK]](#ref-46)；台中歌劇院的演出在 2027 年 3 至 5 月 [[49. 中央社]](#ref-49)；YouTube 的歌聲偵測與分潤調整為開始或正在推出 [[51. YouTube Blog]](#ref-51)；Cygnus XL 的捕獲與安裝為新聞稿發布時的排程 [[59. NASA]](#ref-59)。
- **日期判定的特例。** OpenAI 與 Anthropic 的呼籲事件日為 11 月 30 日，iThome 報導頁日期為 12 月 1 日，取報導頁 [[3. iThome]](#ref-3)；Gemini 4 Live 的 deepmind.google 頁面轉址到同一篇 blog.google 頁面，RSS 標示 11 月 18 日與原頁 JSON-LD 的 12 月 2 日不符，取原頁 [[5. Google Blog]](#ref-5)；AWS 開發者彙整的署名日為 11 月 30 日（PST），UTC 為 12 月 1 日，取署名日 [[6. AWS News Blog]](#ref-6)；OpenSSL 公告為純文字檔，日期取標題的「1st December 2026」[[21. OpenSSL]](#ref-21)；IETF 127 會議本身在 11 月 14 至 20 日，部分在窗外，取回顧文章發表日 12 月 4 日 [[22. IETF]](#ref-22)；NIHR Cambridge BRC 頁面日期取 JSON-LD 的 2026 年 11 月 23 日 [[34. NIHR Cambridge BRC]](#ref-34)；交通部與內政部三則取頁面「發布日期」的民國 115 年日期，頁尾更新日期不是發布日 [[40. 交通部]](#ref-40) [[41. 內政部]](#ref-41) [[42. 內政部]](#ref-42)；SUUMO 報導的網址為 11 月 30 日、頁面公開日為 12 月 1 日，取頁面公開日 [[44. ITmedia BUILT]](#ref-44)；香港電台頁面時間戳為 11 月 21 日 10:51，剛好是窗首日 [[48. RTHK]](#ref-48)；Netflix 日期取同站 RSS 的 pubDate [[52. Netflix TechBlog]](#ref-52)；NASA CRS-25 頁面沒有 JSON-LD，日期取內文「Nov 29, 2026」[[59. NASA]](#ref-59)；台法科技獎為巴黎 25 日專電，JSON-LD 發布日為 11 月 26 日 [[60. 中央社]](#ref-60)。
- **原頁未提供的資訊一律不補。** 英特爾尚未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度，DRAM 直接堆疊與第三代 CPO 尚未公布商用時程 [[18. iThome]](#ref-18)；YouTube 頁面沒有涵蓋範圍與上線地區 [[51. YouTube Blog]](#ref-51)；RTHK 頁面未說明「反機械人」的具體技術 [[48. RTHK]](#ref-48)；建研所新聞稿標題提到「小病毒」，內文未說明測試結果，抗微生物效果尚未公布 [[42. 內政部]](#ref-42)；台中歌劇院報導未列舞台技術規格 [[49. 中央社]](#ref-49)；天然氫頁面未提供蘊藏量或商業時程 [[60. 中央社]](#ref-60)；BIS 兩篇只讀頁面摘要，未讀 PDF 全文 [[29. BIS]](#ref-29) [[30. BIS]](#ref-30)；SUUMO 報導僅讀第 1 頁，App 是否限定日本市場頁面未寫 [[44. ITmedia BUILT]](#ref-44)。以上皆不以其他報導的數字替代原頁內容。

<a id="disclaimer"></a>
## 免責聲明

本報告由 AI 工具彙整公開資訊而成，內容僅供參考，不構成投資、法律、醫療或任何專業建議。所有數據與敘述均以參考資料所列來源為準，讀者應自行回溯原始來源確認。報告中涉及的產品規格、價格、時程與政策內容可能隨時變動，實際情形請以各官方公告為準。
EOF

echo "已建置 weekly-tech-report-030 的五份任務檔"
