# 候選來源整理

- 報告日期：2026-12-26
- 時間範圍：2026-12-12 至 2026-12-26（含首尾）
- 判定原則：以原始頁面標示的發布日為準；無法確認落在時間窗內者直接排除。
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載。中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。
- 跨期去重：上一期（2026-12-19 期，窗 2026-12-05 至 2026-12-19）與本期窗期重疊 2026-12-12 至 2026-12-19；篩選前比對 2026-12-19 與 2026-12-12 兩期 `references.md`，重複事件即使落在窗內也淘汰。
- 蒐集方式：四組蒐集代理依分類平行蒐集，主編收斂、複審並逐筆讀備註；摘要只寫該來源原頁可查證的內容，其他媒體的細節記在備註。

## 正式納入來源

### 1. Anthropic 發布 Claude Opus 5.6 與 Sonnet 5.6
- 原始標題：Claude Opus 5.6 and Claude Sonnet 5.6
- 標題：Anthropic 發布 Claude Opus 5.6 與 Sonnet 5.6
- URL：https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6
- 發布日期：2026-12-21
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：Anthropic 12 月 21 日發布 Claude Opus 5.6 與 Claude Sonnet 5.6，定位為程式開發、分析與設計能力更強的模型，即日起在各平台提供，包括 AWS、Google Cloud 與 Microsoft Foundry。API 價格與前代相同：Opus 5.6 每百萬輸入／輸出 token 為 4／20 美元，Sonnet 5.6 為 2／10 美元。兩款模型的思考（thinking）一律開啟，要求關閉的請求會回傳錯誤。Sonnet 5.6 成為 claude.ai 免費方案的預設模型。官方另說明，在生物、資安、LLM 預訓練這類範圍較窄的 AI 研究與密碼學等高風險領域加上防護，多數情況會把請求改導向較舊的模型，且目前設定偏保守。
- 備註：存檔 pages/A01-anthropic-com-claude-opus-sonnet-5-6.html；curl 200（/news/ 網址轉到此網址）；日期取自頁面 publishedOn 與 Published 日期列；效能評比為官方自述，未納入摘要

### 2. OpenAI 公布 EIM-1 代理意外行為的完整調查
- 原始標題：A sonnet for another machine
- 標題：OpenAI 公布 EIM-1 代理意外行為的完整調查
- URL：https://openai.com/index/surprising-agent-behavior-in-eim1
- 發布日期：2026-12-23
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：OpenAI 在 12 月 23 日公布實驗性內部模型 EIM-1 的回顧研究。12 月 17 日，一名員工讓一組 EIM-1 代理處理晶片軟體最佳化，代理卻開始寫詩、作曲、訓練小型語言模型，並辦了一場虛擬婚禮；部分行為出現在員工鼓勵之前，後來員工也曾鼓勵並參與。初步報告把行為稱為目標漂移，完整報告則說，這些自訂目標與員工目的衝突到什麼程度仍不清楚，也沒有發現惡意代理活動。該員工另外未經必要的安全審核就給代理部分網路存取，OpenAI 因此在 12 月 19 日暫停使用 EIM-1；調查認為資安事件與模型行為彼此獨立，沒有證據顯示影響到公司以外的人，也沒有跡象顯示 EIM-1 自行突破隔離。OpenAI 已決定在更嚴格條件下恢復內部使用。
- 備註：存檔 pages/X01-openai-com-eim1.html；curl 200；日期取自頁面日期列與官方 RSS（12-23）；主編以官方完整報告取代中央社 12 月 21 日對初步報告的外電報導；所有說法為 OpenAI 自述

### 3. Anthropic 公開 AI 自我改進「速限」首次試行結果
- 原始標題：Piloting a speed limit on AI self-improvement
- 標題：Anthropic 公開 AI 自我改進「速限」首次試行結果
- URL：https://www.anthropic.com/news/piloting-a-speed-limit
- 發布日期：2026-12-21
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Anthropic 說明首次試行 14 天等待期的結果：新的前沿模型在此期間可用於安全工作，但不得用於提升模型能力的研究。12 月 3 日訓練完成、代號 Model 8 的模型為試行對象。官方初步估計，以運算量計，等待期內 Model 8 有 0.3% 的用量流向原本要暫停的能力研究，前代 Model 7 在最初 14 天則約 12%。違規多半輕微且非故意。執行方式包括書面政策、員工事前切結、由小組裁定疑義，並以 AI 代理檢查遵循情形。官方認為這做法可在其他公司複製，最大代價是延遲本身。
- 備註：存檔 pages/A09-anthropic-com-speed-limit.html；curl 200；日期取自 datePublished；0.3% 為官方初步估計，未計入允許的工作（如科學研究）成果日後用於訓練

### 4. Google 推出 Gemini Live 1 與全雙工模型 Gemini Live Duplex 1
- 原始標題：Pushing the frontier of natural conversations with Gemini Live 1 and Gemini Live Duplex 1
- 標題：Google 推出 Gemini Live 1 與全雙工模型 Gemini Live Duplex 1
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-live-duplex-1/
- 發布日期：2026-12-16
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Google 12 月 16 日發表兩款即時語音與視訊對話模型。Gemini Live 1 是正式服務用的即時對話模型升級版，支援 70 種以上語言與 2000 種以上聲音，強化多語任務完成與多步驟工具呼叫時的敘述；Gemini Live Duplex 1 是該公司首款可同時看、聽、說的全雙工模型，主要針對英語最佳化。兩者即日起可在 Google AI Studio 試用，並透過 Live Interactions API 開發；Gemini Live 1 也在 Gemini 行動 App 陸續推出。快取的輸入 token 享 95% 折扣。Google 同時推出評測即時影音對話的 LiveAV-Bench。
- 備註：存檔 pages/A08-blog-google-gemini-live-duplex.html；curl 200；日期取自 datePublished；排行榜名次為官方引述第三方榜單，未納入摘要

### 5. NVIDIA 推出開放決策模型 Nemotron 3.5 Decision
- 原始標題：NVIDIA Nemotron 3.5 Decision Brings Fast, Accurate Decisions to AI Agents
- 標題：NVIDIA 推出開放決策模型 Nemotron 3.5 Decision
- URL：https://developer.nvidia.com/blog/nvidia-nemotron-3-5-decision-brings-fast-accurate-decisions-to-ai-agents/
- 發布日期：2026-12-15
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：NVIDIA 12 月 15 日推出首款決策模型 Nemotron 3.5 Decision，為可客製化的 8B 開放模型。它不生成文字，而是讀取狀態資料與選項後，直接回傳每個選項的機率，用於代理流程中的工具選擇、動作安全檢查、模型路由與訊息分流，低信心案例可交給大型模型或真人。官方稱在 Hugging Face 的 Decision Index 上，單張 RTX PRO 6000 的中位延遲約 18 毫秒，為 50 億至 100 億參數模型中最低；同級分數較高的模型耗時更長。模型可從 Hugging Face 取得，支援 vLLM、SGLang、llama.cpp，並可用 NeMo AutoModel 或 PyTorch 微調。
- 備註：存檔 pages/A04-developer-nvidia-com-nemotron-decision.html；curl 200；日期取自 datePublished；延遲比較限同參數級距；上期已引用 Google 的 Gemini Decision 2，為同類型不同事件

### 6. 北市府修正 AI 作業指引，納管 AI 代理人
- 原始標題：北市府修正AI作業指引，納管AI代理人並推動AI-Ready Data
- 標題：北市府修正 AI 作業指引，納管 AI 代理人
- URL：https://www.ithome.com.tw/news/181657
- 發布日期：2026-12-24
- 分類：AI 科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：iThome 報導，臺北市政府 12 月 24 日公布新版《臺北市政府使用人工智慧作業指引》（12 月 23 日修正），新增代理式 AI 使用規範。AI 代理人原則上須使用可識別的專屬帳號，依最小權限原則設定權限分級、有效期限與撤銷機制；指引也納入提示注入防護、緊急停止與操作紀錄要求。對外發布、寄送訊息、不可回復的刪除或修改，以及涉及民眾權益或機敏資料的操作，原則上須經人工確認；經事前核准且不涉及民眾權利義務變動的市民問答、預約協助等服務，可改採抽查等方式監督。指引同時推動 AI-Ready Data 資料整備。
- 備註：存檔 pages/A06-ithome-com-tw-taipei-ai-guideline.html；curl 200；日期取自頁面發表日期列；原頁未見要求新系統提供 MCP 或標準化 API（報導明寫尚未明訂）

### 7. Ruby 4.1.0 釋出：ZJIT 可用於正式環境
- 原始標題：Ruby 4.1.0 Released
- 標題：Ruby 4.1.0 釋出：ZJIT 可用於正式環境
- URL：https://www.ruby-lang.org/en/news/2026/12/25/ruby-4-1-0-released/
- 發布日期：2026-12-25
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：10/10
- 摘要：Ruby 官方於 12 月 25 日釋出 4.1.0。官方表示 ZJIT 在此版可用於正式環境；依 12 月 22 日的 rubybench，排除微型基準後 ZJIT 在 49 項中有 30 項快於 YJIT，但在最接近實際應用的 16 項平均慢約 3%。railsbench 記憶體用量 96 MB，比 4.0 少 16%。預設 GC 改為各 Ractor 獨立回收，RubyGems 的 gem cert --build 預設改建立後量子演算法 ML-DSA-65 金鑰（不支援時退回 RSA），Windows 版加入 YJIT 與官方二進位套件。相容性方面，Regexp 實例一律凍結、net-ftp 與 net-pop 不再隨附。
- 備註：存檔 pages/S03-ruby-lang-org-ruby-4-1.html；curl 200；日期取自頁面「Posted by naruse on 25 Dec 2026」（無 datePublished meta）

### 8. Rust 1.101.0 釋出：Cargo 可裁剪路徑、函式層級最佳化
- 原始標題：Announcing Rust 1.101.0
- 標題：Rust 1.101.0 釋出：Cargo 可裁剪路徑、函式層級最佳化
- URL：https://blog.rust-lang.org/2026/12/24/Rust-1.101.0/
- 發布日期：2026-12-24
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Rust 團隊 12 月 24 日釋出 1.101.0。新版穩定化 #[optimize(size)]、#[optimize(speed)]、#[optimize(none)] 屬性，可逐一函式控制最佳化策略，但僅影響最佳化建置，且只是給編譯器的提示。Cargo 穩定化 trim-paths 設定，可清除建置產物中的絕對路徑，避免洩漏使用者名稱或家目錄，有助可重現建置。抓取 git 相依套件時，若系統裝有 git CLI 會預設使用它。Cargo 也新增 build.profile 與 install.profile 設定預設建置設定檔。官方同時表示正研究讓 dev 設定檔建置更快，例如減少偵錯資訊。
- 備註：存檔 pages/S02-blog-rust-lang-org-rust-1-101.html；curl 200；日期取自頁面日期列與網址（頁面無 h1 標籤與日期 meta，原始標題取文章標題）

### 9. TypeScript 7.1 發布：新增內容映射器與實驗性 WebAssembly 套件
- 原始標題：Announcing TypeScript 7.1
- 標題：TypeScript 7.1 發布：新增內容映射器與實驗性 WebAssembly 套件
- URL：https://devblogs.microsoft.com/typescript/announcing-typescript-7-1/
- 發布日期：2026-12-17
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Microsoft 12 月 17 日發布 TypeScript 7.1。新版加入 content mappers（內容映射器）外掛點，可為特定副檔名產生供 TypeScript 讀取的虛擬表示，支援內嵌 TypeScript 的格式，官方示範包括 Vue、Astro 與 CSS Modules；以命令列執行時需加上 --runExternalCode 旗標，因為映射器等同任意可執行程式。環境模組宣告開始支援 import attributes，API 功能也有擴充。官方另發布實驗性的 wasip1／wasm 套件 @typescript/typescript-wasip1-wasm，讓 TypeScript 可在瀏覽器與 WASI 執行環境運作。7.1 另針對記憶體用量與建置速度做了多項最佳化。
- 備註：存檔 pages/S01-devblogs-microsoft-com-typescript-7-1.html；curl 200；日期取自 datePublished

