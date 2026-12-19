# 候選來源整理

- 報告日期：2026-12-19
- 時間範圍：2026-12-05 至 2026-12-19（含首尾）
- 判定原則：以原始頁面標示的發布日為準；無法確認落在時間窗內者直接排除。
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載。中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。
- 跨期去重：上一期（2026-12-12 期，窗 2026-11-28 至 2026-12-12）與本期窗期重疊 2026-12-05 至 2026-12-12；篩選前比對 2026-12-12 與 2026-12-05 兩期 `references.md`，重複事件即使落在窗內也淘汰。
- 蒐集方式：四組蒐集代理依分類平行蒐集，主編收斂、複審並逐筆讀備註；摘要只寫該來源原頁可查證的內容，其他媒體的細節記在備註。

## 正式納入來源

### 1. Google 推出 Gemini Helium，主打高用量與子代理的快速低成本模型
- 原始標題：Introducing Gemini Helium
- 標題：Google 推出 Gemini Helium，主打高用量與子代理的快速低成本模型
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/
- 發布日期：2026-12-18
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Google 在 12 月 18 日推出 Gemini Helium，定位為高用量工作流程與平行子代理使用的快速、低成本模型。原頁稱它在預設思考設定下與 Gemini Hydrogen 的最高智慧分數相當，但輸出 token 少 40% 以上；內部即時寫程式測試中，中等思考預估成本降 20% 至 30%，xhigh 下完成編碼回合最多快兩倍。定價為每百萬輸入 token 1.50 美元、輸出 7.50 美元，具 100 萬 token 脈絡視窗，API 重新提供最低（minimal）思考等級。即日起在 Gemini API、Google AI Studio、Google Antigravity、Gemini for business、Gemini 應用程式推出，Google AI Pro 與 Ultra 訂閱者可在搜尋 AI 模式使用，並成為新 Gemini 代理預設模型。
- 備註：存檔 pages/A11-blog-google-gemini-helium.html；curl 200；日期取自 JSON-LD datePublished 2026-12-18T16:00:00+00:00 與 article:published_time；deepmind.google 的 RSS 對同篇標示 12-08，與原頁不符，以 blog.google 原頁為準；所有數字為 Google 自行揭露（含內部測試與其引用的第三方榜單）。

### 2. OpenAI 推出 GPT-Live-1.2，語音模型加入全雙工即時視訊
- 原始標題：Introducing GPT‑Live‑1.2 with full-duplex video
- 標題：OpenAI 推出 GPT-Live-1.2，語音模型加入全雙工即時視訊
- URL：https://openai.com/index/introducing-gpt-live-1-2
- 發布日期：2026-12-18
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：OpenAI 在 12 月 18 日推出語音模型 GPT-Live-1.2，把 GPT-Live-1 引入的全雙工音訊架構延伸到即時視訊，模型可同時聆聽、說話與觀看相機或分享的手機畫面。它成為 ChatGPT Plus、Pro、Business、Enterprise 的預設語音模型，iOS 與 Android 支援即時視訊與螢幕分享，也用於 Codex 的語音；Free 與 Go 方案預設為 GPT-Live-1.2 Quip。開發者可在 OpenAI API 使用含視訊的 GPT-Live-1.2，新增 speech_eagerness 參數調整回應節奏，API 新增 10 種聲音（總計 40 種）。原頁稱在 5 項視訊評測中有 4 項高於或持平 OpenAI 納入比較的其他模型，並提到加入針對視訊輸入的安全訓練與評測。
- 備註：存檔 pages/A04-openai-com-introducing-gpt-live-1-2.html；curl 200（本次 curl 帶瀏覽器 UA 可取得）；頁面日期列 December 18, 2026，並與 openai.com/news/rss.xml 的 pubDate 12-18 一致，頁面無 JSON-LD；評測結果為 OpenAI 自述；與上期 GPT-6.3 Astra 為不同事件。

### 3. Google 發表 Gemini Decision 2，以機率評分取代逐字生成的決策模型
- 原始標題：Gemini Decision 2: A frontier decision model
- 標題：Google 發表 Gemini Decision 2，以機率評分取代逐字生成的決策模型
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/
- 發布日期：2026-12-15
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Google 在 12 月 15 日釋出 Gemini Decision 2。決策模型不逐字產生文字，而是針對輸入（文字、圖片、音訊、影片或 PDF）搭配固定問題，一次回傳各選項的機率分數，可對同一輸入一次問數百個是非、選擇或評分題。原頁稱它在 Artificial Analysis Decision Index 與他者並列第一（79 分，原頁稱進步 13 分），端到端 API 延遲降到 120 至 170 毫秒，支援最長 256K token 脈絡，價格為每百萬輸入 token 0.10 美元、輸出不收費。開發者可透過 Google AI Studio 的 Gemini Decisions API 使用，Gemini for business 為公開預覽。原頁稱 API 上月推出後已累計評分逾 300 億次決策。
- 備註：存檔 pages/A01-blog-google-gemini-decision-2.html；curl 200；日期取自 JSON-LD datePublished 2026-12-15T21:00:00+00:00；性能與用量數字皆為 Google 自述；Microsoft .NET 團隊同日發表實驗性 IDecisionClient（devblogs.microsoft.com/dotnet/decisions-dotnet-preview/，12-15），列備選。

### 4. Mistral 5 預覽版釋出：Nano 與 Flash 兩款與 NVIDIA 共同開發的開放權重模型
- 原始標題：Mistral 5. Nano and Flash
- 標題：Mistral 5 預覽版釋出：Nano 與 Flash 兩款與 NVIDIA 共同開發的開放權重模型
- URL：https://mistral.ai/news/mistral-5/
- 發布日期：2026-12-17
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Mistral 在 12 月 17 日宣布 Mistral 5 家族的預覽版，包含 Nano 與 Flash 兩款開放權重模型，與 NVIDIA 及 Nemotron Coalition 合作開發。Nano 為 95B 參數（7B 啟用），可在單張 NVIDIA Hopper GPU 執行；Flash 為 422B（24B 啟用），原頁稱在 Artificial Analysis Intelligence Index 得 40.4 分，與 DeepSeek、GLM、Qwen 最新模型相當。預覽定價 Flash 輸入每百萬 token 0.21 美元、輸出 0.60 美元，Nano 輸入 0.105 美元、輸出 0.30 美元。權重可在 Hugging Face 下載，也可由 OpenRouter、Mistral 平台使用，採 Mistral Ecosystem Open-Weight 5 授權（修改版 MIT）。原頁稱在 200 件內部 monorepo 合併 PR 改編的編碼測試中，Flash 解題率達 77%。
- 備註：存檔 pages/A03-mistral-ai-mistral-5.html；curl 200；日期取自 JSON-LD datePublished 2026-12-17T12:00:06.000Z 與頁面日期列；基準分數與解題率為 Mistral 自述；iThome 中文報導 ithome.com.tw/news/181464（12-18，已 curl 200，存檔 A22）可作台灣來源備選。

### 5. Anthropic 與 Arm 擴展 Model Hardware Standard，讓 AI 代理操作更多實體裝置
- 原始標題：Advancing the Model Hardware Standard with Arm
- 標題：Anthropic 與 Arm 擴展 Model Hardware Standard，讓 AI 代理操作更多實體裝置
- URL：https://www.anthropic.com/news/model-hardware-standard-arm
- 發布日期：2026-12-16
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Anthropic 在 12 月 16 日表示，過去一年與 HHMI Janelia Research Campus 及 Arm 合作，把 Model Hardware Standard（MHS）擴展到從感測器到機器人的更多設備。MHS 是讓 AI 代理安全操作實體裝置的規格，目前為研究預覽，可用單一介面控制不同裝置並為每台設備設定安全限制。原頁稱 Arm 協助將 MHS 從單一裝置擴到大型機隊並延伸到記憶體與功耗受限的裝置。Infineon 正讓晶片相容 MHS，NXP 正評估納入軟體，Universal Robots 已用 MHS 讓代理為機器人編程，AWS 正為 Strands Agents 加入 MHS 支援，Oracle 則在評估。Anthropic 與 Arm、HHMI Janelia 正準備讓標準開源，並稱稍後會公布更多。
- 備註：存檔 pages/A06-anthropic-com-model-hardware-standard-arm.html；curl 200；日期取自 JSON-LD datePublished 2026-12-16 與頁面 Published Dec 16, 2026；原頁說明 MHS 為研究預覽，開源為準備中而非已完成。

### 6. 數發部與勞動部發布職場 AI 指引，明定供應商責任
- 原始標題：數發部、勞動部發布職場 AI 指引，明定供應商責任
- 標題：數發部與勞動部發布職場 AI 指引，明定供應商責任
- URL：https://www.cio.com.tw/124791/
- 發布日期：2026-12-16
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：CIO Taiwan 報導，數位發展部與勞動部於 2026 年 12 月 15 日共同發布「雇主運用人工智慧之勞動權益保障指引」，為《人工智慧基本法》施行後首份落實「人工智慧風險分類框架」的跨部會領域治理規範。指引訂出透明化、隱私及個人資料保護、人為決策與監督、勞資溝通與對話、就業權益維護與再就業等五項核心原則，聚焦就業歧視、隱私及個資保護、職業安全衛生，以及勞動契約成立或終止四類情境，並指出涉及錄取、考核、陞遷或解僱時，最終仍宜由人員判斷、雇主負責。勞動部表示指引不增加企業新的法定義務。數發部說明目標在 2027 年 6 月底前完成首輪法規調適盤點。
- 備註：存檔 pages/A17-cio-com-tw-124791.html；curl 200；日期取自 JSON-LD datePublished 2026-12-16T09:32:56+08:00（指引發布日為 12-15，報導為 12-16）；為 CIO Taiwan 整理稿，數發部原始新聞稿未另行取得；「不增加新的法定義務」為勞動部說法，見原頁。

### 7. Claude Code v2.1.353：MCP 伺服器提供的 Skills 正式推出
- 原始標題：v2.1.353
- 標題：Claude Code v2.1.353：MCP 伺服器提供的 Skills 正式推出
- URL：https://github.com/anthropics/claude-code/releases/tag/v2.1.353
- 發布日期：2026-12-18
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Claude Code 在 12 月 18 日釋出 v2.1.353。原頁列出：來自 MCP 伺服器的 Skills 已正式推出（GA）；claude -p --output-format json 新增 earlier_results，回傳背景工作啟動新回合時先前回合的答案；新增 ctrl+x d 可拒絕被擋下的網站或指令並繼續下一個提示；Ghostty 與 kitty 的全螢幕對話紀錄支援圖片縮圖；Claude Opus 4.1 的停用警告（Bedrock 於 2027 年 1 月 8 日退役，Vertex 已於 2026 年 9 月 14 日退役）。修正項目包含 Bash 工具同時使用 -prune 與 -delete 的 find 指令會刪到被排除資料夾內檔案（現已拒絕此類指令）、/rewind 還原錯誤檔案內容，以及 2.1.352 中無效的受管沙箱值會開啟沙箱並讓 macOS 封鎖所有網站的迴歸問題。
- 備註：存檔 pages/A05-github-com-claude-code-v2-1-353.html；curl 200；日期取自頁面 released this 18 Dec 20:34 與 releases.atom 的 updated 2026-12-18T20:34:55Z（UTC）；上期引用的是 v2.1.345，本筆為不同版本；本頁無 JSON-LD。

### 8. Visual Studio Code 1.151：GitHub environments 正式推出、排程自動化在無客戶端連線時仍可執行（預覽）
- 原始標題：Visual Studio Code 1.151
- 標題：Visual Studio Code 1.151：GitHub environments 正式推出、排程自動化在無客戶端連線時仍可執行（預覽）
- URL：https://code.visualstudio.com/updates/v1_151
- 發布日期：2026-12-15
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：VS Code 1.151 於 2026 年 12 月 15 日釋出。重點為 GitHub environments 正式推出，可分享開發機器並從其他裝置（例如 GitHub Mobile）接續代理工作階段，但主機必須保持上線；自動化功能（預覽）可在 GitHub environments 上管理，並新增 chat.automations.runInBackground 設定，讓排程自動化在沒有客戶端連線時仍由背景主機執行，前提是電腦保持喚醒並正常運作。其他項目包含雲端工作階段的電腦操作（預覽）、在 Agents 視窗用 Apple container 在 Apple 晶片 Mac 上免 Docker 執行 Dev Containers（實驗性）、自訂代理接手（實驗性），以及 Markdown 編輯器可從 gutter 插入表格、程式碼區塊與 Mermaid 圖表，另可直接編輯 Mermaid 流程圖（實驗性）。
- 備註：存檔 pages/A07-code-visualstudio-com-v1_151.html；curl 200；日期取自頁面 Release date: December 15, 2026 與 code.visualstudio.com/feed.xml 的 pubDate 12-15（頁面 JSON-LD 的 2021-11-03 為站台通用值，不採用）；上期引用 v1_150，本筆為 1.151。

### 9. Go 專案公布 LLM 時代的貢獻規範：期待貢獻者自行審閱，AI 不得列為共同作者
- 原始標題：Go Contributions in the LLM Era
- 標題：Go 專案公布 LLM 時代的貢獻規範：期待貢獻者自行審閱，AI 不得列為共同作者
- URL：https://go.dev/blog/llm-era
- 發布日期：2026-12-14
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Go 團隊在 2026 年 12 月 14 日的部落格說明，過去三個月提交到專案的 CL 比去年同期增加一倍以上，「臨時」貢獻增為三倍，而這類貢獻的成功合併比例減半到只剩 30%。因此專案以政策列出期待：貢獻者在請求審查前已自行審閱程式碼、提交訊息、文件與錯誤回報，並能解釋每一行改動；AI 工具不得列為共同作者，只有人能簽署 CLA；錯誤回報與修正必須說明重要性與影響範圍；CL 描述最上方須有簡明摘要，最好手寫。不符合期待的貢獻，維護者可能不經審查直接關閉，屢次違反者可能被禁止貢獻。團隊也正探索為專案提供 AGENTS.md，以及新貢獻者自我聲明的技術作法。
- 備註：存檔 pages/A12-go-dev-llm-era.html；curl 200；日期取自頁面日期列 14 December 2026 與 go.dev/blog/feed.atom 的 published 2026-12-14（頁面有兩個 H1，第一個是站名 The Go Blog，第二個是文章標題，原始標題取後者）。

