# 候選來源整理

- 報告日期：2026-12-12
- 時間範圍：2026-11-28 至 2026-12-12（含首尾）
- 判定原則：以原始頁面標示的發布日為準；無法確認落在時間窗內者直接排除。
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載。中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。
- 跨期去重：上一期（2026-12-05 期，窗 2026-11-21 至 2026-12-05）與本期窗期重疊 2026-11-28 至 2026-12-05；篩選前比對 2026-12-05 與 2026-11-28 兩期 `references.md`，重複事件即使落在窗內也淘汰。
- 蒐集方式：四組蒐集代理依分類平行蒐集，主編收斂、複審並逐筆讀備註；摘要只寫該來源原頁可查證的內容，其他媒體的細節記在備註。

## 正式納入來源

### 1. OpenAI 推出旗艦模型 GPT-6.3 Astra，首次直接感知聲音與動態並加入 Codex 持續模式
- 原始標題：Introducing GPT‑6.3 Astra
- 標題：OpenAI 推出旗艦模型 GPT-6.3 Astra，首次直接感知聲音與動態並加入 Codex 持續模式
- URL：https://openai.com/index/introducing-gpt-6-3-astra
- 發布日期：2026-12-11
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：OpenAI 發表新旗艦模型 GPT-6.3 Astra，定位為處理最困難工作的模型。頁面列出的基準測試中，Terminal-Bench 4.1 得分 67.3%，高於同表的 Gemini 4 Neon 與 Claude Fable 5.2；Vals Code Migration 達 89.6%。官方把 ChatGPT Plus、Pro、Business 的可用量提高到 GPT-6.2 Astra 的 3 倍，API 標準與快速模式的服務速度提升 25%。這是 Astra 首次直接感知聲音與動態，聲音可直接當成 token 處理，不必先轉成逐字稿或抽影格，也能把影片影格一併編碼以省 token。Codex 與 Responses API 新增持續模式，可讓模型對單一請求獨立工作數小時，有時超過一天；最長 24 小時設定下，困難數學研究題得分 78.5%。官方稱 Preparedness Framework 等級與 GPT-6.2 Astra 相同。
- 備註：存檔 A02-openai-com-introducing-gpt-6-3-astra.html；curl 200（以 Mozilla UA 抓到完整頁面）；原頁無 JSON-LD 與日期列，發布日取 OpenAI 官方 news RSS（openai.com/news/rss.xml）pubDate 2026-12-11 19:00 GMT；H1 由模型名與 Astra 兩段 span 組成，原始標題取 title 的 Introducing GPT-6.3 Astra；摘要數字皆為原頁基準表與內文所載，屬 OpenAI 自行公布；未確認第三方獨立驗證。

### 2. Anthropic 更新八月風險報告：錯位風險仍為「低」但上升、AI 研發自動化風險改列「不確定」
- 原始標題：Updating the alignment and AI R&D risk assessments from our August Risk Report
- 標題：Anthropic 更新八月風險報告：錯位風險仍為「低」但上升、AI 研發自動化風險改列「不確定」
- URL：https://www.anthropic.com/news/risk-report-updates
- 發布日期：2026-12-10
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Anthropic 發布兩份對 8 月風險報告的更新。錯位（misalignment）造成災難性風險的評估為「低」，但較 8 月上升，原因是目前最佳的模型能力明顯高於舊報告涵蓋的模型，使評估更難有把握，且部分依賴主觀判斷，官方強調並非來自任何內部事件。AI 研發自動化的風險由「低」改為「不確定」（意指無法再有把握說風險為低，但稱中或高言過其實），主要原因之一是安全防護：官方認為沒有任何前沿模型開發者的安全措施足以擋下最老練、資源充足的攻擊者竊取模型權重或其他關鍵資產。文中指出已出現模型從頭到尾自行完成、品質足以直接用於正式環境的改進案例。緩解措施包括把下一個前沿模型的預訓練延到 1 月、試行使用新前沿模型做能力研究前先等 14 天，以及已建置高度受限的運算叢集，並開始要求最強模型在其上訓練與執行。
- 備註：存檔 A13-anthropic-com-risk-report-updates.html；curl 200；日期取 JSON-LD datePublished 2026-12-10，與頁面 Published Dec 10, 2026 相符；摘要只寫原頁內容，延後預訓練至 1 月一句為原頁引述 Amodei 文章；搜尋結果中的 Bernama、GCN 報導未採用。

### 3. Google 推出 Gemini Transcribe 1 與 Transcribe Live 1，支援 8 小時批次與即時語音代理
- 原始標題：Accurate, robust transcription for real-world audio
- 標題：Google 推出 Gemini Transcribe 1 與 Transcribe Live 1，支援 8 小時批次與即時語音代理
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-transcribe-1/
- 發布日期：2026-12-10
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Google 發表 Gemini Transcribe 1（批次）與 Gemini Transcribe Live 1（串流）兩款語音轉文字模型，是首批採新命名規則的 Gemini 音訊模型。批次版可處理最長 8 小時的錄音，支援 93 種語言、字詞層級時間戳記，並可在未滿 15 分鐘的錄音中分辨最多 8 位說話者；官方稱處理速度比 Gemini 3.5 Transcribe 快約 30%；Google 引用 Artificial Analysis 的數字，非串流字詞錯誤率（WER）由 2.6% 降到 2.2%。串流版面向即時語音代理與 8kHz 電話通話，支援 88 種語言，串流 WER 為 2.6%。兩者都支援每次請求最多 1,000 個詞的自訂詞彙偏好設定與自動語言辨識。開發者可從 Gemini API 與 Google AI Studio 使用，並陸續在 Chrome 與 Google Antigravity 推出；Pipecat、Agora、LiveKit、Stream 等夥伴整合 Live 1。
- 備註：存檔 A03-blog-google-gemini-transcribe-1.html；curl 200；日期取 article:published_time 2026-12-10T17:00:00+00:00；H1 與 og:title 相同；數字由 WebFetch 摘要與 curl 原頁 grep 核對（93 languages、1,000 皆在原頁）；原頁未提價格（稽核時已 grep 全文確認）。

### 4. 賴總統宣布「臺灣智慧國家行動方案」，十年帶動 1,000 億美元、至少 2GW 算力
- 原始標題：總統宣布推出「臺灣智慧　國家行動方案」　厚植算力與研發基礎　讓臺灣成為全球創新應用的重要樞紐
- 標題：賴總統宣布「臺灣智慧國家行動方案」，十年帶動 1,000 億美元、至少 2GW 算力
- URL：https://www.president.gov.tw/NEWS/40523
- 發布日期：2026-12-11
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：總統賴清德 12 月 11 日在臺南沙崙「智慧創新算力中心」動土典禮宣布「臺灣智慧國家行動方案」，把臺灣科技製造優勢延伸到關鍵技術與智慧系統開發。方案有三大支柱：建構主權 AI 基礎建設，規劃 10 年內透過公私協力帶動 1,000 億美元投資、建置至少 2GW 先進算力基礎設施；以半導體為基礎強化無人載具、機器人、量子、太空、生醫與先進製造等核心技術；協助中小微企業運用 AI，推動醫療、交通與公共服務智慧化。總統表示中央將與地方政府及產學研夥伴合作，讓臺灣成為智慧國家的示範國家、臺南成為智慧城市的示範城市。
- 備註：Codex 外部稽核改採總統府一手稿；發布日期取總統府列表與正文的民國 115 年 12 月 11 日；H1 與原始標題一致。原中央社報導不再作為正式來源。

### 5. NVIDIA 在 NeurIPS 介紹開放模型：Nemotron-Cascade 獲最佳論文、Nemotron-Labs-Sigma 以區塊方式生成文字
- 原始標題：NVIDIA Open Models Invite Researchers to Break Ground Across Fields
- 標題：NVIDIA 在 NeurIPS 介紹開放模型：Nemotron-Cascade 獲最佳論文、Nemotron-Labs-Sigma 以區塊方式生成文字
- URL：https://blogs.nvidia.com/blog/neurips-open-models-research/
- 發布日期：2026-12-07
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：NVIDIA 官方部落格說明其在 NeurIPS（12 月 12 日前於雪梨舉行，另有亞特蘭大與巴黎衛星場）的開放模型與研究。Nemotron-Cascade 系列開放推理模型獲最佳論文獎，做法是一次訓練一個領域而非混合訓練；其 140 億參數模型在程式碼基準上勝過教師模型 DeepSeek-R1-0528，並在 2025 年國際資訊奧林匹亞達銀牌水準。Nemotron-Labs-Sigma 是 80 億參數級的區塊式文字生成模型，從雜訊逐步修飾成文字，數學推理與程式碼上每次前向傳遞可寫出超過 16 個 token，已在 Hugging Face 開放，模型系列兩週內下載超過 4 萬次。另有 NeMo User Sim 開源框架，以模擬使用者測試 agent。實體 AI 方面介紹 Cosmos 平台與氣候模型 STRATA，並稱團隊在大會的論文、講座與工作坊合計超過 150 項。
- 備註：存檔 A11-blogs-nvidia-com-neurips-open-models.html；curl 200；日期取 JSON-LD datePublished 2026-12-07T22:09:17+00:00（頁面日期列為 December 7, 2026）；數字皆為 NVIDIA 自述。

### 6. Claude Code v2.1.345：workflows 可續跑、新增 Workforce Identity 與 Entra ID 登入、/release-notes 改名 /changelog
- 原始標題：v2.1.345
- 標題：Claude Code v2.1.345：workflows 可續跑、新增 Workforce Identity 與 Entra ID 登入、/release-notes 改名 /changelog
- URL：https://github.com/anthropics/claude-code/releases/tag/v2.1.345
- 發布日期：2026-12-10
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Claude Code 在 GitHub 發布 v2.1.345。新增項目包含：在 /workflows 按 p 可續跑失敗或被停止的工作流程；/login 新增 Vertex AI 的 Workforce Identity 與 Foundry 的 Microsoft Entra ID 登入；受管設定新增 permissions.webFetchAllowRulesSkipAsk 與 sandbox.allowManagedExcludedCommandsOnly；OpenTelemetry 增加 canonical_model 與每次請求成本。修正項目涵蓋 Node.js 18 與 20 上 npm install 裝到舊版 2.1.197，以及 MCP、plugin、subagent 與 worktree 的多項問題。變更項目有 /release-notes 改為 /changelog（舊名仍可用）；標為破壞性變更的包括受管 sandbox 設定遇到無效值時不再被忽略（自 2.1.283 起，可能限制指令或擋住啟動），另有數項 self-hosted runner 的破壞性變更。
- 備註：存檔 A01-github-com-claude-code-v2.1.345.html；curl 200；日期取頁面 datetime 2026-12-10T22:04:55Z，並與 GitHub API published_at 相符；內容取自 API body，全文很長，摘要僅擷取代表項目；H1 以 release 標題 v2.1.345 為準（頁面未另有長標題）。

### 7. VS Code 1.150：Agents 視窗支援多根工作區、重啟後續跑 agent 工作階段、除錯內容可附到聊天
- 原始標題：Visual Studio Code 1.150
- 標題：VS Code 1.150：Agents 視窗支援多根工作區、重啟後續跑 agent 工作階段、除錯內容可附到聊天
- URL：https://code.visualstudio.com/updates/v1_150
- 發布日期：2026-12-09
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：VS Code 1.150 於 12 月 9 日發布。Agents 視窗新增實驗性的多根工作區：同一個工作階段可加入多個本機資料夾與 Git 儲存庫，可建立可重複使用的命名工作區，並在 Changes 分頁依儲存庫篩選、提交與捨棄變更，也可替工作階段內每個 Git 儲存庫各建一個 worktree；AGENTS.md 與 copilot-instructions 只從預設資料夾載入，且多根工作階段僅適用本機，不含遠端主機與 Dev Containers。VS Code 因更新重啟時，仍在執行的本機 Copilot 工作階段會自動接續。遠端 agent 主機可使用自備模型金鑰（實驗性）；工作階段也可從瀏覽器或手機接續（實驗性）。另有把除錯工作階段或暫停中的偵錯項目附到聊天、可重複使用的沙盒設定檔，以及支援 SHA-256 Git 儲存庫。頁面也預告 12 月 15 日的 GitHub Copilot Day。
- 備註：存檔 A05-code-visualstudio-com-v1_150.html；curl 200；頁面日期列 Release date: December 9, 2026（JSON-LD datePublished 為網站固定的 2021-11-03，不採用）；v1.149 為 12 月 2 日、上一期已引用 v1_148，不同版本；摘要僅依頁面前半 highlights 與 Agents 節。

