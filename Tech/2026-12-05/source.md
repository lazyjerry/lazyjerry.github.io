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