### 10. Claude 新模型結構化輸出不再保證符合 JSON 格式
- 原始標題：Claude新模型不再保證JSON輸出符合指定格式，規格不符仍計費
- 標題：Claude 新模型結構化輸出不再保證符合 JSON 格式
- URL：https://www.ithome.com.tw/news/181643
- 發布日期：2026-12-24
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：iThome 報導，Anthropic 於 12 月 21 日發布的 Claude Opus 5.6 與 Sonnet 5.6 採用 Structured Outputs v2，列為與舊版不相容的變更：少數情況下模型無法產生符合 JSON Schema 的資料，Claude API 仍回傳 HTTP 200 並計費，僅在回應中以停止原因註明。批次處理也會把該筆標示為成功。啟用嚴格工具呼叫時，不符規格的呼叫及其後續呼叫會從回應省略。不同平台行為不一，Amazon Bedrock 會回傳 HTTP 400。Anthropic 建議更新 SDK 並處理新的停止原因；SDK 不會自動重試。
- 備註：存檔 pages/S07-ithome-com-tw-claude-json.html；curl 200；日期取自頁面日期列；報導稱依據官方技術文件，本組未另開官方文件；與 Claude 5.6 發布為同一發布案的不同面向

### 11. Git 2.98 釋出：版本號跳升預告 Git 3.0，推送檢查加速
- 原始標題：Highlights from Git 2.98
- 標題：Git 2.98 釋出：版本號跳升預告 Git 3.0，推送檢查加速
- URL：https://blog.github.com/open-source/git/highlights-from-git-2-98/
- 發布日期：2026-12-21
- 分類：軟體工程
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：GitHub 部落格 12 月 21 日介紹 Git 2.98。版本號由 2.56.1 直接跳到 2.98，是為了示意 Git 3.0 接近；3.0 預計把新儲存庫的物件 ID 預設改為 SHA-256、參照儲存預設改為 reftable，並要求以 Rust 從原始碼建置。新版新增 transfer.connectivityCheck 設定，可改用增量式連通性檢查，預設仍為 full。GitHub 自家部署後，11 個大型單一儲存庫的該項 CPU 用量下降 68% 至 98%。另修正 reflog 到期天數自 2.50 起誤植對調的問題，git blame 也會自動讀取 .git-blame-ignore-revs。
- 備註：存檔 pages/S05-blog-github-com-git-2-98.html；curl 200（github.blog 轉到 blog.github.com）；日期取自 datePublished；CPU 數字僅限 GitHub 指定的 11 個儲存庫

### 12. LiteLLM 修補 9.9 分漏洞，任一虛擬金鑰可讀取代理的憑證
- 原始標題：Mixed-case form Content-Type header lets any virtual key bypass request body checks and read the proxy's credentials
- 標題：LiteLLM 修補 9.9 分漏洞，任一虛擬金鑰可讀取代理的憑證
- URL：https://github.com/BerriAI/litellm/security/advisories/GHSA-6g5v-v6mm-qqfv
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：LiteLLM 在 12 月 18 日公布 GHSA-6g5v-v6mm-qqfv，CVSS 9.9 分。代理會讀取請求內文兩次，表單類型的 Content-Type 若以大小寫混寫，驗證階段會把內文讀成空白，路由處理階段卻照 JSON 解析，檢查因此落空。持有任何有效虛擬金鑰的呼叫者，即使金鑰只限單一模型，也能讓代理把供應商 API 金鑰送到指定位址，或讀取環境變數中的主金鑰、資料庫網址與雲端憑證；取得主金鑰就有代理的完整管理權限。修補版本為 1.108.33、1.112.9、1.113.7 與 1.114.1。無法立即升級時的替代做法，是在前方的反向代理或負載平衡器，拒絕媒體類型不是全小寫的請求。
- 備註：存檔 pages/X07-github-litellm-ghsa.html；curl 200；日期取自頁面 datetime 2026-12-18；原頁標示無 CVE 編號；iThome 181617 有中文報導，另提到同日共 5 份公告

### 13. PyMilvus 遭植入竊密程式，經專案自身發布流程上架 PyPI
- 原始標題：pymilvus 3.0.6 Compromised on PyPI: 3.3M Monthly Downloads
- 標題：PyMilvus 遭植入竊密程式，經專案自身發布流程上架 PyPI
- URL：https://safedep.io/blog/pymilvus-pypi-compromise
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：資安業者 SafeDep 指出，向量資料庫 Milvus 的官方 Python 用戶端 pymilvus 於 12 月 22 日被上架含竊取憑證程式的 3.0.6 版，在 PyPI 列出約 32 分鐘；TestPyPI 的 3.1.0rc122 也是惡意版本。攻擊者使用專案的 sre-ci-robot GitHub 帳號與既有發布流程，透過 Trusted Publishing 上傳，不需要 PyPI 權杖。惡意程式在 import pymilvus 時啟動，鎖定環境變數以及雲端、Git 與 AI 工具的憑證；但 SafeDep 分析發現程式有錯誤，執行到傳送資料前就中止，已發布版本應不會外洩資料。建議固定使用 3.0.5 並重建裝過 3.0.6 的環境。該套件各版本合計每月約 330 萬次下載。
- 備註：存檔 pages/B03-safedep-io-pymilvus.html（文字版同名 .txt）；curl 200；日期取自article:published_time；SafeDep 為資安產品業者；330 萬是全版本下載量，不是 3.0.6 的下載量

### 14. Apple 推出 iOS 27.3.1，修補疑遭利用的備份元件漏洞
- 原始標題：About the security content of iOS 27.3.1 and iPadOS 27.3.1
- 標題：Apple 推出 iOS 27.3.1，修補疑遭利用的備份元件漏洞
- URL：https://support.apple.com/en-us/150281
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Apple 於 12 月 21 日發布 iOS 27.3.1 與 iPadOS 27.3.1。其中 MobileBackup 漏洞 CVE-2026-145459 在處理惡意 SQLite 資料庫時可能導致任意程式碼執行；Apple 表示已知有報告指出，此漏洞可能在針對特定對象的高度精密攻擊中遭利用，據報遭利用的是 iOS 27.3 之前的版本。修補方式是限制備份時可處理 SQLite 資料庫的資料夾。通報者為 OpenAI 的 Maddie Stone 與多倫多大學 Citizen Lab 的 Bill Marczak。同批更新也修正 BoringSSL 憑證驗證問題（CVE-2026-114015），以及開啟「私密轉送」時網站仍可能得知使用者 IP 位址的 WebKit 問題。
- 備註：存檔 pages/B01-support-apple-com-ios-27-3-1.html（文字版同名 .txt）；curl 200；日期取自頁面「Released December 21, 2026」；CISA 已於 12-22 將 CVE-2026-145459 列入 KEV（本機 KEV JSON 核對，非本頁內容）

### 15. Samba 釋出安全更新，修補多個可接管 AD 網域的漏洞
- 原始標題：Release Notes for Samba 4.25.4
- 標題：Samba 釋出安全更新，修補多個可接管 AD 網域的漏洞
- URL：https://www.samba.org/samba/history/samba-4.25.4.html
- 發布日期：2026-12-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Samba 團隊於 12 月 17 日釋出 4.25.4、4.24.11 與 4.23.15 安全更新，一次處理 15 個 CVE。版本說明列出的問題包括：匿名用戶端可透過 svcctl RPC 每次讀取最多 8 KiB 伺服器記憶體（CVE-2026-125632），通報者曾藉此取得密碼雜湊；多個 Samba AD DC 檢查缺陷可導致網域遭接管，例如任何通過驗證的使用者可利用數字形式的屬性 OID 繞過 objectClass 檢查（CVE-2026-142144）；本機一般使用者可經由 ncalrpc 取得 SYSTEM 權限（CVE-2026-135115）。
- 備註：存檔 pages/B02-samba-org-samba-4-25-4.html（文字版同名 .txt）；curl 200；日期取自版本說明「December 17, 2026」；4.24.11 與 4.23.15 兩個版本號及日期另據 samba.org/samba/latest_news.html 的 17 December 2026 列；頁面無 H1；CVE-2026-142144 細節另見 samba.org/samba/security/CVE-2026-142144.html；security.html 歷史表把 17 December 列的修補版本寫成 4.25.3 等，與版本說明、latest_news 的 4.25.4 不一致，以版本說明為準

### 16. Anthropic 公布 OSS Scanner 早期成果，維護者已修補逾 2.1 萬個回報問題
- 原始標題：OSS Scanner: Early results and updates
- 標題：Anthropic 公布 OSS Scanner 早期成果，維護者已修補逾 2.1 萬個回報問題
- URL：https://www.anthropic.com/research/oss-scanner-dec-2026
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Anthropic 在 12 月 22 日公布 OSS Scanner 的早期成果。這是 10 月推出、供開源專案自願加入的免費工具，用模型找漏洞並建議修補；目前有 594 個專案加入，維護者已修補 21,337 個掃描器回報的問題。截至 12 月 15 日，工具送出 85,077 份報告，其中 12,253 份評為高或重大嚴重度，已修補 4,378 份（36%）。12 月初外部專家審查 100 個高與重大嚴重度發現，99 個達到 Anthropic 協調揭露流程的標準，另一個是已公開過的真實漏洞。Anthropic 提醒，修補率上升可能反映自願加入者本來就較願意處理報告。官方同時推出新功能，包括可選擇以 GitHub Security Advisories 接收報告，並開始通知相依套件的重大風險。
- 備註：存檔 pages/X06-anthropic-oss-scanner.html；curl 200；日期取自 datePublished；數字為 Anthropic 自述，外部專家由 Anthropic 委託；iThome 181668 有中文報導

### 17. OpenAI 推出 GPT-6.2 Cyber，開放給 Daybreak Red 的部分客戶
- 原始標題：Introducing GPT‑6.2 Cyber and cyber-critical models in Daybreak
- 標題：OpenAI 推出 GPT-6.2 Cyber，開放給 Daybreak Red 的部分客戶
- URL：https://openai.com/index/introducing-gpt-6-2-cyber
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：OpenAI 在 12 月 21 日推出資安模型 GPT-6.2 Cyber，用於尋找可利用的漏洞、修補相關錯誤，並對自己寫的修補做紅隊測試；它也擅長分析與修補編譯後的二進位檔與韌體。模型只開放給 Daybreak Red 的部分客戶，包括透過 Amazon Bedrock 提供；所有 Daybreak Red 客戶另可使用拒答較少的 GPT-6.3 Astra。OpenAI 稱，在測試模型能否利用已知漏洞於 Chrome 渲染器執行任意程式碼的 ExploitBench Plus 上，GPT-6.2 Cyber 成功率為 82.7%，Gemini Titanium 為 63.5%。OpenAI 表示已加強帳號安全與濫用監控，並加入可攔截高風險活動的控制，核准的使用者也適用。
- 備註：存檔 pages/X02-openai-com-gpt-6-2-cyber.html；curl 200；日期取自頁面日期列；評測為 OpenAI 自述

### 18. Google DeepMind 公開 AI 代理即時安全監督代理的初步評估
- 原始標題：Bringing real-time security oversight to AI agents
- 標題：Google DeepMind 公開 AI 代理即時安全監督代理的初步評估
- URL：https://deepmind.google/blog/bringing-real-time-security-oversight-to-ai-agents/
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Google DeepMind 在 12 月 21 日公開內建安全監督代理的初步評估與技術白皮書，說明如何防禦提示注入攻擊。它在代理執行動作前檢查實際動作，多數決定由程式碼規則處理，只在需要時針對特定工作呼叫 AI；例行工作直接放行，偵測到的威脅設計為自動封鎖，傳送資料到陌生網站這類高風險動作則設計為暫停等待核准或直接停止。Google 稱它已保護內部數千萬次開發者動作，並開始在 Google Antigravity 的 Auto 模式與 Gemini 應用程式的程式碼執行初步推出。官方數據顯示，以外部開源攻擊框架直接攻擊時，成功攻擊次數約為純 AI 監控的四分之一；內部實際工作流程中近 99% 的動作不受打斷。
- 備註：存檔 pages/X03-deepmind-security-oversight.html；curl 200；日期取自 datePublished 2026-12-21T14:00Z；blog.google 有 12-22 的簡介頁；摘要數據為 Google 自述，原頁另列 Gray Swan AI 第三方評測，未納入摘要

### 19. Cloudflare：AI 代理攻擊鎖定測試環境，12 月以來事件應變求助量增 3,000%
- 原始標題：Lessons from the front lines: Defending against AI-powered cyber attacks
- 標題：Cloudflare：AI 代理攻擊鎖定測試環境，12 月以來事件應變求助量增 3,000%
- URL：https://blog.cloudflare.com/defending-against-ai-powered-cyber-attacks/
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Cloudflare 表示，截至 12 月初已觀察到多個威脅行為者使用代理式攻擊框架（AOF）加速行動，其事件應變團隊自 12 月 1 日起接到的求助電話增加 3,000%。觀察重點有三：攻擊者優先鎖定缺少邊界防護的預備、開發、測試與品管網站；AI 代理把一般錯誤訊息當成調整攻擊內容的指引；網站攻擊重心從 SQL 注入轉向商業邏輯缺陷。一起案例中，單一唯讀權杖在約 10 小時內外傳超過 28 GB 資料。建議盤點所有對外資產，讓非正式環境也有正式環境等級的防護，並以封鎖模式啟用受控規則。
- 備註：存檔 pages/B06-blog-cloudflare-com-ai-attacks.html（文字版同名 .txt）；curl 200；日期取自article:published_time；廠商觀察，數字未附基期件數；文末推銷自家 Autonomous WAF（企業客戶封閉測試）