### 10. Go 1.28 釋出首個候選版：建置速度提升約 20%，新增 SIMD 套件
- 原始標題：Go 1.28改善平行編譯機制，建置速度提升約20%
- 標題：Go 1.28 釋出首個候選版：建置速度提升約 20%，新增 SIMD 套件
- URL：https://www.ithome.com.tw/news/181467
- 發布日期：2026-12-18
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：iThome 報導，Go 團隊釋出 Go 1.28 首個候選版，透過改善平行編譯與減少編譯泛型程式碼的工作量，建置速度通常提升約 20%，目的檔平均縮小約 20%，正式版預計 2027 年 2 月發布。新版導入「提前匯出」機制，編譯器完成型別檢查後即匯出下游套件所需資訊，讓下游套件編譯可與目的碼產生並行。標準函式庫新增 simd 與 simd/archsimd 兩個套件，前者提供跨架構向量運算 API。語言面放寬複合字面值的型別省略規則，並收緊整數直接轉字串，過去由 go vet 提出警告的部分寫法變成編譯錯誤。建置工具驗證 sum.golang.org 時，除 Ed25519 外預設還須驗證後量子簽章 ML-DSA-44。
- 備註：存檔 pages/A19-ithome-com-tw-181467.html；curl 200（帶瀏覽器 UA）；日期取自頁面 class=created 與內文「2026-12-18發表」；第三方交叉：go.dev/doc/go1.28（存檔 A14，草稿版發布說明，寫明預計 2027 年 2 月發布、建置約快 20%），該頁無日期列。

### 11. Apple Xcode 27.3 正式內建 GitHub Copilot
- 原始標題：繼Claude與Codex之後，Apple Xcode正式整合GitHub Copilot
- 標題：Apple Xcode 27.3 正式內建 GitHub Copilot
- URL：https://www.ithome.com.tw/news/181478
- 發布日期：2026-12-18
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：iThome 報導，GitHub 宣布 Apple 的 Xcode 正式支援 GitHub Copilot。開發者升級到 Xcode 27.3 後，不必另外安裝延伸套件，即可在 Xcode 內建的程式開發助理中委派 AI 代理人分析專案、撰寫程式碼並跨檔案修改。Apple 今年 2 月在 Xcode 26.3 引進代理人式開發並整合 Anthropic 的 Claude Agent 與 OpenAI 的 Codex，這次補上 Copilot。報導指 Apple 在 12 月 14 日發布 Xcode 27.3 正式版，須在 macOS Tahoe 26.6 或更新版本使用，於 Settings 的 Intelligence 頁面設定，所有 Copilot 方案皆支援，GitHub 也將繼續提供既有的 Copilot for Xcode 延伸套件。
- 備註：存檔 pages/A20-ithome-com-tw-181478.html；curl 200（帶瀏覽器 UA）；日期取自頁面 class=created 與內文「2026-12-18發表」；內文提到 12 月 14 日 Apple 發布 Xcode 27.3 屬報導敘述，未回 Apple 原頁核對。

### 12. Python 的 abi3t：讓 Stable ABI 相容自由執行緒（free-threaded）建置
- 原始標題：Stable ABI for Free-Threaded Builds
- 標題：Python 的 abi3t：讓 Stable ABI 相容自由執行緒（free-threaded）建置
- URL：https://blog.python.org/2026/12/abi3t/
- 發布日期：2026-12-14
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Python 官方部落格在 2026 年 12 月 14 日由 CPython 開發者說明 abi3t（PEP 803）。Python 3.15 起有兩套 Stable ABI：既有的 abi3 現在只保證適用於非自由執行緒的 CPython 建置，原頁稱這在技術上打破了先前承諾；新的 abi3t 不含 PyObject 記憶體佈局等項目，能同時相容自由執行緒與一般建置，wheel 使用合併標籤 abi3.abi3t。缺點是既有擴充套件須修改原始碼才能鎖定 abi3t，對定義擴充類別的函式庫改動可能很大。作者說明 Stable ABI 可減少每個 3.x 版與平台都要編譯、發行大量 wheel 的負擔（原頁舉 MarkupSafe 3.0.4 有 150 個 wheel 為例），並表示 Python 3.16 可擴充 abi3t 的新 API，希望讓 Cython、nanobind 等生成器更容易採用。
- 備註：存檔 pages/A13-blog-python-org-abi3t.html；curl 200；日期取自頁面 time datetime 2026-12-14 與 blog.python.org feed 的 12-14；此文為說明性文章，介紹 3.15 已有的功能，並非新版本釋出公告。

### 13. Node.js 26.15.1 修補 JSON.parse 嚴重漏洞，26.x 使用者須立即升級
- 原始標題：Node.js 26.15.1 fixes a critical vulnerability in JSON.parse
- 標題：Node.js 26.15.1 修補 JSON.parse 嚴重漏洞，26.x 使用者須立即升級
- URL：https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability
- 發布日期：2026-12-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：Node.js 專案公告，26.15.1 修補 V8 14.6 中 JSON.parse() 的記憶體損毀漏洞（CVE-2026-143945，Critical），26.15.0（含）以前的 26.x 版本都受影響。遇到特定深層巢狀的畸形 JSON 時，解析器雖照常丟出 SyntaxError，行程卻帶著損毀的記憶體繼續執行，用 try/catch 包起來或透過框架的 JSON body parser 都無法避免。公告指出遠端、免驗證的攻擊者可讓行程當機，且有針對官方 26.15.0 二進位檔的利用程式提交給專案並由資安團隊重現，可在伺服器執行任意程式碼。專案測試中，利用條件包含端點會回傳解析結果、針對特定建置版本、且前面沒有 HTTP 反向代理；前面有 nginx 時該利用程式無效，但不符條件的應用仍可能被打掛，唯一的修補方式是升級。Node.js 24 與 22 不受影響；27.0.0-alpha.0.3.0（含）以前受影響，27.0.0-alpha.0.4.0 已修補。修補已隨 12 月 17 日的一般釋出發布，公告事後才補發，建議升級後重啟所有行程與容器。
- 備註：B01-nodejs-org-december-2026-json-parse-vulnerability.html；curl 200；日期取官方 RSS pubDate 2026-12-17 與頁尾 Last Updated Dec 17, 2026（頁面無 JSON-LD）；上一期只引用 12-09 的 december-2026-security-releases，本篇為新事件；公告列報告者為 Tyler Nighswander 與 Claude、Anthropic Research 合作；The Hacker News 次日也有報導（12-18，頁面被 Cloudflare 擋，未採用）

### 14. PHP 發布 8.2.37、8.3.38、8.4.29、8.5.14 與 8.6.1 安全性版本
- 原始標題：PHP 8.2.37, PHP 8.3.38, PHP 8.4.29, PHP 8.5.14, and PHP 8.6.1 Released!
- 標題：PHP 發布 8.2.37、8.3.38、8.4.29、8.5.14 與 8.6.1 安全性版本
- URL：https://www.php.net/archive/2026.php#2026-12-17-1
- 發布日期：2026-12-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：PHP.net 新聞於 12 月 17 日宣布 PHP 8.2.37、8.3.38、8.4.29、8.5.14 與 8.6.1 立即可用，並明確標示為安全性釋出，鼓勵 8.2 至 8.6 的所有使用者升級。官方變更記錄中，8.6.1 區段列出 15 項帶 CVE 編號的安全修補，包含：PHP Apache 模組在內部重新導向時的 use-after-free（CVE-2026-151113）、Apache 模組在被引入腳本中止後的記憶體損毀（CVE-2026-150630）、被中止請求留下的暫存檔可能填滿磁碟（CVE-2024-8928）、DateTimeZone::getTransitions() 無上限迴圈導致服務阻斷（CVE-2026-150739），以及 PHP-FPM 範例狀態頁的 XSS（CVE-2026-150387）。同一區段還有 OPcache、JIT、反射與 partial function application 等一般錯誤修正。新聞頁本身只有簡短公告與下載連結，細節以變更記錄為準。
- 備註：B09-php-net-archive-2026.html（新聞）；B09b-php-net-changelog-8.html（ChangeLog-8.php，curl 200，補充 CVE 細節）；日期取 php.net/feed.atom 的 published 2026-12-17T14:00:00Z 與新聞頁 17 Dec 2026；原頁 H1 為 News Archive - 2026，原始標題取該則新聞標題；The Hacker News 同日標題稱修補 5 個嚴重漏洞，但頁面被擋，摘要未採用該數字

### 15. Go 1.27.5 與 1.26.12 釋出，1.27.5 含 encoding/json、mime 與 net/http 安全性修補，1.26.12 含 mime 與 net/http
- 原始標題：Release History
- 標題：Go 1.27.5 與 1.26.12 釋出，1.27.5 含 encoding/json、mime 與 net/http 安全性修補，1.26.12 含 mime 與 net/http
- URL：https://go.dev/doc/devel/release#go1.27.5
- 發布日期：2026-12-08
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Go 官方的版本歷史頁記載，go1.27.5 於 2026-12-08 釋出，包含對 encoding/json、encoding/json/v2、mime、mime/multipart 與 net/http 套件的安全性修補，另有 cgo、go 指令、編譯器、runtime、crypto/fips140、crypto/tls、net、time 等部分的錯誤修正。同日釋出的 go1.26.12 也含 mime、mime/multipart 與 net/http 的安全性修補，並修正 crypto/aes、crypto/fips140、crypto/tls、net、testing 等套件的錯誤。頁面只在各版本條目下列出受影響套件，並指向 GitHub issue tracker 的 milestone 查看細節，沒有在頁面內逐項列出 CVE 編號。上一期沒有收錄 Go 的安全性釋出，本期補上語言執行環境的盤點。
- 備註：B18-go-dev-doc-devel-release.html；curl 200；日期取頁面條目「go1.27.5 (released 2026-12-08)」；該頁為滾動更新的版本歷史頁，H1 為 Release History；日期落在與上期重疊的 12-05 至 12-12 之間，但上兩期 references 沒有 Go；CVE 編號原頁未列（已 grep 全頁確認無 CVE-2026 字樣）

### 16. CISA 將 22 個已遭利用漏洞列入 KEV，涵蓋 Apple、Cisco、Fortinet、F5、Next.js 等
- 原始標題：CISA Adds 22 Known Exploited Vulnerabilities to Catalog
- 標題：CISA 將 22 個已遭利用漏洞列入 KEV，涵蓋 Apple、Cisco、Fortinet、F5、Next.js 等
- URL：https://www.cisa.gov/news-events/alerts/2026/12/16/cisa-adds-22-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-16
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：CISA 於 12 月 16 日公告，依據已有主動利用的證據，把 22 個漏洞加入已知遭利用漏洞（KEV）目錄。名單包含 Zyxel 防火牆（CVE-2022-0342）、Apple 多項產品的越界寫入（CVE-2022-26771、CVE-2022-32793）、Apache Tomcat、Google Chromium、Liferay 的三個漏洞、Argo CD、Apache HTTP Server、Grafana、Vercel Next.js 的授權不當（CVE-2025-29927）、ADOdb、Adobe Experience Manager、Veeam Service Provider Console 的兩個漏洞、F5 BIG-IP、Claris FileMaker Server、SAP NetWeaver、Cisco ASA 與 FTD 軟體的堆積緩衝區溢位、Fortinet FortiWeb 的路徑穿越，以及 Microsoft Windows 的越界讀取。公告提醒聯邦文職機關依 BOD 26-04 優先修補。
- 備註：B02-cisa-gov-kev-2026-12-16.html；curl 200；日期取頁面 Release Date December 16, 2026；清單逐筆核對頁面共 22 筆；修補期限（多數 2026-12-19，部分 2026-12-30）取自 CISA 的 KEV JSON（known_exploited_vulnerabilities.json），不在公告頁內；The Hacker News 的計數因頁面被擋未能核對，以官方頁為準；上期只引用 12-10 的 ASP.NET 警示，本篇為新事件

### 17. Microsoft 調查 DEUTZ SerDia 更新通道遭入侵事件，評估攻擊者使用代理式攻擊框架
- 原始標題：Agentic offensive framework used in software supply chain attack affecting hundreds
- 標題：Microsoft 調查 DEUTZ SerDia 更新通道遭入侵事件，評估攻擊者使用代理式攻擊框架
- URL：https://www.microsoft.com/en-us/security/blog/2026/12/14/agentic-offensive-framework-used-software-supply-chain-attack-affecting-hundreds/
- 發布日期：2026-12-14
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Microsoft 安全部落格公布調查（事件最初由 Field Effect 通報），德國工業引擎製造商 DEUTZ 的引擎診斷軟體 SerDia 的更新管道遭到入侵。Microsoft 評估攻擊者使用了代理式攻擊框架（AOF），可能是 ARTEX 的衍生版本，先入侵更新通道的代管服務，再推送一連串快速調整的惡意更新來竊取並外傳憑證。收集腳本在不到兩小時內被修改並重新派送七次，節奏符合代理式工具的特徵。官方更新器從 2026-12-02 19:00 UTC 起開始在裝置上安裝第一批信標，12 月 3 日 01:00 UTC 起大範圍散布，影響數百家企業的逾一千台裝置；deutz.com 本身沒有受影響跡象，被入侵的是更新器定期拉取內容的另一個網域。文章說明攻擊鏈、憑證收集邏輯、緩解建議、Defender 偵測與 IOC，並提醒光移除 payload 不會使被竊的驗證資料失效，也要另行確認 AI 參與的程度。
- 備註：B17-microsoft-com-agentic-offensive-deutz-supply-chain.html；curl 200；日期取 article:published_time 2026-12-14T18:45:07Z；摘要中「可能是 ARTEX 衍生」為原頁的評估措辭；iThome 資安週報 181476 同樣提到此事件；上一期引用的是 CISA 11-30 的 ARTEX 防禦警示，本篇為新的供應鏈事件

### 18. Google 推出資安模型 Gemini Titanium，僅開放給 Fairwind Beacon 審核通過的夥伴
- 原始標題：Advancing frontier cyber defense with Gemini Titanium
- 標題：Google 推出資安模型 Gemini Titanium，僅開放給 Fairwind Beacon 審核通過的夥伴
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-titanium-frontier-cyber-defense/
- 發布日期：2026-12-16
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Google 發表前沿資安模型 Gemini Titanium，只透過新設的 Fairwind Beacon 層級提供給審核通過的夥伴；該層級隸屬 Google 的可信資安防禦者計畫 Fairwind Program，需要額外審查與最嚴格的安全控管，保留給核准的關鍵基礎設施營運者與盟國政府等對象。原頁列出內部與夥伴的試用結果：Chrome 資安團隊用 CodeMender 在 Chromium 程式碼上測試，Titanium 找到的已驗證漏洞是同級競品模型的 5 倍，其中包括 140 個先前未知的漏洞，產生的修補在逾 97% 的案例品質較高；Wiz 的 Red Agent 在單次執行 15 分鐘內串出未驗證即可存取雲端的繞過路徑；Mandiant 的 9 台主機測試網路中，兩小時內找出所有已知權限提升路徑。Google 也稱曾提供 48 小時給五位外部研究者或團隊試用，回報逾 100 個零時差漏洞，皆走負責任揭露。以上數字皆為 Google 自述。
- 備註：存檔 X01-blog-google-gemini-titanium.html；curl 200（帶瀏覽器 UA）；日期取 JSON-LD datePublished 2026-12-16T16:00:00+00:00 與 article:published_time；原始標題取 H1；B 組原列為建議交由他組，主編回原頁核對後補入；數字皆為 Google 自述，未經第三方驗證。

