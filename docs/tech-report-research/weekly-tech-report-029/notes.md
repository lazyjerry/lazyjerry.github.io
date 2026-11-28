# 研究筆記

- 任務：weekly-tech-report-029
- 報告日期：2026-11-28
- 時間範圍：2026-11-14 至 2026-11-28
- 使用工具：Claude Code（Sonnet 5.5）擔任主編，負責收斂、撰稿與裁決；四組蒐集代理（general-purpose，sonnet）平行蒐集；第二輪查核由 Claude Code（Fable 5.2）主編，三組 `tech-auditor`（fable）逐句稽核、一組 `tech-collector`（sonnet）補搜缺漏；第三輪查核由 Claude Code（Opus 5.5）主編，同樣以三組 `tech-auditor`（fable）逐句稽核、一組 `tech-collector`（sonnet）補搜

## 知識庫查閱

任務開始前已讀取 `docs/tech-report-research/knowledge/index.md`，並開啟其中四份知識檔：

- `parallel-collection.md`：四組分類拆法、候選檔格式、收斂工具與固定檢查、撰稿後稽核的常見錯誤、AI 組盤點 AI 開發工具 Release 與窗內開發者大會
- `window-overlap-dedup.md`：篩選前比對前兩期 `references.md`；系列活動上期已引用其中一場，本期不再引用同系列其他場次
- `date-citation-rules.md`：引用格式 `[[{數字}. {資料來源名稱}]](#ref-{數字})`、錨點規則、`*未知時間` 用法
- `report-format.md`：四段式結構、H2/H3 階層、參考資料表格、完成前檢查

`fetch-gotchas.md`、`source-priority.md` 與 `taiwan-media-landscape.md` 由蒐集代理依簡報讀取。另讀取施工筆記索引 `docs/working-notes-skill/notes/index.md`，命中並開啟兩份筆記（週記流程 agent 化、weekly-tech-report-028 三組稽核與斷言替換陷阱），沿用建置腳本為五份任務檔唯一內容來源、共用簡報統一代理規則、代理並行上限 3、撰稿後先產生稽核包再派稽核代理。

## 蒐集方式

依分類拆成四組蒐集代理，四組共用一份簡報（時間窗、權重、前兩期 `references.md`、候選檔格式、原頁核對與 `grep 核對` 清單格式、存檔檔名規則與回報格式）。本 session 沒有註冊專案層的 `tech-collector`，改用 general-purpose（sonnet），要求先讀 `.claude/agents/tech-collector.agent.md` 當角色規範：

- A 組：AI 科技、軟體工程（正式建議 10、淘汰 26）。窗內 Go、Python、TypeScript、Swift 沒有版本發布，Rust 1.100.0 與 .NET 11 在窗外；Microsoft Ignite（11 月 17 日至 20 日）在窗內，收開發者端彙整。
- B 組：軟硬體資訊安全、硬體或軟硬整合、網路/伺服器等基礎（正式建議 15、淘汰 14）。Google Cloud 的 `incidents.json` 窗內沒有事故；AWS 與 Cloudflare 的事故只見第三方追蹤站，沒有官方事後報告，不收；Apple、Qualcomm、MediaTek、台積電在窗內找不到符合的原頁。
- C 組：金融科技、醫療科技、運輸物流（正式建議 15、淘汰 24；醫療科技補搜約 15 輪）。NEJM 與 Lancet 官網對抓取回 403；eVTOL 方向窗內沒有高權重新事件。
- D 組：房地產與室內外裝潢、現場表演藝術、影視音樂、其他領域科技應用突破（正式建議 20、淘汰 12；三個稀疏分類各補搜 8 至 10 輪）。

並行上限為 3 組，D 組在 B 組完成後才啟動。四組皆遇到 iThome 的 Cloudflare 限流（HTTP 429），後段條目無法回原頁，一律列為淘汰備援。收斂以 `scripts/converge-weekly-tech-report-candidates.py` 依 `order.txt` 編號正式條目、剔除撰稿欄位、檢查摘要字數與時間窗，結果正式 60 筆、淘汰 75 筆，零錯誤。

## 主編複審的取捨

代理正式建議 60 筆全數採用，沒有降級也沒有補入。逐筆讀過備註：第三方媒體的數字、受訪者推測與非原頁內容皆已由代理隔離在備註，摘要未沿用（例如 nginx 官方頁沒有 NGINX2Root 名稱與遠端程式碼執行說法、Optimizely 的「疑似中國背景」是受訪者推測、BepiColombo 搜尋摘要的「約 77% 速度變化」不在原頁）。