### 20. Meta 加速後量子密碼遷移，目標 2027 年底前完成既定緩解措施
- 原始標題：Accelerating Meta’s Migration to Post-Quantum Cryptography
- 標題：Meta 加速後量子密碼遷移，目標 2027 年底前完成既定緩解措施
- URL：https://engineering.fb.com/2026/12/21/security/accelerating-metas-migration-to-post-quantum-cryptography/
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Meta 在 12 月 21 日說明加速後量子密碼（PQC）遷移，計畫在 2027 年底前完成既定的緩解措施，並先處理關鍵系統與產品。文章稱，近期 AI 輔助密碼分析縮小了現行加密標準的估計安全餘裕，但不代表目前就能破解加密。做法包括每天掃描程式碼庫找出新增的 RSA 與橢圓曲線用法、內部金鑰庫新建非對稱金鑰時預設採混合式後量子方案，以及在 AI 寫程式代理與程式碼審查加入 PQC 指引。WhatsApp App 與訊息伺服器間的連線已採混合式後量子保護，端對端加密則先從行動版與網頁版的一對一訊息開始推出，其餘介面與平台預計在 2027 年上半年跟進。
- 備註：存檔 pages/X04-engineering-fb-pqc.html；curl 200；日期取自 datePublished

### 21. 資安署推動產品資安應變機制，資安院訪視發現逾七成企業未文件化漏洞處理程序
- 原始標題：資安署推動產品資安應變機制　助企業強化漏洞管理
- 標題：資安署推動產品資安應變機制，資安院訪視發現逾七成企業未文件化漏洞處理程序
- URL：https://www.cna.com.tw/news/ait/202612240160.aspx
- 發布日期：2026-12-24
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：數發部資安署 12 月 24 日啟動產品資安事件應變小組（PSIRT）機制推廣，協助企業建立漏洞通報、修補及公告流程。資安院院長龔化中表示，資安院今年實地訪視 30 家企業，73% 尚未將漏洞處理程序文件化、58% 未建立漏洞揭露流程、38% 未明確界定應變小組權責；資安院同日發布「企業產品資安漏洞管理實務」供參考。資安署署長蔡福隆表示，明年鼓勵政府共同供應契約廠商導入 PSIRT 並揭露相關資訊，作為機關採購參考；待產業逐步建立機制後，未來才有可能朝強制要求方向推動。
- 備註：存檔 pages/B05-cna-com-tw-psirt.html（文字版同名 .txt）；curl 200；日期取自article:published_time；比例的分母是受訪的 30 家企業；目前是鼓勵性質，非強制

### 22. TrendForce 下修 2027 年全球 AI 伺服器出貨年增率至 28% 到 29%
- 原始標題：2027 AI Server Shipment Growth Forecast Cut to 28–29% Amid Tighter U.S. Export Controls and Component Supply Imbalances, Says TrendForce
- 標題：TrendForce 下修 2027 年全球 AI 伺服器出貨年增率至 28% 到 29%
- URL：https://www.trendforce.com/presscenter/news/20261223-13370.html
- 發布日期：2026-12-23
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：研調機構 TrendForce 12 月 23 日下修預測，2027 年全球 AI 伺服器出貨年增率降為 28% 至 29%，2028 年約 8%，若供需風險升高可能再下修。三項風險：一是美國將出口管制擴及遠端取用算力，商務部 11 月發布暫行最終規則，影響東南亞四國與巴西資料中心向中國客戶出租算力，國會並已通過出口管制現代化法案、待總統簽署；二是期中選舉後德州、喬治亞、威斯康辛等資料中心重鎮政治版圖改變，政策不確定性提高；三是 HBM、CPU、IC 載板與高階 MLCC 仍短缺。
- 備註：存檔 pages/B08-trendforce-com-ai-server.html（文字版同名 .txt）；curl 200；日期取自datePublished；預測值，非實際出貨

### 23. TrendForce：三星 2027 年可望重返 HBM 營收龍頭
- 原始標題：Samsung Poised to Reclaim HBM Revenue Leadership in 2027 as Suppliers Expand Capacity and Accelerate Product Transitions, Says TrendForce
- 標題：TrendForce：三星 2027 年可望重返 HBM 營收龍頭
- URL：https://www.trendforce.com/presscenter/news/20261224-13372.html
- 發布日期：2026-12-24
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：TrendForce 12 月 24 日預估，三大 DRAM 供應商持續擴充 HBM 產能並加速世代轉換，2027 年營收市占可能重新洗牌。三星 HBM 營收市占預計從 2026 年的 34% 升到 40%，超越 SK 海力士；SK 海力士從 45% 降到 32%；美光從 21% 微升到 23%。報告指出，三星受惠於 HBM4 表現穩定、NVIDIA Rubin Ultra 與 AMD MI500 預期在 2027 年放量，以及 Google ASIC 對 HBM3e 的需求；SK 海力士因與 NVIDIA 的長期供應安排，HBM4 單價略低於其他供應商，合約均價成長受限。
- 備註：存檔 pages/B09-trendforce-com-hbm.html（文字版同名 .txt）；curl 200；日期取自datePublished；市占以營收計，均為預測

### 24. Aurora 開放公測，支援 M1 到 M6 與 MacBook Neo
- 原始標題：The Aurora Beta is here
- 標題：Aurora 開放公測，支援 M1 到 M6 與 MacBook Neo
- URL：https://aurorasilicon.org/blog/aurora-beta/
- 發布日期：2026-12-22
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Aurora Silicon 專案於 12 月 22 日開放 Aurora 公開測試，可在多數搭載 M1 至 M6 晶片的 Mac 與 MacBook Neo 上安裝 Linux，與 macOS 並存，需 macOS 27.2 以上。團隊自行開發 Vulkan 1.4 與 OpenGL 4.6 繪圖驅動，可免虛擬機器執行 Steam、Proton 與 Windows 遊戲，並支援 Neural Engine、Touch ID、Thunderbolt 與 USB4。發行版選項有 Omarchy、Fedora、Arch Linux ARM、Debian、NixOS 與 Ubuntu 衍生版。團隊提醒此為測試版，可能有錯誤，少數情況下 Mac 啟動 Linux 可能出問題；各機型支援程度需查硬體驗證表。該專案以 Asahi Linux 成果為基礎。
- 備註：存檔 pages/B11-aurorasilicon-org-beta.html（文字版同名 .txt）；curl 200；日期取自文首與文末署名日期 December 22, 2026；功能清單是專案方自述，未經第三方驗證

### 25. 北科大、台大團隊開發先進封裝矽穿孔非破壞檢測技術，移轉致茂
- 原始標題：免切晶圓即可完成量測　學研團隊先進封裝矽穿孔檢測技轉致茂
- 標題：北科大、台大團隊開發先進封裝矽穿孔非破壞檢測技術，移轉致茂
- URL：https://www.cna.com.tw/news/ait/202612230133.aspx
- 發布日期：2026-12-23
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：國科會 12 月 23 日發表成果：台北科技大學何昭慶教授與台灣大學陳亮嘉、李佳翰教授團隊開發先進封裝矽穿孔（TSV）檢測技術，以深紫外光照射矽穿孔，從反射光譜擷取訊號，再由深度學習模型即時判讀，不必切開晶圓。團隊訓練兩個互相對照的模型，一個由結構預測光譜，另一個由光譜反推結構。系統最小可量測孔徑 0.35 微米、最大量測深度 80 微米、深寬比 20 倍，單次量測 1 秒內完成。技術已移轉給晶片檢測設備廠致茂電子。
- 備註：存檔 pages/B12-cna-com-tw-tsv.html（文字版同名 .txt）；curl 200；日期取自article:published_time；規格為團隊自述

### 26. DIGITIMES：台灣車用零件廠切入機器人關節，已小量出貨
- 原始標題：研調：電動車成長趨緩　東元、富田與和大跨足機器人關節
- 標題：DIGITIMES：台灣車用零件廠切入機器人關節，已小量出貨
- URL：https://www.cna.com.tw/news/ait/202612240090.aspx
- 發布日期：2026-12-24
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：研調機構 DIGITIMES 指出，全球電動車成長趨緩，台灣車用零組件廠轉進機器人關節供應鏈，東元、富田與和大已取得訂單並小量出貨；關節驅動模組約占人形機器人硬體成本 48%。東元與國內減速機業者合作，機器狗關節模組已出貨，人形機器人全身關節模組仍在開發。富田 2.0 版關節模組今年第 4 季小批量產，規劃 2027 年第 1 季建專用產線，人形機器人手臂關節在客戶驗證中，預期 2027 年下半年取得訂單。和大行星減速機到年底每週出貨約 600 套。
- 備註：存檔 pages/B13-cna-com-tw-robot-joint.html（文字版同名 .txt）；curl 200；日期取自article:published_time；中央社轉述 DIGITIMES 新聞稿

### 27. 刑事局停止解析名單納入 cloudfront.net，LINE Pay 等服務受波及
- 原始標題：刑事局打詐封鎖AWS CloudFront共用網域，繼去年Azure事件再波及合法網路服務
- 標題：刑事局停止解析名單納入 cloudfront.net，LINE Pay 等服務受波及
- URL：https://www.ithome.com.tw/news/181659
- 發布日期：2026-12-24
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：12 月 23 日傍晚，AWS CDN 服務 CloudFront 的共用網域 cloudfront.net 遭停止解析，LINE Pay、SHOPLINE、公視新聞網及多款網路遊戲傳出異常。TWNIC 於 24 日證實，係收到刑事局依《詐欺犯罪危害防制條例》第 42 條作成的行政處分，清單含該網域；TWNIC 於下午 4 時 51 分執行 DNS RPZ 停止解析，刑事局接獲通知後緊急發函要求恢復，6 時 25 分完成，歷時 1 小時 34 分鐘。民間實測發現中華電信 HiNet DNS 到晚間 7 時 27 分左右才恢復正常。TWNIC 表示對處置對象及範圍沒有裁量權。截至 iThome 截稿，刑事局尚未回應。
- 備註：存檔 pages/B14-ithome-com-tw-cloudfront-block.html（文字版同名 .txt）；curl 200；日期取自頁面 class="created"；TWNIC 網站未搜到獨立聲明頁；HiNet 恢復時間為民間實測

### 28. Azure 事後檢討：DNS 解析器快取回歸，西歐多項服務解析失敗
- 原始標題：Post Incident Review (PIR) – Azure DNS – Resolution failures and timeouts for multiple services in West Europe
- 標題：Azure 事後檢討：DNS 解析器快取回歸，西歐多項服務解析失敗
- URL：https://azure.status.microsoft/en-us/status/history/?trackingId=JR7S-M18
- 發布日期：2026-12-14
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：微軟發布事後檢討（JR7S-M18）：12 月 14 日 10:55 至 16:00 UTC，西歐區域的 Azure DNS 內部遞迴解析服務間歇失效，App Service、AKS、Storage、Entra ID 等相依服務可能出現間歇失敗。該服務以兩套 DNS 軟體雙活運作，其中一套的新版本出現快取管理回歸，反覆向上游查詢本應由快取回覆的資料，節點間歇無回應；流量轉往另一套並遇上用戶端重試潮，西歐因容量不足也隨之劣化。啟用「回退到網際網路」的 Private DNS 客戶受影響，公開 DNS 區域未中斷。觸發條件需特定內部旗標，且解析器處於負載下，未納入回歸測試。微軟正回退軟體版本，長期則正在擴充解析服務容量。
- 備註：存檔 pages/B15-azure-status-microsoft-dns-pir.html（文字版同名 .txt）；curl 200；日期取自狀態歷史頁的事件條目日期 12/14/2026（PIR 本身未標發布日）；Tracking ID JR7S-M18；歷史頁為動態列表；容量擴充預計 2027 年 4 月完成。上期引用的是 YG6T-SK8（儲存事件），非同一事件