### 19. 資安署發布風險導向弱點處置期限指引，依 16 種風險類型分級建議修補期限
- 原始標題：AI加速網攻　資安署推指引助機關依風險導向管理弱點
- 標題：資安署發布風險導向弱點處置期限指引，依 16 種風險類型分級建議修補期限
- URL：https://www.cna.com.tw/news/afe/202612170348.aspx
- 發布日期：2026-12-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：中央社報導，數發部資安署今天表示，訂定「各機關基於風險導向之弱點處置期限評估指引」，協助機關辨識關鍵弱點、排定處置優先順序。指引綜合考量資訊資產是否曝露於公眾網路、弱點是否已知被利用、能否被自動化利用，以及遭利用後的技術影響程度四項指標，把弱點收斂為 16 種風險類型，分別建議 3 天、14 天、60 天或待下次系統更新時修補。資安署並引用國際組織 FIRST 的推估，2026 年公開揭露的 CVE 將超過 6 萬 6 千個。若無法立即修補，機關可採取關閉服務、網段隔離、零信任、代理伺服器過濾與虛擬修補（Virtual Patching）等補償性措施。資安署提醒機關將指引納入資訊安全管理系統與日常弱點管理，民間企業也可參考。
- 備註：B15-cna-com-tw-202612170348.html；curl 200；日期取 JSON-LD datePublished 2026-12-17T20:39:00+08:00；內文以中央社轉述資安署新聞稿為主；iThome 資安週報（12-18）提到同週的台灣政府動態，另列淘汰候選備用

### 20. 台積電拍板 226 億美元赴德州建 2 奈米廠
- 原始標題：台積電拍板226億美元德州建廠　魏哲家：先進晶片需求旺
- 標題：台積電拍板 226 億美元赴德州建 2 奈米廠
- URL：https://www.cna.com.tw/news/afe/202612160031.aspx
- 發布日期：2026-12-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：中央社報導，台積電赴美國德州投資建廠一案拍板，預計投資 226 億美元，建置 2 奈米廠。報導引述彭博，德州州長艾波特透過聲明表示，台積電已選定布拉左斯郡（Brazos County）作為新半導體製造園區的設址地點，第一階段將在德州創造 2,099 個新工作機會。台積電董事長暨總裁魏哲家表示，這一里程碑展現客戶對台積電產品的信任以及市場對先進晶片的巨大需求。台積電指出，初步規劃在布拉左斯郡建置 1 座 2 奈米廠，獲得德州企業基金與德州半導體創新基金共計 2.6 億美元補助。報導同時介紹台積電為全球最大晶圓代工廠，客戶包括蘋果、超微、博通、輝達與高通。
- 備註：B12-cna-com-tw-202612160031.html；curl 200；日期取 JSON-LD datePublished 2026-12-16T09:13:00+08:00；對照德州州長辦公室新聞稿 B13-gov-texas-gov-tsmc-brazos.html（2026-12-15，curl 200）：TEF 補助 31,485,000 美元、TSIF 補助 2.3 億美元，且該案為 JETI 計畫的合格專案（州長新聞稿未寫減稅協議已正式簽核）；工作機會與補助數字以原頁為準，建廠時程與減稅審議進度原頁未提供，勿自行補寫；原頁標題含全形空格

### 21. Micron 與 Apple 擴大合作，以美國製造的記憶體供 Apple 自研 5G 數據機
- 原始標題：Micron and Apple expand partnership with American‑made memory
- 標題：Micron 與 Apple 擴大合作，以美國製造的記憶體供 Apple 自研 5G 數據機
- URL：https://www.apple.com/newsroom/2026/12/micron-and-apple-expand-partnership-with-american-made-memory/
- 發布日期：2026-12-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Micron 與 Apple 聯合宣布一組策略協議，核心是為 Apple 自研 5G 蜂巢式數據機開發整合用的記憶體方案，協議含約 85 億美元的直接財務承諾，用於向 Micron 位於維吉尼亞州 Manassas 的工廠採購記憶體產品。該方案採用 Micron 1α 製程，將是美國首次生產 LPDDR5X，也將是美國本土製造過最先進的低功耗 DRAM，預計 2028 年開始生產、持續到 2030 年之後。Micron 將再投資逾 10 億美元擴充 Manassas 產能，維吉尼亞州總投資超過 35 億美元，支持逾 3,100 個直接製造與社區工作。Apple 執行長 John Ternus 表示，消費性產品的記憶體仍然吃緊，這項宣布是生產美國製造記憶體的一步。Micron 是 Apple 美國製造計畫（AMP）的最新夥伴。
- 備註：B21-apple-com-micron-apple-american-made-memory.html；curl 200；日期取 JSON-LD datePublished 2026-12-16（dateModified 2026-12-18 不是發布日）；原頁 H1 用不換行連字號（U+2011），og:title 為一般連字號；引言為 Apple 執行長 John Ternus 與 Micron 董事長暨執行長 Sanjay Mehrotra

### 22. TrendForce：2026 年第三季全球前十大 IC 設計業者營收年增 81%
- 原始標題：Global Top Ten IC Design Houses Post 81% YoY Revenue Growth in 3Q26, with Custom Chip Business Driving Broadcom’s Industry-Leading Growth, Says TrendForce
- 標題：TrendForce：2026 年第三季全球前十大 IC 設計業者營收年增 81%
- URL：https://www.trendforce.com/presscenter/news/20261218-13365.html
- 發布日期：2026-12-18
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：TrendForce 指出，AI 需求帶動輝達與博通在 2026 年第三季營收年增三位數，前十大無晶圓廠 IC 設計業者合計營收達 1,685.7 億美元，年增 81%。輝達營收約 1,090.8 億美元，年增 104%，占前十大近 65%，其中 Vera Rubin 首季出貨貢獻 200 億美元、網路業務超過 210 億美元；博通營收逾 246 億美元，主要來自 AI 半導體業務，其中 XPU 約占 75% 營收；超微營收逾 133.7 億美元，聯發科 52.5 億美元，已開始出貨首款 AI ASIC，高通車用營收年增 89%。TrendForce 也提到美國已把先進晶片出口的地理限制擴大到遠端存取運算資源，若影響資料中心建設，交換器與光模組需求也可能受牽動；第四季預期受惠於 AI GPU、ASIC 出貨與 Vera Rubin、AMD Helios 機櫃式系統放量。
- 備註：B06-trendforce-com-20261218-13365.html；curl 200；日期取 JSON-LD datePublished 2026-12-18T14:24:44+08:00；原頁有兩個 H1，第一個為欄目名 Press Center，第二個為文章標題；數字為 TrendForce 研究估計

### 23. TrendForce：記憶體價格飆升，2026 年第三季全球智慧型手機產量年減 19.9%
- 原始標題：Global Smartphone Production Falls 19.9% YoY in 3Q26 Amid Soaring Memory Prices, Says TrendForce
- 標題：TrendForce：記憶體價格飆升，2026 年第三季全球智慧型手機產量年減 19.9%
- URL：https://www.trendforce.com/presscenter/news/20261217-13359.html
- 發布日期：2026-12-17
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：TrendForce 的最新智慧型手機產業研究指出，2026 年第三季低成本記憶體庫存已大致耗盡，記憶體合約價持續上漲，全球手機產量降至 2.63 億支，季減約 4.5%、年減 19.9%，旺季表現異常疲弱；全年產量預估為 10.6 億至 10.8 億支。展望 2027 年，消費者提前購機，加上上半年 DRAM 價格可能持續上漲，預期各價位手機價格面臨上行壓力，部分預算有限的消費者可能轉向二手市場或延長換機週期。第三季 Apple 產量近 5,900 萬支居首，季增 12%；三星 5,800 萬支居次；小米超過 3,400 萬支、OPPO 超過 2,500 萬支、Vivo 近 2,000 萬支，聯想（Motorola）超過 1,400 萬支。
- 備註：B05-trendforce-com-20261217-13359.html；curl 200；日期取 JSON-LD datePublished 2026-12-17T14:08:06+08:00；原頁有兩個 H1，第一個為欄目名 Press Center，第二個為文章標題；數字為 TrendForce 估計；原頁說明標準版 iPhone 與 iPhone Air 的發表已延到 2027

### 24. TrendForce：EML 與 CW-DFB 雷射晶片成 AI 時代戰略資產，2031 年需求達 49.5 億顆
- 原始標題：EML and CW-DFB LD Chips Become Strategic Assets in the AI Era, with Demand Set to Reach 4.95 Billion Units by 2031, Says TrendForce
- 標題：TrendForce：EML 與 CW-DFB 雷射晶片成 AI 時代戰略資產，2031 年需求達 49.5 億顆
- URL：https://www.trendforce.com/presscenter/news/20261216-13355.html
- 發布日期：2026-12-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TrendForce 在「2027 紅外線感測與光通訊市場趨勢」報告中指出，輝達、Google、Meta 等科技巨頭為搶 AI 算力而卡位上游雷射晶片產能，帶動 EML 與 CW-DFB LD 供應商擴產。TrendForce 預估 2031 年全球 EML 與 CW-DFB LD 需求將分別達 8.76 億顆與 40.71 億顆，2025 至 2031 年複合成長率分別為 42% 與 77%。EML 可供 2 公里以上、800 Gbps 以上的中長距離傳輸，但供應商僅有 Lumentum、博通、Source Photonics、三菱電機等少數業者。CW-DFB LD 則用於矽光子可插拔收發器、近封裝光學（NPO）、共封裝光學（CPO）與光路交換器。TrendForce 同時提醒，美國期中選舉後民主黨掌握兩院、資料中心成為選舉議題，部分州與地方政府已提出暫停或限制資料中心開發的措施或提案，影響程度仍待觀察。
- 備註：B08-trendforce-com-20261216-13355.html；curl 200；日期取 JSON-LD datePublished 2026-12-16T16:24:51+08:00；原頁有兩個 H1，第一個為欄目名 Press Center，第二個為文章標題；數字為 TrendForce 預估；屬光通訊零組件，與網路基礎設施亦相關

### 25. Azure 儲存服務多區域故障初步事後檢討：Host Agent 缺陷遭內部資安掃描觸發
- 原始標題：Preliminary Post Incident Review (PIR) – Azure Storage and dependent services – Failures and unavailability in multiple regions
- 標題：Azure 儲存服務多區域故障初步事後檢討：Host Agent 缺陷遭內部資安掃描觸發
- URL：https://azure.status.microsoft/en-us/status/history/?trackingId=YG6T-SK8
- 發布日期：2026-12-14
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：Azure 狀態歷史頁的初步事後檢討（PIR，追蹤編號 YG6T-SK8）指出，2026 年 12 月 13 日 17:20 UTC 至 14 日 04:30 UTC，多個 Azure 公有雲區域的部分儲存基礎設施發生故障，使部分儲存資源無法使用；14 日 04:30 UTC 已恢復逾 99.9% 受影響的資料存取，其餘於 11:55 UTC 全數恢復，資料持久性未受影響。故障源自每台伺服器上負責管理健康狀態的 Host Agent，其潛在軟體缺陷導致服務意外停止，平台依設計把伺服器離線；Microsoft 分析認為缺陷是由一次內部授權的資安掃描所觸發，並稱未發現惡意活動。受影響的相依服務包括 Azure VM、SQL Database、Cosmos DB、Key Vault、AKS、Azure DevOps 與 Microsoft Fabric 等。Microsoft 在事故期間暫停全球部署作業、事後調整復原自動化，永久修補預計 2027 年 4 月完成，內部檢討完成後（通常在 14 天內）會發布最終 PIR。
- 備註：B14-azure-status-microsoft-yg6t-sk8.html；curl 200；Azure 狀態歷史頁為動態列表，條目標示 12/13/2026（事故起始日），內文含 12-14 11:55 UTC 全面恢復，故 PIR 發布不早於 12-14，發布日填 2026-12-14；頁面沒有獨立發布時間欄；Tracking ID YG6T-SK8；部分第三方媒體稱原因為記憶體損毀或網路攻擊相關說法，原頁沒有（grep 確認 memory corruption 零筆），摘要只採原頁；影響區域數各媒體不一，原頁未給確數

### 26. Cloudflare 與 RIPE NCC：RPKI 信任錨憑證更新出錯期間的 BGP 觀測
- 原始標題：Observing BGP during an RPKI outage
- 標題：Cloudflare 與 RIPE NCC：RPKI 信任錨憑證更新出錯期間的 BGP 觀測
- URL：https://blog.cloudflare.com/bgp-during-rpki-outage/
- 發布日期：2026-12-18
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Cloudflare 資深首席網路工程師 Bryton Herdes 與 RIPE NCC 的 Ties de Kock 合著，分析 2026 年 11 月 18 日 RIPE NCC 的 RPKI 信任錨（TA）憑證更新出問題時，BGP 上發生了什麼事。該憑證在 14:10:02 UTC 進入發布流程，但有效期從 14:25:43 UTC 才開始，依賴方最多有 15 分鐘看到尚未生效的憑證；TA 憑證是 RPKI 中唯一沒有定義 failed-fetch 行為的物件，一旦失效，該信任錨底下的資料全部從驗證結果消失。規範此情境的 RFC 10097 正好在事故當天發布；Routinator 當時尚未實作，rpki-client 自 9.1 版起已有對應修正。分析顯示數以千計原本 Invalid 的前綴突然可見，許多來自 maxLength 不符。文章建議網路營運者在 RPKI-ROV 採 fail open（接受 Valid 與 NotFound），並依 RFC 10102（BCP 250）不要把驗證狀態寫進會傳給 eBGP 鄰居的路由屬性。
- 備註：B04-blog-cloudflare-com-bgp-during-rpki-outage.html；curl 200；日期取 article:published_time 與 JSON-LD datePublished 2026-12-18T16:45:08Z；事故發生於 11-18（窗外），但本文是 12-18 發表的新分析，原頁註明同文已先刊於 RIPE Labs；RFC 編號與軟體版本皆為原頁用語