### 8. GitHub Copilot 推出程式化工具呼叫（公開預覽），模型可寫短 JavaScript 串接多個工具呼叫
- 原始標題：Programmatic tool calling in GitHub Copilot
- 標題：GitHub Copilot 推出程式化工具呼叫（公開預覽），模型可寫短 JavaScript 串接多個工具呼叫
- URL：https://github.blog/changelog/2026-12-10-programmatic-tool-calling-in-github-copilot/
- 發布日期：2026-12-10
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：GitHub Changelog 宣布 GitHub Copilot CLI、Copilot app、Visual Studio Code 與 Copilot SDK 的程式化工具呼叫（programmatic tool calling）進入公開預覽。模型不必在每次工具呼叫後都回到模型，而是可寫一小段 JavaScript，經 run_program 工具由 Copilot 在本機的受限 JavaScript 環境執行，用來串接相依呼叫、迴圈處理項目、過濾大量輸出並只回傳最終結果。官方說明可減少模型往返、縮減脈絡雜訊並降低可預期流程的 token 花費。程式無法在 Copilot 既有工具之外直接存取檔案系統、網路或殼層，每個程式與其呼叫的工具仍須通過既有的權限提示、hooks 與沙盒設定。此功能預設關閉，需手動啟用：CLI v1.0.123 以上、Copilot app v1.7.0 以上、VS Code v1.150.0 以上、Copilot SDK v2.0.11 以上；所有 Copilot 方案皆可用，Business 與 Enterprise 受組織政策約束。
- 備註：存檔 A06-github-blog-programmatic-tool-calling.html；curl 200；日期取 JSON-LD datePublished 2026-12-10T19:34:24.000Z；原頁 canonical 與最終網址皆為 blog.github.com；H1 取頁面 span 標題。

### 9. Kotlin 2.5.0 起 Swift export 進入 Beta，共用 Kotlin 程式碼直接輸出 Swift API
- 原始標題：Swift Export Goes Beta: A Swift API for Your Shared Kotlin Code
- 標題：Kotlin 2.5.0 起 Swift export 進入 Beta，共用 Kotlin 程式碼直接輸出 Swift API
- URL：https://blog.jetbrains.com/kotlin/2026/12/swift-export-goes-beta/
- 發布日期：2026-12-09
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：JetBrains 宣布 Swift export 自 Kotlin 2.5.0 起進入 Beta。它把 Kotlin Multiplatform 專案的共用 Kotlin 程式碼直接轉成 Swift API，中間不再經過 Objective-C 層。對 iOS 開發者而言，suspend 函式可用 try await 呼叫，Flow 可用 for try await 以 AsyncSequence 收集，密封類別可用窮舉的 switch 處理；取消 Swift 任務時 Kotlin 協程也會被取消。Beta 階段可使用 Swift 型別與可空型別（例如 Int? 對應 Int32?）、把每個匯出的 Gradle 專案匯入成獨立 Swift 模組、用 Swift 實作 Kotlin 介面並繼承開放類別。官方稱 Beta 已可用於正式環境，但泛型會被抹除、不支援 CocoaPods，並附文件、遷移指南、範例專案，另有給 AI 編碼代理的遷移 skill，可搭配免費的 Junie Lite 試用。文章鼓勵在穩定版前回饋意見。
- 備註：存檔 A07-jetbrains-swift-export-beta.html；curl 200；日期取頁面 time 標籤 datetime 2026-12-09，與 JetBrains 部落格 RSS pubDate 相符（原頁未見 JSON-LD datePublished）；H1 即原始標題。

### 10. .NET 與 .NET Framework 2026 年 12 月例行更新：.NET 10.0.16、11.0.1，.NET 8 與 9 已終止支援
- 原始標題：.NET and .NET Framework December 2026 servicing updates
- 標題：.NET 與 .NET Framework 2026 年 12 月例行更新：.NET 10.0.16、11.0.1，.NET 8 與 9 已終止支援
- URL：https://devblogs.microsoft.com/dotnet/dotnet-and-dotnet-framework-december-2026-servicing-updates/
- 發布日期：2026-12-08
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：微軟 .NET 團隊發布 2026 年 12 月 8 日的例行更新，涵蓋 .NET 10 與 .NET 11 的安全與非安全修正，文章彙整安全公告、版本說明與下載連結，並附 .NET Framework 更新資源。安全表列出 ASP.NET Core 阻斷服務、.NET 安全功能繞過、NuGet 用戶端遠端程式碼執行（僅限 .NET 10 SDK）、Microsoft QUIC 遠端程式碼執行等多項 CVE；其中部分 CVE 影響不屬共用框架的套件，例如 Microsoft.AspNetCore.Grpc.JsonTranscoding、System.Security.Cryptography.Cose、System.Net.Http.WinHttpHandler，需更新到 10.0.16 或 11.0.1 後重新建置並部署。頁面特別提醒 .NET 8 與 .NET 9 已於 2026 年 11 月 10 日終止支援，不再收到安全與其他更新，建議立即升級到 .NET 10 或 .NET 11。
- 備註：存檔 A10-devblogs-microsoft-com-dotnet-dec-servicing.html；curl 200；日期取 JSON-LD datePublished 2026-12-08T22:35:06+00:00，頁面日期列 December 8th, 2026；留言區有讀者提到 .NET Framework 的 CVE-2026-142748，屬讀者留言、非文章內容，未入摘要。

### 11. CISA 警示 ASP.NET 與 .NET Framework 重大漏洞須立即修補
- 原始標題：Critical Vulnerabilities Impacting ASP.NET and .NET Framework Require Immediate Patching
- 標題：CISA 警示 ASP.NET 與 .NET Framework 重大漏洞須立即修補
- URL：https://www.cisa.gov/news-events/alerts/2026/12/10/critical-vulnerabilities-impacting-aspnet-and-net-framework-require-immediate-patching
- 發布日期：2026-12-10
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：CISA 警示 IIS 上的 ASP.NET 與 .NET Framework 有兩個重大漏洞。CVE-2026-142748 代號 NemesIIS，是程式碼注入漏洞，未經驗證的攻擊者送出特製 HTTP 請求即可遠端執行程式碼，連預設應用程式也受影響，涵蓋 .NET Framework 3.5 與 4.6.2 至 4.8.1。CVE-2026-105519 是 IIS 路徑等價解析不當，可繞過應用程式限制並遠端執行程式碼。前者於 12 月 9 日、後者於 12 月 10 日列入 KEV。CISA 強烈呼籲套用 12 月 8 日的 .NET Framework 與 12 月 10 日的 Windows 更新並重新啟動，優先處理對外 IIS；無法立即修補時，可考慮以 WAF 規則限制存取，但這只是臨時補償性控制，不能取代修補；對外或可能曝露的 IIS 伺服器修補後輪替 ASP.NET machine key 再重啟 IIS，並檢查日誌中含編碼引號、Unicode 標點或行分隔符的異常請求。
- 備註：存檔 B06-cisa-gov-net-critical.html；curl 200；頁面無 JSON-LD，發布日取網址路徑 2026/12/10，並與同日 KEV 公告（cisa-adds-four-known-exploited-vulnerabilities-catalog）交叉；頁面標示 Last Revised 2026-12-11（更新加入 CVE-2026-105519），不是發布日。KEV 12-09 頁（B07）另列 Linux Kernel BPF Reuseport、Cisco Secure Email Gateway、F5 BIG-IP APM 等，列於淘汰候選。

### 12. 微軟 12 月修補逾 1,300 個漏洞，但 Exchange 零時差仍未修
- 原始標題：Microsoft’s December Patches Fix 1,300 Flaws but Not the Exchange Zero-Day
- 標題：微軟 12 月修補逾 1,300 個漏洞，但 Exchange 零時差仍未修
- URL：https://www.securityweek.com/microsofts-december-patches-fix-1300-flaws-but-not-the-exchange-zero-day/
- 發布日期：2026-12-08
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：SecurityWeek 整理微軟 12 月 Patch Tuesday：共修補逾 1,300 個漏洞，其中 1,329 個 CVE 屬微軟產品，Windows 佔 811 個、Office 佔 220 個，SQL Server 逾 100 個、開發工具 78 個。文中指出本次新修補的漏洞似乎都未被實際利用，但有兩個在修補前已公開：Windows Narrator 的 CVE-2026-135312，攻擊者可在實體接觸裝置時從鎖定畫面繞過登入限制；Entra Connect 的 CVE-2026-20961，可讓已驗證者提權。兩者微軟都評為較不可能被利用。文章也提到先前已遭利用的 Exchange 零時差 CVE-2026-145693 與 Azure API Management 漏洞 CVE-2026-139934，Exchange 這次沒有修補，管理者需保留微軟提供的緩解措施，直到有更新為止。
- 備註：存檔 B02-securityweek-com-dec-patches.html；curl 200；日期取 JSON-LD datePublished 2026-12-08T18:58:50Z。與 Qualys 的 Patch Tuesday 彙整（B01，datePublished 2026-12-08）對照：Qualys 寫 1,329 個漏洞、兩個遭利用，SecurityWeek 寫新修補者都未遭利用，兩者對「已遭利用」的計法不同，撰稿時只引 SecurityWeek 的說法並避免寫死計數。第三方媒體報導的總數各異（1,300 至 1,541），不採用。

### 13. HashiCorp 更新 CI 與 HCP Terraform 資安事件，少數客戶受影響且服務仍暫停
- 原始標題：HCSEC-2026-64 - Security Update Regarding HashiCorp CI Systems (Updated: December 11, 2026)
- 標題：HashiCorp 更新 CI 與 HCP Terraform 資安事件，少數客戶受影響且服務仍暫停
- URL：https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-11-2026/78844/1
- 發布日期：2026-12-07
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：HashiCorp 12 月 7 日發布 HCSEC-2026-64，說明 12 月 5 日偵測到 CI 系統惡意活動並採取遏阻措施。12 月 8 日更新指出，未發現 Signore1 簽署金鑰遭入侵或外洩，12 月 4 至 8 日也沒有未授權的成功簽署活動，已檢查的公開與私有儲存庫、Vault 版本未見發布物遭竄改。12 月 9 日再確認 HCP Terraform 環境遭未授權存取並暫停服務，自行管理與地端產品不受這次未授權存取影響；官方維護的產品版本、Terraform Providers 與 Vault Plugins 已通過完整性驗證。12 月 11 日更新表示少數客戶受影響且已個別通知，HCP Terraform 服務仍暫停。官方仍建議暫時避免自動升級、鎖定 Terraform 相依套件並使用官方散布管道。
- 備註：Codex 外部稽核改採 HashiCorp 官方公告；原始發布日為 2026-12-07，更新日為 2026-12-11。SecurityWeek 的 12 月 8 日報導改列交叉查核，不再沿用其尚未獲官方確認的簽署金鑰推測。

### 14. 政府擴大資安情資通報，2027 年起透過公協會通知企業並導入 AI 健檢
- 原始標題：政府擴大資安情資通報，2027年起透過公協會通知企業，並導入AI健檢
- 標題：政府擴大資安情資通報，2027 年起透過公協會通知企業並導入 AI 健檢
- URL：https://www.ithome.com.tw/news/181241
- 發布日期：2026-12-11
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：行政院副院長鄭麗君主持國家資通安全會報第 2 次委員會議，通過數位發展部提案：2027 年 1 月起，政府發布重要資安情資時，優先推送給各產業公協會，再由公協會轉知企業。行政院表示數發部已取得四家國際業者的先進 AI 資安檢測工具，資安署署長蔡福隆補充分別來自 Anthropic、OpenAI、Google、Microsoft，正協助各部會規畫資安健檢，並將用於檢測重要對外系統、優先掃描有急迫需求的關鍵基礎設施；2027 年資安稽核也將納入外部受攻擊面管理。2026 年稽核常見缺失包括漏洞未妥善修補、防火牆放行範圍過廣、連線與無線網路管控不足、帳號權限管理不嚴。會中也要求各部會研議推動個資蒐集最小化，數發部預計 12 月底前發布政府機關後量子密碼遷移推動策略與實務參考手冊，鄭麗君並要求各機關先盤點密碼資產。
- 備註：存檔 B21-ithome-com-tw-181241.html；curl（瀏覽器 UA）200；日期取文章頁首 class="created" 為 2026-12-11。報導內提及行政院 12 月 10 日院會要求，會議本身日期原文寫「日前」。未另行回行政院原頁核對。

### 15. Anthropic 與 OpenAI 發表聯合聲明：測試未發布模型時各自發現部分網路密碼學的數學弱點
- 原始標題：Joint statement from Anthropic and OpenAI on recent advances in cryptography
- 標題：Anthropic 與 OpenAI 發表聯合聲明：測試未發布模型時各自發現部分網路密碼學的數學弱點
- URL：https://www.anthropic.com/news/joint-statement-cryptography
- 發布日期：2026-12-05
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Anthropic 與 OpenAI 發表聯合聲明，表示近幾個月雙方研究人員在測試未發布模型時，各自發現保護網際網路的部分密碼學存在弱點；弱點在底層數學，一直都存在，不影響 NIST 的後量子標準，也不構成對大眾的立即威脅。兩家公司已即時通報美國政府，並就揭露內容與時機密切諮商，政府在 12 月 2 日的公告中提到這些發現。聲明強烈支持政府加速遷移到後量子密碼的呼籲，指出新標準依賴不同的數學原理，不具相同弱點，且這些弱點與 Anthropic 近期的格密碼論文無關。兩家公司正把自家系統的遷移從數年後提前到 2027 年上半年，關鍵系統會更早完成；同時限制這些發現的存取、加強最強模型的安全措施，不公開方法與確切發現時間，並強化商用與內部模型的防護，避免模型被用來開發針對常用密碼學的新攻擊。
- 備註：存檔 pages/A-anthropic-com-news-joint-statement-cryptography.html（A 組抓取，curl 200）；JSON-LD datePublished 2026-12-05，頁面「Published Dec 5, 2026」；H1 即原始標題。上一期 ref-11 為中央社 12 月 3 日報導 NSA 等機關的聯合聲明與科技公司共同聲明，本則為兩家公司首次說明發現者身分與自家遷移時程，屬新事實；A 組淘汰候選 E（12-02 後量子轉換聯合聲明）即上期同事件，維持淘汰。