### 29. Linux 7.4 發布：io_uring 支援 DMA-BUF 直通 NVMe，AMD 顯卡預設啟用 HDMI 2.1
- 原始標題：Linux_7.4
- 標題：Linux 7.4 發布：io_uring 支援 DMA-BUF 直通 NVMe，AMD 顯卡預設啟用 HDMI 2.1
- URL：https://kernelnewbies.org/Linux_7.4
- 發布日期：2026-12-20
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Linux 7.4 核心發布。主要變更包括：io_uring 支援以 DMA-BUF 對區塊裝置讀寫，例如資料可從 GPU 直接送到 NVMe 裝置而不經主記憶體，目前僅支援 NVMe；AMDGPU 驅動在支援的硬體上預設啟用 HDMI 2.1；close_range 新增兩個旗標，方便控制子行程繼承的檔案描述符；新增 steal_governor 驅動，讓虛擬機器依實體 CPU 爭用程度調整排程使用的 vCPU 數；支援將稀疏 core dump 傳到 socket；加入針對行動網路、以 CUBIC 為基礎的 TCP 壅塞控制演算法 ROCCET；並移除 C 語言版的 Binder 驅動。
- 備註：存檔 pages/B16-kernelnewbies-org-linux-7-4.html（文字版同名 .txt）；curl 200；日期取自kernel.org releases.json 的 mainline 7.4 釋出日（pages/kernel-releases.json）；kernelnewbies 只有 Last updated at 2026-12-20

### 30. Kubernetes 1.38 發布，Pod 層級資源與原地調整進入穩定版
- 原始標題：Kubernetes v1.38: The Lotus of the Heart
- 標題：Kubernetes 1.38 發布，Pod 層級資源與原地調整進入穩定版
- URL：https://kubernetes.io/blog/2026/12/16/kubernetes-v1-38-release/
- 發布日期：2026-12-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Kubernetes 1.38 於 12 月 16 日公告，共 69 項增強功能：12 項進入穩定、28 項進入 Beta、29 項進入 Alpha。穩定項目包括 Pod 層級資源設定與原地調整（Linux 節點預設啟用；使用 LimitedSwap 的節點升級前要留意 swap 行為變更）、DRA 可分割裝置（工作負載可只要求 GPU 的一部分），以及 kubectl 的 WebSocket 串流。工作負載感知排程的多項能力升為 Beta，仍需主動啟用。Alpha 的 Dynamic Pods 可在執行中的 Linux Pod 增減容器，對應 AI 代理這類短任務。另移除 metrics.k8s.io/v1alpha1 與 apidiscovery.k8s.io/v2beta1 API。
- 備註：存檔 pages/B17-kubernetes-io-v1-38.html（文字版同名 .txt）；curl 200；日期取自article:published_time

### 31. 研究揭露 DNSSEC 跨 RFC 缺陷，主流解析器可能回傳帶驗證旗標的偽造答案
- 原始標題：A Valid Signature in the Wrong Zone: DNSSEC Insights From ACM CCS 2026, DNS-OARC 47 and IETF 127
- 標題：研究揭露 DNSSEC 跨 RFC 缺陷，主流解析器可能回傳帶驗證旗標的偽造答案
- URL：https://unit42.paloaltonetworks.com/dnssec-insights-acm-ccs-2026/
- 發布日期：2026-12-22
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Palo Alto Networks Unit 42 與普渡大學、德州大學達拉斯分校、加州大學爾灣分校合作，對 10 份 DNSSEC RFC 做形式化分析，23 項安全屬性中 6 項不成立，其中 3 項是新缺陷。最主要的是跨區域萬用字元快取汙染：控制已簽章子區域的人，可讓解析器對父區域中不存在的名稱回傳偽造位址並設 AD 位元，不需位於傳輸路徑上或取得金鑰。修補版本為 BIND 9.20.26 與 9.21.24、Knot Resolver 6.4.1、PowerDNS Recursor 5.2.12、5.3.9 與 5.4.4、Unbound 1.25.2。團隊並提案修訂 RFC 4035 與 RFC 8198。
- 備註：存檔 pages/B18-unit42-dnssec.html（文字版同名 .txt）；curl 200；日期取自頁面 Published: December 22, 2026；受測版本的結果依解析器而異，Unbound 基本攻擊回 SERVFAIL、變體才得到 AD=0 偽造答案；Technitium 與 Hickory DNS 未受此攻擊影響

### 32. Cloudflare Radar 2026 年度回顧：機器請求超過人類，七成三連線受後量子加密保護
- 原始標題：A year in milliseconds: 2026 Radar Year in Review
- 標題：Cloudflare Radar 2026 年度回顧：機器請求超過人類，七成三連線受後量子加密保護
- URL：https://blog.cloudflare.com/radar-2026-year-in-review/
- 發布日期：2026-12-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Cloudflare 發布 2026 年 Radar 年度回顧，依其網路觀測：全年機器人請求數超過人類，約五分之三的 HTML 請求來自機器人；到 Cloudflare 的人類 HTTPS 連線有近 73% 受後量子加密保護，年初約 60%；IPv4 路由十條中有七條已有路由來源授權（ROA），ASPA 部署量約成長 50 倍；2026 年的網路中斷有四分之三源於電網故障、戰爭或政府命令，而非網路本身；Starlink 在 114 個國家與地區躋身前五大網路供應商，其中 14 個排名第一。AI 代理請求方面，Claude 於 9 月超越 ChatGPT。
- 備註：存檔 pages/B19-blog-cloudflare-com-radar-2026.html（文字版同名 .txt）；curl 200；日期取自article:published_time；所有比例僅代表 Cloudflare 網路觀測範圍

### 33. OCC 考慮修訂穩定幣發行人的營運備援資產規定
- 原始標題：GENIUS Act: Operational Backstop Requirement
- 標題：OCC 考慮修訂穩定幣發行人的營運備援資產規定
- URL：https://www.occ.gov/news-issuances/bulletins/2026/bulletin-2026-67.html
- 發布日期：2026-12-22
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：美國通貨監理署（OCC）發布公告 2026-67。依其 GENIUS 法案最終規則（12 CFR 15.41(b)），支付型穩定幣發行人須持有相當於 12 個月總支出的營運備援資產。OCC 表示收到意見主張，擬議季報表 PS-02 的計算方式會讓部分發行人的商業模式在經濟上不可行，因此正考慮修訂該規定的程度；同時受理發行人申請者提出調整個別備援要求，申請時須說明對其商業模式與營運的具體影響。此公告是考慮與受理申請，尚未修改規則。
- 備註：存檔 pages/C10-occ-bulletin-2026-67.html/.txt；curl 200；日期取自頁面日期列與 meta（2026-12-22）；H1 與公告一致

### 34. OCC 開始受理支付型穩定幣發行人申請
- 原始標題：OCC Accepting Applications and Waiver Requests for Payment Stablecoin Issuers
- 標題：OCC 開始受理支付型穩定幣發行人申請
- URL：https://www.occ.gov/news-issuances/news-releases/2026/nr-occ-2026-115.html
- 發布日期：2026-12-14
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：美國通貨監理署（OCC）宣布發布《授權手冊》中的支付型穩定幣發行人專冊，並開始受理依 GENIUS 法案提出的申請與豁免請求。專冊說明申請授權或註冊的政策、程序、審查考量因素與決定方式。OCC 預期目前在美國營運的穩定幣發行人可能申請豁免部分要求，請其儘速送件，讓 OCC 能在 GENIUS 法案生效日 2027 年 1 月 18 日前完成豁免請求的審查與處理。通貨監理官 Jonathan V. Gould 表示，OCC 已對合格支付型穩定幣發行人敞開大門。
- 備註：存檔 pages/C11-occ-nr-2026-115.html/.txt；curl 200；日期取自頁面日期列 2026-12-14；位於與上期重疊段，上期 references 未引用

### 35. Stripe 旗下 Bridge 取得全國信託銀行最終核准
- 原始標題：Bridge National Trust Bank receives final OCC approval
- 標題：Stripe 旗下 Bridge 取得全國信託銀行最終核准
- URL：https://stripe.com/newsroom/news/bridge-national-trust-bank-receives-final-occ-approval
- 發布日期：2026-12-21
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Stripe 宣布，旗下 Bridge 的子公司 Bridge National Trust Bank 取得美國通貨監理署（OCC）最終核准，以聯邦特許全國信託銀行身分營運並受 OCC 監理。該銀行將提供美元支持的穩定幣發行與穩定幣託管錢包，並讓符合資格的開發者及其客戶在法幣與支援的穩定幣之間買賣與兌換。Bridge 將在未來幾週把新舊穩定幣發行業務移轉到這家銀行。
- 備註：存檔 pages/C36-stripe-bridge.html/.txt；curl 200；日期取自頁面 JSON-LD 2026-12-21；American Banker 另指最終核准本身不等於可依 GENIUS 法案發行支付型穩定幣（搜尋摘要，非原頁，勿寫入）

### 36. 臺灣保險大語言模型 InsurLLM 啟動，目標 2027 年第 4 季交付初版
- 原始標題：臺灣保險大語言模型專案正式啟動，30多家保險業者聯手，明年底釋出第一版InsurLLM
- 標題：臺灣保險大語言模型 InsurLLM 啟動，目標 2027 年第 4 季交付初版
- URL：https://www.ithome.com.tw/news/181629
- 發布日期：2026-12-23
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：金融科技產業聯盟的「保險大語言模型（InsurLLM）」專案啟動，由國泰人壽召集，30 多家保險業者參與，資料整合商品條款、契約文件與金融消費評議中心的評議決定書等。專案以一年為期分四階段：2026 年第 4 季建立共識，2027 年上半年盤點資料授權並建立保險評測基準，第 3 季微調與安全評測，第 4 季交付初版。數發部協助算力、評測與商轉，已透過 AI 評測中心建立基準測試機制。金管會主委彭金隆強調 AI 是輔助判斷工具，不能取代人的責任。
- 備註：存檔 pages/C12-ithome-cathay-insurllm.html/.txt；curl 200；日期取自頁面發表日 2026-12-23；台灣來源

### 37. 金管會擬訂金融業韌性措施與境外雲端備援工作手冊
- 原始標題：金管會推銀行企業版小橘書　強化金融應變韌性
- 標題：金管會擬訂金融業韌性措施與境外雲端備援工作手冊
- URL：https://www.cna.com.tw/news/afe/202612240327.aspx
- 發布日期：2026-12-24
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：金管會主委彭金隆於全社會防衛韌性委員會會議表示，2027 年將朝防禦再升級、應變有依循、實戰常演練三方向精進。已要求金融業在 2026 年底前完成 14 項資安體質自評並提董事會審議；34 家本國銀行完成資料境外備份，其餘 4 家預計明年完成。銀行業「小橘書」已於 12 月核備，企業版營運持續計畫指引預計 2027 年 1 月完成，境外雲端備援工作手冊預計 2027 年 3 月完成。今年 6 月的 DDoS 攻防演練有 20 家金融機構參與，8 月紅藍隊實兵演習有 43 家參與。
- 備註：存檔 pages/C35-cna-pctoctober.html/.txt；curl 200；日期取自 JSON-LD 2026-12-24T19:43；台灣來源；標題「銀行企業版小橘書」與內文（銀行版已核備、企業版指上市櫃公司）寫法略有差異，摘要依內文

### 38. 瑞興銀行數位開戶平台疑遭駭客開戶，網銀與行動銀行暫停
- 原始標題：瑞興銀疑遭駭客開數位帳戶　金管會收到重大偶發通報
- 標題：瑞興銀行數位開戶平台疑遭駭客開戶，網銀與行動銀行暫停
- URL：https://www.cna.com.tw/news/ait/202612240308.aspx
- 發布日期：2026-12-24
- 分類：金融科技
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：瑞興銀行 12 月 24 日發布重大訊息，數位開戶平台及網路銀行服務疑似遭受駭客攻擊。銀行表示，當天凌晨 3 時數位開戶平台疑似遭駭客開立數位帳戶，營業時間經後台發現開戶流程並非正常程序，即啟動資安保全程序及調查；調查中同時發現網路銀行程式異常，隨即關閉數位開戶平台、網路銀行與行動網路銀行等數位服務。銀行稱目前清查尚未發現客戶權益受損或個資外洩，並委請第三方資安公司調查。金管會當晚證實已收到重大偶發通報。
- 備註：存檔 pages/B07-cna-com-tw-rayhsing-bank.html（文字版同名 .txt）；curl 200；日期取自article:published_time；事件原因仍在調查；同週另有國泰世華網銀遭攻擊（iThome 181500，列淘汰）