### 27. Cloudflare Programmable Flow Protection 正式上市，客戶可用 C 程式自訂 UDP 流量過濾
- 原始標題：Programmable Flow Protection is now generally available
- 標題：Cloudflare Programmable Flow Protection 正式上市，客戶可用 C 程式自訂 UDP 流量過濾
- URL：https://blog.cloudflare.com/programmable-flow-protection-ga/
- 發布日期：2026-12-14
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Cloudflare 宣布 Programmable Flow Protection（PFP）對 Magic Transit 客戶正式上市。客戶可以用 C 語言撰寫函式 cf_ebpf_main，逐封包決定送往受保護網段的 UDP 流量要放行（CF_EBPF_PASS）或丟棄（CF_EBPF_DROP）；程式被編譯成 eBPF，在接收封包的伺服器於使用者空間執行，並部署在 Cloudflare 全球網路邊緣，位於既有 DDoS 防護之後。若程式因故無法執行，封包預設放行（fail open）。自測試版以來的新項目包括開源驗證器 pfp-verifier 與標頭檔（Apache 2.0，基於 PREVAIL）、五個範例程式、儀表板與網路分析、可由 API 更新的參數對照表與 BLAKE2b 雜湊輔助函式，以及供程式碼代理使用的技能。Cloudflare 稱這是第一個在 Cloudflare 網路上執行客戶自寫程式、保護客戶自有協定的 DDoS 緩解服務；Magic Transit 客戶可洽客戶團隊加入合約。
- 備註：B07-blog-cloudflare-com-programmable-flow-protection-ga.html；curl 200；日期取 article:published_time 與 JSON-LD datePublished 2026-12-14T14:00:00Z；原頁說明測試版於今年稍早推出，已用於遊戲應用的正式環境

### 28. AWS Network Firewall 主動威脅防禦規則新增代理式攻擊框架的入侵指標
- 原始標題：AWS Network Firewall now detects Agentic Offensive Frameworks
- 標題：AWS Network Firewall 主動威脅防禦規則新增代理式攻擊框架的入侵指標
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/aws-network-firewall-agentic-offensive-frameworks
- 發布日期：2026-12-14
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：AWS 宣布，Network Firewall 的主動威脅防禦（active threat defense）受管規則群組新增多種代理式攻擊框架（AOF）的入侵指標（IoC），涵蓋 ARTEX、Cairn、CyberStrike、CyberStrike AI、HexStrike、PentAGI、RedAmon、RedCell、ScopeWeaver、Strix 與 Xalgorix。AWS 表示，威脅行為者使用 AOF 自動化偵察、尋找漏洞並更大規模、更快速地發動攻擊；已使用受管規則群組的客戶，防火牆現在會封鎖往來於這些框架相關基礎設施的流量，不需要自行更新規則。主動威脅防禦規則群組在 Network Firewall 政策中預設啟用，並包含在自動化網際網路防火牆模式的建議政策內。此功能在 Network Firewall 可用的所有 AWS 區域提供，包括 GovCloud（US）與中國區域。
- 備註：B20-aws-amazon-com-network-firewall-agentic-offensive-frameworks.html；curl 200；日期取頁面「Posted on: Dec 14, 2026」（與 What's New RSS 同日）；頁面 JSON-LD（NewsArticle）沒有 datePublished

### 29. FDIC 依 GENIUS 法案採用最終規則：建立銀行透過子公司發行支付型穩定幣的核准程序
- 原始標題：Approval Requirements for Issuance of Payment Stablecoins by Subsidiaries of FDIC-Supervised Insured Depository Institutions and GENIUS Act Requirements and Standards for FDIC-Supervised Permitted Payment Stablecoin Issuers and Insured Depository Institutions
- 標題：FDIC 依 GENIUS 法案採用最終規則：建立銀行透過子公司發行支付型穩定幣的核准程序
- URL：https://www.federalregister.gov/documents/2026/12/14/2026-25361/approval-requirements-for-issuance-of-payment-stablecoins-by-subsidiaries-of-fdic-supervised-insured
- 發布日期：2026-12-14
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：美國聯邦存款保險公司（FDIC）依 GENIUS 法案採用最終規則（Final rule）。規則建立受 FDIC 監管的存款機構透過子公司申請並取得核准、發行支付型穩定幣的程序；這些子公司核准後即成為受 FDIC 監管的許可支付型穩定幣發行人（PPSI）。規則同時訂定審慎與風險管理要求、揭露與申報要求，明定 PPSI 與存款機構提供穩定幣相關託管與保管服務的要求，調整與 PPSI 子公司合併之存款機構的銀行資本規則，釐清被指定為穩定幣準備資產之存款的存款保險適用方式，並更新規則以釐清代幣化存款（tokenized deposits）的處理。原頁載明規則自 2027 年 1 月 18 日生效，文末簽署日為 2026 年 12 月 10 日。
- 備註：存檔 C18-federalregister-gov-fdic-genius.html（200）與 C18-federalregister-gov-fdic-genius.json；發布日期 2026-12-14 取自 Federal Register API 的 publication_date，原頁文末「Dated at Washington, DC, on December 10, 2026」為簽署日；fdic.gov 新聞稿與 RSS 對 curl 回 403，改用 Federal Register 一手公告；The Block、Duane Morris 報導的 12-10／12-11 通過日屬第三方資訊，未納入摘要；原頁 H1 即為上列長標題

### 30. SEC 通過廢止 Regulation NMS 第 611 與 610(e) 條規則
- 原始標題：SEC Rescinds Regulation NMS Rules 611 and 610(e)
- 標題：SEC 通過廢止 Regulation NMS 第 611 與 610(e) 條規則
- URL：https://www.sec.gov/newsroom/press-releases/2026-136-sec-rescinds-regulation-nms-rules-611-610e
- 發布日期：2026-12-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：美國證券交易委員會（SEC）於 2026 年 12 月 18 日表示，已通過修正案，廢止 Regulation NMS 的第 611 條與第 610(e) 條。第 611 條禁止全國市場系統（NMS）股票的「穿價成交」（trade-through），第 610(e) 條限制 NMS 股票的鎖定與交叉報價；SEC 指出這些規則自 2005 年訂定以來，美國股票市場結構已大幅演變，規則已無必要。修正案同時廢止 Rule 600 中相關定義並修改最佳買賣價（NBBO）的定義。SEC 主席 Paul S. Atkins 在聲明中表示，此舉移除了壓抑投資人選擇與創新的限制。新聞稿預期大型機構委託單的執行品質改善，平均零售執行品質不太可能有顯著變化。修正案在刊登 Federal Register 後 180 天生效。
- 備註：存檔 C04-sec-gov-regnms.html；第一次以瀏覽器 UA 回 403，改用宣告式 UA 後 200（依 fetch-gotchas）；日期取頁面日期列「Dec. 18, 2026」與 SEC RSS pubDate；屬股票市場結構規則，與「金融科技」的關聯偏弱，主編可酌量

### 31. 路透：摩根大通拚明年 7 月導入後量子加密技術
- 原始標題：路透：摩根大通拚明年7月導入後量子加密技術　因應AI威脅
- 標題：路透：摩根大通拚明年 7 月導入後量子加密技術
- URL：https://www.cna.com.tw/news/ait/202612180192.aspx
- 發布日期：2026-12-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：中央社綜合外電報導，據路透社引述兩名消息人士，摩根大通執行長戴蒙近日告訴多家銀行執行長，隨著 AI 發展，現有加密技術面臨的安全威脅日增，摩根大通正加緊準備，目標在明年 7 月 1 日前開始部署後量子加密技術（post-quantum encryption），但並未預期屆時所有工作都能完成。報導指美國國家安全局（NSA）與美國科技業者聯盟本月發出緊急警告，使銀行業面臨更大壓力，必須汰換使用數十年的舊式加密技術。美銀證券分析師報告指出，銀行原先多把轉換時程訂在 2030 年或更晚，現在正重新評估；報導指轉換要先盤點加密技術使用範圍、與供應商協調並先行測試；美銀分析師稱加密技術遍布伺服器、客戶裝置與員工筆電。
- 備註：存檔 C10-cna-jpm-pqc.html（200）；日期取 JSON-LD datePublished 2026-12-18T15:50+08:00；內容為路透社報導的中文編譯，消息來自匿名消息人士，不是摩根大通官方公告，摘要已照原文標示；NSA 警告的原始公告未另行核對

### 32. 2026 台北金融科技展開幕：金融業展示 AI 客服、AI 分行嚮導與人臉辨識投保
- 原始標題：從AI客服到人臉辨識投保　金融業秀AI應用拚提升服務體驗
- 標題：2026 台北金融科技展開幕：金融業展示 AI 客服、AI 分行嚮導與人臉辨識投保
- URL：https://www.cna.com.tw/news/afe/202612180215.aspx
- 發布日期：2026-12-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：2026 台北金融科技展（FinTech Taipei 2026）18 日在世貿一館登場，多家金控、銀行與虛擬資產業者參與。台新銀行推出結合語音互動流程（IVR）與 AI 辨識的「AI 客服語音機器人」；中信銀展示「AI 分行嚮導」，提供四種語言服務並運用 AI 代理機制預先完成申辦、身分驗證、KYC 與風險辨識，目前導入 10 家分行，預計明年拓展到 60 家；國泰人壽的人臉辨識在創新試辦中，涵蓋投保、保單變更、理賠申請等 5 大場景，累計 30 萬客戶體驗；富邦產險的「FacePass 極速保」整合 AI 人臉辨識、數位身分驗證與線上簽署；華南銀行以情境模擬展示 Deepfake 視訊防偽。凱基銀的虛擬資產保管業務試辦已進入第二階段，服務對象由交易所擴至法人客戶。
- 備註：存檔 C11-cna-fin-ai.html（200）；日期取 JSON-LD datePublished 2026-12-18T16:32+08:00；各項數字為各金融機構在展會上的自述，中央社照轉；台灣來源

### 33. FDA 核准首個多癌種偵測血液檢測 Galleri（50 歲以上成人）
- 原始標題：First FDA Approval for Multi-Cancer Detection Blood Test for Adults Aged 50 and Older
- 標題：FDA 核准首個多癌種偵測血液檢測 Galleri（50 歲以上成人）
- URL：https://www.fda.gov/news-events/press-announcements/first-fda-approval-multi-cancer-detection-blood-test-adults-aged-50-and-older
- 發布日期：2026-12-15
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：美國食品藥物管理局（FDA）15 日核准 GRAIL 的 Galleri，這是第一個獲 FDA 核准的多癌種偵測（multi-cancer detection）檢測，適用於 50 歲以上、未因疑似癌症接受評估的成人，以單次抽血篩檢多種癌症。Galleri 分析血中游離 DNA 的甲基化型態，並以次世代定序偵測，若出現「偵測到癌症訊號」會再預測訊號來源器官。核准依據為 PATHFINDER 2（約 3.5 萬人）與英國 NHS-Galleri（逾 14 萬人）兩項研究：PATHFINDER 2 中偵測出 35% 的癌症、未罹癌者中有 99.85% 得到陰性結果、偽陽性率 0.15%；NHS-Galleri 偵測出 31.6%，偽陽性率 0.26%。FDA 說明靈敏度隨癌症分期上升，主要風險為偽陽性與偽陰性，核准途徑為上市前核准（PMA），先前已獲突破性醫療器材認定。
- 備註：存檔 C01-fda-gov-galleri-mced.html（200）；日期取頁面「For Immediate Release December 15, 2026」與 FDA RSS pubDate；H1 取自原頁；第三方報導（Fierce、MedTech Dive）提到的售價與專家小組投票未納入摘要

### 34. Nature Medicine：開源 32B 推理模型 RaDaR 的罕病診斷隨機對照試驗
- 原始標題：A reasoning large language model for rare-disease diagnosis: a randomized AI physician-assistance trial
- 標題：Nature Medicine：開源 32B 推理模型 RaDaR 的罕病診斷隨機對照試驗
- URL：https://www.nature.com/articles/s41591-026-04765-0
- 發布日期：2026-12-09
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Nature Medicine 發表 RaDaR（Rare Disease Navigator），這是用於罕見疾病診斷的開源推理大型語言模型，參數 320 億，以 49,170 筆公開自由文字病例與 104,666 筆合成病例，透過推理蒸餾與直接偏好最佳化（DPO）訓練。摘要指出，RaDaR 在公開基準與四個外部驗證資料集上，表現優於所評估的開源模型，包括 6710 億參數的 DeepSeek-R1。回溯性世代研究中，RaDaR 在臨床懷疑該診斷之前，已將最終診斷排進前五名建議的比例為 61.1%，平均提早 1.9 個月。隨機化醫師輔助試驗中，RaDaR 輔助使醫師的罕病診斷準確率（主要結果）比僅用網路搜尋高 21.4 個百分點（P < 0.0001）。作者也指出合成資料對長尾罕病提供有用的訓練訊號，試驗註冊編號為 ChiCTR2500115619。
- 備註：存檔 C15-nature-com-radar.html（200）；日期取 JSON-LD datePublished 2026-12-09 與 dc.date；全文為訂閱內容，摘要僅依原頁摘要（Abstract）撰寫；發布日在與上一期重疊的 12-05 至 12-12 區間，但未被前兩期引用；網路上轉述的受試醫師人數說法不一，未納入

### 35. FDA 提出近 40 年來首次大幅修改臨床試驗法規的提案，並公布九組加速 IND 試辦配對
- 原始標題：FDA Proposes First Major Clinical Trial Regulatory Overhaul in 40 Years, Advances Operation TrialBlazer
- 標題：FDA 提出近 40 年來首次大幅修改臨床試驗法規的提案，並公布九組加速 IND 試辦配對
- URL：https://www.fda.gov/news-events/press-announcements/fda-proposes-first-major-clinical-trial-regulatory-overhaul-40-years-advances-operation-trialblazer
- 發布日期：2026-12-18
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：FDA 18 日表示，作為 Operation TrialBlazer 的兩項行動，一是提出近 40 年來首次大幅修改臨床試驗法規框架的規則提案，二是選出九組試驗委託者與合格研究機構（QRI）配對，參與加速首次人體試驗的「Expedited IND 試辦計畫」。提案重點包括要求委託者依風險比例進行品質管理、釐清新型試驗設計下的監督責任、更新規定以涵蓋採用創新試驗設計、數位健康技術與新型資料來源的現代臨床試驗並確保資料完整性與可靠性、刪減部分文書要求，並與國際調和指引接軌。FDA 代理局長 Sara Brenner 表示現行法規自 1987 年以來未有重大修訂；試辦計畫收到逾 100 件申請；FDA 藥物評估暨研究中心主任表示，入選配對涵蓋腫瘤、罕病與慢性病等領域，產品類型從小分子到細胞及基因治療。以上為提案，尚未定案。
- 備註：存檔 C03-fda-gov-trialblazer.html（200）；日期取頁面「For Immediate Release December 18, 2026」與 FDA RSS pubDate；摘要區分「提案」與「已選出試辦配對」；STAT 同日報導未納入摘要