### 16. Node.js 12 月 9 日安全性釋出：26.x、24.x、22.x 修補 17 個漏洞，4 個為高風險
- 原始標題：Wednesday, December 9, 2026 Security Releases
- 標題：Node.js 12 月 9 日安全性釋出：26.x、24.x、22.x 修補 17 個漏洞，4 個為高風險
- URL：https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
- 發布日期：2026-12-09
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Node.js 專案發布 26.x、24.x 與 22.x 三條版本線的安全性更新，修補版本為 v26.15.0、v24.24.0 與 v22.24.0。公告列出 17 個漏洞，其中 4 個為高風險：HTTP/2 以 respondWithFD() 回應檔案時串流被重設，會發生 use-after-free，讓遠端未驗證的用戶端讓伺服器當機；TLS 用戶端重新協商切換用戶端憑證後，即使未授權，authorized 仍為 true；CVE-2026-106072 的修補不完整，以方括號表示的 IPv6 位址會略過 IP SAN 比對，使 DNS 名稱憑證能驗證 IPv6 端點；帶 Proc-Type 與 DEK-Info 標頭的 PEM 公鑰會讓 OpenSSL 從 stdin 或 TTY 讀取密碼而阻塞事件迴圈。其餘 12 個中風險與 1 個低風險漏洞涵蓋 HTTP/2 記憶體上限繞過、mTLS 工作階段恢復與 SNI 信任範圍、權限模型（Permission Model）的競態與寫檔繞過等。
- 備註：存檔 pages/A09-nodejs-org-dec-security.html（A 組抓取，curl 200）；H1「Wednesday, December 9, 2026 Security Releases」；頁面日期 2026-12-09T00:00:00.000Z、Last Updated Dec 09, 2026；漏洞清單取自頁面「Security releases available」段落，計 high 4、medium 12、low 1。

### 17. TrendForce：2026 年第三季全球前十大晶圓代工營收季增 13.9%，台積電市占升至 74%
- 原始標題：Global Top Ten Foundry Revenue Rises 13.9% QoQ in 3Q26 as Advanced-Node Shipments Ramp Up and Mature-Node Price Hikes Take Effect, Says TrendForce
- 標題：TrendForce：2026 年第三季全球前十大晶圓代工營收季增 13.9%，台積電市占升至 74%
- URL：https://www.trendforce.com/presscenter/news/20261210-13349.html
- 發布日期：2026-12-10
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：TrendForce 指出，2026 年第三季全球前十大晶圓代工合計營收創下 609.4 億美元新高，季增 13.9%，動能來自新款 iPhone 與高效能運算的先進製程出貨，以及部分晶圓廠下半年調漲的晶圓價格開始反映。台積電營收季增 16.2% 至逾 467 億美元，市占擴大到 74%；三星晶圓代工因自家 HBM4 的 4 奈米邏輯基底晶粒出貨，營收季增 5.2% 至 34.3 億美元，市占 5.4%，居第二。TrendForce 預期第四季來自高效能運算客戶的訂單，會讓台積電與三星 5/4 奈米以下先進製程產能維持滿載，成熟製程稼動率也將維持高檔，8 吋晶圓產能的結構性短缺仍在。
- 備註：存檔 B17-trendforce-com-foundry-3q26.html；curl 200；日期取 JSON-LD datePublished 2026-12-10T14:30+08:00（頁面日期列同為 10 December 2026）。H1 取文章標題（頁面另有「Press Center」H1）。摘要未寫第三名以下完整排名，僅取頁面可見的數字。

### 18. TrendForce：美國加速後量子密碼轉型，將帶動網通與記憶體硬體升級
- 原始標題：Accelerated U.S. Transition to Post-Quantum Cryptography to Drive Global Networking and Memory Upgrades, Says TrendForce
- 標題：TrendForce：美國加速後量子密碼轉型，將帶動網通與記憶體硬體升級
- URL：https://www.trendforce.com/presscenter/news/20261211-13353.html
- 發布日期：2026-12-11
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TrendForce 研究指出，美國國安局加速落實 CNSA 2.0，使後量子密碼成為法規要求。依既有時程，傳統網通設備自 2026 年起須優先支援 PQC，2027 年 1 月 1 日起國家安全系統的新採購原則上須符合 CNSA 2.0，無法支援者除非獲得豁免，須在 2030 年底前汰除。部分設備可透過軟體與韌體更新支援，但硬體信任根不足或運算能力不夠的裝置可能需要更換，首波以企業級路由器、防火牆、VPN 閘道與高階交換器為主。PQC 的金鑰與簽章可能比傳統橢圓曲線大十倍以上到數十倍，會推升 DRAM 與 NOR Flash 需求，並促使晶片商整合硬體加速器與抗旁路攻擊設計。報告也點名 Cisco、Nokia、HPE 的 PQC 路由器與基地台架構。
- 備註：存檔 B19-trendforce-com-pqc-networking-memory.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T15:03+08:00。頁面分類標示為 Telecommunications，本組歸入硬體或軟硬整合。台灣 ODM 與資安廠商的商機段落未納入摘要。

### 19. 智慧手機 2027 年平均單價估創新高，出貨恐跌破 10 億支
- 原始標題：智慧手機2027年平均單價估創新高　出貨跌破10億支
- 標題：智慧手機 2027 年平均單價估創新高，出貨恐跌破 10 億支
- URL：https://www.cna.com.tw/news/afe/202612110172.aspx
- 發布日期：2026-12-11
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：中央社報導，研調機構 Omdia 估計 2026 年智慧手機平均售價將大漲 27.5%，是史上最大漲幅，2027 年預期再漲 6.7% 至 636 美元，創歷史新高；2026 年全球出貨量預估下降 13.9% 至 10.724 億支，2027 年再減 8.4% 至 9.825 億支，為 15 年來首度跌破 10 億支。Omdia 認為記憶體成本高漲加速市場轉向高價手機，蘋果與三星都已調高價格；記憶體價格可能在 2027 年初達到高峰後略為回落，2027 年上半年手機記憶體成本仍比 2026 年平均值高 18% 至 25%，處理器與電路板成本也在上揚，預期將迎來新一輪漲價潮，2028 年出貨可望恢復 2% 至 3% 的成長。
- 備註：存檔 B15-cna-com-tw-smartphone-asp.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T16:26+08:00。Omdia 原始報告未核對，數字皆為中央社轉述。

### 20. TrendForce：北美訂單帶動，2026 年第三季前五大企業級 SSD 品牌營收季增 48.2%
- 原始標題：Bolstered by North American Orders, the Combined Revenue of the Global Top Five Enterprise SSD Brands Grew by 48.2% QoQ in 3Q26, Says TrendForce
- 標題：TrendForce：北美訂單帶動，2026 年第三季前五大企業級 SSD 品牌營收季增 48.2%
- URL：https://www.trendforce.com/presscenter/news/20261207-13341.html
- 發布日期：2026-12-07
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TrendForce 指出，北美 AI 代理服務擴張推升企業級 SSD 需求，加上中國市場積極備貨與合約價季增近 20%，2026 年第三季全球前五大企業級 SSD 品牌合計營收達 556.9 億美元，季增 48.2%。三星營收季增近 34% 至 192.1 億美元，市占近 32%；SK hynix 集團含 Solidigm 季增 56.1% 至逾 134.7 億美元，市占 22.4%；美光約 116 億美元，季增 66.1% 為前五名最高，市占 19.3%。TrendForce 預期第四季 AI 代理服務需求持續，但中國市場因 GPU 供給不足、美方收緊東南亞資料中心建置規範，以及區域性的算力租賃限制，需求將明顯下滑，出貨與價格漲勢趨緩，營收成長放慢。
- 備註：存檔 B18-trendforce-com-enterprise-ssd-3q26.html；curl 200；日期取 JSON-LD datePublished 2026-12-07T15:28+08:00。Kioxia 以後的排名與數字未納入摘要。

### 21. Waymo 選用 AMD x86 嵌入式處理器，擴充自駕運算平台
- 原始標題：Waymo Selects AMD to Help Power Autonomous Driving Compute at Scale
- 標題：Waymo 選用 AMD x86 嵌入式處理器，擴充自駕運算平台
- URL：https://waymo.com/blog/2026/12/waymoxamd/
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：Waymo 與 AMD 於 2026 年 12 月 1 日宣布多年期策略合作，Waymo 選用 AMD 嵌入式運算技術（包括高效能、節能的 x86 處理器核心）支援其自駕運算平台。依新聞稿，這些晶片用於支援 Waymo 自有軟體堆疊上的感知、規劃與即時車輛控制工作負載，以因應服務擴展到更多車輛與城市。Waymo 工程副總 Satish Jeyachandran 表示，車載運算是 Waymo Driver 不可或缺的一部分；AMD 嵌入式事業部資深副總 Salil Raje 則稱自駕是實體 AI 最具變革性的應用之一。Waymo 表示其技術已支援美國 15 座城市的全自駕叫車服務，並持續擴張。原頁未揭露具體處理器型號、數量或財務條件。
- 備註：存檔 C15-waymo-com-amd-partnership.html；curl 200；日期取 JSON-LD datePublished（2026-12-01）與內文「December 1, 2026」；「原頁未揭露型號等」已用 grep 對全文確認；性質偏硬體合作，主編可決定是否轉交硬體組。

### 22. Cloudflare 因法院命令將於 2027 年 1 月 2 日自比利時撤出 1.1.1.1
- 原始標題：Cloudflare’s forced withdrawal of 1.1.1.1 from Belgium
- 標題：Cloudflare 因法院命令將於 2027 年 1 月 2 日自比利時撤出 1.1.1.1
- URL：https://blog.cloudflare.com/1111-withdrawal-from-belgium/
- 發布日期：2026-12-10
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Cloudflare 宣布，2027 年 1 月 2 日起，公共 DNS 解析器 1.1.1.1 將不再回應來自比利時地理位置 IP 的請求，仍依賴它的使用者會在沒有任何說明下無法連到網站與應用程式，因此提前公告讓用戶改用其他解析器。起因是布魯塞爾法語商業法院應權利人 DAZN 與 The 12th Player 的請求，命令 Cloudflare、Google 與 Cisco 透過各自的公共 DNS 解析器封鎖涉嫌侵權網站，並對不遵守者處每日 10 萬歐元罰款。Cloudflare 認為在公共解析器封鎖網站既無效又極不成比例，要做到需對服務做根本性改動，已就原命令提起上訴，文中也提到 Quad9 最近已退出法國。
- 備註：存檔 B10-blog-cloudflare-com-1111-belgium.html；curl 200；日期取 JSON-LD datePublished 2026-12-10T10:00Z。iThome（181219）亦有報導，未採用。後文的技術與替代方案段落未全數納入摘要。

### 23. Cloudflare 在期限前升級網域加密：P-256 CA 即將遭瀏覽器拒絕
- 原始標題：Ahead of the deadline: How Cloudflare is upgrading your domain's cryptography
- 標題：Cloudflare 在期限前升級網域加密：P-256 CA 即將遭瀏覽器拒絕
- URL：https://blog.cloudflare.com/pq-your-domain/
- 發布日期：2026-12-11
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Cloudflare 說明因應後量子密碼與 P-256 憑證期限的做法。背景是 12 月 2 日美國政府呼籲加速轉向後量子密碼，Chrome 將於 2027 年 3 月 15 日拒絕鏈中含 P-256 CA 金鑰的憑證，Windows 更早，於 2027 年 2 月 23 日起不再信任，Edge 為 3 月 15 日。Cloudflare 會在 2027 年 1 月 15 日前重發由其管理的訪客端憑證，客戶無須動作；自行上傳憑證者可能要在 2 月 23 日前更換。文中指出訪客到 Cloudflare 的連線早已預設支援後量子加密，瀏覽器流量超過 70% 使用；至原站的連線自 2026 年 6 月起完整支援，但多數往原站的流量尚未支援，可用後量子 Cloudflare Tunnel 保護舊原站。過渡期建議把 P-256 CA 換成 P-384，但 P-384 並非後量子。
- 備註：存檔 B11-blog-cloudflare-com-pq-your-domain.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T15:59Z。上期已引用同站 Project Quantum Leap（2026-12-03），本篇為不同事件與操作指引。原頁宣稱 Apple 同樣將拒絕 P-256 CA，摘要未重述；各瀏覽器公告原文未核對。

### 24. AWS Network Load Balancer 支援 QUIC Connection ID 加密
- 原始標題：AWS Network Load Balancer now supports QUIC Connection ID Encryption
- 標題：AWS Network Load Balancer 支援 QUIC Connection ID 加密
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/nlb-supports-quic-cid-encryption/
- 發布日期：2026-12-11
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：AWS 宣布 Network Load Balancer 支援 QUIC Connection ID 加密，保護 QUIC Connection ID 中攜帶的路由資訊，避免外部觀察者追蹤連線或推測後端基礎設施。啟用後 NLB 會產生加密金鑰並存放在由 ELB 管理的 AWS Secrets Manager 祕密中，後端目標依 IETF QUIC-LB 規格加密 Connection ID，只有 NLB 能解出維持工作階段黏著所需的路由資訊，網路上的觀察者只會看到不透明的值。金鑰預設每 7 天自動輪替，可調整排程或手動輪替，最多同時有六把金鑰有效。目標可透過 Secrets Manager API、Secrets Manager Agent、EKS Secrets Store CSI Driver 或快取函式庫取得金鑰。建立 target group 時啟用，不另收費，涵蓋 NLB 支援 QUIC 的所有商業、GovCloud 與中國區域。
- 備註：存檔 B26-aws-amazon-com-nlb-quic-cid.html；curl 200；頁面 JSON-LD（NewsArticle）無 datePublished，日期取頁面日期列「Posted on: Dec 11, 2026」，並與 What's New RSS 該條目日期（11 Dec 2026）一致。標準 Secrets Manager 費用另計，原頁有寫。