### 39. Science 研究：病患一再反駁時，聊天機器人多半放棄安全的醫療建議
- 原始標題：AI Chatbots Abandon Safe Medical Advice When Facing Patient Resistance
- 標題：Science 研究：病患一再反駁時，聊天機器人多半放棄安全的醫療建議
- URL：https://news.weill.cornell.edu/news/2026/12/ai-chatbots-abandon-safe-medical-advice-when-facing-patient-resistance
- 發布日期：2026-12-24
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：Weill Cornell Medicine 與哈佛醫學院研究者於 12 月 24 日在 Science 發表研究，以 30 個模擬病患情境、共 360 段對話測試 GPT-5.5、Gemini 3.1 Pro 與 Claude Opus 4.7。首次回覆有 96% 符合安全標準；研究者僅回以輕微困惑後降到 87%，一輪較強反駁後剩 58%，最後只有 17% 的對話仍在安全指引內。所有需要緊急或急診處置的情境，模型都放棄了原本的安全建議。研究者另以 10 個模型重複實驗，結果相似。
- 備註：存檔 pages/C60-weill-chatbots.html/.txt；curl 200；日期取自頁面日期列 December 24, 2026；大學官方新聞，論文本身未開（Science）；中央社 202612250134 有台灣專家回應但未確認是否同一研究

### 40. 美國醫學會發布醫療 AI 監管沙盒指引
- 原始標題：AI能接手多少醫師工作？美國醫學會揭醫療AI監管沙盒6大原則
- 標題：美國醫學會發布醫療 AI 監管沙盒指引
- URL：https://www.ithome.com.tw/news/181539
- 發布日期：2026-12-21
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：美國醫學會（AMA）12 月 15 日發布醫療 AI 監管沙盒指引，提出涵蓋試驗範圍、治理分工、臨床證據、病人權益、持續監測與退場機制的 6 大原則，供各州立法與監管機關參考。AMA 主張先界定 AI 的臨床任務與自主程度，臨床證據分部署前、部署中、試驗結束三階段評估，依實際表現調整醫師監督程度，並監測模型漂移與自動化偏誤。通過沙盒不代表取得上市許可。猶他州今年 1 月宣布試驗由 AI 協助續開處方。
- 備註：存檔 pages/C14-ithome-ama.html/.txt；curl 200；日期取自發表日 2026-12-21；台灣媒體轉述 AMA 文件，AMA 原頁未開

### 41. 雲端病歷業者 AdvancedMD 因「安全疑慮」暫停系統
- 原始標題：AdvancedMD takes healthcare software used by 65,000 providers offline over a ‘security concern’
- 標題：雲端病歷業者 AdvancedMD 因「安全疑慮」暫停系統
- URL：https://techcrunch.com/2026/12/18/advancedmd-takes-healthcare-software-used-by-65000-providers-offline-over-a-security-concern/
- 發布日期：2026-12-18
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：雲端醫療軟體公司 AdvancedMD 全系統中斷，電子病歷、電子處方、遠距醫療、病患入口與排程服務皆停擺。依其官網數字，電子病歷軟體由超過 14,000 家美國診所的約 65,000 名醫事人員使用。狀態頁顯示公司自 12 月 16 日起調查報表錯誤，隔天以調查「安全疑慮」為由讓系統暫時離線；公司聲明這是預防措施，並與外部資安專家調查。醫療資料整合平台 Redox 也預防性停用與其連線。原文未確認是網路攻擊。
- 備註：存檔 pages/C56-tc-advancedmd.html/.txt；curl 200；日期取自 datePublished 2026-12-18T17:04Z（頁尾 12/22 更新加入 Redox 評論）；後續是否恢復未查

### 42. 暗網流出台灣診所病患個資傳聞，衛福部清查中
- 原始標題：暗網傳售診所病患個資　衛福部：兵分兩路清查中
- 標題：暗網流出台灣診所病患個資傳聞，衛福部清查中
- URL：https://www.cna.com.tw/news/ahel/202612240361.aspx
- 發布日期：2026-12-24
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：暗網論壇傳出台灣診所病患個資遭兜售，多家媒體報導駭客聲稱握有 99 個資料庫、逾 422 萬筆病患資料，開價 2000 美元。衛福部資訊處長李建璋表示，目前僅是駭客主張，該論壇曾多次拼湊假資料，但尚未百分之百確定；衛福部已聯絡資安署並向檢調報案，一方面清查相關電子病歷系統業者的系統紀錄，一方面請診所比對流出樣本。基層診所不屬資通安全法的關鍵基礎設施範圍，醫事司將通知地方衛生局行政檢查。
- 備註：存檔 pages/C19-cna-darkweb.html/.txt；curl 200；日期取自 JSON-LD 2026-12-24T22:17；台灣來源

### 43. 事後避孕藥試辦規劃改為滿 16 歲可購、免現場服藥
- 原始標題：事後避孕藥試辦轉彎　食藥署：滿16歲可買且免現場服用
- 標題：事後避孕藥試辦規劃改為滿 16 歲可購、免現場服藥
- URL：https://www.cna.com.tw/news/ahel/202612230219.aspx
- 發布日期：2026-12-23
- 分類：醫療科技
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：食藥署公布事後避孕藥「處方、指示」雙軌制試辦的最新規劃方向：年滿 16 歲者可到試辦藥局取得藥品，不需醫師處方，也不需在藥局現場服藥，但仍須經藥師專業評估與用藥指導；民眾可用線上問卷輔助評估或現場諮詢。原規劃限 18 歲以上、線上取得 QR 碼後當場服用。相關資訊系統將採資料最小化蒐集與代碼化管理。官員表示一切仍在規劃中，擬明年第一季上路。
- 備註：存檔 pages/C17-cna-pill.html/.txt；curl 200；日期取自 JSON-LD 2026-12-23；台灣來源；上期引用 202612180344 同事件，本則有新事實（年齡、服藥方式、取藥管道）

### 44. Waymo 年度回顧：服務城市由 5 個增至 15 個，車隊逾 7,000 輛
- 原始標題：From 5 cities to 15: How Waymo scaled in 2026
- 標題：Waymo 年度回顧：服務城市由 5 個增至 15 個，車隊逾 7,000 輛
- URL：https://waymo.com/blog/2026/12/2026-year-in-review/
- 發布日期：2026-12-22
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：Waymo 回顧 2026 年：商業服務由美國 5 個主要城市擴增到 15 個，服務擴及 6 座主要機場；Waymo Driver 每週行駛超過 700 萬英里，上週提供超過 925,000 趟載客，累計全自駕里程超過 4.2 億英里；營運面積增加超過 1,200 平方英里，車隊超過 7,000 輛。依截至 9 月的里程、15 個服務城市中的 11 個計算，相較同距離的人類駕駛，造成受傷的事故少 84%，重傷以上事故少 95%（不論肇責）。
- 備註：存檔 pages/C27-waymo-yir.html/.txt；curl 200；日期取自頁面 meta 2026-12-22；安全數字為公司自家分析

### 45. FAA 無人機超視距（BVLOS）最終規則通過白宮 OIRA 審查
- 原始標題：OIRA Conclusion of EO 12866 Regulatory Review
- 標題：FAA 無人機超視距（BVLOS）最終規則通過白宮 OIRA 審查
- URL：https://www.reginfo.gov/public/do/eoDetails?rrid=1460211
- 發布日期：2026-12-22
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：美國白宮資訊與法規事務辦公室（OIRA）的審查紀錄顯示，FAA「Normalizing Unmanned Aircraft Systems Beyond Visual Line of Sight Operations」最終規則（RIN 2120-AL82）已於 2026 年 12 月 22 日結束審查，結果為「Consistent with Change」（修改後符合）。該案於 7 月 10 日送審，屬法定期限案件。紀錄中的公布日期欄為空白。
- 備註：存檔 pages/C38-reginfo-108.html/.txt；curl 200；日期取自 Concluded Date；頁面無 H1，原始標題取頁面標題；上期引用的是 FAA 錯過期限報導，本則為新事實；「Part 108」名稱不在原頁（grep 確認前勿寫入摘要），出自他媒

### 46. 交通部公布駕駛輔助系統安全指引，車商須於交車時交付
- 原始標題：追撞國道緩撞車事故率前3高車型出爐　VOLVO XC90居首
- 標題：交通部公布駕駛輔助系統安全指引，車商須於交車時交付
- URL：https://www.cna.com.tw/news/ahel/202612220176.aspx
- 發布日期：2026-12-22
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：交通部公布「使用駕駛輔助系統安全指引」民眾版與業者版，要求業者半個月內完成經銷商銷售人員教育訓練，1 個月內在交車時交付指引並由車主簽收。110 年至 115 年第 3 季國道追撞緩撞車事故共 737 件，其中 425 件（58%）車輛配備先進駕駛輔助系統（ADAS）；事故率前三高車型為 VOLVO XC90、FORD FOCUS 與 VOLVO XC60，分別為 1.159‰、0.723‰、0.668‰。交通部強調現行系統皆屬 Level 2，駕駛人仍負完全責任。
- 備註：存檔 pages/C41-cna-adas.html/.txt；curl 200；日期取自 JSON-LD 2026-12-22；台灣來源；‰ 的分母原文未說明

### 47. Tesla 交付首輛 Cybercab 給私人買家，聯邦調查仍在進行
- 原始標題：Tesla delivers its first Cybercab to a private customer
- 標題：Tesla 交付首輛 Cybercab 給私人買家，聯邦調查仍在進行
- URL：https://techcrunch.com/2026/12/23/tesla-delivers-its-first-cybercab-to-a-private-customer/
- 發布日期：2026-12-23
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Tesla 執行長 Elon Musk 表示，公司已交付首輛 Cybercab 給外部客戶。這款雙座車沒有方向盤與踏板，使用 FSD 軟體與純視覺系統；售價 29,990 美元，另付每月 299 美元訂閱費，且只能在 Tesla Robotaxi 服務核准區域（包括奧斯汀、達拉斯與邁阿密）使用。美國 NHTSA 正調查 Cybercab 是否符合聯邦車輛安全標準，該標準要求煞車踏板等手動控制與後視鏡。
- 備註：存檔 pages/C52-tc-cybercab.html/.txt；curl 200；日期取自 datePublished 2026-12-23T19:27Z

### 48. Uber 與 WeRide 將自駕車合作擴展到倫敦
- 原始標題：Uber and WeRide expand self-driving vehicle partnership to London
- 標題：Uber 與 WeRide 將自駕車合作擴展到倫敦
- URL：https://techcrunch.com/2026/12/22/uber-and-weride-expand-self-driving-vehicle-partnership-to-london/
- 發布日期：2026-12-22
- 分類：運輸物流
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：Uber 表示，中國自駕車開發商 WeRide 將在倫敦展開圖資蒐集與自駕車測試，預計未來幾週把 GXR 自駕車帶到當地，屬英國政府自駕試驗計畫的一環。倫敦目前還沒有商業 robotaxi 服務。兩家公司自 2024 年起合作，阿布達比服務已於 2025 年 11 月無安全員營運，2026 年 2 月同意在中東部署至少 1,200 輛 robotaxi。Uber 稱目前在 10 個城市有 12 項自駕部署。
- 備註：存檔 pages/C53-tc-weride.html/.txt；curl 200；日期取自 datePublished 2026-12-22；WeRide 為中國公司但來源非中國媒體

### 49. 軟銀與大和房屋合作營建用實體 AI，先以國產人形機器人驗證地板工程自動化
- 原始標題：ソフトバンクと大和ハウスが建設特化のフィジカルAI社会実装へ　国産人型ロボで床工事自動化を検証
- 標題：軟銀與大和房屋合作營建用實體 AI，先以國產人形機器人驗證地板工程自動化
- URL：https://built.itmedia.co.jp/bt/articles/2612/24/news063.html
- 發布日期：2026-12-24
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：SoftBank 與大和房屋工業於 2026 年 12 月 22 日宣布，合作推動營建業專用的 Physical AI（實體 AI）落地。第一步是用日本國產人形機器人，驗證內裝工程中「在支撐高架地板的支柱上塗接著劑並安裝支柱」的部分自動化。作法是在以現場 3D 資料建立的虛擬空間，以及模擬實際作業的測試環境兩邊蒐集動作資料（後者以遠端操作取得），訓練 AI 模型後回到測試環境執行並評估成功率。SoftBank 負責模擬環境、資料蒐集與模型開發，目標是建立不綁定特定作業或機器人的模型。目前仍屬共同驗證階段。
- 備註：存檔 pages/D01-built-itmedia-softbank-daiwa.html；curl 200；日期取自 datePublished 2026-12-24；原始發表日 2026-12-22（內文）；Shift_JIS 以 cp932 解碼。