### 36. FDA 首度授權人用 xylazine 偵測檢測（一款實驗室檢測、一款尿液快篩）
- 原始標題：FDA Grants First Authorizations for Xylazine Detection Tests for Human Use
- 標題：FDA 首度授權人用 xylazine 偵測檢測（一款實驗室檢測、一款尿液快篩）
- URL：https://www.fda.gov/news-events/press-announcements/fda-grants-first-authorizations-xylazine-detection-tests-human-use
- 發布日期：2026-12-18
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：FDA 18 日首度授權用於初步偵測 xylazine（賽拉嗪，一種未核准用於人類的獸用鎮靜劑，越來越常被發現混入非法毒品供應）的濫用藥物檢測，獲授權者為 Ark Diagnostics 的 ARK Xylazine Assay 與 Instanosis 的 Instanosis Xylazine Rapid Test（尿液）。前者供實驗室搭配自動化臨床化學分析儀使用，後者為可在照護現場與店頭自購（OTC）使用的側向流動試紙，五分鐘內以目視判讀。兩者皆以每毫升 10 奈克為判定閾值，並以液相層析串聯質譜（LC-MS/MS）驗證，只提供初步結果，陽性需以更專一的方法確認。授權走 De Novo 途徑，同時建立「濫用藥物檢測系統」新分類規則，未來同類產品可走 510(k) 上市。
- 備註：存檔 C02-fda-gov-xylazine-tests.html（200）；日期取頁面「For Immediate Release December 18, 2026」與 FDA RSS pubDate；屬體外診斷器材，與 AI 關聯弱，偏醫療法規事件

### 37. 事後避孕藥將試辦「處方、指示」雙軌制，民眾線上取得 QR 碼到指定藥局服用
- 原始標題：事後避孕藥試辦雙軌制　線上取碼到指定藥局服用
- 標題：事後避孕藥將試辦「處方、指示」雙軌制，民眾線上取得 QR 碼到指定藥局服用
- URL：https://www.cna.com.tw/news/ahel/202612180344.aspx
- 發布日期：2026-12-18
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：5/10
- 摘要：中央社報導，衛福部食藥署規劃事後避孕藥試辦「處方、指示」雙軌用藥模式：維持原處方藥許可證及管理方式，另核發具附款限制的指示藥許可證，藥品僅供應符合資格的指定藥局，僅開放單一成分與劑量「Levonorgestrel 1.5 mg」，藥商須留存運銷紀錄。配套包括試辦藥局的藥師須完成資格認定與教育訓練、具備保障隱私的諮詢空間，並規劃建置線上資訊系統做用藥初步評估與就醫引導，符合條件者持系統產生的 QR Code 到藥局，由藥師評估後給藥並完成給藥紀錄；系統建置將兼顧資料保護與隱私，並朝「當場服用」研議防代領。衛福部次長林靜儀說「還沒有要改類」；食藥署表示預計 2027 年第 1 季公布試辦計畫。
- 備註：存檔 C23-cna-ecp-pilot.html（200）；日期取 JSON-LD datePublished 2026-12-18T22:56+08:00；屬藥政與流程設計，與科技關聯弱（僅線上評估系統與 QR Code 部分），納入主要為補台灣衛福部來源，權重刻意壓低；食藥署新聞稿原頁未另行開啟，細節來自中央社轉述

### 38. Kodiak AI 啟動商用無人駕駛卡車高速公路服務，為 IKEA 運貨
- 原始標題：Kodiak AI makes the leap to commercial driverless trucking on public highways
- 標題：Kodiak AI 啟動商用無人駕駛卡車高速公路服務，為 IKEA 運貨
- URL：https://techcrunch.com/2026/12/14/kodiak-ai-makes-the-leap-to-commercial-driverless-trucking-on-public-highways/
- 發布日期：2026-12-14
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TechCrunch 報導，自駕卡車新創 Kodiak AI 週一表示，一輛無人駕駛大型卡車已在德州州際公路上每天為 IKEA 運貨，車內沒有人類安全員，標誌其商用無人駕駛高速公路服務啟動。目前僅有一輛無人卡車行駛 I-45 達拉斯至休士頓路段，公司表示計畫在 2026 年底前讓五輛無人卡車上路，部分可能為其他客戶載貨。Kodiak 與 IKEA 合作四年，累計運送近 1,400 趟、行駛逾 80 萬英里，直到 12 月 5 日之前卡車上都有安全員。報導指出，此舉使 Kodiak 與同在德州營運無安全員貨運的 Aurora 正面競爭；Kodiak 另有賣給 Atlas Energy 的 37 輛無人卡車在二疊紀盆地作業，以及 2028 年起交付 75 輛給 DTL Transport 的約定。
- 備註：存檔 C07-techcrunch-com-kodiak.html（200）；日期取 article:published_time 2026-12-14T23:13Z；內容為記者敘述加公司說法，「計畫五輛」為公司對 TechCrunch 的說法

### 39. Waymo 安全資料中心更新：3.39 億英里、新增六個城市資料
- 原始標題：339 Million Miles Later: New Data Shows Waymo Prevents Over Two Injury Crashes Every Day
- 標題：Waymo 安全資料中心更新：3.39 億英里、新增六個城市資料
- URL：https://waymo.com/blog/shorts/dec2026safetyhub/
- 發布日期：2026-12-16
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Waymo 在 12 月 16 日公布其安全影響資料中心（Safety Impact Data Hub）的最新更新，稱這是迄今範圍最廣的安全資料報告，新增達拉斯、休士頓、邁阿密、納許維爾、奧蘭多與聖安東尼奧六個城市有統計意義的資料，涵蓋截至 2026 年 9 月、11 個營運區域、3.39 億英里完全自駕里程。Waymo 稱與人類駕駛相比，Waymo Driver 的嚴重傷害以上事故減少 95%（約 20 倍）、任何傷害回報事故減少 84%、安全氣囊啟動事故減少 83%；六個新城市的任何傷害回報事故都有統計顯著的減少，安全氣囊啟動事故在六城中的五城有顯著減少。文中另稱這些發現獲近期第三方保險理賠資料佐證。以上皆為 Waymo 自行揭露的數據。
- 備註：存檔 C21-waymo-com-dec2026safetyhub.html（200）；日期取 JSON-LD datePublished 2026-12-16 與頁面日期；頁面有兩個 H1，第一個為欄目標題「From the road — December 16, 2026」，第二個即上列原始標題；數字皆為 Waymo 自述，非獨立查證；上一期已引用的是 Swiss Re 研究與 holidays-expansion，本篇是新事件

### 40. 德州 Round Rock 發生 Tesla Cybercab 單車撞擊事故，NHTSA 表示已知悉
- 原始標題：Tesla Cybercab crash in Texas comes amid robotaxi expansion
- 標題：德州 Round Rock 發生 Tesla Cybercab 單車撞擊事故，NHTSA 表示已知悉
- URL：https://techcrunch.com/2026/12/17/tesla-cybercab-crash-in-texas-comes-amid-robotaxi-expansion/
- 發布日期：2026-12-17
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TechCrunch 報導，一輛無乘客的 Tesla Cybercab 週二（12 月 15 日）在奧斯汀北方的 RM 620 路段撞上路邊屏障，沒有人受傷。根據 Round Rock 警方的初步調查，該車是為了閃避潛在碰撞而採取閃避動作；現場有 Tesla 代表，未開罰單，警方已向 Tesla 調閱影像。美國國家公路交通安全管理局（NHTSA）告訴 TechCrunch，已知悉此事並與 Tesla 聯繫以取得更多資訊，但並未展開正式調查。報導指 Tesla 在 12 月初把服務範圍擴大到 Round Rock 與 Cedar Park，多名顧客在社群媒體表示事後 Round Rock 一帶無法使用服務，Tesla 未回應置評。目前 Cybercab 在奧斯汀、達拉斯與邁阿密營運。
- 備註：存檔 C05-techcrunch-com-cybercab-crash.html（200）；日期取 article:published_time 2026-12-17T22:55Z；NHTSA 官網常 403，改用 TechCrunch 轉述 NHTSA 回覆；「服務不可用」來自顧客在社群媒體的說法與 Robotaxi Tracker，屬未證實資訊

### 41. 歐盟國家投票通過 Tesla 輔助駕駛軟體，可在歐盟全境銷售
- 原始標題：Tesla gets green light to sell its assisted-driving software across the EU
- 標題：歐盟國家投票通過 Tesla 輔助駕駛軟體，可在歐盟全境銷售
- URL：https://techcrunch.com/2026/12/15/tesla-gets-green-light-to-sell-its-assisted-driving-software-across-the-eu/
- 發布日期：2026-12-15
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TechCrunch 報導，歐盟國家投票通過 Tesla 的先進駕駛系統，Tesla 在 X 上表示，待歐盟執行委員會公布核准後，將開始對客戶推出該輔助駕駛軟體。德國聯邦交通部週二的聲明指出，這項決定是在 Tesla、荷蘭核准機關 RDW 與歐盟成員國的密集技術諮詢之後做出；該部並表示，Tesla 同意做出多項調整以取得核准，包括速度限制、更名與改善駕駛監控。報導指在歐洲此功能已改稱 Tesla Assisted Driving，美國仍沿用 Full Self-Driving 名稱，但系統本身相同。此前荷蘭已在 4 月成為第一個核准的國家，歐盟層級核准可讓 Tesla 以月費訂閱在整個區域擴大營收。
- 備註：存檔 C06-techcrunch-com-tesla-eu-fsd.html（200）；日期取 article:published_time 2026-12-15T17:25Z；「待執委會公布核准」為 Tesla 在 X 的說法，經 TechCrunch 轉述；德國交通部聲明未另行開啟

### 42. 台灣高鐵與 JR 東海簽署備忘錄，34 組列車汰換以 S0 系為優先參考車型
- 原始標題：高鐵34組列車汰換鎖定「S0系」　目標2033年起交車
- 標題：台灣高鐵與 JR 東海簽署備忘錄，34 組列車汰換以 S0 系為優先參考車型
- URL：https://www.cna.com.tw/news/ahel/202612180281.aspx
- 發布日期：2026-12-18
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：中央社報導，台灣高鐵與 JR 東海 18 日在東京簽署合作備忘錄（MOU），高鐵董事長史哲宣布將啟動 34 組列車汰舊換新計畫，目標 2033 年開始交車，並以 JR 東海預計 2029 年投入使用的「S0 系」列車作為優先參考車型。高鐵前一天已與日立東芝聯盟簽約，再採購 12 組 N700ST 型列車，金額 1,247.07 億日圓（約新台幣 249.41 億元），預計 2030 年底 24 組 N700ST 全數抵台，車隊規模上看 58 組。JR 東海會長金子慎表示，S0 系搭載自動駕駛系統，地震時可更早預警停車；報導引述台灣高鐵依 JR 東海公開資訊的說明，S0 系車窗將搭載支援 5G 的透明玻璃天線，耗電量較低，從地震偵測到煞車作動時間更快。
- 備註：存檔 C09-cna-hsr-s0.html（200）；日期取 JSON-LD datePublished 2026-12-18T18:14+08:00；備忘錄內容為合作與參考車型，原頁未提及 S0 系採購；S0 系特性來自台灣高鐵新聞稿與 JR 東海公開資訊，經中央社轉述

### 43. 國土署召開第9場土石方再生利用辦法說明會，強調運送須裝GPS車機全程追蹤
- 原始標題：建立土石方新制嚴格把關流向與再利用 國土署：廣徵各界意見 共同守護國土及農地安全
- 標題：國土署召開第9場土石方再生利用辦法說明會，強調運送須裝GPS車機全程追蹤
- URL：https://www.moi.gov.tw/News_Content.aspx?n=2&s=343985
- 發布日期：2026-12-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：內政部國土管理署 12 月 17 日召開第 9 場「營建土石方再生利用管理辦法（草案）」說明會，這場徵詢環保團體意見，並回應廢土進農地與盜採天坑就地洗白的質疑。國土署表示，新制要讓土方從產出、運送到去化全程可追蹤，只能送往合法場所，再利用須經主管機關核准並符合土壤品質檢驗標準，且僅限未夾雜廢棄物與污染物質的原土及粒料。土石方清運車輛皆須裝載 GPS 車機，運輸軌跡可追蹤與查核，違規者有罰鍰、停工或停業等裁罰。經濟部與農業部正在修訂盜濫採場址整復及農地土壤改良的管理規定。原頁為辦法草案說明會，仍在徵詢意見階段。
- 備註：存檔 D06-moi-gov-tw-soil-flow.html；curl 200（moi.gov.tw 先以 cookie jar 取列表頁再抓內頁）；日期取頁面「發布日期：115-12-17 15:25」（民國 115 年）；原頁標題在 h3，頁面 h1 只是網站名。營建署已改制為國土管理署。

### 44. MIT 媒體實驗室以機器人電紡海藻奈米纖維，做出每平方公尺僅約 2 公克的建築膜結構
- 原始標題：From waste to walls: Growing buildings out of seaweed
- 標題：MIT 媒體實驗室以機器人電紡海藻奈米纖維，做出每平方公尺僅約 2 公克的建築膜結構
- URL：https://news.mit.edu/2026/waste-walls-growing-buildings-out-seaweed-1217
- 發布日期：2026-12-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：MIT 媒體實驗室 Critical Matter 團隊的 Electrospun Architecture 專案，用機械手臂把褐藻中的海藻酸鹽電紡成奈米纖維，施加高電壓使纖維在可重複使用的鋁框上成膜，過程沒有數位藍圖，形態在材料生成時才出現。示範的 Electrospun Pavilion 是3.25 公尺的圓頂，每平方公尺約用 2 公克材料，原頁稱約為 ETFE 薄膜的 175 分之 1，膜遇水可溶解並重複使用，電源功率低於 1 瓦。成果以論文發表於 2026 年 ACADIA 研討會。原頁說明目前膜材仍脆弱且易溶於水，較適合室內與展覽，團隊正改善耐久性與工具速度。
- 備註：存檔 D04-news-mit-edu-seaweed-buildings.html；curl 200；日期取頁面 Publication Date：December 17, 2026；37% 排放與近半材料開採數字為原頁引述聯合國環境署與國際資源委員會報告。