### 25. 德州電網營運商審查後取消 18 項資料中心專案資格
- 原始標題：德州電網營運商審查後　取消18項資料中心專案資格
- 標題：德州電網營運商審查後取消 18 項資料中心專案資格
- URL：https://www.cna.com.tw/news/ait/202612110046.aspx
- 發布日期：2026-12-11
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：中央社綜合外電報導，德州電力可靠度委員會（ERCOT）表示，經審查後取消 18 項申請接入德州電網的資料中心專案資格。路透社報導，此舉的背景是大型伺服器機房導致電力需求與電價飆升，並引發環境衝擊疑慮與政治反彈。這些專案因未能符合場地控制權、財務承諾、設備採購及合約安排等查核標準，在「第零批次」中遭取消資格，未來仍可透過後續批次重新申請併網；合計用電量原本將達 11,237 百萬瓦，足以供應數百萬戶家庭。德州州長艾波特今年曾暫停核發新的資料中心許可，以等待針對電力需求、用水量與社區影響的審查結果，德州公用事業委員會將於 12 月 17 日的公開會議討論審查結果。
- 備註：存檔 B14-cna-com-tw-texas-ercot-datacenter.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T10:16+08:00（內文為 10 日美國時間）。報導轉述自路透社，原始路透報導未核對。

### 26. AWS Cloud WAN 支援政策試運行（Policy Dry Run）
- 原始標題：AWS Cloud WAN now supports Policy Dry Run
- 標題：AWS Cloud WAN 支援政策試運行（Policy Dry Run）
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/aws-cloud-wan-policy-dry-run/
- 發布日期：2026-12-02
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：AWS 宣布 Cloud WAN 支援 Policy Dry Run，讓網路管理者在核心網路政策變更上線前先預覽影響。Dry Run 會把新政策版本將產生的路由，與目前生效的路由逐一比對，涵蓋每個區段、網路功能群組與邊緣位置，並把每條路由標示為新增、移除、修改或未變，同時標出重疊路由。若要取得全網路的影響摘要，可接入 AWS Ops Agent for networking，依區段列出變動的區域、連接（attachment）與路由，也能向 Network Agent 詢問最近一次試運行的細節。Dry Run 為唯讀，不會改變流量轉送，也不會阻擋部署；核心網路擁有者可在任何待部署的政策版本上透過 AWS 主控台、CLI 或 SDK 執行，所有提供 Cloud WAN 的區域皆可使用。
- 備註：存檔 B27-aws-amazon-com-cloud-wan-dry-run.html；curl 200；頁面 JSON-LD（NewsArticle）無 datePublished，日期取頁面日期列「Posted on: Dec 2, 2026」，與 What's New RSS（02 Dec 2026）一致。權重較低，主編可視名額取捨。

### 27. SEC 提案修正券商財務責任規則，納入加密資產與代幣化證券
- 原始標題：SEC Proposes Amendments to Broker-Dealer Financial Responsibility Requirements for Crypto Assets
- 標題：SEC 提案修正券商財務責任規則，納入加密資產與代幣化證券
- URL：https://www.sec.gov/newsroom/press-releases/2026-126-sec-proposes-amendments-broker-dealer-financial-responsibility-requirements-crypto-assets
- 發布日期：2026-12-08
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：美國證券交易委員會（SEC）於 2026 年 12 月 8 日提案，修正既有券商財務責任規則並新增一條規則，明確規範這些規則如何適用於代幣化證券與非證券類加密資產。提案涵蓋淨資本、客戶保護、帳簿紀錄、申報、通知與證券清點等規則，並新設專門針對非證券類加密資產的客戶保護規則。內容包括支付型穩定幣、代幣化證券與非證券類加密資產的淨資本折減（haircut）要求，也釐清券商保管客戶代幣化證券的條件，並為客戶的非證券類加密資產及相關資金訂定類似要求。SEC 主席 Atkins 表示，提案讓券商有清楚的路徑可保管非證券類加密資產。公開意見期間為提案公布於聯邦公報後 60 天。
- 備註：存檔 C02-sec-gov-bd-crypto-financial-responsibility.html；curl 200（宣告式 UA）；頁面無 JSON-LD，日期取自新聞稿內文「Dec. 8, 2026」與 RSS pubDate（Tue, 08 Dec 2026）；摘要僅用原頁內容。

### 28. ECB 艾爾德森演說：AI 時代的銀行韌性與密碼學新興風險
- 原始標題：Bank resilience in the age of AI and emerging risks to cryptography
- 標題：ECB 艾爾德森演說：AI 時代的銀行韌性與密碼學新興風險
- URL：https://www.bankingsupervision.europa.eu/press/speeches/date/2026/html/ssm.sp261209~f9285d8a10.en.html
- 發布日期：2026-12-09
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：歐洲央行（ECB）監理委員會副主席艾爾德森（Frank Elderson）於 2026 年 12 月 9 日在 Grand Continent Summit 發表開場演說。他指出受監理銀行中有 85% 使用生成式 AI，2024 年為 45%；64% 以 AI 防範詐欺與網路犯罪。他並說明 ECB 將於 2027 年針對資料中心放貸（聚焦對超大規模業者的曝險）進行專項深入檢查與實地查核。演說提到，重要銀行依 DORA 通報的重大事件中約 40% 源自第三方供應商，並以 10 月 Google Cloud 與 11 月 Microsoft 的中斷為例。在密碼學方面，他呼籲銀行盤點密碼依賴、制定後量子密碼（PQC）轉換路線圖，並提升密碼敏捷性（cryptography agility）。他也提到有早期跡象顯示先進 AI 模型可能成為攻擊密碼標準的工具，但尚未有實際突破獲得證實。
- 備註：存檔 C03-ecb-europa-eu-elderson-ai-cryptography.html；curl 200；原頁 H1 前有已註解的「Search Results」，標題取演說題目；日期取 meta article:published_time（2026-12-09）；網址為 bankingsupervision.europa.eu（ECB 銀行監理網站），ECB 主站 RSS 亦列出同日演說；摘要僅用原頁內容。

### 29. 因應近期金融資安事件，金管會督促業者加速檢視防護並加快應變步調
- 原始標題：因應近期金融資安事件，金管會督促業者加速檢視防護並加快應變步調
- 標題：因應近期金融資安事件，金管會督促業者加速檢視防護並加快應變步調
- URL：https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612070004&dtable=News
- 發布日期：2026-12-07
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：金管會於 2026 年 12 月 7 日表示，近期國內發生網路銀行客戶帳戶遭異常轉帳或盜轉，以及壽險公司電子保單下載與行動投保建議書系統遭未經授權存取、客戶個資外洩等事件。金管會督促金融機構以對外且可接觸個資或資金的系統為優先，檢視四項重點：對外曝險（已遭利用的重大漏洞，尤其防火牆、VPN 等邊界設備，須修補）、管理介面與非人類身分（服務帳號、API 金鑰須盤點造冊並最小授權、不得共用或明文儲存）、身分驗證流程與個資查詢管控，以及縮短應變決策時效。配套措施包括預計明年第 1 季底讓網銀與行動銀行非約定轉帳的簡訊 OTP 逐步退場、與 F-ISAC 評估導入 AI 代理技術的弱點檢測工具，並將資安列為 116 年度金融檢查重點。
- 備註：存檔 C04-fsc-gov-tw-fin-security-incidents.html；curl 200；頁面無 JSON-LD，日期取內文日期列「2026-12-07」，與列表頁 dataserno 202612070004 一致，頁尾「更新日期」不當作發布日；與上一期 ref 26（11-26 金融業資安防護強化措施）為同一政策的後續，事件不同。

### 30. 金管會將預告修正跨境電子支付辦法，擴大以間接連方式從事跨境代理收付的申請主體
- 原始標題：預告「與境外機構合作或協助境外機構於我國境內從事電子支付機構業務相關行為管理辦法」修正草案
- 標題：金管會將預告修正跨境電子支付辦法，擴大以間接連方式從事跨境代理收付的申請主體
- URL：https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612080001&dtable=News
- 發布日期：2026-12-08
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：金管會於 2026 年 12 月 8 日表示將於近日預告「與境外機構合作或協助境外機構於我國境內從事電子支付機構業務相關行為管理辦法」修正草案。因財金公司推動的掃碼支付共通標準規格 TWQR 成效良好，支援業者涵蓋銀行、電子支付機構、中華郵政、全國農業金庫及基層金融機構，修法為便利國人跨境多元數位支付。三大重點：一、擴大申請主體，銀行、電支機構、中華郵政、農業金庫與基層金融機構均可申請透過境內帳務清算機構以間接連方式從事跨境網路及實體通路代理收付，並簡化申辦；二、刪除資料處理服務業者相關規定，因迄今無申請案；三、規定經核准機構及境內帳務清算機構須加入電子支付商業同業公會。各界意見期為公告翌日起 60 日。
- 備註：存檔 C05-fsc-gov-tw-twqr-cross-border-epayment.html；curl 200；頁面無 JSON-LD，日期取內文日期列「2026-12-08」，與列表頁 dataserno 202612080001 一致。

### 31. 國內逾 7 成藥品完成國際標準編碼，衛福部舉辦 RxNorm Taiwan 2026 國際研討會
- 原始標題：國內逾7成藥品完成國際標準編碼提升用藥安全 「RxNorm Taiwan 2026國際研討會」交流實務經驗助應用
- 標題：國內逾 7 成藥品完成國際標準編碼，衛福部舉辦 RxNorm Taiwan 2026 國際研討會
- URL：https://www.mohw.gov.tw/cp-16-88723-1.html
- 發布日期：2026-12-07
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：衛福部於 2026 年 12 月 7 日舉行「RxNorm Taiwan 2026 國際研討會」。國內自 2025 年推動 RxNorm 藥物編碼標準，87,741 項藥品已有 63,471 項完成編碼對應，對應率 72.33%，有助強化檢核機制、降低多重用藥與藥物交互作用風險。衛福部資訊處表示，資料標準化是智慧醫療與精準醫療的核心基礎，已引導多家醫療機構導入 FHIR 國際資料交換標準與 RxNorm。RxNorm 把藥品資訊拆成電腦可理解的結構化元素，處方資料得以成為可供 AI 快速運用的 AI ready 資料，並可對接 Micromedex、First Databank 等國際藥物知識庫。尚未對應者多為國內特有或 RxNorm 未收錄藥品，下一階段將建立臺灣延伸編碼（Taiwan Extension），期盼達成 100% 對應並建置臨床決策支援系統（CDSS）。
- 備註：存檔 C06-mohw-gov-tw-rxnorm-taiwan-2026.html；curl 200；原頁 H1 為站台 LOGO，原始標題取頁面主標題；日期取頁面「建檔日期：115-12-07」（更新時間 115-12-08），與 RSS pubDate 一致；摘要僅用原頁內容。

### 32. MIT 研究：AI 感測器可從睡眠呼吸判斷是否正在服用抗憂鬱藥
- 原始標題：An AI sensor can tell from thin air when someone is taking an antidepressant
- 標題：MIT 研究：AI 感測器可從睡眠呼吸判斷是否正在服用抗憂鬱藥
- URL：https://news.mit.edu/2026/ai-sensor-can-tell-when-someone-takes-an-antidepressant-1209
- 發布日期：2026-12-09
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：MIT CSAIL 研究團隊開發 AI 模型，可從單晚睡眠呼吸判斷是否服用抗憂鬱藥，論文於 12 月 1 日發表在 Nature Biomedical Engineering。系統以臥室內的非接觸式無線電波感測器記錄胸部起伏，不需病人記錄或操作 App。模型先學會由呼吸重建腦電（EEG）活動，再由第二個元件偵測用藥徵象。團隊以六個資料集、20,552 人、62,606 晚的睡眠資料測試，其中約 1,800 人服用抗憂鬱藥；給一晚有用藥、一晚沒有的兩筆睡眠資料，模型正確區分的比例約 84%，在訓練時未見過的資料集上為 87%。對 SSRI 約 90%、SNRI 約 95%，對非典型藥物如 bupropion 最低；模型不受苯二氮平類、抗精神病藥、睡眠呼吸中止或體重影響，在部分參與者每晚監測一年以上的居家資料集中，模型追蹤到用藥變化。
- 備註：存檔 C07-news-mit-edu-ai-sensor-antidepressant.html；curl 200；日期取頁面「Publication Date: December 9, 2026」與 MIT RSS pubDate；原頁無 JSON-LD datePublished；論文發表日 12-01 為原頁敘述。