主編只改一處：ref-49 的標題原稿寫成「州檢察長質疑通知延遲 53 天」，把內文的「通知信日期到州申報日相隔 53 天」說成事件到通知的間隔，改以 `overrides.tsv` 覆寫為「6 月事件到 10 月才通知」（依印第安納州檢察長報告：事件 6 月 23 日、10 月 2 日通知）。

各組淘汰候選中標註「建議交由他組」的來源已檢視，維持淘汰：Microsoft AI 七款自研模型（與 Ignite 彙整同屬微軟）、CrowdStrike 併購 Zscaler 與 Uber 駕照外洩（只見列表）、Neuralink FDA 與 OpenAI 反告 Apple（只見 RSS 標題）、Anthropic 創辦人 IPO 套現（只見列表）。

## 跨期去重

本期窗期與上一期（2026-11-07 期，窗 2026-10-24 至 2026-11-07）沒有重疊。以 `tech/2026-11-07/references.md` 與 `tech/2026-10-31/references.md` 的網址比對，60 筆正式來源沒有重複網址。Genie 4 為上期已引用事件的後續，列淘汰；Gemini 4 Hydrogen 的官方發表日為 11 月 12 日，在窗外。同家不同事件照常收：FTC 對 Live Nation 的動議刪除抗辯（上期是要求陪審審判）、Suno 的法院裁定與修正訴狀（上期是撤案動議）、Anthropic、NVIDIA、Waymo、Visa、Circle、Digital Music News 與中央社的新事件。

## 逐筆查核

- 正式來源 60 筆皆由代理 curl 到 HTTP 200 並存檔，日期取 JSON-LD、meta 或頁面日期列；更新註記與 dateModified 不作發布日
- 每筆的 `grep 核對` 詞由代理以腳本對原頁逐詞比對，全部命中
- 擋抓取或轉述的來源：openai.com 本次可抓；tidal.com 回 403，TIDAL 政策以 Digital Music News 為準；Spotify 與 Suno Bridge 沒有一手頁面；Microsoft 365 事後報告以 The Register 轉述；Waymo 高速公路暫停與 Cybercab 預購以 TechCrunch 為準
- 日期特例：VS Code 1.148 的 JSON-LD 為 2021 年模板值，改取頁面 Release date；Gemini 4 Neon 取 JSON-LD 的 11 月 18 日而非 Last updated；ESA 兩頁無 JSON-LD，取頁面標示的 publication date 並以同日報導交叉；FAA 說明頁取 11 月 15 日而非事件日 11 月 13 日；大成建設取報導頁 11 月 16 日

## 分類補搜

- 醫療科技：約 15 輪（Nature Medicine 研究與評論列表、NEJM 與 Lancet 搜尋、FDA 新聞與 AI 器材、衛福部與食藥署、中央社醫療、STAT、腦機介面與 AI 藥物、CMS AI 路線圖）
- 房地產與室內外裝潢：約 10 輪；台灣來源只找到聯合新聞網一筆，內政部與營建署窗內沒有可核對的技術類新稿
- 現場表演藝術：約 9 輪；台灣劇場與藝術節多為節目預告，缺技術面，只收 TVBS 的實名制購票整理
- 影視音樂：約 9 輪；影視端窗內缺高權重技術來源，金馬 63 屆屬獎項新聞未收

## 撰稿後逐筆稽核

- **原頁重抓**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓正式來源原頁並做 12 類缺漏補搜；ref-19（Intel）重抓回 403，改用蒐集代理存檔的版本；ref-25 因參考表標題含方括號未被腳本解析，另以 curl 補抓；ref-43、44 以 cp932 解碼。再以 `scripts/build-weekly-tech-report-audit-packets.sh` 產生 60 份稽核包。
- **三組逐筆稽核**：三組稽核代理（fable，因 `tech-auditor` 未註冊而以 general-purpose 代入）各負責 20 筆，只讀稽核包與本機原頁、以文字回報；主編逐條回原頁 grep 核對後採納，修正入口 `scripts/apply-weekly-tech-report-029-audit.sh`。
- **修正類型**：歸因（ref-34 的採用不均勻是記者敘述、ref-39 的車價月費是 TechCrunch 敘述而德州接車與地理圍欄才是 Brownlee 貼文、ref-48 的套裝方案由 Vibee 提供）；語意精度（ref-8 的 30% 指回應開始時間、ref-13 的 178 為至少、ref-12 沒有「最早」、ref-28 的 140 位參與者指擴大後的計畫、ref-36 的「壓垮」改「失穩」）；原頁沒有的定性（ref-13 的「供應鏈攻擊」、ref-17 的「瓶頸」、ref-32 的「穩定」、ref-45 的「串接」、ref-54 的「感到無力」）；方向相反（ref-27 的 ECB 穩定幣建議是給發行人更多彈性，不是收緊；ref-16 與 19 兩頁講的是 HPC 與 AI 匯流，不是分流）；錯字與日期（ref-20 的「台積電-L」應為 CoWoS-L、ref-40 的返程高峰是 29 日）；趨勢段的 AI 分類誤置（ref-32、33 非 AI 研究）。
- **推翻蒐集代理備註的否定式主張**：ref-57 的「約 77% 速度變化」原頁有；ref-60 的「porter-19」原頁沒有；ref-49 的「53 天」出處是內文的信函日期到州申報日；ref-55 副標與內文並不矛盾，副標指的是須本人核准才上架的進階設定；ESA 兩頁的日期在原始 HTML 內，不是前端渲染。
- **未採納**：ref-5「聖克拉拉」出自電頭，保留；ref-17 的 Youth 廠區改保留原文；ref-48 與 52 的日期維持 JSON-LD datePublished（網址與署名日早一天，沿用專案慣例，已在資料限制段補說明）；ref-46 的「強調」、ref-52 句內歸因拆分、ref-18 與 19 的備註補充屬低優先，未改。
- **結果**：正式 60、淘汰 75、12 分類、ref-1 至 ref-60 一致。