### 45. 熊谷組與住友林業施工銀座12層樓混合木造飯店，首度實案採用熊谷組2小時耐火規格「ドレスウッドCFT柱」
- 原始標題：銀座に12階建てハイブリッド木造ホテル　熊谷組と住友林業が施工
- 標題：熊谷組與住友林業施工銀座12層樓混合木造飯店，首度實案採用熊谷組2小時耐火規格「ドレスウッドCFT柱」
- URL：https://built.itmedia.co.jp/bt/articles/2612/17/news082.html
- 發布日期：2026-12-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：ITmedia BUILT 報導，熊谷組於 12 月 7 日公布與住友林業合組 JV 施工的「（仮称）木挽ビルホテル計画」所導入的耐火與木質化技術。日鉄興和不動產開發、三菱地所設計設計監理，位於東京銀座七丁目，地上 12 層地下 1 層，延床面積約 9,742 平方公尺，客房 130 間。計畫首度在實案採用熊谷組開發、可達 2 小時耐火的「ドレスウッドCFT柱」，並搭配可在拆解時分離回收的木質耐火部材「環境配慮型λ-WOODII」等。2026 年 10 月動工，預定 2029 年 10 月開業，並入選國土交通省令和 8 年度（2026 年度）優良木造建築物等整備推進事業的先導枠。
- 備註：存檔 D01-built-itmedia-ginza-wood-hotel.html；curl 200，Shift_JIS 以 cp932 解碼；日期取 JSON-LD datePublished 2026-12-17T19:00+09:00（頁面「2026年12月17日 19時00分 公開」）；熊谷組原始發表日 2026-12-07 也在窗內，但原始新聞稿未開；H1 後的「：木造／木質化」為分類標籤。令和8年度即 2026 年度。

### 46. MVRDV 與 Y.C. Hsu Architect & Associates 完成彰化濱海工業區「Sun Rock」，外殼全覆光電板
- 原始標題：MVRDV and Y.C. Hsu Architect & Associates Complete Photovoltaic Building for Clean Energy Harvesting in Taiwan
- 標題：MVRDV 與 Y.C. Hsu Architect & Associates 完成彰化濱海工業區「Sun Rock」，外殼全覆光電板
- URL：https://www.archdaily.com/1190545/mvrdv-and-yc-hsu-architect-and-associates-complete-photovoltaic-building-for-clean-energy-harvesting-in-taiwan
- 發布日期：2026-12-18
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：ArchDaily 報導 MVRDV 與 Y.C. Hsu Architect & Associates 完成位於彰化濱海工業區的「Sun Rock」，為台電設計，內含辦公室、維修工坊與倉儲，用來存放與維護變壓器、感測器與風機等再生能源設備。圓弧外形外表面幾乎全覆蓋 2,270 片光電板，南側向下傾斜以增加正午受光面，北側為圓頂以捕捉早晚日照。大樓於 2026 年 12 月 17 日完工，面積 12,900 平方公尺，建築師稱預期年發電約 100 萬度，並盼每年向電網提供近 50 萬度剩餘電力。發電量為建築師估算值。
- 備註：存檔 D05-archdaily-com-mvrdv-pv-taiwan.html；curl 200；日期取頁面「Published on December 18, 2026」；發電量與「相當燃燒逾 100 公噸原油」為建築師說法；ArchDaily 為建築專業媒體，權重偏中。

### 47. Sphere Entertainment 與環球度假村宣布擬在奧蘭多興建約1.8萬席 Sphere
- 原始標題：Sphere Entertainment and Universal Destinations & Experiences Announce Intent to Develop a Sphere Venue at Universal Orlando
- 標題：Sphere Entertainment 與環球度假村宣布擬在奧蘭多興建約1.8萬席 Sphere
- URL：https://www.nbcuniversal.com/article/sphere-entertainment-and-universal-destinations-experiences-announce-intent-develop-sphere-venue
- 發布日期：2026-12-16
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Sphere Entertainment 與康卡斯特 NBCUniversal 旗下的環球目的地與體驗事業，宣布有意在奧蘭多環球度假村新樂園 Epic Universe 旁興建 Sphere 場館，座位約 1.8 萬席。新館將配備外牆 LED 的 Exosphere、16K x 16K 的內部媒體平面（原頁稱為全球最高解析度 LED 螢幕）、Sphere Immersive Sound、觸覺座椅與 4D 環境特效，節目含 Sphere Experiences 沉浸式製作、駐演與大型活動。原頁稱預估營建期約 2,000 個工作、營運期 3,000 個工作，年經濟效益逾 36 億美元。Sphere 與 VICI Properties 就融資達成原則協議，整案仍待簽訂正式協議，屬計畫階段。
- 備註：存檔 D15-nbcuniversal-sphere-orlando.html；curl 200；日期取頁面日期「December 16, 2026」（JSON-LD datePublished 為 2026-12-15T23:00Z，與頁面日期差一天，採頁面日期，與 TicketNews 同事件 12-16 報導一致）；第三方交叉：TicketNews 同日報導（D14 存檔，datePublished 2026-12-16T14:44Z）說明尚未公布造價、動工與開幕時程，該句不在摘要；MusicBusinessWorld 對 curl 回 403（Cloudflare）未採用。

### 48. 「神隱少女」舞台劇新版世界巡演首站在國家戲劇院，結合演員、木偶與舞台機關
- 原始標題：「神隱少女」舞台劇新版登場  世界巡演第一站在台灣
- 標題：「神隱少女」舞台劇新版世界巡演首站在國家戲劇院，結合演員、木偶與舞台機關
- URL：https://www.cna.com.tw/news/acul/202612160346.aspx
- 發布日期：2026-12-16
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：中央社報導，東寶製作的真人舞台劇「神隱少女」新版展開世界巡演，首站在台灣，12 月 17 日起在台北國家戲劇院演出，預計演到 2027 年 1 月 31 日。聯合數位文創董事長兼總經理李彥甫表示，團隊與日方討論了 4 年才爭取到訪台，場次已從原訂 50 場加開至 52 場，目前僅部分場次尚有少量席次。由曾執導音樂劇《悲慘世界》的英國導演凱爾德（John Caird）打造，運用演員、木偶與舞台機關的精密配合，並由現場樂團演奏久石讓的配樂。演員福地桃子表示，操偶讓神靈與奇幻生物在舞台上顯得像真的。
- 備註：存檔 D18-cna-com-tw-spirited-away-stage.html；curl 200；日期取 JSON-LD datePublished 2026-12-16T20:35+08:00；本篇偏演出報導，科技成分為舞台機關與操偶，程式設計師關聯度較低，可列備選。

### 49. 蔡依林大巨蛋6場演唱會24萬張門票開賣，系統一度異常、出現「偵測異常流量」警示
- 原始標題：蔡依林演唱會售票爆災情　系統異常粉絲無法登入
- 標題：蔡依林大巨蛋6場演唱會24萬張門票開賣，系統一度異常、出現「偵測異常流量」警示
- URL：https://www.cna.com.tw/news/amov/202612140174.aspx
- 發布日期：2026-12-14
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：中央社報導，蔡依林將於 2027 年 1 月 22 至 24 日、29 至 31 日在台北大巨蛋舉辦「PLEASURE世界巡迴演唱會」，6 場約 24 萬張門票 12 月 14 日中午 12 時在遠大售票系統開賣，因大批粉絲短時間湧入，售票系統一度異常，很多人無法登入，也有粉絲留言稱一直被登出，畫面跳出「偵測異常流量」警示。也有人在信用卡刷卡時遇到頁面問題或刷卡失敗，報導列出可能原因包括發卡銀行授權壅塞、重複 3D 驗證導致銀行判定失敗等。原頁未說明實名制或反黃牛措施，系統異常只歸因於大批粉絲短時間湧入。
- 備註：存檔 D11-cna-com-tw-jolin-ticketing.html；curl 200；日期取 JSON-LD datePublished 2026-12-14T16:23+08:00（12-14 19:45 更新）；已 grep 原頁確認無實名制字樣；同站延伸報導「蔡依林6場演唱會24萬張門票售罄 18日釋票」未開。

### 50. 舒默要求 StubHub 撤回新仲裁規則，否則將呼籲 FTC 調查
- 原始標題：Schumer Demands StubHub Scrap New Arbitration Rules, Threatens FTC Investigation
- 標題：舒默要求 StubHub 撤回新仲裁規則，否則將呼籲 FTC 調查
- URL：https://www.ticketnews.com/2026/12/schumer-stubhub-arbitration-ftc/
- 發布日期：2026-12-18
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：5/10
- 摘要：TicketNews 報導，美國參議院民主黨領袖舒默致函 StubHub 執行長，要求在新使用者協議生效（一般排定於 2027 年 1 月 8 日）前撤回仲裁政策調整，限期 12 月 31 日回覆七組問題，否則將呼籲聯邦貿易委員會（FTC）調查。修訂條款取消先前對求償 1 萬美元以下的顧客、經請求即代付仲裁費的承諾，消費者啟動仲裁可能需付最高 225 美元申請費（合格者可申請減免），非正式爭議解決期由 30 天延長為 90 天，需以掛號寄出正式通知，並設一年的一般請求時效。StubHub 回應修訂與其他公司的服務條款一致，且 FanProtect 保證未變。
- 備註：存檔 D16-ticketnews-schumer-stubhub.html；curl 200；日期取 datePublished 2026-12-18T17:07Z；「AI 客服不能獨立改動條款」句原頁有但摘要未寫；TicketNews 為產業媒體，權重偏中；為轉售平台消費者權益議題，與技術關聯較弱，列備選。

### 51. Spotify 簡化 Local Files，可從 Create 選單匯入自己的音訊並跨裝置播放
- 原始標題：Bring Your Audio to Spotify and Listen Across All Your Devices
- 標題：Spotify 簡化 Local Files，可從 Create 選單匯入自己的音訊並跨裝置播放
- URL：https://newsroom.spotify.com/2026-12-17/local-files-import-your-audio/
- 發布日期：2026-12-17
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Spotify 官方宣布更新 Local Files：使用者可在行動或桌面版的 Create 選單選「Import to Your Library」匯入自己的音訊，之後在手機、電腦與電視等裝置都能播放，匯入檔案預設私人，想分享的音樂可開放最多 10 人存取並隨時收回。Spotify 說明這是個人聆聽功能，匯入音訊不產生版稅、不能變現，也不會出現在搜尋、推薦或排行榜，不與藝人發行競爭。新體驗正在部分市場向 18 歲以上的免費與付費用戶推出，原頁稱擴大推出時部分內容可能調整並設有使用上限，既有 Local Files 會保留並不計入上限。
- 備註：存檔 D21-newsroom-spotify-local-files.html；curl 200；日期取 JSON-LD datePublished 2026-12-17T14:00Z；「不會與藝人競爭」為 Spotify 官方說法，原頁並未提到 AI 音樂。

### 52. Deadline：全 AI 長片《Gods Don't Give Gifts》將於1月22日在北美數百家戲院上映，稱為首部獲中等規模院線上映者
- 原始標題：Gossip Goblin AI Film ‘Gods Don’t Give Gifts’ Preps For Historic Theatrical Bow With Fan Site, Foreign Pre-Sales, Early Screenings
- 標題：Deadline：全 AI 長片《Gods Don't Give Gifts》將於1月22日在北美數百家戲院上映，稱為首部獲中等規模院線上映者
- URL：https://deadline.com/2026/12/gossip-goblin-ai-film-gods-dont-give-gifts-screenings-1237254240/
- 發布日期：2026-12-18
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Deadline 獨家報導，《Gods Don’t Give Gifts》被稱為首部獲得中等規模院線上映的全 AI 長片，將於 1 月 22 日在美加數百家戲院首映，上映檔數未定，出資方預期少於 1,000，由亞馬遜等出資支持的 AI 公司 Fable 發行，導演為 YouTube 創作者 Gossip Goblin（本名 Zack London，頻道 160 萬訂閱）。Fable 架設讓影迷申請所在地場次的網站，製片人 Saatchi 稱已收到近 1 萬筆請求，放映前會播放呈現人類協作者（配音、作曲等）的幕後花絮。製片人稱 12 月在洛杉磯 125 席影廳為期一週的獎項資格放映有數場完售，總票房未公布；影藝學院拒絕認定其具最佳動畫長片資格。
- 備註：存檔 D20-deadline-gossip-goblin-ai-film.html；curl 200；日期取 JSON-LD datePublished 2026-12-18T20:12Z（頁面 December 18, 2026 12:12pm）；與 Iron Lung 的比較、IndieWire 評價為原頁引述；影視新聞偏業界，程式設計師關聯在 AI 生成影像的商業化。

### 53. Netflix 技術部落格：以 bubblewrap 與 seatbelt 沙箱隔離、觀測並管控 AI 代理人
- 原始標題：Isolating, observing and controlling AI agents
- 標題：Netflix 技術部落格：以 bubblewrap 與 seatbelt 沙箱隔離、觀測並管控 AI 代理人
- URL：https://netflixtechblog.com/isolating-observing-and-controlling-ai-agents-c8f6e4c505e7
- 發布日期：2026-12-15
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Netflix 說明讓開發者自選代理人框架與模型的情況下，如何讓 AI 代理人可隔離、可觀測、可管控。作法是在代理人原本執行的環境外加一層隔離包裝：Linux 用 bubblewrap、macOS 用 seatbelt，並搭配控管 L4／L7、TLS 與 DNS 流量的 MITM 代理，以及協調政策的管理伺服器；代理人拿不到真實憑證，而是由代理附上其唯一身分，活動回報給集中收集器。政策以 protobuf 格式定義，可套用到個別代理。文中也提到先前的「學習模式」加逐筆核准導致權限清單膨脹，後試過以「zones」讓特定指令升級執行，原頁稱沒有幫助且已大致棄用，改由平台統一制定政策；工作者可選擇退出沙箱，用以收集摩擦點。
- 備註：存檔 D22-netflixtechblog-isolating-ai-agents.html（原頁對 curl 回 403，改用 netflixtechblog.com/feed 的 RSS 項目內容，pubDate 為 Tue, 15 Dec 2026 18:05:53 GMT）；副標「How Netflix sandboxed agents without slowing developers down」；主題偏 AI／資安，建議主編視需要改歸 AI 科技或軟硬體資訊安全；同日另有「How Netflix Sees Inside GenAI Requests」（存檔 D23，同為 RSS）未列正式。