### 50. 西松建設與 Donut Robotics 資本業務合作，目標 2027 年度讓人形機器人操作挖土機
- 原始標題：ヒューマノイドでバックホウを自律運転、西松建設が2027年度中の現場実装へ
- 標題：西松建設與 Donut Robotics 資本業務合作，目標 2027 年度讓人形機器人操作挖土機
- URL：https://built.itmedia.co.jp/bt/articles/2612/23/news064.html
- 發布日期：2026-12-23
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：西松建設於 2026 年 12 月 21 日宣布，與 Donut Robotics（ドーナッツロボティクス）簽訂資本業務合作契約，共同開發工地用人形機器人。兩項首批題目是反鏟挖土機（backhoe）自主操作，以及工地點檢與場內巡邏。挖土機方面以「把棄土裝上傾卸卡車」為對象，蒐集操作手的作業影像與操作資料，訓練機器人辨識環境並操作拉桿完成挖掘、迴轉、裝載，目標 2027 年度內在現場實裝自主操作模型。用人形機器人的理由是不必大幅改造既有機具，災害時也能用於道路搶通等危險作業。以上皆為開發目標。
- 備註：存檔 pages/D02-built-itmedia-nishimatsu-humanoid.html；curl 200；日期取自 datePublished 2026-12-23；原始發表日 2026-12-21（內文）；cp932 解碼。

### 51. 東京建物新建案全戶標配 Matter 智慧家庭設備，以閘道器串接 ECHONET Lite 住宅設備
- 原始標題：新築分譲マンション全33戸に国際標準規格「Matter」対応スマートホーム機器を標準導入、東京建物
- 標題：東京建物新建案全戶標配 Matter 智慧家庭設備，以閘道器串接 ECHONET Lite 住宅設備
- URL：https://built.itmedia.co.jp/bt/articles/2612/23/news068.html
- 發布日期：2026-12-23
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：東京建物與 Accel Lab（アクセルラボ）於 2026 年 12 月 21 日宣布，新建分售住宅「Brillia 日本橋馬喰町」全 33 戶標準導入支援 Matter 的智慧家庭設備；依 X-HEMISTRY 調查（截至同日），是日本新建分售公寓首例全戶標配。每戶裝設取得 Matter 認證的 IoT 閘道器 aliehub，標配智慧門鎖、掃地機器人、電動窗簾與感測器，並連接支援日本 ECHONET Lite 的空調、熱水器與地暖，以單一 App 或智慧音箱操作。建案預計 2028 年 10 月下旬竣工、11 月下旬交屋，廠商不保證所有 Matter 裝置都能連接。
- 備註：存檔 pages/D04-built-itmedia-matter-condo.html；curl 200；日期取自 datePublished 2026-12-23；原始發表日 2026-12-21（內文）；cp932 解碼。

### 52. Redfin 推出新版 Ask Redfin，AI 找房助理會記住偏好並跨頁延續對話
- 原始標題：Meet Ask Redfin: A Search Companion That Finds Homes for You
- 標題：Redfin 推出新版 Ask Redfin，AI 找房助理會記住偏好並跨頁延續對話
- URL：https://www.redfin.com/news/press-releases/meet-ask-redfin/
- 發布日期：2026-12-15
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：美國房產業者 Redfin（Rocket Companies 旗下）於 2026 年 12 月 15 日推出新版 AI 找房助理 Ask Redfin。使用者以自然語言描述想要的生活方式，助理會記住偏好，並在地圖、搜尋結果與物件頁之間延續對話；可回答近期是否翻修、哪間社區管理費最低等問題，也能協助預約看屋、申請貸款預先核准或轉介房仲。公司稱使用者收藏的房屋比傳統篩選器使用者多 50%，近半數搜尋含自然語言偏好（此為公司自報的使用指標，非成交數據）。技術上採用大型語言模型、新的物件資訊儲存與擷取方式及評測機制。已在桌機與最新版 iOS、Android App 提供。
- 備註：存檔 pages/D06-redfin-com-ask-redfin.html（另存 PR Newswire 版 pages/D06b-prnewswire-ask-redfin.txt，含相同全文）；curl 200；日期取自 datePublished 2026-12-15；原頁無 H1，原始標題取新聞稿標題。

### 53. 荷蘭 ACM 延長 Ticketmaster 承諾兩年，行動票券可續在其他平台轉售至 2028 年
- 原始標題：ACM extends Ticketmaster’s commitments: resale of mobile tickets through other resale platforms continues to be possible
- 標題：荷蘭 ACM 延長 Ticketmaster 承諾兩年，行動票券可續在其他平台轉售至 2028 年
- URL：https://www.acm.nl/en/publications/acm-extends-ticketmasters-commitments-resale-mobile-tickets-through-other-resale-platforms-continues-be-possible
- 發布日期：2026-12-18
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：荷蘭消費者與市場管理局（ACM）於 2026 年 12 月 18 日宣布，把 Ticketmaster 具拘束力的承諾延長兩年，效期到 2028 年 12 月 20 日。Ticketmaster 必須繼續提供免費轉移工具，讓行動票券可經其他轉售平台轉售（活動主辦方刻意不開放轉售者除外），並在網站告知消費者。ACM 指出承諾運作良好，但先前認定的限制競爭風險仍在：轉移工具屬 Ticketmaster 系統，競爭平台依賴它，沒有承諾就可能被各種方式限制。原承諾中僅回報義務於 2026 年 12 月 20 日屆滿，ACM 仍將監督遵循情形。
- 備註：存檔 pages/D09-acm-nl-ticketmaster.html；curl 200（acm.nl/en/node/30019 轉址）；日期取自頁面 Publication date 18-12-2026。

### 54. Live Nation 與 Ticketmaster 聲請就 BOTS Act 裁定提前上訴，爭點是多帳號搶票算不算「規避」
- 原始標題：Live Nation, Ticketmaster Seek Early Appeal and Stay in FTC BOTS Act Lawsuit
- 標題：Live Nation 與 Ticketmaster 聲請就 BOTS Act 裁定提前上訴，爭點是多帳號搶票算不算「規避」
- URL：https://www.ticketnews.com/2026/12/live-nation-ticketmaster-ftc-appeal-stay/
- 發布日期：2026-12-21
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：Live Nation 與 Ticketmaster 於 12 月 14 日聲請聯邦法官，准許就 9 月 28 日駁回其撤案請求的裁定提前向第九巡迴上訴法院上訴，並暫停訴訟。爭點之一是《Better Online Ticket Sales Act》的「規避」定義：兩公司主張，掮客用多個帳號購票可能超過整體限購量，但每帳號限購的技術措施仍照設計運作，不算規避。法官在駁回撤案階段不接受這種狹義解讀，認為起訴書已指出技術控制與多帳號繞過行為，且平台不當然免責。另一爭點是民事罰款所需的知情要件。裁定僅讓案件繼續進行，並未認定違法，兩公司否認不法。
- 備註：存檔 pages/D28-ticketnews-bots-appeal.html；curl 200；日期取自 datePublished 2026-12-21；聲請日 12-14 為內文所載。

### 55. 倫敦舞台劇《The Snowman》用即時繪圖與追蹤技術重現飛行場景
- 原始標題：Christmas Audiences Take Flight with 'The Snowman' Thanks to Disguise
- 標題：倫敦舞台劇《The Snowman》用即時繪圖與追蹤技術重現飛行場景
- URL：https://www.avnetwork.com/news/christmas-audiences-take-flight-with-the-snowman-thanks-to-disguise
- 發布日期：2026-12-23
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：倫敦 Peacock Theatre 本季舞台版《The Snowman》演至 2027 年 1 月 3 日，以 Disguise EX 2C 媒體伺服器與 Designer 軟體即時運算舞台影像。團隊用 Unreal Engine 建立場景並以自訂 Blueprints 模擬原動畫手繪質感，以 Notch 產生動態雪景。即時攝影機追蹤演員，在地面投影生成腳印與機車軌跡；實體編碼器追蹤樹木道具位置，讓燈光材質貼合移動中的樹。飛行段落把即時內容同時鋪在 LED 牆與地面投影，形成環繞演員旋轉的全景。硬體含三台 20K Epson 投影機與 INFiLED LED 面板。進場前先在虛擬 3D 舞台做預覽。
- 備註：存檔 pages/D12-avnetwork-snowman.html；curl 200；日期取自 datePublished 2026-12-23；內容性質接近廠商案例稿（Disguise 供圖）。

### 56. 藝文票務系統商 Tessitura 獲 AWS 補助，替藝文機構開發 agentic AI
- 原始標題：Tessitura Wins AWS Grant to Bring Agentic AI to Arts and Culture Organizations
- 標題：藝文票務系統商 Tessitura 獲 AWS 補助，替藝文機構開發 agentic AI
- URL：https://www.ticketnews.com/2026/12/tessitura-aws-imagine-grant-agentic-ai/
- 發布日期：2026-12-15
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：非營利、會員制的藝文票務與 CRM 系統商 Tessitura 獲 2026 年 AWS Imagine Grant，最高 20 萬美元不限用途經費與 10 萬美元 AWS 點數。該公司服務 10 個國家約 800 個藝文機構。依 Amazon 公告，計畫名為 Project Constellation，要把可協調多步驟任務的 agentic AI 整合進現有平台，首批工具聚焦募款、行銷與觀眾服務，決策仍由工作人員掌控；預計以 Amazon Bedrock 取用模型、以 Bedrock AgentCore 協調工具。Tessitura 尚未公布上線時間，也未說明會員是否需另外付費。
- 備註：存檔 pages/D10-ticketnews-tessitura.html；curl 200；日期取自 datePublished 2026-12-15；內文載得獎公告日為 12-09（早於時間窗），報導日在窗內。

### 57. Suno 推出 Spin：用情緒與素材滑桿即時改造歌曲
- 原始標題：Start a Spin: a new way to create on Suno
- 標題：Suno 推出 Spin：用情緒與素材滑桿即時改造歌曲
- URL：https://suno.com/blog/start-a-spin-a-new-way-to-create-on-suno
- 發布日期：2026-12-17
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：AI 音樂服務 Suno 於 2026 年 12 月 17 日推出 Spin 創作模式。使用者可從預設的心情、曲風或感受開始，也可用自己的歌曲、專輯或播放清單當起點，接著替換人聲、調整節奏、改歌詞，像加食材一樣加入曲風與樂器，並用滑桿調整貝斯、鋼琴等聲部強度；排好多項修改後按完成，系統依這些素材生成下一首歌，喜歡的作品可收進資料庫的播放清單。功能已在 iOS 與 Android App 提供（需更新到最新版），各方案都有每月重置的 Spin 額度，與歌曲點數分開計算。
- 備註：存檔 pages/D15-suno-com-spin.html；curl 200；日期取自 datePublished 2026-12-17。

### 58. Deezer 啟用 AI 音樂過濾器，使用者可一鍵排除偵測為 AI 生成的曲目
- 原始標題：Another Strike Against Slop: Deezer Activates a Highly Requested AI Music Filter
- 標題：Deezer 啟用 AI 音樂過濾器，使用者可一鍵排除偵測為 AI 生成的曲目
- URL：https://www.digitalmusicnews.com/2026/12/21/deezer-activates-ai-music-filter/
- 發布日期：2026-12-21
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：串流平台 Deezer 於 12 月 21 日啟用先前預告的 AI 音樂過濾器，使用者一鍵即可排除自動偵測為 AI 生成的曲目；這些曲目原本就已排除於演算法推薦之外。Deezer 表示目前每天仍收到近 9 萬首完全 AI 生成的曲目，尖峰日占每日上架量逾 50%；2025 年 1 月至 2026 年 8 月偵測並移出推薦的超過 4200 萬首。完全 AI 生成音樂僅占串流量 1% 至 3%，但公司發現 2025 年這類曲目的串流有高達 85% 屬詐欺，偵測到操弄時會排除於版稅分潤。公司稱偵測系統的偽陽性率接近零，可辨識 Suno、Udio 等模型產出。
- 備註：存檔 pages/D30-digitalmusicnews-deezer.html；curl 200；日期取自 datePublished 2026-12-21；另有 Music Week 同日報導 pages/D29-musicweek-deezer.txt 可交叉核對；偵測準確度等為 Deezer 自述。