## 第二輪查核（`audit-tech-weekly-report` skill）

- **原頁與元資料**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓 ref-1 至 ref-60。58 筆直接取得 HTTP 200；ref-19（Intel）帶瀏覽器 UA 回 403，改用 curl 預設 UA 取得 200；ref-25 因標題含方括號未被解析，另以 curl 補抓；ref-43、44 以 cp932 解碼。自動比對不到日期的 15 筆逐一回原頁找到頁面日期列、電頭或 meta，發布日無誤。`scripts/validate-weekly-tech-report-source-terms.sh` 檢查 547 個 `grep 核對` 詞，全部命中。
- **標題改為 H1**：ref-34（原為 `<title>` 的 Skynet 標題）、ref-38（原為頁首更新句）改用原頁 H1；ref-4 的撇號、ref-19 的大小寫、ref-30 的全形空白與 H1 對齊。ref-22 的網址改為 canonical（帶 `/saas/`）。
- **三組逐句稽核**：三組 `tech-auditor`（fable）各 20 筆，只讀稽核包與本機原頁；回報 37 處確定問題與 26 項待判斷，主編逐條回原頁核對後寫成 59 條斷言式替換。類型：歸因（ref-46、52、55、60 把記者敘述寫成當事人說法；ref-1 的趨勢句把循環融資疑慮也掛給 Anthropic 公告）、語意精度（ref-9 的讀寫者是自動化與代理、ref-27 漏「即使」、ref-36 的「可能的」來源與「所有新路由器」、ref-43 的「超」寫成「以上」、ref-55 移除的是關聯不是發行）、狀態與時態（ref-13 正在確認、ref-40 是宣布加開、ref-42 將採用、ref-8 兩項為實驗性）、原頁沒有的定性（ref-19「為匯流而設計」原頁說是為 AI 推論設計、ref-20「吃緊」原頁是「滿載」、ref-48「規格」、ref-50 擴大成台灣演唱會）、否定式主張（ref-14、38、55 的備註）。
- **採納的待判斷項**：ref-23 補「據報」、ref-29 補「合格」、ref-33 補「侵襲性乳癌」與對照組、ref-34 的包含關係、總結把 Optimizely 與當機並列為「失誤」改為「失誤與遭駭」、三個趨勢標題（金融科技、醫療科技、其他領域）改為來源撐得住的說法、ref-22 的因果句拆成 The Register 與 Microsoft 各自的說法、ref-18 備註改引本頁電頭。
- **未採納**：ref-3「主打」、ref-5「聖克拉拉」、ref-11 只列一種 workaround、ref-17「增」與「擴大」、ref-45 的趨勢歸類、ref-49 補述、ref-51 的數據出處、ref-41 的媒體名（照網站名）屬寫法取捨，維持原文。
- **12 類缺漏補搜**：補搜腳本產生 147 筆候選，主編挑出 11 則現有選材未涵蓋的事件交 `tech-collector` 回原頁核對，另由代理補 2 則。採用 8 筆：加州起訴 OpenAI（ref-61）、Hex.pm 遭入侵（ref-62）、agent-framework 惡意版本（ref-63）、CrowdStrike 併購 Zscaler（ref-64）、NVIDIA 第三季財報（ref-65）、BIS 遠端存取規則（ref-66）、央行穩定幣準備金辦法預告（ref-67）、Neuralink 樞紐研究（ref-68）。存檔在第二輪暫存區的 `gap-pages/`。
- **補搜未採用**：數發部記者會（iThome news/180535）首見報導在 11 月 11 至 12 日，窗外；Uber 司機證件外洩的 TechCrunch 報導自述首發於 11 月 13 日，窗外；OpenAI 反訴 Apple 只有 Engadget 轉述 FT，無其他佐證；路透「考慮要求揭露中國 AI 模型使用」只取得轉載頁且為匿名消息；國科會委員會議（iThome news/180547）權重不高於同分類現有選材；鉅亨網的台灣穩定幣細則報導是上期已引用的金管會 11 月 3 日預告。這幾則未另建淘汰條目。
- **新增來源的限制**：加州檢察長新聞稿在查核環境無法解析，以 NPR 報導為準；BIS 與央行新聞稿都沒有門檻數字，規則全文與草案附件未讀，報告不寫數字；Neuralink 的核准為公司自行宣布。皆已寫入資料限制段。
- **結果**：正式 68、淘汰 75、12 分類、ref-1 至 ref-68 一致。