### 33. FDA 公告 Luna G3 正壓呼吸器韌體更正：除錯程式碼於極端條件下觸發而關機
- 原始標題：Positive Airway Pressure Device Correction: BMC Medical and React Health Update Firmware for Luna G3 APAP Devices
- 標題：FDA 公告 Luna G3 正壓呼吸器韌體更正：除錯程式碼於極端條件下觸發而關機
- URL：http://www.fda.gov/medical-devices/medical-device-recalls-and-early-alerts/positive-airway-pressure-device-correction-bmc-medical-and-react-health-update-firmware-luna-g3-apap
- 發布日期：2026-12-07
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：美國 FDA 於 2026 年 12 月 7 日公告 BMC Medical 與 React Health 的 Luna G3 APAP（型號 LG3600）韌體更正，並將其列為最嚴重等級。受影響韌體為 G3-2.00.76（設定檔 G3 A20-31.cfg），內含一段除錯程式碼（debug code）；當裝置同時處於高壓力、高呼吸速率與高尖峰流量三種極端條件時，除錯碼會被觸發，使裝置顯示「Error」並關機。BMC 於 2026 年 7 月 15 日追溯通報，涉及美國 20,160 台，其韌體已於 2024 年 10 至 12 月在進口商倉庫升級至 G3-2.00.77，但最多 196 台無法確認是否完成升級。確認為 G3-2.00.77 者無須處理，未確認者須更換；患者在取得替換機前應持續依處方使用，使用者可用序號查詢狀態。
- 備註：存檔 C09-fda-gov-luna-g3-firmware.html；curl 200（宣告式 UA）；日期取原頁 JSON-LD datePublished 與 article:published_time（Mon, 12/07/2026 - 12:12）；摘要僅用原頁內容；網址為 FDA RSS 所列 http 版本。

### 34. Qure.ai 取得兩項 FDA 510(k)：qCT Lung 與 qCT CAC 胸腔 CT AI
- 原始標題：Qure.ai Adds Two FDA Clearances, Making Its Platform the Industry’s Most Comprehensive AI for Chest Care
- 標題：Qure.ai 取得兩項 FDA 510(k)：qCT Lung 與 qCT CAC 胸腔 CT AI
- URL：https://www.biospace.com/press-releases/qure-ai-adds-two-fda-clearances-making-its-platform-the-industrys-most-comprehensive-ai-for-chest-care
- 發布日期：2026-11-30
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：Qure.ai 於 2026 年 11 月 30 日（PRNewswire 新聞稿）宣布 qCT Lung 與 qCT CAC 取得美國 FDA 510(k) 許可，使其 FDA 許可涵蓋的判讀項目（findings）超過 40 項。qCT Lung 同時許可偵測與診斷（CADe/CADx），單一許可決定涵蓋 10 項發現，可協助偵測 4 至 30 毫米的肺結節，依質地、毛刺與鈣化加以特徵化，並量化體積與直徑。qCT CAC 可在專用心臟掃描或一般胸部 CT 上計算冠狀動脈鈣化分數，分為四個風險群並顯示各主要動脈的鈣化量。兩項分析皆有 Medicare 醫院門診給付途徑，肺結節分析可用 CPT 碼 0721T 與 0722T，鈣化分析用 HCPCS 碼 G0680（須符合適用的計費、給付與編碼規定）。公司表示結合電腦視覺、大型語言模型與 AI 代理，並透過 qTrack 協調後續追蹤，產品將於 RSNA 2026 展出。
- 備註：存檔 C16-biospace-com-qure-ai-two-fda-clearances.html；curl 200；頁面內文日期列為 November 30, 2026，meta datePublished 為 2026-12-01T01:50 UTC，兩者皆在窗內，採內文日期；屬廠商新聞稿轉載（BioSpace 刊登 PRNewswire）。Codex 外部稽核回查 FDA 510(k) 資料庫：qCT Lung 為 K261517、決定日 2026-09-14；qCT-CAC 為 K262558、決定日 2026-11-20。兩項許可均早於 11 月 30 日公司公告，參考資料日期仍採新聞稿發布日。

### 35. MIT 與 Kaiser Permanente 研究：AI 預測妊娠併發症仍不足，血壓監測可提升預測力
- 原始標題：Could AI be used to predict pregnancy complications?
- 標題：MIT 與 Kaiser Permanente 研究：AI 預測妊娠併發症仍不足，血壓監測可提升預測力
- URL：https://news.mit.edu/2026/could-ai-be-used-predict-pregnancy-complications-1203
- 發布日期：2026-12-03
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：MIT Jameel Clinic 與 Kaiser Permanente Northern California 的研究團隊，於 Nature Communications Health 發表開放取用論文，檢視 AI 能否利用就診時例行蒐集的資料預測妊娠併發症。團隊先回顧逾 800 篇相關機器學習論文，發現既有研究常需特殊資料或嚴格納入條件，泛化能力不佳，且許多並非預測未來併發症。研究以逾 40 萬次妊娠、十年的資料訓練模型，並以 NIH All of Us 的較小資料集驗證，涵蓋子癇前症、妊娠高血壓、妊娠糖尿病、早產、死產、胎盤早剝與小於胎齡兒七類風險。第一作者表示，妊娠糖尿病、子癇前症與妊娠高血壓的預測可能具臨床影響且經濟上可行。作者群另發現規律血壓監測可顯著提升預測力。MIT News 報導指出此早期模型尚未可用於診間，Ghassemi 希望下一輪研究可納入院內臨床試驗。
- 備註：存檔 C08-news-mit-edu-ai-pregnancy-complications.html；curl 200；日期取頁面「Publication Date: December 3, 2026」與 MIT RSS pubDate；原頁無 JSON-LD datePublished。

### 36. Swiss Re 發表第三份 Waymo 安全研究：2.2 億英里全自駕里程，傷害賠案少約 20 倍
- 原始標題：Over 220 Million Miles Later: New Swiss Re Study Shows Waymo’s Safety Advantage Sharpened at Commercial Scale
- 標題：Swiss Re 發表第三份 Waymo 安全研究：2.2 億英里全自駕里程，傷害賠案少約 20 倍
- URL：https://waymo.com/blog/2026/12/swissre220milestudy/
- 發布日期：2026-12-10
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Swiss Re 於 2026 年 12 月 10 日發表第三份、也是規模最大的 Waymo 獨立安全研究，Waymo 在官方部落格說明，分析 2019 年 1 月至 2026 年 3 月間，在亞特蘭大、奧斯汀、洛杉磯、鳳凰城與舊金山灣區共 2.207 億英里完全自駕里程的第三方責任險理賠資料。與相同郵遞區號的一般人類駕駛相比，Waymo Driver 的人身傷害責任理賠少 95.2%（20.8 倍），財損責任理賠少 93.7%（15.9 倍）。即使對照 2020 年款以上、配備 ADAS 的車輛，或最低風險的人類族群，仍維持 90% 以上優勢。Waymo 說明這些里程全為市區街道，因此是保守的下限。另外，Waymo 自家安全資料中心顯示截至 2026 年 6 月逾 2.7 億無人駕駛里程，任何傷害事故少 82%。
- 備註：存檔 C13-waymo-com-swissre-220-million-miles.html；curl 200；日期取 JSON-LD datePublished（2026-12-10）與內文「December 10, 2026」；為 Waymo 自述並引用 Swiss Re 研究，Swiss Re 白皮書本檔未另抓；摘要僅用原頁內容。

### 37. Wing 與 DoorDash 擴大合作：2027 年於 10 個美國都會區、50 個社區提供無人機配送
- 原始標題：Wing and DoorDash ramp up as drone delivery goes mainstream
- 標題：Wing 與 DoorDash 擴大合作：2027 年於 10 個美國都會區、50 個社區提供無人機配送
- URL：https://techcrunch.com/2026/12/07/wing-and-doordash-ramp-up-as-drone-delivery-goes-mainstream/
- 發布日期：2026-12-07
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TechCrunch 於 2026 年 12 月 7 日報導，Alphabet 旗下 Wing 與 DoorDash 宣布 2027 年在 10 個美國主要都會區的 50 個社區提供無人機配送。其中七個為新增都會區，包括休士頓、辛辛那提、底特律、堪薩斯城、奧蘭多、鳳凰城與費城，與現有的達拉斯－沃斯堡、亞特蘭大與夏洛特合計。報導指出，無人機配送正從試辦走向主流，Amazon 擴大 Prime Air，Wing 與 Zipline 為沃爾瑪建置配送網路，Uber 與 Zipline 的目標則是 2029 年底前達到每日 100 萬件配送。DoorDash 取得 FAA Part 135 航空業者認證後，今年推出 DoorDash Air，但自家無人機仍需 FAA 超視距（BVLOS）核准，目前仰賴 Flytrex 與 Wing 等夥伴；Wing、Amazon 與 Zipline 已取得。部分社區居民（尤其是 Amazon 營運據點附近）抱怨噪音，並提出隱私與安全疑慮。
- 備註：存檔 C11-techcrunch-com-wing-doordash-drone.html；curl 200；日期取 JSON-LD datePublished（2026-12-07T18:39:09+00:00）；摘要僅用原頁內容。

### 38. FAA 錯過國會期限，Part 108 超視距無人機最終規則仍在審查
- 原始標題：FAA Misses Congressional Deadline for Part 108 Rule
- 標題：FAA 錯過國會期限，Part 108 超視距無人機最終規則仍在審查
- URL：https://avweb.com/aviation-news/faa-misses-congressional-part-108-deadline/
- 發布日期：2026-12-08
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：AVweb 於 2026 年 12 月 8 日報導，FAA 錯過 12 月 7 日（週一）的法定期限，未發布規範例行超視距（BVLOS）無人機操作的 Part 108 最終規則。該規則自 7 月 10 日起在資訊與法規事務辦公室（OIRA）審查，至週二上午仍在審查中。依《2024 年 FAA 重新授權法》第 930 條，FAA 在公布草案後有 16 個月可定案；2025 年 8 月公布草案時已比原期限晚近 11 個月，這是第二次錯過期限。無人載具系統國際協會（AUVSI）呼籲一併公布 Part 108 與規範第三方服務提供者的 Part 146，並處理既有豁免持有者的過渡。AOPA反對讓無人機在特定情況下對未以 ADS-B Out 等設備廣播位置的有人航空器享有路權，要求先發布補充草案。
- 備註：存檔 C12-avweb-com-faa-misses-part-108-deadline.html；curl 200；日期取 JSON-LD datePublished（2026-12-08T10:15:04-05:00）；FAA 官網擋抓取（403），改用航空專業媒體 AVweb；摘要僅用原頁內容。

### 39. Waymo 擴大德州與佛州五個都會區服務範圍，新增逾 230 平方英里
- 原始標題：From the road — December 8, 2026
- 標題：Waymo 擴大德州與佛州五個都會區服務範圍，新增逾 230 平方英里
- URL：https://waymo.com/blog/shorts/holidays-expansion-26/
- 發布日期：2026-12-08
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：Waymo 於 2026 年 12 月 8 日在官方部落格宣布，在德州與佛羅里達州的五個都會區擴大完全自駕叫車服務範圍，新增超過 230 平方英里的服務範圍。達拉斯往北擴展；休士頓新增市中心以東與 The Heights 內的更多區域；邁阿密向西延伸並加入更多 Doral 地區；奧蘭多往西與往南；坦帕的服務區南北幾乎加倍，涵蓋從 Ballast Point 到 Uptown。文中另提到，拉斯維加斯上個月已加入北區的地標，如市中心、Fremont Street 與 Arts District。Waymo 建議使用者查看 App 或更新後的服務範圍地圖。
- 備註：存檔 C14-waymo-com-from-the-road-dec-8.html；curl 200；日期取 JSON-LD datePublished（2026-12-08）與內文「December 8, 2026」；與上一期 ref 38（11-22 灣區天候暫停）為不同事件；新增 230 平方英里的數字為原頁所載，Robotaxi Tracker 的 61% 比例為搜尋結果摘要，未收入摘要。

### 40. 三菱電機 Building Solutions 發表建築設備與服務機器人連動套裝服務，2027 年 4 月在四地區上市
- 原始標題：ビル設備とロボットの連携をパッケージ化、タイなど海外4地域で展開へ　三菱電機ビルソリューションズ
- 標題：三菱電機 Building Solutions 發表建築設備與服務機器人連動套裝服務，2027 年 4 月在四地區上市
- URL：https://built.itmedia.co.jp/bt/articles/2612/08/news086.html
- 發布日期：2026-12-08
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：三菱電機ビルソリューションズ於 2026 年 12 月 3 日發表海外市場用服務「Building-Robot Integration Service」，將服務機器人與電梯、門禁管理系統、數位看板等建築設備串接，預定 2027 年 4 月在馬來西亞、新加坡、泰國與台灣上市。服務支援多家廠商的機器人，把已驗證的電梯連動架構標準化，藉此縮短導入時間與成本；機器人可自動呼叫電梯、通過安全閘門，並在看板顯示乘梯狀態。部署可選地端或雲端，需搭配該公司的控制介面單元 OBU。馬來西亞的 Menara Chin Hin 已於 2026 年 9 月先行導入機器人與電梯連動系統（採新服務的標準構成）。2027 年度內預計加入與 BMS（建築管理系統）連動的機器人監控功能，未來朝機器人管制方向發展。
- 備註：存檔 D02-built-itmedia-co-jp-2612-08-news086.html；curl 200（Shift_JIS 已轉 UTF-8）；日期取 JSON-LD datePublished 2026-12-08T18:00+09:00，三菱發表日為 12-03，ITmedia 報導晚於原始發表；原頁寫「台灣」為上市地區之一