### 54. Netflix 確認取得2030與2034年世界盃美國轉播權，據報金額最高40億美元
- 原始標題：Netflix取得未來兩屆世足美國轉播權　觀眾收看恐得付費
- 標題：Netflix 確認取得2030與2034年世界盃美國轉播權，據報金額最高40億美元
- URL：https://www.cna.com.tw/news/aspt/202612180289.aspx
- 發布日期：2026-12-18
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：中央社洛杉磯綜合外電報導，Netflix 12 月 17 日證實取得未來兩屆 FIFA 世界盃（2030、2034）在美國的英語與西班牙語轉播權，每屆 104 場全程直播，觀眾可透過平台所有訂閱方案收看，並計劃免費提供轉播內容給全美數以萬計的酒吧、餐廳與地方性場所。報導指協議金額據報導最高達 40 億美元，消息 11 日首度曝光，美媒報導金額介於 35 億至 40 億美元。民主黨眾議員萊恩要求 FIFA 與 Netflix 承諾提供含廣告、免付費訂閱的收看管道。
- 備註：存檔 D25-cna-netflix-worldcup.html；curl 200；日期取 JSON-LD datePublished 2026-12-18T18:39+08:00；金額為媒體報導而非官方公布；英文專有名詞 FIFA 原文；Deadline 同日有英文報導未採用。

### 55. 動畫新秀孵育計畫第4屆成果發表，部分提案運用AI輔助製作，6組皆完成台語配音
- 原始標題：畢製直通業界　動畫新秀孵育計畫助挑戰國際舞台
- 標題：動畫新秀孵育計畫第4屆成果發表，部分提案運用AI輔助製作，6組皆完成台語配音
- URL：https://www.cna.com.tw/news/acul/202612180274.aspx
- 發布日期：2026-12-18
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：中央社報導，由動畫特效協會主辦、文化部補助的「動畫新秀孵育計畫」第 4 屆 12 月 18 日在台北舉辦成果發表會，學生在動畫公司業師指導下創作畢業製作，至今有 11 名新秀接軌業界，今年另增 3 週的職前夏令營，含 Blender 3D 零基礎培訓。共 6 組團隊發表原創動畫提案，作品採用 2D、3D 形式，部分運用人工智慧輔助製作，6 組全數完成台語配音版本；「起司司之旅」團隊在兔將影業輔導下以 AI 工具 Core Studio 製作提案樣片，「I See! You See?」入選 2026-2027 TAICCA x GOBELINS Paris 國際動畫開發培訓工作坊。
- 備註：存檔 D26-cna-animation-incubation.html；curl 200；日期取 JSON-LD datePublished 2026-12-18T17:56+08:00（20:36 更新）；台灣影視政策與人才培育類新聞，科技成分為 AI 輔助製作與 Blender 培訓。

### 56. NASA 在飛機與地面站之間傳送單一光子，稱為美國研究人員首例
- 原始標題：NASA Takes Quantum Communications to Skies
- 標題：NASA 在飛機與地面站之間傳送單一光子，稱為美國研究人員首例
- URL：https://www.nasa.gov/aeronautics/quantum-communications-first/
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：NASA 格倫研究中心的測試中（原頁圖說標示 2026 年 10 月的畫面，內文稱三階段飛行測試的第一階段於 12 月結束），研究人員讓搭載雷射通訊設備的 Pilatus PC-12 飛機與地面站之間傳送單一光粒子，NASA 稱這是美國研究人員的首例，是把既有空中系統納入全國量子網路的初步一步。地面端以屋頂望遠鏡系統即時追蹤飛機並維持雷射量子連結。NASA 量子航太通訊（QUARC）團隊所屬的原頁說明，量子網路目前多用光纖且適合較短距離，長距離會損失品質，飛機可望補足距離落差。首席工程師 John Lekki 說測試表現接近預期。原頁說明研究人員仍在研究這類系統的運作方式。
- 備註：存檔 D32-nasa-gov-quantum-communications.html；curl 200；日期取 JSON-LD datePublished 2026-12-18T14:22-05:00（頁面 Dec 18, 2026）；圖說標示 10 月測試、內文稱第一階段 12 月結束，發布為 12 月。

### 57. MIT 林肯實驗室量子鑽石向量磁感測器技轉業界，可望在無 GPS 環境下以地磁導航
- 原始標題：Quantum magnetic sensor enables navigation in GPS-denied environments
- 標題：MIT 林肯實驗室量子鑽石向量磁感測器技轉業界，可望在無 GPS 環境下以地磁導航
- URL：https://news.mit.edu/2026/quantum-magnetic-sensor-enables-navigation-in-gps-denied-environments-1218
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：MIT 林肯實驗室與美國國防創新單位（DIU）及 Frequency Electronics（FEI）合作，把以鑽石氮空缺中心為基礎的向量磁感測器從實驗室推向實地，作為 GPS 受干擾時的替代導航。系統比對所處位置的地殼磁場與磁場地圖來定位；現有磁導航感測器為只量大小的純量感測器，林肯實驗室的感測器可同時量大小與方向，原頁稱是首個做到而劣化不致妨礙使用的。2022 年飛行測試顯示在磁場變化小的區域仍能運作，一般條件下準確度為純量平台的 2 倍；2025 與 2026 年又有飛行測試，感測器已於 2025 年轉移給 FEI，並正與其整合到空中平台。團隊長期目標是晶片級版本。
- 備註：存檔 D31-news-mit-edu-quantum-magnetic-navigation.html；curl 200；日期取頁面 Publication Date：December 18, 2026。

### 58. Nature：三組團隊在極端高壓下實現約0°C的超導，為氫化鑭鈧材料
- 原始標題：Superconductors achieve temperature milestone after decades
- 標題：Nature：三組團隊在極端高壓下實現約0°C的超導，為氫化鑭鈧材料
- URL：https://www.nature.com/articles/d41586-026-04102-y
- 發布日期：2026-12-16
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Nature 新聞報導，中國吉林大學團隊製出由氫、鑭與鈧組成的材料，在約水的冰點 0°C（273 K）下可無電阻導電；另外兩個實驗室隨後確認，三組結果 12 月 16 日同日刊登於 Nature。該材料須在鑽石砧壓腔中承受比海平面大氣高數百萬倍的壓力才形成並具超導性，報導稱不太可能有實際應用，受訪物理學家則稱作為原理驗證非常重要。前一個紀錄是 2019 年氫化鑭的 260 K。報導也提到先前 Ranga Dias 資料造假事件使該領域受質疑，這次重複驗證具重要性。
- 備註：存檔 D36-nature-com-superconductors-milestone.html；curl 200；日期取 JSON-LD datePublished 2026-12-16；原頁在「Three's company」段後出現登入牆，摘要只引用可見前半段；研究團隊所屬機構為中國大學，但來源是 Nature 新聞，非中國媒體；Nature 另有同日 News & Views 與三篇論文（s41586-026-11367-w 等）。

### 59. Nature：ESA 部長級會議決議改撥經費建立歐洲自主載人運輸能力
- 原始標題：Europe embarks on human spaceflight programme in ‘historic’ move
- 標題：Nature：ESA 部長級會議決議改撥經費建立歐洲自主載人運輸能力
- URL：https://www.nature.com/articles/d41586-026-04137-1
- 發布日期：2026-12-16
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Nature 報導，ESA 會員國部長 12 月 15 日在羅馬會議上，首度投票通過決議，改撥 1 億歐元建立定期往返軌道運送太空人的能力；此前歐洲載人發射依賴美國與俄羅斯。ESA 局長 Josef Aschbacher 稱為歷史性時刻，目標在十年內執行首次歐洲獨立載人任務，他稱此為保守估計。另撥 1 億歐元給機器人月球任務、6,000 萬歐元給阿提密斯計畫，這些原為月球門戶（Gateway）出資，NASA 已暫停該計畫。ESA 估計整體開發約需 100 億歐元，將以 Ariane 6 運載能力為核心，完整提案要到 2028 年下次部長級會議才表決。
- 備註：存檔 D37-nature-com-europe-human-spaceflight.html；curl 200；日期取 JSON-LD datePublished 2026-12-16；原頁後段有登入牆，摘要只用可見段落；ESA 官方發布頁未另查。

### 60. 清大與新加坡、紐西蘭團隊開發分子「超高速攝影機」，以3.7飛秒雷射脈衝記錄能量變化
- 原始標題：清大攜國際團隊　「超高速攝影機」捕捉分子變化
- 標題：清大與新加坡、紐西蘭團隊開發分子「超高速攝影機」，以3.7飛秒雷射脈衝記錄能量變化
- URL：https://www.cna.com.tw/news/ait/202612170068.aspx
- 發布日期：2026-12-17
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：中央社報導，國立清華大學光電工程研究所楊尚達團隊與新加坡、紐西蘭研究團隊合作，開發超快二維電子光譜（2DES）平台，可記錄電子與能量在分子或材料中的瞬間變化。新型光學模組「CLIMBS」讓 2 道雷射沿環形路徑反向繞行並經過相同光學元件，無須電子回授即可維持穩定時間間隔，連續量測 60 分鐘時間差波動約 16 阿秒（相當光程差約 5 奈米）。平台搭配清大白光雷射技術，可產生持續 3.7 飛秒、波長涵蓋 550 至 980 奈米的脈衝，並以葉綠素實驗驗證，結果已刊登於 Laser & Photonics Reviews，團隊正為 CLIMBS 申請台灣與美國專利。
- 備註：存檔 D30-cna-com-tw-nthu-ultrafast-camera.html；curl 200；日期取 JSON-LD datePublished 2026-12-17T11:11+08:00（14:56 更新）；為 C 組留下的線索，已開原頁核對；應用方向（半導體、量子科技、綠能材料）為受訪教授期望，非已實現。

## 淘汰來源

### A. AWS Transit Gateway 推出 Policy-Based Routing 正式版，可依來源、埠與協定轉送流量
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/aws-transit-gateway-policy-based-routing/
- 發布日期：2026-12-14
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：主編改列淘汰：原頁只列 GovCloud 兩個區域可用，對多數讀者影響小（AWS What's New，2026-12-14）

### B. 央行升息半碼，公股銀行 12 月 21 日起調升存款利率
- URL：https://www.cna.com.tw/news/afe/202612180298.aspx
- 發布日期：2026-12-18
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：主編改列淘汰：央行升息屬貨幣政策，與金融科技關聯弱（中央社，2026-12-18）

### C. KK Generation 在建設DX展展示 KKG ONE，以BIM／圖面特化AI串起檢圖、積算與施工計畫
- URL：https://built.itmedia.co.jp/bt/articles/2612/17/news058.html
- 發布日期：2026-12-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：主編改列淘汰：KKG ONE 的展示在 12 月 2 日至 4 日的展會，事件落在時間窗外，僅報導日在窗內（ITmedia BUILT，2026-12-17）

### D. Gemini Live 1 與 Gemini Live Duplex 1：全雙工即時語音視訊模型
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/
- 發布日期：2026-12-16
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備選（已核對 curl 200，JSON-LD datePublished 2026-12-16；存檔 A02）；本分類已達上限且與 GPT-Live-1.2 主題相近，主編可視需要替換

### E. 蘋果推 27.3 版軟體更新 Siri AI 支援繁體中文更個人化
- URL：https://www.cna.com.tw/news/ait/202612150026.aspx
- 發布日期：2026-12-15
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備選（中央社，curl 200，datePublished 2026-12-15T08:46+08:00；存檔 A18）；台灣來源，若主編需要更多台灣來源可替換入選

### F. Anthropic公開數百項AI生物學猜想，提供最高1億美元研究補助
- URL：https://www.ithome.com.tw/news/181458
- 發布日期：2026-12-18
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備選（iThome，curl 200，頁面日期 2026-12-18，存檔 A21；Anthropic 原頁 slug 未找到，anthropic.com/news 列表當時尚未列出）

### G. Introducing Kotlin Long-Term Security Support
- URL：https://blog.jetbrains.com/kotlin/2026/12/introducing-kotlin-long-term-security-support/
- 發布日期：2026-12-16
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備選（curl 200，頁面 time 元素 2026-12-16，存檔 A09）；為付費安全支援方案，本分類已達上限

### H. Introducing IDecisionClient (experimental): Ask AI models for decisions in .NET
- URL：https://devblogs.microsoft.com/dotnet/decisions-dotnet-preview/
- 發布日期：2026-12-15
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備選（curl 200，JSON-LD datePublished 2026-12-15T18:05+00:00，存檔 A10）；與 Gemini Decision 2 同主題，可擇一

### I. Customize GitHub Copilot in the cloud with dotfiles
- URL：https://github.blog/changelog/2026-12-17-sync-your-copilot-customizations-to-the-cloud-with-dotfiles/
- 發布日期：2026-12-17
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備選（GitHub Changelog，curl 200，datePublished 2026-12-17T17:45:23Z，存檔 A15）；Copilot 雲端工作階段可同步個人 skills 與自訂代理，本分類已達上限

### J. Gemini Helium in GitHub Copilot
- URL：https://github.blog/changelog/2026-12-18-gemini-helium-in-github-copilot/
- 發布日期：2026-12-18
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備選（GitHub Changelog，curl 200，datePublished 2026-12-18T18:58:43Z，存檔 A16）；與 Gemini Helium 為同事件的衍生

### K. PHP發布關鍵安全更新，修補存在逾20年的Apache元件重大漏洞
- URL：https://www.ithome.com.tw/news/181465
- 發布日期：2026-12-18
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組：軟硬體資訊安全（PHP 8.2.37、8.3.38、8.4.29、8.5.14、8.6.1 修補 15 個漏洞，curl 200，頁面日期 2026-12-18）

### L. Node.js December 2026 Security Releases
- URL：https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
- 發布日期：2026-12-09
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用（tech/2026-12-12/references.md）；同時屬資安類，建議交由他組：軟硬體資訊安全

### M. CISA 將 10 個已遭利用漏洞列入 KEV（Mitel MiCollab 與 Acronis Backup）
- URL：https://www.cisa.gov/news-events/alerts/2026/12/18/cisa-adds-10-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備用：已回原頁核對（B03-cisa-gov-kev-2026-12-18.html，200，Release Date December 18, 2026），列 Mitel MiCollab／MiVoice 八個與 Acronis Backup 兩個漏洞；與 12-16 的 KEV 公告同類，為避免同一分類重複而未列正式，主編可替換；修補期限依 KEV JSON 為 Mitel 12-21、Acronis 2027-01-01