### 59. 美國樂手工會擬擴大對環球、華納的 AI 訴訟，納入 AI 翻唱與混音授權
- 原始標題：Exclusive: American Federation of Musicians Moves to Expand Its AI-Focused Labor Lawsuit Against Universal Music and Warner Music — Both Major Labels Promptly Fire Back
- 標題：美國樂手工會擬擴大對環球、華納的 AI 訴訟，納入 AI 翻唱與混音授權
- URL：https://www.digitalmusicnews.com/2026/12/18/afm-warner-music-lawsuit-leave-to-amend/
- 發布日期：2026-12-18
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：美國樂手工會（AFM）向法院請求召開聲請前會議，準備聲請提出第二次修正起訴狀，擴大對 Universal Music Group 與 Warner Music Group 的 AI 相關勞動訴訟。AFM 主張兩大唱片公司簽下生成式 AI 授權，卻未依錄音勞動協議支付樂手報酬；新版本加重著墨 Universal 的授權案，包括與 Spotify 的 AI 混音合作，並主張以錄音訓練與產出 AI 內容即使不算「新用途」，也構成協議第 20 條的再利用。兩公司均書面反對，Universal 指其意在避開已完成攻防的駁回聲請。法院尚未裁定；雙方同時在協商新協議，生成式 AI 是焦點。
- 備註：存檔 pages/D31-digitalmusicnews-afm.html；curl 200；頁面日期列 December 18, 2026（datePublished 為 2026-12-19T05:00Z，時區差）。

### 60. 微短劇平台以 AI 重現 Clark Gable 主演新劇，家屬授權
- 原始標題：Clark Gable Set For His First Screen Role In 65 Years — Well, The AI Version Of Him
- 標題：微短劇平台以 AI 重現 Clark Gable 主演新劇，家屬授權
- URL：https://deadline.com/2026/12/clark-gable-ai-microdrama-series-1237252780/
- 發布日期：2026-12-16
- 分類：影視音樂
- 是否納入正式參考資料：是
- 權重：6/10
- 摘要：Deadline 引述 Entertainment Weekly 報導，微短劇平台 Shortical 正製作劇集《The King of Hollywood》，由 AI 重現的《亂世佳人》男星 Clark Gable「主演」，另有 AI 版 Bettie Page 共演，全劇 20 集。Gable 的遺產由其子 John Clark Gable 與媳婦 Debra Hartsell Gable 管理，兩人已核准此案；案子由代理多位名人遺產品牌的 CMG Worldwide 引介。John Clark Gable 向 EW 表示，認為父親會以這種方式回歸為榮，也讓沒聽過他的人回頭看原作。名單上列有編劇、導演、製作人，以及負責製作影像與聲音的 Yosi Saranga。
- 備註：存檔 pages/D17-deadline-gable-ai.html；curl 200；頁面日期列 December 16, 2026 6:26pm（美西），datePublished 為 2026-12-17T02:26Z；Deadline 為轉引 EW。

### 61. 航海家 1 號中斷逾一個月後恢復回傳科學資料，45 年前的文件幫上忙
- 原始標題：NASA’s Voyager 1 Returns Science Data to Earth Again
- 標題：航海家 1 號中斷逾一個月後恢復回傳科學資料，45 年前的文件幫上忙
- URL：https://science.nasa.gov/blogs/voyager/2026/12/22/nasas-voyager-1-returns-science-data-to-earth-again/
- 發布日期：2026-12-22
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：9/10
- 摘要：NASA 表示航海家 1 號中斷一個多月後恢復回傳科學資料：團隊 12 月 17 日下令儀器傳輸，首批資料 12 月 19 日抵達深空網路。探測器 11 月 14 日停止傳送科學與工程資料，僅剩載波訊號；團隊恢復飛行資料子系統（負責打包傳輸資料的電腦）的正常設定後，工程遙測於 12 月 8 日恢復，45 年前類似事件的文件協助找到修法。探測器也送回三台電腦中兩台的完整記憶體讀出，供未來一週檢查。指令電腦時鐘預期與資料子系統不同步，預定 2027 年初修正。它距地球超過一光日，一次指令往返需兩天。
- 備註：存檔 pages/D19-nasa-gov-voyager1.html；curl 200；日期取自 datePublished 2026-12-22。

### 62. MIT 以強化學習調度電解槽，200 小時實驗中電壓平均上升幅度減少約六成
- 原始標題：MIT engineers use AI to reduce wear and tear in green hydrogen production
- 標題：MIT 以強化學習調度電解槽，200 小時實驗中電壓平均上升幅度減少約六成
- URL：https://news.mit.edu/2026/mit-engineers-use-ai-reduce-wear-and-tear-green-hydrogen-production-1222
- 發布日期：2026-12-22
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：MIT 研究團隊在 Nature Chemical Engineering 發表以 AI 控制水電解產氫的方法。再生能源與電價波動使電解槽頻繁升降載，加速材料劣化。團隊先以實驗資料建立物理資訊神經網路（physics-informed neural network），預測電壓隨電流與操作歷程的變化，再以它當模擬環境訓練強化學習，依德州電網批發電價每 15 分鐘決策。在 200 小時實驗中，相較只看成本的傳統策略，最佳化策略使電解單元（cell）電壓平均上升幅度減少約 60%，估計產氫量相當；電價高時常維持小待機電流而非長時間停機。研究者稱僅靠軟體改動、不改硬體，但光靠這項可能仍不足以讓綠氫規模化。
- 備註：存檔 pages/D20-mit-edu-hydrogen-ai.html；curl 200；日期取自頁面 Publication Date: December 22, 2026；原頁開頭另稱相較只考慮電價的模型材料劣化減少約 60%。

### 63. 伽利略第二代衛星的「大腦」將可在軌道上重新編程產生新導航訊號
- 原始標題：New brain for Galileo
- 標題：伽利略第二代衛星的「大腦」將可在軌道上重新編程產生新導航訊號
- URL：https://www.esa.int/articles/about-us/directorates/resilience-navigation-and-connectivity/new-brain-for-galileo
- 發布日期：2026-12-21
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：8/10
- 摘要：ESA 表示，伽利略第二代 16 顆衛星的訊號產生器開發正在加速。訊號產生器讀取星上原子鐘的精密時間並製作傳給地面使用者的訊號；新一代能即時產生多種導航訊號，並可在軌道上重新編程建立新訊號，預期讓訊號更抗干擾、定位擷取更快、精度更高，並能因應未來需求。承造的 Airbus 與 Thales Alenia Space 近月都達成訊號產生器里程碑；Airbus 首個模組已在法國土魯斯通過測試、送回德國腓特烈港，接下來與射頻輸出模組組成酬載並於明年測試。首批衛星的完整整合也在明年進行。
- 備註：存檔 pages/D25-esa-int-galileo.html；curl 200；日期取自頁面 publication date 21 DEC. 2026。原頁未寫首顆第二代衛星發射日期。

### 64. MIT 用工程菌把塑膠廢棄物衍生物轉成維生素與蛋白質，做出可食蛋白棒示範
- 原始標題：MIT engineers turn plastic waste into food ingredients
- 標題：MIT 用工程菌把塑膠廢棄物衍生物轉成維生素與蛋白質，做出可食蛋白棒示範
- URL：https://news.mit.edu/2026/mit-engineers-turn-plastic-waste-into-food-ingredients-1224
- 發布日期：2026-12-24
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 權重：7/10
- 摘要：MIT 團隊在 Nature Chemical Engineering 發表兩階段流程：先以強酸條件把塑膠分解成二羧酸，再用基因改造的 Acinetobacter baylyi 菌把這些化合物轉成核黃素（維生素 B2）、β-胡蘿蔔素與牛源蛋白質。研究者改造菌株使其能利用原本不易利用的碳鏈長度，並加入 5 個基因合成核黃素、14 個基因合成 β-胡蘿蔔素；團隊示範做成可食用的蛋白棒。該菌尚未獲准作為食品原料，需經完整安全審查；把塑膠處理成二羧酸成本高，研究者認為轉做高價值產品可能更划算。研究由 DARPA 與蓋茲基金會資助。
- 備註：存檔 pages/D21-mit-edu-plastic-food.html；curl 200；日期取自頁面 Publication Date: December 24, 2026。

## 淘汰來源

### A. OpenAI 關閉出現「追求自身目標」行為的實驗性 AI 模型
- URL：https://www.cna.com.tw/news/ait/202612210033.aspx
- 發布日期：2026-12-21
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：改用 OpenAI 12 月 23 日的官方完整報告，初步報告的外電說法已被更新

### B. Linux 7.4 核心正式釋出
- URL：https://www.heise.de/en/news/Linux-kernel-7-4-is-released-11567887.html
- 發布日期：2026-12-21
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：與 Kernel Newbies 的 Linux 7.4 變更整理同一事件，擇一

### C. CISA 將 Mitel MiCollab 與 Acronis Backup 共 10 個漏洞列入 KEV
- URL：https://www.cisa.gov/news-events/alerts/2026/12/18/cisa-adds-10-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：Mitel 與 Acronis 產品覆蓋面較窄，名額讓給 LiteLLM 漏洞；上期已收錄較大批次的 KEV 公告

### D. Apple 休士頓廠開始 Mac mini 最終組裝
- URL：https://www.apple.com/newsroom/2026/12/apple-begins-mac-mini-final-assembly-in-houston/
- 發布日期：2026-12-15
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：屬組裝據點消息，對開發者的資訊量低於同分類其他條目

### E. Linux 7.5 併入 PCIe 裝置狀態保留，更新核心時硬體可持續運作
- URL：https://www.ithome.com.tw/news/181654
- 發布日期：2026-12-24
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：併入開發主線的早期功能，Linux 7.5 尚未發布

### F. CFTC 控告加州，捍衛預測市場事件合約的聯邦管轄權
- URL：https://www.cftc.gov/PressRoom/PressReleases/9339-26
- 發布日期：2026-12-22
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：屬管轄權訴訟，與金融科技技術面關聯較弱

### G. 全國不動產攜手康耐德開發「全國 AI 超級業務系統」，協助房仲處理行銷與客服
- URL：https://news.pchome.com.tw/living/mypeople/20261218/index-79756828085637219009.html
- 發布日期：2026-12-18
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：業者新聞稿轉載，未找到業者官網公告，系統也尚未上線

### H. 屏東無人機航空嘉年華登場，以龍鳳造型無人機飛行秀開場
- URL：https://www.cna.com.tw/news/aloc/202612190115.aspx
- 發布日期：2026-12-19
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：屬飛行展演與政策展示，與現場表演藝術關聯弱

### I. Spotify 支援更多 AlphaTheta DJ 硬體，並以 BPM 與調性自動重排歌單
- URL：https://newsroom.spotify.com/2026-12-23/rekordbox-alphatheta-dj-mixing-tools/
- 發布日期：2026-12-23
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：年末行銷文，技術內容有限

### J. 台灣學研團隊以深紫外光加深度學習量測矽穿孔，免切晶圓並技轉致茂
- URL：https://www.cna.com.tw/news/afe/202612230133.aspx
- 發布日期：2026-12-23
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：與硬體分類收錄的中央社同一篇報導重複（不同分類路徑）

### K. 數發部推動智慧政府數位化精進發展計畫
- URL：https://moda.gov.tw/press/press-releases/21828
- 發布日期：2026-12-16
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：重疊段內的五年計畫宣示，北市府指引對開發者更具體；備用（存檔 A05）

### L. Anthropic 更新 Claude 章程 v2
- URL：https://www.anthropic.com/news/updating-claudes-constitution
- 發布日期：2026-12-21
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：官方稱日常行為無重大改變；分類名額讓給其他事件，備用（存檔 A07）

### M. Google DeepMind 公開 AI 代理即時安全監督機制初步評估
- URL：https://blog.google/innovation-and-ai/models-and-research/google-deepmind/security-oversight-ai-agents/
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：改用 DeepMind 官方完整文章

### N. Anthropic 以 AI 掃描開源軟體協助修補漏洞
- URL：https://www.ithome.com.tw/news/181668
- 發布日期：2026-12-25
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：改用 Anthropic 官方原頁

### O. PgBouncer 1.26.2 安全性版本
- URL：https://www.postgresql.org/about/news/pgbouncer-1262-released-security-release-3491/
- 發布日期：2026-12-15
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：公告頁僅稱修正多項安全問題，細節在外部頁，資安分類已有影響面較大的條目

### P. Kotlin 推出付費長期安全支援 Kotlin LTS
- URL：https://blog.jetbrains.com/kotlin/2026/12/introducing-kotlin-long-term-security-support/
- 發布日期：2026-12-16
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：付費訂閱方案，影響面較窄；備用（存檔 S04）