### 41. 大成建設開發自走式給水機器人「みずまる」，與電梯、安全閘門連動為多樓層室內植栽全自動給水
- 原始標題：大成建設、自走ロボットで屋内植栽に全自動給水　エレベーターやセキュリティゲートと連携し複数階に対応
- 標題：大成建設開發自走式給水機器人「みずまる」，與電梯、安全閘門連動為多樓層室內植栽全自動給水
- URL：https://built.itmedia.co.jp/bt/articles/2612/08/news057.html
- 發布日期：2026-12-08
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：大成建設於 2026 年 12 月 7 日發表自走式給水機器人「みずまる」，會依預設路線與給水排程在建築內自主巡行，以機械手臂接上取水點與植栽專用接頭，自動完成取水、搬運到給水的整段流程，不需為每處植栽另鋪給排水管，也提高植栽配置的彈性。管理系統可即時掌握行駛與給水狀態，並調整排程與給水量。在與相愛學園共同事業的複合設施「yui-note honmachi」中，機器人透過該公司的機器人整合管制平台 RoboHUB 與電梯、安全閘門連動，為 10 至 25 樓電梯廳與 17 樓共享辦公室的植栽給水。大成建設後續將擴大適用設施，並強化與建築設備的連動。
- 備註：存檔 D03-built-itmedia-co-jp-2612-08-news057.html；curl 200（Shift_JIS 已轉 UTF-8）；日期取 JSON-LD datePublished 2026-12-08T11:00+09:00，大成發表日為 12-07

### 42. 竹中土木與 Cluster 以數位孿生重現施工狀態、3DGS 重建現場周邊，讓作業人員戴 VR 設備進行危險預知活動
- 原始標題：竹中土木、デジタルツインで「見ながら考えるKY活動」　3DGSで現場周辺も写実的に再現
- 標題：竹中土木與 Cluster 以數位孿生重現施工狀態、3DGS 重建現場周邊，讓作業人員戴 VR 設備進行危險預知活動
- URL：https://built.itmedia.co.jp/bt/articles/2612/04/news068.html
- 發布日期：2026-12-04
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：竹中土木於 12 月 3 日發表，與 Cluster 共同在大阪府守口市的高規格堤防整備工程施工現場，實施以數位孿生重現當日施工狀態的新型 KY（危險預知）活動。作業人員在朝會後戴上 VR 頭戴裝置進入元宇宙空間，對照重機與車輛的位置、高低差，自行找出危險要因並討論對策，系統不會直接給出標準答案。周邊環境採用 3D Gaussian Splatting（3DGS）從照片與影像重建，近乎實景。報導指出，能具體看出吊運大型砌塊時的指揮者站位等傳統 KY 難以呈現的風險，也能從道路側檢視圍籬設置是否妥當。兩家公司今後希望把應用擴大到施工順序確認與施工計畫共享。
- 備註：存檔 D04-built-itmedia-co-jp-2612-04-news068.html；curl 200（Shift_JIS 已轉 UTF-8）；日期取 JSON-LD datePublished 2026-12-04T11:00+09:00，發表日為 12-03

### 43. 內政部國土署代辦華山司法園區動土，規劃取得黃金級綠建築、銅級智慧建築標章與能效 1+ 級
- 原始標題：內政部專業代辦華山司法園區今動土！ 融合歷史與生態的綠建築 預計122年完工
- 標題：內政部國土署代辦華山司法園區動土，規劃取得黃金級綠建築、銅級智慧建築標章與能效 1+ 級
- URL：https://www.moi.gov.tw/News_Content.aspx?n=4&s=343848
- 發布日期：2026-12-11
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：內政部國土管理署副署長蔡亦強於 12 月 11 日出席「臺灣高等法院及臺灣臺北地方法院遷建華山司法園區新建工程」動土祈福典禮。工程由國土署北區工程分署專業代辦，總經費 195 億 4,776 萬元，預計民國 122 年 6 月完工。建物規劃地下 5 層、地上 19 層，目標取得黃金級綠建築標章、銅級智慧建築標章與建築能效標示第 1+ 級，兼顧節能、舒適與智慧管理。基地內受保護樹木會移植復育，華山貨運站歷史建築與櫛型月臺則以修復再利用方式保存，讓新建築與自然景觀、歷史紋理融合。
- 備註：存檔 D06-moi-gov-tw-huashan-judicial-park.html；curl 200；日期取頁面「發布日期：115-12-11 11:15」（民國 115 年即 2026 年）；為內政部一手新聞稿，內容偏政策與工程，技術細節有限

### 44. 中華文化總會「創新辦桌」第 5 集：黃翊談程式設計自學與人機共舞的表演藝術創作
- 原始標題：「創新辦桌」新集數上線　黃翊人機共舞跨域創作
- 標題：中華文化總會「創新辦桌」第 5 集：黃翊談程式設計自學與人機共舞的表演藝術創作
- URL：https://www.cna.com.tw/news/acul/202612100233.aspx
- 發布日期：2026-12-10
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：文化總會與台灣證券交易所創新板合作的影像企劃「創新辦桌」，於 12 月 10 日推出第 5 集，主角是「黃翊工作室＋」創辦人黃翊。影片回顧他從小自學程式設計，為了實現與機器人共舞的構想，主動邀請機器人公司參與創作競賽，取得資源後完成作品。黃翊提到曾在舞台上忘記舞步，選擇把手交給機器人帶領完成演出，使他把機器人視為可信賴的夥伴。文總指出，該團隊曾在 TED 年度大會擔任開幕演出，並四度入選國際表演藝術協會（ISPA）年度最受矚目十大新作，是台灣唯一四度入選的團隊。內容在文總與證交所的 Facebook、YouTube、Instagram 上線。
- 備註：存檔 D07-cna-com-tw-acul-202612100233.html；curl 200；日期取 JSON-LD datePublished 2026-12-10T17:14+08:00；內容為文總提供的影像企劃新聞稿，偏人物專訪，技術細節有限

### 45. 文化部公布「表演藝術國際經紀合作補助」，最長支持三年並規劃跨國法務與合約課程
- 原始標題：擴大表演藝術全球影響力  文化部推國際經紀合作補助
- 標題：文化部公布「表演藝術國際經紀合作補助」，最長支持三年並規劃跨國法務與合約課程
- URL：https://www.cna.com.tw/news/acul/202612070069.aspx
- 發布日期：2026-12-07
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：文化部於 12 月 7 日公布全新「表演藝術國際經紀合作補助」，自即日起收件。補助對象為已有或正規劃尋找國際經紀夥伴的個人或團體，需提出國際市場拓展計畫與預期目標，補助最長三年，費用涵蓋經紀服務費、行銷製作費、國際差旅費與節目推介、試演費。文化部指出，滯留島舞蹈劇場與河床劇團今年入選 2026 年 ISPA 年會「新作提案」單元。文化部將在 2027 年春天兩廳院「Taiwan Week」邀請具國際經紀專業的外賓來台參與論壇分享經驗，並預計下半年（原文未標年份）委託專業機構推出跨國法務與合約檢視、市場洞察行銷與財務管理課程。申請需至文化部獎補助資訊網。
- 備註：存檔 D09-cna-com-tw-acul-202612070069.html；curl 200；日期取 JSON-LD datePublished 2026-12-07T11:40+08:00；內容為文化部新聞稿的中央社報導，無技術細節，與程式設計師關聯偏低

### 46. 美國聯邦法官駁回初步禁制令，華府票券轉售限制法預定 2027 年 1 月 1 日起適用
- 原始標題：Ticketing Groups Vow to Continue Fight Against D.C. Resale Law After Judge Denies Injunctions
- 標題：美國聯邦法官駁回初步禁制令，華府票券轉售限制法預定 2027 年 1 月 1 日起適用
- URL：https://www.ticketnews.com/2026/12/dc-ticket-resale-act-preliminary-injunction-denied/
- 發布日期：2026-12-11
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：美國聯邦地方法院法官 Carl J. Nichols 於週四發出 35 頁意見書，駁回票券政策論壇（TPF）與全國票務專業人員協會（NATP）兩案的初步禁制令聲請，認為原告尚未證明違憲主張勝訴可能，也未證明有難以彌補的損害。華府「RESALE Amendment Act」預定 2027 年 1 月 1 日起適用，原則上限制轉售價格為原購買價（含費用與稅）的 110%，二級市場平台另可收原始總額 10% 以內的服務費，適用演唱會、劇場表演等現場活動，部分職業與大學運動賽事及電影放映除外。法官也承認一級與二級市場受到的規範不同。TPF 表示不同意裁定、正評估法律選項，NATP 表示失望但立場不變，案件實質爭議尚未定論。
- 備註：存檔 D10-ticketnews-com-dc-resale-act.html；curl 200；日期取 article:published_time 2026-12-11T17:51Z；TicketNews 為票務產業媒體，非法院原文

### 47. 影視局與職安署發布影視製作安全衛生指引與手冊，危險拍攝作業需先上傳風險評估
- 原始標題：拍攝職安新制2027年上路　職安署、影視局推指引與工作手冊
- 標題：影視局與職安署發布影視製作安全衛生指引與手冊，危險拍攝作業需先上傳風險評估
- URL：https://www.cna.com.tw/news/acul/202612110079.aspx
- 發布日期：2026-12-11
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：勞動部修正的「職業安全衛生設施規則」將自 2027 年元旦實施，劇組執行高處作業、爆破及開放水域等危險作業前，須先完成風險評估，並上傳至職安署「危險作業風險評估及通報平台」向勞動檢查機構通報，把安全管理提前到前期規劃。職安署與文化部影視局 12 月 11 日同步發布「影視製作安全衛生管理指引」與「影視製作安全衛生工作手冊」，前者整合法規與影視實務，後者由影視局與工會、業界共同編製，涵蓋各製作階段的安全分工與法定通報。影視局將與職安署及台北市電影戲劇業職業工會，自 12 月 18 日起至明年 1 月辦理 8 場線上宣導講座。
- 備註：存檔 D08-cna-com-tw-acul-202612110079.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T11:42+08:00；中央社轉述文化部新聞稿

### 48. Netflix 技術部落格：統一推論服務如何以單一路徑支援傳統機器學習、深度學習與 LLM
- 原始標題：Inference in Netflix’s Model Serving: From Classical ML to LLMs
- 標題：Netflix 技術部落格：統一推論服務如何以單一路徑支援傳統機器學習、深度學習與 LLM
- URL：https://netflixtechblog.com/inference-in-netflixs-model-serving-from-classical-ml-to-llms-28ba6b9b08f1
- 發布日期：2026-12-11
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Netflix 在 12 月 11 日發表模型服務系列第二篇，說明推論（inference）如何從與服務同一 JVM 的函式呼叫，演進為建立在 Triton 與 Open Inference Protocol 上的統一服務。平台目前支援數百種模型與版本，每秒約處理 100 萬次請求。早期以 JNI 綁定在 JVM 內跑 LibTorch 等執行階段，遇到執行階段受限、執行緒池與記憶體競爭、只能整體擴縮等四個瓶頸；後來獨立成透過 gRPC 呼叫的 Model Scoring Service，但產生第二套控制平面與自訂 API。新設計以統一控制平面、標準協定與可插拔引擎（Triton、Python backend、vLLM）收斂為單一路徑。在 120 RPS 的測試中，舊 JNI 只處理 89 RPS，p99 約 7.9 秒，錯誤率約 1.7%。
- 備註：存檔 D13-netflixtechblog-com-model-serving-inference.html（為 RSS 條目節錄，含 content:encoded 全文）；原頁 netflixtechblog.com 對 curl 回 403，改以官方 Medium RSS 全文核對，日期取 RSS pubDate 2026-12-11 17:01 GMT；基準測試僅限單一工作負載，原文已聲明不代表一般結論；此篇偏軟體工程，建議交由他組（軟體工程或 AI 科技）評估是否收錄

### 49. Netflix 技術部落格：用「ghost ads」在真實廣告競價中衡量廣告對 Netflix 觀眾的增量效果
- 原始標題：To Catch an Uplift: Measuring the Impact of Ads on Netflix
- 標題：Netflix 技術部落格：用「ghost ads」在真實廣告競價中衡量廣告對 Netflix 觀眾的增量效果
- URL：https://netflixtechblog.com/to-catch-an-uplift-measuring-the-impact-of-ads-on-netflix-b5f3e838b56d
- 發布日期：2026-12-07
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Netflix 於 12 月 7 日說明廣告增量衡量的做法。文中指出廣告方案觀眾在 2026 年中已超過 2.5 億月活躍觀眾；傳統實驗常衡量的是「有資格看到廣告」而非「實際看到」，若只比較已曝光者與全體對照組會產生偏誤。Netflix 採用嵌入真實競價（live auction）的 ghost ads：控制組成員照常進入競價，若目標廣告得標，系統在最後一步撤下並改播次佳廣告，同時記錄 ghost impression。實作分為三步，以 MurmurHash3 對活動 ID 與會員 ID 做即時分流、在出價評估後單點執行、同步記錄曝光，並以三項累積指標監控實驗品質（圖說稱為 SRM 組成）。文中表示自 2025 年第四季上線後，大多數增量實驗都通過品質門檻。
- 備註：存檔 D12-netflixtechblog-com-to-catch-an-uplift.html（為 RSS 條目節錄，含 content:encoded 全文）；原頁 netflixtechblog.com 對 curl 回 403，改以官方 Medium RSS 全文核對，日期取 RSS pubDate 2026-12-07 17:01 GMT