## 第三輪查核（`audit-tech-weekly-report` skill）

- **原頁與元資料**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓 ref-1 至 ref-68。ref-19（Intel）與 ref-64（SEC）帶瀏覽器 UA 回 403，分別改用 curl 預設 UA 與宣告式 UA 取得 200；ref-25 另以 curl 補抓；ref-43、44 以 cp932 解碼。ref-1 至 60 與第二輪副本比對，差異只有側欄與瀏覽數；ref-61 至 68 逐筆核對 H1 與日期，ref-62 的日期取頁面日期列「24 Nov 2026」。標題、日期、媒體名稱與數字零差異。
- **三組逐句稽核**：三組 `tech-auditor`（fable）分 ref-1 至 23、24 至 46、47 至 68，回報 25 處確定問題與 32 項待判斷；主編逐條 grep 原頁後寫成 53 條斷言式替換。類型：否定式主張（ref-22、23、24、61 寫一手頁面未取得，原頁其實有連結）、歸因（ref-13「團隊指出」應為報告、ref-41 的建案內容是報導敘述與未具名市調、ref-61 的「高於公開揭露」是州方說法、ref-63 的有效憑證是 Aikido 研判）、語意精度（ref-2 的 20% 是 token 單價、ref-26 的「已遭利用」與「已可被利用」、ref-62 的未經身分驗證、ref-64 的收盤價主體與綜效數字、ref-66 的「超級智慧」晶片）、狀態與時態（ref-23 趨勢段掉了「據報」、ref-51 禁令 12 月 9 日起生效）、原頁沒有的定性（ref-61 的沙箱隔離、ref-64 交割前路線不變、ref-65 放在出口管制下的因果暗示）、標題撇號（ref-45）。
- **採納的待判斷項**：四個趨勢標題（AI、Azure 代理維運、軟體工程的代理流程、載板與封裝）改為來源撐得住的說法；ref-4 改為 PostgreSQL 相容、ref-11 補上影響面較窄的 workaround、ref-12 列入日期特例、ref-13 補 Helme 尚無法驗證修補與原頁連結、ref-24 已知攻擊樣態、ref-25 Premium 限定的範圍、ref-27「認為可以」、ref-39 交車日的歸屬、ref-46「指出」、ref-50 全面開賣日、ref-51 數據出處、ref-55 報導刊於 TIDAL 禁令前、ref-58 FAQ 未讀、ref-59 的 2038 年是完成 50% 的期限。
- **未採納**：ref-3「主打」、ref-5「聖克拉拉」、ref-17「將擴大」、ref-22 標題的「根因」、ref-29「提供」、ref-41 的媒體名、ref-42 的公告日、ref-49 補述，屬寫法取捨，維持原文。
- **12 類缺漏補搜**：`tech-collector` 盤點 iThome、中央社、TechCrunch 列表與 40 多個 RSS，正式建議 8 筆。採用 2 筆：PostgreSQL 19 釋出（ref-69，官方公告）、Lean FRO 與 Mathlib Initiative 確認黎曼猜想 Lean 證明（ref-70）。未採用：Kubernetes v1.38 只是預告；RETN 光網路設備缺貨的數字全為業者自述；義大利核准 Tesla 輔助駕駛只有 Electrek 轉述；MIT 超音波貼片、Google 量子脈絡性論文與 Shortical 微短劇的權重不高於同分類現有選材。這幾則未另建淘汰條目。補入後另行獨立回原頁複核，兩筆的標題、日期、摘要數字與 `grep 核對` 詞均一致。
- **腳本相容**：第三輪改寫了第一輪 5 條、第二輪 1 條替換的新字串與第二輪插入的 ref-61 至 68 段落；兩支舊腳本補上 `SUPERSEDED` 標記，第二輪腳本的插入與參考表追加也先比對標記，避免重插。
- **結果**：正式 70、淘汰 75、12 分類、ref-1 至 ref-70 一致。