### N. 【資安週報】1214～1218，微軟IIS重大漏洞攻擊波及多國政府，臺灣政府已運用先進AI找出逾2千個嚴重及高風險漏洞
- URL：https://www.ithome.com.tw/news/181476
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：備用：已回原頁核對（B16-ithome-com-tw-181476.html，curl 200，created 2026-12-18），為週報彙整，內容涵蓋 NemesIIS 受害者、資安院 64 次實測找出 2,174 個高風險漏洞、DEUTZ 供應鏈事件等，部分事件與上期重疊或已另列；台灣來源，主編可視需要採用

### O. Apple begins Mac mini final assembly in Houston
- URL：https://www.apple.com/newsroom/2026/12/apple-begins-mac-mini-final-assembly-in-houston/
- 發布日期：2026-12-15
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：權重較低、與 Micron 案同為美國製造主題，保留一則；已核對 B22-apple-com-mac-mini-houston.html（200，JSON-LD datePublished 2026-12-15）；Mac mini 開始從休士頓設施出貨，首批 12 月下週到貨美國客戶；主編可視需要採用

### P. Critical LiteLLM Proxy Flaws Enable Admin Takeover and AI Provider API Key Theft
- URL：https://thehackernews.com/2026/12/critical-litellm-proxy-flaws-enable.html
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：頁面被 Cloudflare 擋（403），無法回原頁核對；二手報導，且需找到 LiteLLM 官方公告才能採用；本輪未找到，淘汰

### Q. Hackers Exploit Critical Barracuda Flaw to Hijack Email Security Gateways and Erase Logs
- URL：https://thehackernews.com/2026/12/hackers-exploit-critical-barracuda-flaw.html
- 發布日期：2026-12-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：二手媒體且頁面 403；Barracuda ESG 已在 12-17 的 KEV 新增（CVE-2026-151754，取自 KEV JSON），權重低於官方來源，淘汰

### R. The Hacker News：Apache Traffic Server、VMware、ServiceNow 等廠商漏洞報導
- URL：https://thehackernews.com/2026/12/apache-traffic-server-patches-39.html
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：二手媒體且 403 無法核對，需另找 Apache、Broadcom、ServiceNow 官方公告；本輪未補到，淘汰

### S. 微軟公布重大安全漏洞 資安署籲機關與企業儘速更新（NemesIIS）
- URL：https://www.cna.com.tw/news/afe/202612100036.aspx
- 發布日期：2026-12-10
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用同事件（CISA 12-10 警示與中央社 12-10 系列），無新事實，淘汰

### T. Cloudflare 2026 Radar Year in Review
- URL：https://blog.cloudflare.com/radar-2026-year-in-review/
- 發布日期：2026-12-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：年度回顧型文章，與程式設計師當週行動關聯低；RSS pubDate 2026-12-16，未回原頁逐段核對，權重低，淘汰

### U. IETF 管理與調查類文章（ISE 選擇準則調查結果、2027 預算）
- URL：http://www.ietf.org/blog/ise-selection-criteria-survey-results/
- 發布日期：2026-12-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：屬組織治理與預算，非技術規格事件；RSS pubDate 2026-12-15/16；權重低，淘汰

### V. AWS 12 月 What's New：EC2 G7 擴區、VPC IPAM 支援 NLB、Direct Connect Santiago 新點
- URL：https://aws.amazon.com/about-aws/whats-new/2026/12/vpc-ipam-policies-support-nlb/
- 發布日期：2026-12-18
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：區域擴點與小功能更新，重要性低於已列正式的網路項目；RSS 日期 12-15 至 12-18，未逐篇核對，淘汰

### W. 台積電德州布拉左斯郡設廠（州長辦公室新聞稿）
- URL：https://gov.texas.gov/news/post/governor-abbott-announces-tsmc-expansion-in-brazos-county
- 發布日期：2026-12-15
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：同事件的一手來源，已存檔 B13（200，頁面日期 December 15, 2026）；正式建議已選中央社版本，本篇作為交叉核對與備註來源；主編若偏好一手來源可替換

### X. Google Cloud 事故（status.cloud.google.com incidents.json）
- URL：https://status.cloud.google.com/incidents.json
- 發布日期：不明
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：incidents.json 最新事故為 2026-10-20，12-05 至 12-19 窗內沒有新事故，無可用條目

### Y. Tesla 向加州 DMV 申請無人駕駛測試許可
- URL：https://techcrunch.com/2026/12/16/tesla-kicks-off-regulatory-push-to-bring-robotaxi-service-to-california/
- 發布日期：2026-12-16
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備選：窗內、已開原頁（存檔 C08-techcrunch-com-tesla-ca.html，200，datePublished 2026-12-16T22:30Z），但本組已有兩則 Tesla 事件，為避免同主題過多暫列備選；內容為申請審查中，加州另需部署許可與 CPUC 叫車許可

### Z. Beyond the Crash Test: What Being a "5-Star Safety Organization" Actually Means in Practice
- URL：https://waymo.com/blog/2026/12/fia5star/
- 發布日期：2026-12-17
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備選：Waymo 取得 FIA Road Safety Index 5 星的官方部落格（存檔 C19-waymo-com-fia5star.html，200），屬企業自述且與已選 Waymo 資料更新同主題

### AA. Gene therapy developed by MIT neuroscientists shows promise for rare neurodevelopment disorder
- URL：https://news.mit.edu/2026/gene-therapy-shows-promise-rare-neurodevelopment-disorder-1217
- 發布日期：2026-12-17
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：備選：MIT News 12-17（存檔 C12-news-mit-edu-gene-therapy.html，200）；報導 12 月 9 日 Nature 論文的 Phelan-McDermid 症候群前臨床基因療法，臨床測試已展開，但屬生醫基礎研究，與程式設計師關聯弱

### AB. 10 years of showing our work in health and AI
- URL：https://blog.google/innovation-and-ai/technology/health/10-years-health-ai-research/
- 發布日期：2026-12-11
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：權重低：Google 回顧十年健康 AI 研究（存檔 C16，200，頁面日期 Dec 11, 2026），為回顧性文章，無新產品或新研究事實

### AC. FDA Approves First Treatment for Severe Sjögren’s Disease, a Chronic Autoimmune Condition
- URL：http://www.fda.gov/news-events/press-announcements/fda-approves-first-treatment-severe-sjogrens-disease-chronic-autoimmune-condition
- 發布日期：2026-12-15
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：權重低：新藥核准，非科技類；僅由 FDA RSS 確認標題與日期，未開原頁

### AD. 金管會與數發部提醒勿安裝來路不明免費短劇 App（防範手機遠端盜轉）
- URL：https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612160002&dtable=News
- 發布日期：2026-12-16
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：無法核對原頁：fsc.gov.tw 內文頁兩次均回「網站維護」頁面，僅從列表確認標題；案件本身（11 月累計逾百件報案）事件起點在窗外，且 fsc 更新日期不等於發布日

### AE. Federal Reserve 等機關發布更新法定資本框架的最終規則
- URL：https://www.federalreserve.gov/newsevents/pressreleases/bcreg20261210a.htm
- 發布日期：2026-12-10
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：權重低：銀行資本規則，非金融科技；僅由 Fed RSS 確認標題與日期，未開原頁

### AF. Lloyds 推出公鏈代幣化存款錢包
- URL：https://paymentexpert.com/2026/12/07/lloyds-digital-asset-wallet-tokenise/
- 發布日期：2026-12-07
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：權重低：僅取得貿易媒體報導（paymentexpert 日期 12-07），未找到 Lloyds 官方新聞稿，且屬與上一期重疊區間

### AG. Anthropic 提出 AI 生物學假說 砸 1 億美元邀科學家驗證
- URL：https://www.cna.com.tw/news/ait/202612180153.aspx
- 發布日期：2026-12-18
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組：AI 科技。中央社 12-18 報導 Anthropic 提出 AI 生成的生物學假說並提供 1 億美元邀科學家驗證；STAT 12-18 亦有相關報導；僅依 CNA 列表標題，未開原頁

### AH. 台灣機器人聯盟啟動 胡書賓：逾 300 家會員打造供應鏈樞紐
- URL：https://www.cna.com.tw/news/afe/202612180302.aspx
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組：硬體或軟硬整合／其他領域。中央社 12-18 報導台灣機器人聯盟啟動、逾 300 家會員；僅依 CNA 列表標題，未開原頁

### AI. 三井不、大林組公開「LaLa arena NAGOYA」建設現場（ITmedia BUILT）
- URL：https://built.itmedia.co.jp/bt/articles/2612/15/news089.html
- 發布日期：2026-12-15
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：次選：已核對 200、日期窗內（cp932），為施工BIM與PCa段床報導，但第 1 頁以專案概要為主，科技細節在後兩頁，且與本組已選 ITmedia 兩篇重疊；主編若房地產分類缺額可補。

### AJ. 竹中工務店擴充未來氣象資料「Met.box」（ITmedia BUILT）
- URL：https://built.itmedia.co.jp/bt/articles/2612/18/news065.html
- 發布日期：2026-12-18
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：次選：已核對 200、日期窗內（竹中原始發表 2026-12-16），內容為建物計畫用將來氣象資料（含 80 地點、SSP 情境、d4PDF），科技性良好，可作房地產第 6 筆備選。

### AK. 清水建設4足歩行ロボ月額30万円（ITmedia BUILT）
- URL：https://built.itmedia.co.jp/bt/articles/2612/11/news094.html
- 發布日期：2026-12-11
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：重疊期窗內但上一期已引用同類建築機器人（三菱電機、大成建設），同事件無新事實；列為備選。

### AL. 清水建設與 JAXA 以金屬3D列印製造國內最大級火箭用大型儲槽（ITmedia BUILT）
- URL：https://built.itmedia.co.jp/bt/articles/2612/15/news054.html
- 發布日期：2026-12-15
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：次選：已核對 200、日期窗內；建議交由他組或視其他領域缺額使用（營造業進軍太空製造，3D 列印）。

### AM. Pollstar：What An AEG IPO Could Mean; Could Massachusetts Be The Tipping Point For Ticketing Reform?
- URL：https://news.pollstar.com/2026/12/18/the-biz-what-an-aeg-ipo-could-mean/
- 發布日期：2026-12-18
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：原頁為付費牆（Please login to your Pollstar subscriber account），無法核對內文，淘汰。

### AN. Live Nation、Ticketmaster 請求法院讓其立即就 BOTS Act 裁定上訴（Music Business Worldwide）
- URL：https://www.musicbusinessworldwide.com/live-nation-and-ticketmaster-ask-court-to-let-them-appeal-bots-act-ruling-now-arguing-it-will-shape-the-obligations-of-every-company-that-operates-an-online-ticket-marketplace/
- 發布日期：2026-12-17（取自 RSS pubDate）
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：原頁對 curl 與 WebFetch 回 403（Cloudflare Just a moment），無法核對內文；其他媒體未找到同事件可核對頁。

### AO. Sphere Entertainment 與 Universal 計畫興建 Orlando Sphere（Music Business Worldwide）
- URL：https://www.musicbusinessworldwide.com/sphere-entertainment-and-universal-destinations-plan-18000-seat-sphere-at-universal-orlando-with-vici-properties-lined-up-to-finance-it/
- 發布日期：2026-12-17（取自 RSS pubDate）
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：原頁 403；同事件已改用 NBCUniversal 官方稿（正式建議）。

### AP. Live Nation 取得斯德哥爾摩三座場館多數股權（TicketNews）
- URL：https://www.ticketnews.com/2026/12/live-nation-stockholm-venue-acquisition/
- 發布日期：2026-12-17
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：已核對 200，但為併購商業消息，無技術面，淘汰。

### AQ. 一名 Suno 使用者控告 RIAA、A2IM、YouTube、Tidal 等AI音樂「市場排除」（Complete Music Update）
- URL：https://completemusicupdate.com/records-label-industry-controllers-are-operating-a-market-exclusion-scheme-to-edge-out-ai-creators-says-upset-suno-user-in-lawsuit/
- 發布日期：2026-12-14
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：已核對 200（RSS pubDate 2026-12-14）；原告為個人創作者，訴訟主張未經法院認定，權重偏低；MBW 另有同事件 12-17 報導（403）。可作 AI 音樂版權脈絡備選。

### AR. How Netflix Sees Inside GenAI Requests（Netflix TechBlog）
- URL：https://netflixtechblog.com/how-netflix-sees-inside-genai-requests-09a835d6335a
- 發布日期：2026-12-15
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組：AI 科技或軟體工程（GenAI 閘道以 service mesh proxy 擷取請求內容、離線分析）；原頁 403，已用 RSS 項目核對（存檔 D23）。

### AS. NASA 宣布 11 項 NIAC 第二階段創新航太概念獎助
- URL：https://www.nasa.gov/directorates/stmd/niac/nasa-announces-new-awards-for-11-innovative-aerospace-concepts/
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：次選：已核對 200（datePublished 2026-12-18T10:42-05:00）；每案最高 75 萬美元、為期兩年，為先期概念研究，與本組已選 NASA 量子通訊同源，作備選。

### AT. 內政部消防署辦理「115年災害防救科技成果展」
- URL：https://www.moi.gov.tw/News_Content.aspx?n=2&s=344042
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：次選：已核對 200（發布日期 115-12-18）；新聞稿內文以防災士培訓與災防法修正為主，AI 科技成分僅在標題，摘要無法寫出具體科技內容，淘汰。

### AU. Evidence stacks up: Webb details some of first stars to form（ESA）
- URL：https://www.esa.int/articles/about-us/directorates/science/webb/evidence-stacks-up-webb-details-some-of-first-stars-to-form
- 發布日期：2026-12-18
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：已核對 200；為天文觀測成果，與科技應用關聯較弱，且 Webb 相關已多次報導；備選。

### AV. 傳 SpaceX 聯手博通研發 AI 晶片，擬委託台積電代工（中央社）
- URL：https://www.cna.com.tw/news/ait/202612170026.aspx
- 發布日期：2026-12-17
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組：硬體或軟硬整合（報導含路透消息與馬斯克否認）。

### AW. 台灣機器人聯盟（C 組線索）
- URL：不明
- 發布日期：不明
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：無法核對：以 WebSearch 與中央社科技列表查不到 2026-12 窗內對應報導，只找到 2025 年成立的相近組織，不收。