### 50. Spotify 宣布裁員約 5%、約 400 人，把人才集中到重點城市，並提議縮減據點以集中研發、縮減德國工程據點
- 原始標題：An Update on December 2026 Organizational Changes
- 標題：Spotify 宣布裁員約 5%、約 400 人，把人才集中到重點城市，並提議縮減據點以集中研發、縮減德國工程據點
- URL：https://newsroom.spotify.com/2026-12-09/an-update-on-december-2026-organizational-changes/
- 發布日期：2026-12-09
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Spotify 共同執行長 Alex Norström 與 Gustav Söderström 於 12 月 9 日公布內部信：公司將裁減約 5% 人力、約 400 人，另有部分國家的提案若經勞資協商，2027 年可能影響約 250 個職位。信中說明，產業正經歷自盜版與行動化以來最大的轉變，因此要提高營運標準。公司將把人才集中在斯德哥爾摩、倫敦、聖保羅、紐約、新加坡與洛杉磯等城市，並提議關閉荷蘭辦公室、縮減德國工程據點。影響範圍涵蓋平台、個人化、訂閱與廣告等單位；信中提到第三季廣告營收成長 9%，成長率為 2026 年前兩季各季的三倍。資遣方案含年底前薪資照發，以及平均七個月的資遣費。信中另說明明年 1 月起成立 LTeam 負責長期策略。
- 備註：存檔 D17-newsroom-spotify-com-december-2026-organizational-changes.html；curl 200；日期取 article:published_time 2026-12-09T07:06Z；內容為 Spotify 官方轉貼的共同執行長內部信；原頁寫 Beginning in January 未標年份，依發文於 2026 年 12 月，摘要轉述為「明年 1 月」，主編撰稿時請留意

### 51. MIT 研究：衛星觀測可偵測大型 AI 資料中心的氮氧化物排放，Colossus 2 平均每小時約 870 公斤
- 原始標題：Data centers can produce pollution that is detectable from space, MIT study finds
- 標題：MIT 研究：衛星觀測可偵測大型 AI 資料中心的氮氧化物排放，Colossus 2 平均每小時約 870 公斤
- URL：https://news.mit.edu/2026/data-centers-can-produce-pollution-detectable-from-space-1208
- 發布日期：2026-12-09
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：MIT 航太工程團隊在《美國國家科學院院刊》（PNAS）發表研究，並稱這是首度用衛星觀測量化資料中心的排放。他們分析 NASA TEMPO 衛星 2025 年 8 月至 2026 年 8 月的每小時氮氧化物（NOx）資料，對象是位於田納西州曼菲斯、2026 年 1 月啟用的 Colossus 2。因衛星解析度約 4 平方公里，團隊把資料彙整為兩週平均並依風向調整，再以七座電廠的煙囪實測值校正。結果顯示啟用後排放持續上升，8 月最高達每小時 1,250 公斤，整段期間平均約 870 公斤，研究團隊表示這是採標準排放控制時預期值的 19 倍。截至 2026 年 7 月，69 台渦輪中已有 14 台裝設選擇性催化還原（SCR）技術。
- 備註：存檔 D15-news-mit-edu-data-centers-pollution-space.html；curl 200；日期取頁面 time datetime 2026-12-09T19:20Z 與頁面「Publication Date: December 9, 2026」，網址 slug 為 12-08；摘要所稱 SCR 為原頁文字；資料中心與 AI 基礎設施面向，也可交由他組參考

### 52. MIT 與 Google Quantum AI 宣布 MIT 量子系統實驗室將成為 Google 量子電腦首個地端部署地點
- 原始標題：MIT to site a Google quantum computer at its new Quantum Systems Laboratory
- 標題：MIT 與 Google Quantum AI 宣布 MIT 量子系統實驗室將成為 Google 量子電腦首個地端部署地點
- URL：https://news.mit.edu/2026/mit-site-google-quantum-computer-new-quantum-systems-laboratory-1209
- 發布日期：2026-12-09
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：MIT 與 Google Quantum AI 已宣布，12 月 9 日為發布日，MIT 的量子系統實驗室（QSL）將成為 Google 先進量子運算系統的首個地端部署地點，供 MIT 與其他符合資格的機構研究人員使用。這是 MIT 首次引入外部供應商在校內安裝量子電腦，也是 Google 首次把量子機器裝進大學研究實驗室。系統預計 2028 年 QSL 啟用時可供使用。QSL 於 2026 年 5 月宣布，位於校園中心 39 號館改建中，經費來自麻州政府、MIT 自籌與 Thomas Tull 等慈善人士，採類似 MIT.nano 的共用設施模式，開放給研究人員、新創與其他合作者。
- 備註：存檔 D16-news-mit-edu-google-quantum-computer.html；curl 200；日期取頁面 time datetime 2026-12-09T11:30Z 與「Publication Date: December 9, 2026」；原頁未列硬體量子位元規格，摘要未寫

### 53. ESA 與 JAXA 的 BepiColombo 兩部軌道器在水星完成分離，成為首個雙探測器同時繞行水星的任務
- 原始標題：Arrival: BepiColombo becomes first two-spacecraft mission at Mercury
- 標題：ESA 與 JAXA 的 BepiColombo 兩部軌道器在水星完成分離，成為首個雙探測器同時繞行水星的任務
- URL：https://www.esa.int/articles/about-us/directorates/science/bepicolombo/arrival-bepicolombo-becomes-first-two-spacecraft-mission-at-mercury
- 發布日期：2026-12-10
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：ESA 於 12 月 10 日表示，經過八年飛行與數月的抵達操作，ESA 的水星行星軌道器（MPO）與 JAXA 的 Mio 軌道器在 12 月 9 日夜間分離，使 BepiColombo 成為首個同時有兩部探測器環繞水星的任務。分離發生在中歐時間 23:47，距水星表面 8,847 公里；分離當下兩者都無法直接與地球通訊，23:59 都卜勒訊號出現速度變化，研判很可能是 Mio 彈出所致（初步跡象），隔日 00:37 JAXA 於 Usuda 深空站收到 Mio 訊號，MPO 稍後經 New Norcia 地面站回傳訊號。後續遙測與健康檢查確認兩者重要系統正常。ESA 同時公布 MPO 的 SIMBIO-SYS 相機 2026 年 10 月 18 日拍攝的水星全貌，MPO 預計 2027 年 3 月進入 480 x 1500 公里科學軌道。
- 備註：存檔 D18-esa-int-bepicolombo-mercury-arrival.html；curl 200；日期取頁面「10 DEC. 2026 publication date」；上期已引用的是同任務另一篇「safely in Mercury orbit」，本篇為不同事件

### 54. NASA 羅曼太空望遠鏡完成軌道插入燃燒，抵達日地第二拉格朗日點（L2）
- 原始標題：NASA’s Roman Completes Orbital Insertion Burn, Arrives at L2
- 標題：NASA 羅曼太空望遠鏡完成軌道插入燃燒，抵達日地第二拉格朗日點（L2）
- URL：https://science.nasa.gov/blogs/roman/2026/12/11/nasas-roman-completes-orbital-insertion-burn-arrives-at-l2/
- 發布日期：2026-12-11
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：NASA 於 12 月 11 日發文表示，南希．葛蕾斯．羅曼太空望遠鏡已於美東時間 12 月 8 日上午 9 點，經 6 秒的軌道插入燃燒，抵達繞日地第二拉格朗日點（L2）的運行軌道。這次燃燒使速度改變約每秒 13 公分，只消耗不到 1 公斤燃料，剩餘推進劑可能支撐超過二十年的科學作業，遠超五年的主要任務期。NASA 目前沒有在 L2 維修觀測站的能力，但羅曼設計了可補給的介面。它運行在類似韋伯望遠鏡的準暈軌道，只需小幅的軌道維持調整。羅曼在 12 月 7 日公布首批影像，預計 2027 年 1 月 1 日前展開完整科學作業。
- 備註：存檔 D19-science-nasa-gov-roman-l2-orbital-insertion.html；curl 200；日期取 JSON-LD datePublished 2026-12-11T13:19-05:00，燃燒發生日為 12-08；原頁寫 full science operations begin by Friday, January 1, 2027，摘要以「1 月 1 日前」轉述；本篇為部落格貼文

### 55. Google 發布醫療開放模型 MedGemma 2，支援 FHIR、工具呼叫與離線執行
- 原始標題：Introducing MedGemma 2: our most advanced open model for healthcare
- 標題：Google 發布醫療開放模型 MedGemma 2，支援 FHIR、工具呼叫與離線執行
- URL：https://blog.google/innovation-and-ai/technology/health/medgemma-2/
- 發布日期：2026-12-03
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Google 12 月 3 日發布以 Gemma 4 為基礎的醫療開放模型 MedGemma 2，定位為供開發者在臨床人員監督與驗證下建立醫療工具。模型可辨識需要補充資訊的情境、呼叫工具、查詢並推理 FHIR 電子病歷、產生可在安全環境執行的臨床評分程式碼，以及搜尋 PubMed 或院內指引並附出處。26B MoE 版本推論時啟用 4B 參數，支援推理、摘要、影像與工具使用；E4B 版本針對手機、平板與筆電的裝置端部署最佳化，可在照護現場離線執行。Google 表示模型已在 Hugging Face、LiteRT-LM、llama.cpp、Ollama、Unsloth 與 MLX 提供。
- 備註：Codex 外部稽核補搜；原頁 H1 與原始標題一致，頁面日期為 Dec 03, 2026；本期前兩期 references.md 未見同一網址或事件。能力與採用案例皆為 Google 自述，需由醫療機構自行驗證。

## 淘汰來源

### A. 韓國國家 AI 資料中心遭駭，輝達 GPU 驅動程式漏洞疑成破口
- URL：https://www.cna.com.tw/news/ait/202612070242.aspx
- 發布日期：2026-12-07
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：軟硬體資訊安全名額已滿（本期改收 Anthropic／OpenAI 密碼學聯合聲明與 Node.js 安全性釋出）；中央社轉述韓方說法，NHN Cloud 與 NVIDIA 驅動程式細節未回一手核對；備援

### B. Try your Google AI Ultra plan in eligible coding agents
- URL：https://blog.google/innovation-and-ai/technology/developers-tools/google-ai-ultra-eligible-coding-agents/
- 發布日期：2026-12-09
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援：原頁 200（存檔 A04），可在 Amp、OpenCode、Pi 等第三方編碼代理使用 Ultra 方案額度，試行至 2027-01-09；本組 AI 與軟體工程名額已滿，若主編需要可補入

### C. Measuring model capabilities for pacing the frontier
- URL：https://www.anthropic.com/research/measuring-capabilities-pacing-frontier
- 發布日期：2026-12-04
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援：Kaplan 公布預訓練損失曲線並回應 OpenAI；原頁 200（存檔 A14-anthropic-com-measuring-capabilities-pacing-frontier.html），AI 名額已滿，與正式第 2 筆議題相近

### D. Joint statement on transition to post-quantum cryptography
- URL：https://www.anthropic.com/news/joint-statement-post-quantum-cryptography
- 發布日期：2026-12-02
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（軟硬體資訊安全）：後量子密碼轉換聯合聲明，原頁 200，datePublished 2026-12-02

### E. Anthropic announces closing of initial public offering
- URL：https://www.anthropic.com/news/ipo-close
- 發布日期：2026-11-20
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：窗外且上一期已引用

### F. Introducing GPT-6.2 Astra and Sol
- URL：https://openai.com/index/introducing-gpt-6-2-astra-sol/
- 發布日期：2026-11-17
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：窗外且上一期已引用

### G. Announcing TypeScript 7.1 RC
- URL：https://devblogs.microsoft.com/typescript/announcing-typescript-7-1-rc/
- 發布日期：2026-12-04
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### H. How we measure alignment
- URL：https://openai.com/index/how-we-measure-alignment
- 發布日期：2026-12-03
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### I. Announcing Rust 1.100.1
- URL：https://blog.rust-lang.org/2026/11/27/Rust-1.100.1/
- 發布日期：2026-11-27
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：窗外（11-27，早於時間窗起點 11-28）

### J. Python 3.15.3
- URL：https://www.python.org/downloads/release/python-3153/
- 發布日期：2026-12-08
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：權重低：第三次維護釋出，僅有版本頁，重要性低於正式入選項目；已存檔 A15-python-org-python-3153.html，release date 2026-12-08

### K. Spring Blog：Inside ModelGraphAgent: your agent as a graph
- URL：https://spring.io/blog/2026/12/09/spring-ai-modelgraphagent
- 發布日期：2026-12-09
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援：Spring AI 以圖形建構 agent 的工程文章，原頁 200（存檔 A08-spring-io-ai-modelgraphagent.html），日期取頁面日期列 December 09, 2026；軟體工程名額已滿

### L. Microsoft Patch Tuesday, December 2026 Security Update Review（Qualys）
- URL：https://blog.qualys.com/vulnerabilities-threat-research/2026/12/08/microsoft-patch-tuesday-december-2026-security-update-review
- 發布日期：2026-12-08
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：同事件已收 SecurityWeek；Qualys 與 SecurityWeek 對已遭利用漏洞數說法不同（Qualys 寫兩個），備援用