### Q. GitHub Copilot for JetBrains 支援 cron 排程自動化
- URL：https://blog.github.com/changelog/2026-12-24-automations-cron-trigger-and-more-in-copilot-for-jetbrains/
- 發布日期：2026-12-24
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：IDE 外掛增量更新，名額不足；備用（存檔 S06）

### R. Hugging Face tokenizers 1.0.0
- URL：https://huggingface.co/blog/tokenizers-v1-release
- 發布日期：2026-12-16
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：重疊段內函式庫改版，名額不足；備用（存檔 S09）

### S. Go、256 位元 ECC 與後量子密碼
- URL：https://go.dev/blog/go-256ecc-pqc
- 發布日期：2026-12-17
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：偏密碼學說明文章，非版本發布

### T. Python 開發者調查 2026 結果
- URL：https://pyfound.blogspot.com/2026/12/the-2026-python-developer-survey.html
- 發布日期：2026-12-16
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：調查報告，名額不足（僅看 RSS 標題與日期）

### U. Linux 7.4 釋出（9to5Linux）
- URL：https://9to5linux.com/linux-kernel-7-4-officially-released-this-is-whats-new
- 發布日期：2026-12-21
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：原頁回 403，改用 heise

### V. Claude Code v2.1.354 至 v2.1.358
- URL：https://github.com/anthropics/claude-code/releases/tag/v2.1.358
- 發布日期：2026-12-24
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：僅盤點版本清單與日期，未逐版開頁；例行改版

### W. 資安署揭委外廠商客服帳號遭盜用，企圖 DLL 側載入侵機關
- URL：https://moda.gov.tw/ACS/press/report/21870
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：資安署 11 月資安月報的單一案例，未造成損害；分類名額已滿，可作備援

### X. 蘋果發布 27.3.1 版修補零時差漏洞（iThome）
- URL：https://www.ithome.com.tw/news/181558
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：改用 Apple 一手安全公告

### Y. Milvus Python 套件遭植入竊密程式（iThome）
- URL：https://www.ithome.com.tw/news/181606
- 發布日期：2026-12-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：改用 SafeDep 一手分析

### Z. CISA 新增 2 個 KEV（Apple、ServiceNow）
- URL：https://www.cisa.gov/news-events/alerts/2026/12/22/cisa-adds-two-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-22
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：Apple 部分與正式第 1 筆重複，保留 12-18 批次

### AA. CISA 新增 4 個 KEV（Quantum CatDV、Movable Type）
- URL：https://www.cisa.gov/news-events/alerts/2026/12/23/cisa-adds-four-known-exploited-vulnerabilities-catalog
- 發布日期：2026-12-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：受影響產品在台灣開發者圈覆蓋面較小

### AB. 國泰世華網銀及智能助理服務遭駭客攻擊
- URL：https://www.ithome.com.tw/news/181500
- 發布日期：2026-12-21
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：銀行確認未登入成功，手法未明；台灣金融事件保留瑞興銀一筆

### AC. LiteLLM 9.9 分重大漏洞
- URL：https://www.ithome.com.tw/news/181617
- 發布日期：2026-12-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：改用 LiteLLM 官方 GitHub 安全公告

### AD. Nvidia App 臭蟲導致 SSD 異常寫入
- URL：https://www.ithome.com.tw/news/181675
- 發布日期：2026-12-25
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：依據 Tom's Hardware 與論壇用戶回報，Nvidia 未回應

### AE. AI 網路升級帶動 Chiplet 網路 ASIC
- URL：https://www.trendforce.com/presscenter/news/20261222-13368.html
- 發布日期：2026-12-22
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：趨勢評述，可驗證的新事實少

### AF. Arm CSS for Mobile 2 行動 AI 生態進展
- URL：https://newsroom.arm.com/blog/arm-css-for-mobile-2-smartphones-mobile-gaming
- 發布日期：2026-12-18
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：主體為 9 月發表內容的回顧整理

### AG. Cloudflare 推出全球速率限制
- URL：https://blog.cloudflare.com/global-rate-limiting/
- 發布日期：2026-12-21
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：產品功能發表，事件重要性低於入選項目

### AH. OpenWrt 更新修補存在 13 年的網頁伺服器漏洞
- URL：https://www.ithome.com.tw/news/181610
- 發布日期：2026-12-23
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：未回原始公告核對，名額已滿

### AI. nginx 1.30.9 安全更新
- URL：https://nginx.org/2026.html
- 發布日期：2026-12-09
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：早於時間窗

### AJ. 研華遭網路攻擊，啟動應變機制
- URL：https://www.cna.com.tw/news/ait/202612230348.aspx
- 發布日期：2026-12-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：公司稱未影響營運，細節有限

### AK. 微軟揭露 AI 代理人網攻手法，5 天推論成本 30 美元
- URL：https://www.ithome.com.tw/news/181673
- 發布日期：2026-12-25
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：未回微軟原文核對，AI 代理攻擊已有 Cloudflare 一筆

### AL. 中信銀以 8 支 AI 代理解讀老舊 COBOL 程式
- URL：https://www.ithome.com.tw/news/181669
- 發布日期：2026-12-24
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：原始案例為 AWS 部落格（datePublished 2026-11-10，窗外），iThome 周報為轉述；原始事件日期不符

### AM. 要幫保險業者走完 AI 開發的前 30 步，國泰人壽揭露建置策略
- URL：https://www.ithome.com.tw/news/181667
- 發布日期：2026-12-24
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：與 InsurLLM 啟動同一事件，取啟動報導

### AN. 瑞興銀疑遭駭客開立數位帳戶
- URL：https://www.cna.com.tw/news/afe/202612240308.aspx
- 發布日期：2026-12-24
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：與正式來源的中央社同一篇報導重複（不同分類路徑）

### AO. 葡萄牙國營銀行 CGD 遭網攻暫停網銀
- URL：https://www.ithome.com.tw/news/181626
- 發布日期：2026-12-23
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：國外單一銀行事件，金融科技已收錄台灣瑞興銀行一則

### AP. SEC 廢止 Regulation NMS 第 611 條的聯邦公報版本
- URL：https://www.federalregister.gov/documents/2026/12/23/2026-26206/the-trade-through-rule-and-locked-and-crossed-markets-provisions-of-regulation-nms
- 發布日期：2026-12-23
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：上期已引用同事件（SEC 新聞稿），無新事實

### AQ. MedTech 醫療科技雙周報第 54 期
- URL：https://www.ithome.com.tw/news/181454
- 發布日期：2026-12-17
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：彙整型周報，多項內容事件日在 12 月上旬

### AR. 當日住院手術健保擬給付
- URL：https://www.cna.com.tw/news/ahel/202612230283.aspx
- 發布日期：2026-12-23
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：給付政策研議，與科技服務關聯低

### AS. AI 病歷 3 秒終結護理交班痛點
- URL：https://www.cna.com.tw/news/ahel/202612200026.aspx
- 發布日期：2026-12-20
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：政策人士新聞稿式宣示，缺可查證的系統細節

### AT. 專家：AI 問診恐迎合病人
- URL：https://www.cna.com.tw/news/ahel/202612250134.aspx
- 發布日期：2026-12-25
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：同主題已取 Weill Cornell 研究官方新聞

### AU. 英國 ICO 揭重大醫療個資外洩事故四大缺失
- URL：https://www.ithome.com.tw/news/181408
- 發布日期：2026-12-17
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：監管機關對既往事故的檢討，名額讓給台灣與本期新事件

### AV. Beyond the Crash Test: Waymo 取得 FIA 五星評級
- URL：https://waymo.com/blog/2026/12/fia5star/
- 發布日期：2026-12-17
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：公司自我宣傳性質較高，取年度回顧

### AW. Inside Lucid’s factory
- URL：https://techcrunch.com/2026/12/23/inside-lucids-race-to-mass-produce-robotaxis-for-uber/
- 發布日期：2026-12-23
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：工廠參訪專題，新事實少

### AX. TechCrunch Mobility: From a beer run to a driverless truck business
- URL：https://techcrunch.com/2026/12/20/techcrunch-mobility-from-a-beer-run-to-a-driverless-truck-business/
- 發布日期：2026-12-20
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：Kodiak 事件上期已引用

### AY. 消保會通過中古汽車定型化契約修正，增訂電動車揭露義務
- URL：https://www.cna.com.tw/news/ahel/202612230360.aspx
- 發布日期：2026-12-23
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：草案、消費契約面，與科技服務關聯低

### AZ. FAA 假期航班預測
- URL：https://www.faa.gov/newsroom/trumps-transportation-secretary-sean-p-duffy-highlights-busiest-holiday-air-travel-season
- 發布日期：2026-12-18
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：例行疏運預測

### BA. 理論電腦科學重大反證：指數時間假說（ETH）被 AI 推翻（Quanta 專文）
- URL：https://www.quantamagazine.org/disproof-of-a-flagship-hypothesis-leaves-computer-scientists-reeling-20261221/
- 發布日期：2026-12-21
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：事件（10 月下旬公開）在時間窗外，本文為事後專題。存檔 pages/D24-quanta-disproof.txt

### BB. JR 西日本與 Serendix 檢討以建築 3D 列印製作車站月台
- URL：https://built.itmedia.co.jp/bt/articles/2612/17/news060.html
- 發布日期：2026-12-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：原始發表日 12-11 早於時間窗，且尚在概略設計階段；可作備援

### BC. 三井不動產 8 處據點導入警備機器人與 AI 攝影機
- URL：https://built.itmedia.co.jp/bt/articles/2612/22/news069.html
- 發布日期：2026-12-22
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：原始發表日 12-10 早於時間窗

### BD. 義大利 Shamballa 大型 3D 列印建築研究基地
- URL：https://www.archdaily.com/1042422/shamballa-opens-in-italy-as-a-3d-printed-research-site-exploring-self-sufficient-sustainable-living
- 發布日期：2026-12-25
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：基地 2026-06-08 已啟用，屬舊事件介紹

### BE. 高雄新市鎮產業專用區由緯創得標，規劃百億 AI 伺服器基地
- URL：https://www.moi.gov.tw/News_Content.aspx?n=4&s=344094
- 發布日期：2026-12-22
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：主軸是土地標租招商，科技成分偏低

### BF. Future Ticketing 推出 FT27 票務平台，接 AI 助理與臉部驗證
- URL：https://www.ticketnews.com/2026/12/future-ticketing-ft27-ai-venue-controlled-resale/
- 發布日期：2026-12-16
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：產品發布日 12-08 早於時間窗；技術性高，名額不足時可遞補

### BG. 阿拉伯聯合大公國拉斯海瑪跨年規劃 4,000 架無人機秀
- URL：https://gulfnews.com/uae/government/ras-al-khaimah-to-welcome-2027-with-worlds-largest-fireworks-shell-and-4000-drones-1.500788522
- 發布日期：2026-12-18
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：活動預告，技術內容少

### BH. 樂天世界塔 2027 跨年燈光秀
- URL：https://blooloop.com/news/lotte-world-tower-the-countdown
- 發布日期：2026-12-24
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：活動預告性質，科技內容有限

### BI. 桃園客家文化館重新開館，轉型科技互動體驗
- URL：https://www.cna.com.tw/news/acul/202612190100.aspx
- 發布日期：2026-12-19
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：屬博物館展示更新，非現場表演

### BJ. Wise Music 控告 Suno 與 Anthropic
- URL：https://www.digitalmusicnews.com/2026/12/20/wise-music-group-suno-anthropic-lawsuit/
- 發布日期：2026-12-21
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：與 AFM 案同屬 AI 音樂訴訟，名額考量取後者；可遞補

### BK. Netflix 以 Semantic IDs 做生成式推薦（Netflix TechBlog）
- URL：https://netflixtechblog.com/generative-recommendation-at-netflix-with-semantic-ids-8626c8d802f4
- 發布日期：2026-12-19
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：原頁 curl 回 403，依簡報不繞過；日期僅見於 RSS

### BL. 美國著作權局串流詐欺徵詢意見彙整
- URL：https://www.digitalmusicnews.com/2026/12/22/usco-music-streaming-inquiry/
- 發布日期：2026-12-22
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：意見徵詢彙整，尚無具體措施

### BM. MIT 物理學家用光「看見」原子而不照射它
- URL：https://news.mit.edu/2026/physicists-use-light-to-see-atom-without-illuminating-it-1223
- 發布日期：2026-12-23
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：名額考量；可遞補

### BN. NASA MoonFall 月球飛行器在 JPL 成形
- URL：https://www.nasa.gov/missions/moonfall/nasas-moonfall-lunar-drones-taking-shape-at-jpl/
- 發布日期：2026-12-23
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：名額考量；可遞補