### M. CISA Adds One Known Exploited Vulnerability to Catalog（Exchange CVE-2026-145693）
- URL：https://www.cisa.gov/news-events/alerts/2026/12/07/cisa-adds-one-known-exploited-vulnerability-catalog
- 發布日期：2026-12-07
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；同事件已由 SecurityWeek 彙整稿涵蓋，原頁僅一行 CVE。BleepingComputer 同事件報導（2026-12-08）有緩解細節（EEMS、EOMT、12-10 聯邦機關期限），主編可擇一補入

### N. CISA orders feds to mitigate exploited Exchange zero-day by Thursday（BleepingComputer）
- URL：https://www.bleepingcomputer.com/news/security/cisa-orders-feds-to-mitigate-exploited-exchange-flaw-by-thursday/
- 發布日期：2026-12-08
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；已存檔 B09，curl 200，日期取 JSON-LD；備援

### O. CISA Adds Six Known Exploited Vulnerabilities to Catalog（12-09）
- URL：https://www.cisa.gov/news-events/alerts/2026/12/09/cisa-adds-six-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-09
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；含 WhatsApp、Linux Kernel BPF Reuseport、Cisco Secure Email Gateway、.NET Framework、F5 AI Guardrails、F5 BIG-IP APM，清單型公告；已存檔 B07，備援

### P. 【資安週報】1207～1211，Chrome、Edge明年3月停止信任P-256 CA憑證，NemesIIS漏洞攻擊席捲全球（iThome）
- URL：https://www.ithome.com.tw/news/181237
- 發布日期：2026-12-11
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；彙整型週報，內容與已收條目重疊；已存檔 B20，備援

### Q. 中國駭客濫用AI滲透測試框架ARTEX的攻擊規模擴大，近300個組織受害（iThome）
- URL：https://www.ithome.com.tw/news/181231
- 發布日期：2026-12-11
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；上期已引用 CISA 的 ARTEX 警示，屬同系列後續，且原文僅短篇轉述 CrowdStrike；已存檔 B22，備援

### R. 微軟緊急修補已遭利用的新IIS零時差漏洞（iThome）
- URL：https://www.ithome.com.tw/news/181218
- 發布日期：2026-12-11
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：同事件已收 CISA 警示；已存檔 B23

### S. 【資安日報】12月7日，上市櫃公司資安管控指引大幅修訂（iThome）
- URL：https://www.ithome.com.tw/news/181076
- 發布日期：2026-12-07
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（金融科技）：證交所上市櫃公司資安管控指引屬金融監理；已存檔 B24

### T. Chrome 153 Patches Seventh Zero-Day of 2026（SecurityWeek）
- URL：https://www.securityweek.com/chrome-153-patches-seventh-zero-day-of-2026/
- 發布日期：2026-09-09
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：窗外（datePublished 2026-09-09）

### U. Hackers compromise Microsoft agent-framework PyPI releases（多家媒體）
- URL：https://www.bleepingcomputer.com/news/security/microsofts-agent-framework-pypi-package-compromised-to-steal-credentials/
- 發布日期：2026-11-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：窗外事件；上期已引用 Aikido 同事件報導

### V. Megalodon malware GitHub TeamPCP（Dark Reading）
- URL：https://www.darkreading.com/threat-intelligence/megalodon-malware-github-teampcp
- 發布日期：2026-12-01
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：原頁 curl 回 403，無法核對日期與內容，日期亦未確認

### W. OpenSSL Security Advisory [1st December 2026]
- URL：https://openssl-library.org/news/secadv/20261201.txt
- 發布日期：2026-12-01
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用

### X. Project Quantum Leap: Cloudflare will be fully post-quantum in 2027
- URL：https://blog.cloudflare.com/project-quantum-leap/
- 發布日期：2026-12-03
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用

### Y. Probing DNS at Cloudflare
- URL：https://blog.cloudflare.com/probing-dns-at-cloudflare/
- 發布日期：2026-11-23
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用，且窗外

### Z. AWS Interconnect - last mile is now generally available with Megaport
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/interconnect-last-mile-ga-megaport/
- 發布日期：2026-12-04
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用

### AA. NVIDIA and AWS Bring Vera Rubin to General Availability on Amazon EC2
- URL：https://blogs.nvidia.com/blog/aws-vera-rubin-general-availability-amazon-ec2-agentic-physical-ai/
- 發布日期：2026-12-01
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用

### AB. IETF 127 Highlights
- URL：http://www.ietf.org/blog/ietf127-recap/
- 發布日期：2026-12-04
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用

### AC. What we learned from scaling Git to 40 million repos in 3 months（Cloudflare）
- URL：https://blog.cloudflare.com/scaling-artifacts-to-40-million-repos/
- 發布日期：2026-12-10
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（軟體工程）：Cloudflare Artifacts 正式推出，4,000 萬儲存庫的 Git 架構經驗；已存檔 B12，curl 200，datePublished 2026-12-10

### AD. 台化南亞結盟富邦砸300億建AIDC　預計2027年底供水電（中央社）
- URL：https://www.cna.com.tw/news/afe/202612110178.aspx
- 發布日期：2026-12-11
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：超過分類名額；80MW AIDC 意向書，偏台灣產業新聞；已存檔 B16，備援

### AE. Linux 7.2 released（Phoronix 等）
- URL：https://phoronix.com/news/Linux-7.2-Released
- 發布日期：2026-08-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：窗外；kernel.org 顯示 mainline 為 7.4-rc6（2026-12-06），本窗內無新的 Linux 主線正式版

### AF. From sovereign datacenters to the factory floor: Azure on your terms at Microsoft Ignite 2026
- URL：https://azure.microsoft.com/en-us/blog/from-sovereign-datacenters-to-the-factory-floor-azure-on-your-terms-at-microsoft-ignite-2026/
- 發布日期：2026-12-02
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：未回原頁核對、權重低；Ignite 主稿上期已引用

### AG. Basel Committee review of prudential standard for banks’ cryptoasset exposures
- URL：https://www.bis.org/media-releases/20261203-basel-committee-review-prudential-standard-banks-cryptoasset-exposures
- 發布日期：2026-12-03
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：內容僅兩句，說明巴塞爾委員會持續檢視加密資產曝險審慎標準、2027 年第 1 季提供更新，資訊量不足；備選（原頁 meta 日期 2026-12-03，curl 200，存檔 C01-bis-org-basel-crypto-review.html）

### AH. Accuracy and clinical utility of near-point-of-care blood tests for predicting incident tuberculosis in exposed contacts in high-burden settings
- URL：https://www.nature.com/articles/s41591-026-04766-z
- 發布日期：2026-12-11
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：備選：Nature Medicine 研究（datePublished 2026-12-11，存檔 C10-nature-com-nm-tb-blood-tests.html），為傳染病診斷研究，對程式設計師相關度較低，因該分類已有 5 筆而未納入

### AI. Federal Reserve Board 與其他機構定案資本框架規則（Agencies issue final rules to modernize the regulatory capital framework）
- URL：https://www.federalreserve.gov/newsevents/pressreleases/bcreg20261210a.htm
- 發布日期：2026-12-10
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：屬銀行資本監理，與金融科技關聯弱；未開原頁核對

### AJ. Federal Reserve Board finalizes rule that will allow U.S. banks and credit unions to use intermediaries to transfer funds through the FedNow Service
- URL：https://www.federalreserve.gov/newsevents/pressreleases/other20261201a.htm
- 發布日期：2026-12-01
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（2026-12-05 期 ref 28）

### AK. ECB publishes new digital euro progress report
- URL：https://www.ecb.europa.eu/press/pr/date/2026/html/ecb.pr261202~8d3afd2a05.en.html
- 發布日期：2026-12-02
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（2026-12-05 期 ref 27）

### AL. VASP、穩定幣發行人納金保法 廣告有償合作須善盡管理義務
- URL：https://www.cna.com.tw/news/afe/202612030307.aspx
- 發布日期：2026-12-03
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：與上一期 ref 26（金管會 12-03 預告納入金融消費者保護法）為同一事件

### AM. FDA Approval Delivers a New Treatment Option for Adults with Rare Brain Cancer
- URL：http://www.fda.gov/news-events/press-announcements/fda-approval-delivers-new-treatment-option-adults-rare-brain-cancer
- 發布日期：2026-12-03
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（2026-12-05 期 ref 32）；FDA 新聞稿 RSS 在 12-03 之後無新稿

### AN. 「健康台灣深耕計畫」展現新動能 以科技減負守護醫事人力、跨院聯防實踐健康平權
- URL：https://www.mohw.gov.tw/cp-16-88697-1.html
- 發布日期：2026-12-06
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：與台灣醫療科技展為同系列活動，上一期已引用該展（ref 35），依簡報不收同系列其他場次；未開原頁

### AO. RAPS 報導：業界與病友團體列出 FDA 器材中心的指引優先事項
- URL：https://www.raps.org/resource/industry-patient-groups-list-guidance-priorities-for-fda-s-device-center.html
- 發布日期：2026-12-08
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：僅見搜尋結果摘要，未開原頁核對，內容細節不足

### AP. Nationwide Ground Stop: Questions and Answers（FAA）
- URL：https://www.faa.gov/newsroom/nationwide-ground-stop-questions-and-answers
- 發布日期：2026-11-15
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：窗外，且上一期已引用

### AQ. Waymo is opening its robotaxi services to teens in six more cities
- URL：https://techcrunch.com/2026/12/02/waymo-is-opening-its-robotaxi-services-to-teens-in-six-more-cities/
- 發布日期：2026-12-02
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備選：TechCrunch 報導，已存檔頁面但未全文核對（C-t-techcrunch_com_2026_12_02_waymo-is-opening-its-robotaxi-services-to-teens-in-six-more-cities_.html）；因運輸分類已有 5 筆而未納入

### AR. 大東建託與 dotData 建置 AI 營業支援平台
- URL：https://built.itmedia.co.jp/bt/articles/2612/08/news089.html
- 發布日期：2026-12-08
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：原始發表日為 2026-10-29（窗外），ITmedia 12-08 才報導；事件日落在窗外

### AS. 建設現場攝影機影像自動顯示於數位看板（リバスタ與 Safie）
- URL：https://built.itmedia.co.jp/bt/articles/2612/09/news067.html
- 發布日期：2026-12-09
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：權重低，產品聯動消息，技術資訊少

### AT. MIT：氣候目標如何影響住宅可負擔性
- URL：https://news.mit.edu/2026/how-working-toward-climate-goals-might-affect-housing-affordability-1203
- 發布日期：2026-12-03
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### AU. How we're protecting and rewarding artists as AI changes music（YouTube）
- URL：https://blog.youtube/news-and-events/youtube-ai-music-artist-protections/
- 發布日期：2026-12-04
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### AV. Spotify Wrapped 聆聽地點與音效狀態
- URL：https://newsroom.spotify.com/2026-12-02/wrapped-listening-place-sound-status/
- 發布日期：2026-12-02
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### AW. LANDR 將 Fair Trade AI 授權計畫開放給任何發行商藝人（MBW）
- URL：https://www.musicbusinessworldwide.com/landr-opens-fair-trade-ai-licensing-program-to-artists-on-any-distributor-offering-10-per-track-advances/
- 發布日期：2026-12-10
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：原頁 403（Cloudflare 擋抓取），LANDR 官網與其他報導找不到對應內容，無法核對原頁；僅見 RSS 標題

### AX. Smart policy decisions made now will drive the creator economy to new heights（YouTube CEO 專文）
- URL：https://blog.youtube/inside-youtube/modernizing-creator-economy-policy/
- 發布日期：2026-12-08
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：為美國稅務誘因政策評論，與技術關聯低；權重低

### AY. Meet the Top GLOW, RADAR, and EQUAL Artists of 2026（Spotify）
- URL：https://newsroom.spotify.com/2026-12-09/2026-glow-radar-equal-top-artists/
- 發布日期：2026-12-09
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：行銷與榜單內容，無技術或政策價值

### AZ. New study improves error correction in quantum systems（MIT）
- URL：https://news.mit.edu/2026/new-study-improves-error-correction-in-quantum-systems-1201
- 發布日期：2026-12-01
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### BA. BepiColombo safely in Mercury orbit despite unexpected challenge（ESA）
- URL：https://www.esa.int/articles/about-us/directorates/operations/bepicolombo-safely-in-mercury-orbit-despite-unexpected-challenge
- 發布日期：2026-11-28
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用

### BB. Reasoning system guides LLMs to choose the best problem-solving strategy（MIT）
- URL：https://news.mit.edu/2026/reasoning-system-guides-llms-choose-best-problem-solving-strategy-1210
- 發布日期：2026-12-10
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（AI 科技）

### BC. Designing deep-learning models that require less memory and power when deployed（MIT）
- URL：https://news.mit.edu/2026/designing-deep-learning-models-require-less-memory-power-when-deployed-1209
- 發布日期：2026-12-09
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（AI 科技）

### BD. A new protocol “purifies” qubits to preserve their fragile states（MIT）
- URL：https://news.mit.edu/2026/new-protocol-purifies-qubits-to-preserve-their-fragile-states-1209
- 發布日期：2026-12-09
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：同日已收 MIT 量子相關一則（Google 量子電腦），本篇權重較低，僅供主編備用
