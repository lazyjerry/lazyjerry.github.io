# 候選來源整理

- 報告日期：2026-11-28
- 時間範圍：2026-11-14 至 2026-11-28（含首尾）
- 判定原則：以原始頁面標示的發布日為準；無法確認落在時間窗內者直接排除。
- 來源優先序：官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載。中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。
- 跨期去重：上一期（2026-11-07 期，窗 2026-10-24 至 2026-11-07）與本期窗期沒有重疊；篩選前仍比對 2026-11-07 與 2026-10-31 兩期 `references.md`，重複事件即使落在窗內也淘汰。
- 蒐集方式：四組蒐集代理依分類平行蒐集，主編收斂、複審並逐筆讀備註；摘要只寫該來源原頁可查證的內容，其他媒體的細節記在備註。

## 正式納入來源

### 1. Anthropic 完成首次公開募股交割，承銷商超額配售權全數行使
- 原始標題：Anthropic announces closing of initial public offering, including full exercise of underwriters’ option to purchase additional shares, and closing of concurrent private placement
- 標題：Anthropic 完成首次公開募股交割，承銷商超額配售權全數行使
- URL：https://www.anthropic.com/news/ipo-close
- 摘要：Anthropic 公告完成首次公開募股交割：Class A 普通股共 1,127,000,000 股，每股公開發行價 83.00 美元，其中包含承銷商額外認購 147,000,000 股的選擇權已全數行使。1,103,351,354 股由 Anthropic 出售，23,648,646 股由部分既有股東出售；總毛收入約 935 億美元，Anthropic 實收約 916 億美元。股票自 2026 年 11 月 19 日起在那斯達克全球精選市場以代號 ANT 交易。另有同步完成的私募配售：AMD、Broadcom、Google、Micron、Microsoft、NVIDIA 與 TSMC Partners 以同樣每股 83.00 美元認購 313,253,007 股 Class N 普通股，約 260 億美元；公開發行與私募合計毛收入約 1,195 億美元。
- 權重：9/10
- 發布日期：2026-11-20
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：存檔 A-04-anthropic.com-ipo-close.html；日期依據原頁 JSON-LD datePublished 2026-11-20（anthropic.com/news 列表日期亦為 Nov 20, 2026）；摘要只寫原頁內容，首日股價與市值走勢見備援條目（中央社）。grep 核對：1,127,000,000、$83.00、147,000,000、1,103,351,354、23,648,646、$93.5 billion、$91.6 billion、November 19, 2026、313,253,007、Class N、TSMC Partners、$119.5 billion、ANT。

### 2. OpenAI 發表 GPT-6.2 Astra 與 Sol，Astra 的 API 價格比 GPT-6 Astra 低 20%
- 原始標題：Introducing GPT-6.2 Astra and Sol
- 標題：OpenAI 發表 GPT-6.2 Astra 與 Sol，Astra 的 API 價格比 GPT-6 Astra 低 20%
- URL：https://openai.com/index/introducing-gpt-6-2-astra-sol/
- 摘要：OpenAI 發表 GPT-6.2 Astra 與 GPT-6.2 Sol：Astra 定位為處理最困難專案的新前沿（frontier）模型，Sol 則是日常工作用的高效率模型，官方稱兩者在較難的任務上能以更少的輸出 token 得到更好的結果。API 定價方面，Astra 的輸入與輸出 token 價格比 GPT-6 Astra 低 20%，每百萬 token 輸入 8 美元、快取輸入 0.40 美元、輸出 40 美元；Sol 沿用 GPT-6.1 Sol 的 API 價格。依 OpenAI 自家的 GDPval v2 評測，Astra 比 GPT-6 Astra 高 6.2 個百分點，輸出 token 少 22%，Sol 比 GPT-6.1 Sol 高 5.3 點；GDPval v2 為 OpenAI 內部評測；其餘與 Claude Fable 5.2 等模型的比較為頁面引述的基準（部分註明出自 Artificial Analysis），本報告未另行查證。
- 權重：9/10
- 發布日期：2026-11-17
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：存檔 A-33-openai.com-introducing-gpt-6-2.html；本次 curl 對 openai.com 取得 HTTP 200（與知識庫記載的 403 不同，可能間歇性）；日期依據原頁內嵌頁面資料 publicationDateText 為 November 17, 2026（無 JSON-LD 與 article:published_time）；所有比較數字為 OpenAI 自述。grep 核對詞用「6.1 Sol」避開原頁的不斷行連字號。grep 核對：GDPval v2、22% fewer output tokens、$0.40 for cached input、20% lower、Claude Fable 5.2、6.1 Sol、November 17, 2026。

### 3. Google 發表 Gemini 4 Neon：定價每百萬輸出 token 15 美元，主打軟體工程與長時間代理任務
- 原始標題：Introducing Gemini 4 Neon
- 標題：Google 發表 Gemini 4 Neon：定價每百萬輸出 token 15 美元，主打軟體工程與長時間代理任務
- URL：https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-4-neon/
- 摘要：Google 發表 Gemini 4 Neon，定位為在複雜軟體工程、知識工作與科學工作流程中，兼顧前沿智慧與端到端任務完成速度。依 Google 引述的第三方評測，Neon 在 Artificial Analysis Intelligence Index 以 xhigh 思考層級得 61 分、總排名第 3，在該機構的 Coding Agent Index 以 58.6 分居首，Terminal-Bench 4.1 為 65.2%。定價為每百萬輸入 token 3 美元（快取輸入 0.15 美元）、輸出 15 美元，脈絡視窗 100 萬 token。模型即日起陸續在 Google AI Studio 的 Gemini API、Gemini for business、付費 AI Pro 與 Ultra 用戶的 Google Antigravity，以及 Pro 與 Ultra 的 Gemini 應用程式推出；預設 high 思考層級下，每項任務成本比 Carbon 低 32%。
- 權重：9/10
- 發布日期：2026-11-18
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：存檔 A-01-blog.google-gemini-4-neon.html；日期依據原頁 JSON-LD datePublished 2026-11-18（頁面另有 Last updated November 23, 2026，非發布日）；基準排名為 Google 引述，非本摘要查證。grep 核對：Gemini 4 Neon、Artificial Analysis Intelligence Index、Coding Agent Index、58.6、Terminal-Bench 4.1、65.2%、$3 per million input tokens、1 million-token context window、32% lower cost per task、Google Antigravity。

### 4. Microsoft Ignite 2026 的 Azure 新功能：Cobalt 200 正式推出、Azure Catalyst 與 HorizonDB
- 原始標題：Microsoft Ignite 2026: What’s new in Azure, the platform purpose-built for AI
- 標題：Microsoft Ignite 2026 的 Azure 新功能：Cobalt 200 正式推出、Azure Catalyst 與 HorizonDB
- URL：https://azure.microsoft.com/en-us/blog/microsoft-ignite-2026-whats-new-in-azure-the-platform-purpose-built-for-ai/
- 摘要：Azure 執行副總裁 Arun Ulag 在 Microsoft Ignite 2026 當週發文，彙整 Azure 的新功能。重點包括：Azure Cobalt 200 虛擬機器正式推出，CPU 效能較 Cobalt 100 最高提升 50%；Azure Catalyst 是代理式現代化的統一體驗，整合探索、規劃、移轉、現代化與程式碼智慧；Azure HorizonDB（PostgreSQL 相容）正式推出，另有公開預覽的 Fabric HorizonDB（連結分析與 AI）；Fabric apps 正式推出；Microsoft IQ 是讓每個代理取得企業脈絡的平台；Azure Copilot、Azure SRE Agent 與 Azure Monitor 也新增協助維持雲端與資料庫運作的能力（部分為預覽），並保留人員控制。
- 權重：8/10
- 發布日期：2026-11-17
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：存檔 A-06-azure.microsoft.com-ignite-2026-whats-new.html；日期依據 JSON-LD datePublished 2026-11-17（dateModified 11-21 非發布日）；原頁寫 This week at Microsoft Ignite，大會場次日期不寫入摘要；本篇為窗內大型開發者大會（Ignite）的開發者端彙整。grep 核對：Azure Cobalt 200、50% better CPU performance、Azure Catalyst、Azure HorizonDB、Fabric HorizonDB、Fabric apps、Microsoft IQ、Azure SRE Agent、Arun Ulag。

### 5. 黃仁勳閃電回鍋輝達，凸顯對 AI 產業龐大掌控力
- 原始標題：黃仁勳閃電回鍋輝達　凸顯對AI產業龐大掌控力
- 標題：黃仁勳閃電回鍋輝達，凸顯對 AI 產業龐大掌控力
- URL：https://www.cna.com.tw/news/ait/202611240039.aspx
- 摘要：中央社綜合路透社與美聯社報導，輝達創辦人黃仁勳請辭執行長不到 2 週，於 11 月 23 日身穿招牌皮衣重返加州聖克拉拉總部，董事會主席瓊斯（Harvey C. Jones）在聲明中表示，董事會相信黃仁勳是領導輝達的合適人選。報導指輝達股價當天飆漲 31.5%，CoreWeave、Nebius 等公司股價也紛紛大漲；美國總統川普受訪時把董事會的決定歸功於自己的介入。報導同時提到外界疑慮：輝達出資投資 AI 新創、再由新創回頭採購輝達晶片，華爾街許多人警告這會形成高風險的循環融資網絡，黃仁勳則反駁輝達資助的是真實需求。
- 權重：7/10
- 發布日期：2026-11-24
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：存檔 A-30-cna.com.tw-202611240039.html；日期依據 JSON-LD datePublished 2026-11-24T09:38+08:00；為通訊社綜合外電，股價與言論歸屬依原文引述路透社與美聯社；摘要略去請辭原因。grep 核對：黃仁勳、Harvey C. Jones、31.5%、CoreWeave、Nebius、循環融資、川普。

### 6. Anthropic 推出 Claude Ship 測試版：Code Review、PR Steward 與 Claude Approvals
- 原始標題：Introducing Claude Ship
- 標題：Anthropic 推出 Claude Ship 測試版：Code Review、PR Steward 與 Claude Approvals
- URL：https://claude.com/resources/articles/introducing-claude-ship
- 摘要：Anthropic 推出 Claude Ship（測試版），把 Pull Request 的審查、修正與核准串成一條流程。組成包括已正式推出的 Code Review，以及兩個測試版代理：PR Steward 與 Claude Approvals。Code Review 提供 Quick、Standard、Deep 三種審查層級；PR Steward 處理 CI 失敗、合併衝突與審查意見，每次推送後說明改了什麼與如何復原，但設計上不核准也不合併；Claude Approvals 依團隊寫在儲存庫的核准政策檔，自動核准例行變更或要求人工把關，Anthropic 形容它像更聰明的 CODEOWNERS，並建議先用 observe-only 模式。開發者可在 Claude Code 用新的 /ship 指令。Anthropic 在 Code Review 的說明中自述，Claude Code 團隊 6 月到 9 月合併的 PR 增加超過一倍、被撤回的比例下降逾 40%，並註明 Claude 的審查只是整體流程的一層。
- 權重：9/10
- 發布日期：2026-11-23
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：存檔 A-27-claude.com-introducing-claude-ship.html；日期依據 JSON-LD 與 article:published_time 2026-11-23；PR 數據為 Anthropic 自述；同事件的 iThome 報導（news/180741，2026-11-24）列於淘汰候選作備援。grep 核對：Claude Ship、PR Steward、Claude Approvals、CODEOWNERS、observe-only、/ship、Quick, Standard, or Deep、more than doubled、40%。

### 7. Anthropic 把 Messages API 從 Python 遷到 Rust，每個請求少用約 70% CPU
- 原始標題：Migrating our Messages API to Rust
- 標題：Anthropic 把 Messages API 從 Python 遷到 Rust，每個請求少用約 70% CPU
- URL：https://www.anthropic.com/research/migrating-api-to-rust
- 摘要：Anthropic 工程團隊說明如何把 Messages API 從 Python 遷移到 Rust。文中稱 2024 年初到 2026 年秋季 API 流量成長約 1,800 倍；Claude 約一週寫出核心請求路徑的初版，難點在驗證：既有約 700 個整合測試與 Python 實作耦合，稽核移植後的測試發現超過 100 個被弱化的斷言。團隊改把正式環境的 Messages API 當作驗證者，用正式流量測試 Rust 版、找出差異，並自動派出代理修正。成果是上線的 Rust 版每個請求少用約 70% CPU、首個 token 的時間中位數縮短約 20%，過程中服務沒有下線，功能開發也未凍結。先前只把輸出解析改寫成 Rust 的漸進做法僅降低約 8% 至 10% 的 CPU，增益不足以抵銷複雜度。
- 權重：9/10
- 發布日期：2026-11-25
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：存檔 A-07-anthropic.com-migrating-api-to-rust.html；日期依據 JSON-LD datePublished 2026-11-25；列於 anthropic.com/research，標示 Engineering 類；數字為 Anthropic 自述。grep 核對：1,800 times、700 integration tests、100 weakened assertions、70% less CPU、time to first token、8% to 10%、about a week。

### 8. VS Code 1.148：代理聊天回應平均提早 30% 開始、新增保持喚醒與開發容器，Local harness 將於 2027 年 2 月移除
- 原始標題：Visual Studio Code 1.148
- 標題：VS Code 1.148：代理聊天回應平均提早 30% 開始、新增保持喚醒與開發容器，Local harness 將於 2027 年 2 月移除
- URL：https://code.visualstudio.com/updates/v1_148
- 摘要：VS Code 1.148 於 2026 年 11 月 25 日釋出，重點放在代理工作流程。Agent Host 的聊天回應平均比前一個穩定版快 30% 開始，聊天啟動時間與舊 harness 相差約 5% 以內。新增（預覽）設定 sessions.keepAwakeWhileWorking，代理工作期間可避免主機閒置休眠，預設為 whenPluggedIn；可在遠端主機回收閒置代理 worktree 的磁碟空間；實驗性的 Sandbox profiles 可替每個遠端代理主機設定沙箱規則，同為實驗性的 Create Dev Containers 則讓代理取得隔離的 Linux 工作區而不必撰寫容器設定。頁首另提醒 Local harness 已棄用，將於 2027 年 2 月移除，並附上遷往 Copilot harness 的說明。
- 權重：8/10
- 發布日期：2026-11-25
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：存檔 A-13-code.visualstudio.com-updates-v1_148.html；日期依據頁面日期列 Release date: November 25, 2026；頁面 JSON-LD datePublished 為 2021-11-03（站台共用欄位，不採用）；同日 feed 亦列 2026-11-25。grep 核對：November 25, 2026、30% faster、within ~5%、sessions.keepAwakeWhileWorking、whenPluggedIn、Sandbox profiles、Create Dev Containers、February 2027、Copilot harness。

### 9. GitHub 公開預覽議題狀態與儲存庫看板，自動化與代理可透過 API 與 MCP server 讀寫狀態
- 原始標題：Issue statuses and repository boards are in public preview
- 標題：GitHub 公開預覽議題狀態與儲存庫看板，自動化與代理可透過 API 與 MCP server 讀寫狀態
- URL：https://github.blog/changelog/2026-11-23-issue-statuses-and-repository-boards-are-in-public-preview/
- 摘要：GitHub 公開預覽議題狀態（issue statuses）與儲存庫看板（repository boards）。狀態包含 Backlog、Todo、In progress、In review、Done、Not planned 與 Duplicate，並有自動更新：連結草稿 PR 時移到 In progress，PR 標為 Ready for review 或連結開啟中的 PR 時移到 In review，指派使用者時移到 Todo，指派代理時移到 In progress；GitHub Project 若有同名狀態值，兩邊會互相更新。自動化與代理可透過 GraphQL、REST API 與 MCP server 讀取及設定狀態，狀態變更也能作為 Copilot automations 的觸發條件。儲存庫的已儲存檢視新增看板版面，可依狀態分組並拖曳更新。另外，除 Priority 外的議題欄位不再需要綁定議題類型。
- 權重：8/10
- 發布日期：2026-11-23
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：存檔 A-15-github.blog-issue-statuses-repo-boards.html；日期依據 JSON-LD datePublished 2026-11-23。grep 核對：Backlog、Not planned、Ready for review、Assigning an agent、GraphQL、MCP server、Copilot automations、board layout、Priority。

### 10. Rust nightly 預設啟用平行編譯前端，8 條執行緒下部分 crate 的 cargo check 約 2 倍快
- 原始標題：Enabling the parallel frontend on nightly
- 標題：Rust nightly 預設啟用平行編譯前端，8 條執行緒下部分 crate 的 cargo check 約 2 倍快
- URL：https://blog.rust-lang.org/2026/11/16/enabling-parallel-frontend-on-nightly/
- 摘要：Rust 編譯器團隊宣布，自 nightly-2026-11-14 起 nightly 預設啟用平行前端（型別檢查、借用檢查等原本單執行緒的階段），目的是在穩定化之前找出剩餘問題。官方基準顯示，單一 crate 從頭建置時，8 條前端執行緒的平均牆鐘時間變化為 check 減少 44.23%、clippy 41.76%、debug 36.1%、opt 27.88%；對 nalgebra、cargo 或 diesel 做 leaf cargo check，8 條執行緒下近三倍快。增量重建平均僅改善 3% 至 5%；在 8 核心機器上對 cargo 做完整 cargo check，8 條執行緒的端到端改善約 15%（36.7 秒降到 30.8 秒）。nightly 預設只用 2 條前端執行緒，可用 --jobs-frontend 調整；已知限制包含診斷訊息順序可能不固定。
- 權重：8/10
- 發布日期：2026-11-16
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：存檔 A-18-blog.rust-lang.org-parallel-frontend.html；日期依據頁面日期列 Nov. 16, 2026（無 JSON-LD）。grep 核對：nightly-2026-11-14、44.23、41.76、36.1、27.88、almost three times faster、3-5%、36.7s、30.8s、--jobs-frontend、not be deterministic。

### 11. Java4Shell：OpenJDK 最佳化 Base64 解碼器越界寫入漏洞（CVE-2026-114938）
- 原始標題：Java4Shell: Remote Code Execution in OpenJDK (CVE-2026-114938)
- 標題：Java4Shell：OpenJDK 最佳化 Base64 解碼器越界寫入漏洞（CVE-2026-114938）
- URL：https://securitylabs.datadoghq.com/articles/java4shell-remote-code-execution-in-openjdk-cve-2026-114938/
- 摘要：Oracle 於 2026 年 11 月 17 日釋出 CVE-2026-114938 的安全更新。這是 OpenJDK 最佳化 Base64 解碼器的越界寫入漏洞，影響 OpenJDK 17.0.6 及之後的版本，CVSS 4.0 評分 9.2，由 Calif.io 通報。Datadog 指出，攻擊者可控的輸入抵達解碼器時，阻斷服務較容易達成；可靠的遠端程式碼執行須針對每個應用程式與 JVM 環境另做利用工作，沒有一支通用的 exploit。漏洞只在 JVM 走 AVX-512 VBMI 解碼路徑時成立，不支援該指令集的處理器與原生 ARM64 JVM 不受影響。Datadog 在 x86-64 上以 -XX:UseAVX=2 停用 AVX-512 路徑，可作為暫時性的 workaround，測試中可避免越界寫入；原頁另列影響面較窄的 -XX:-UseBASE64Intrinsics。首個修補版本：Java 17 為 17.0.21.1+4、Java 21 為 21.0.13.1+4、Java 25 為 25.0.5.1+4、Java 27 為 27.0.1.1+4。
- 權重：8/10
- 發布日期：2026-11-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：存檔 B-23-securitylabs.datadoghq.com-java4shell.html；日期取 `article:published_time`（2026-11-17）；iThome 同事件報導（news/180601、180709）被 Cloudflare 驗證頁擋下，未能存檔，僅列淘汰備援。grep 核對：17.0.6、9.2、Calif.io、AVX-512 VBMI、-XX:UseAVX=2、17.0.21.1+4、21.0.13.1+4、25.0.5.1+4、27.0.1.1+4。

### 12. ARMORY CASTLE 利用 vSphere：vCenter 驗證繞過漏洞 CVE-2026-123890 遭疑似中國關聯組織利用
- 原始標題：ARMORY CASTLE Exploits vSphere
- 標題：ARMORY CASTLE 利用 vSphere：vCenter 驗證繞過漏洞 CVE-2026-123890 遭疑似中國關聯組織利用
- URL：https://cloud.google.com/blog/topics/threat-intelligence/armory-castle-exploits-vsphere
- 摘要：Google Threat Intelligence Group 與 Mandiant 公布疑似 PRC-nexus 的 ARMORY CASTLE（前稱 UNC5221）利用 VMware vCenter 漏洞的後續分析。VMware 於 2026 年 11 月 19 日揭露 CVE-2026-123890，這是透過 DCE/RPC 的未驗證 SRP-6a 工作階段金鑰洩漏，可遠端繞過驗證並建立 administrator@vsphere.local 管理員工作階段，再經 vmdird 的 vmdirdbcp RPC 介面執行任意命令、取得 data.mdb 等檔案。GTIG 依鑑識證據指出，該組織在 2026 年 9 月初即以 Golang 寫成的 BONESAW 工具利用此漏洞，匯出 LMDB 資料庫、劫持 SAML STS 並建立 SSO 管理員帳號。整起行動利用了兩個零時差漏洞，並部署三組針對性惡意程式；文章附上偵測與強化指引，並強烈建議立即套用 Broadcom 提供的修補。
- 權重：9/10
- 發布日期：2026-11-19
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：存檔 B-22-cloud.google.com-armory-castle-exploits-vsphere.html；JSON-LD `datePublished` 為 2026-11-19，頁面日期列為 November 20, 2026，兩者皆在窗內，取 JSON-LD；歸因文字為原頁的 suspected PRC-nexus，不寫成確定。grep 核對：ARMORY CASTLE、UNC5221、CVE-2026-123890、SRP-6a、administrator@vsphere.local、vmdirdbcp、data.mdb、BONESAW、PRC-nexus。

### 13. Optimizely 第三方腳本遭竄改：至少 178 個網站遭植入竊取惡意程式
- 原始標題：Optimizely confirms massive cyberattack on customer websites injected stealer malware
- 標題：Optimizely 第三方腳本遭竄改：至少 178 個網站遭植入竊取惡意程式
- URL：https://www.csoonline.com/article/4249925/optimizely-confirms-massive-cyberattack-on-customer-websites-injected-stealer-malware.html
- 摘要：CSO Online 報導，Report URI 創辦人 Scott Helme 的團隊確認 178 個網站載入了同一組惡意程式，受害名單包含 Zoom、GitLab、IKEA、HSBC 等；Salesforce 聲明正在調查，並作為預防措施，正在確認預覽與正式環境的 Optimizely 腳本皆已停用。Helme 的報告指出，攻擊者把程式碼插入客戶 Optimizely 專案的 Project JavaScript 欄位，其餘 snippet 內容原封不動，檔案仍由 Optimizely 的 CDN 以其憑證送出。該惡意程式會替換加密貨幣錢包地址、側錄卡號、竊取 cookie 與螢幕截圖，並對 iPhone 與 iPad 投遞 Coruna 與 DarkSword iOS exploit kit；Stripe、Adyen 等託管付款 iframe 內的卡號不在其觸及範圍。Optimizely 告知客戶，攻擊者利用 Experimentation 帳號註冊流程的漏洞冒充使用者，已封鎖路徑並部署修補。
- 權重：8/10
- 發布日期：2026-11-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：存檔 B-19-csoonline.com-optimizely-attack.html；日期取 JSON-LD `datePublished`（2026-11-17）；作者 Evan Schuman 為 CSO 約稿作者；「疑似中國背景」是 Helme 受訪時的推測，未寫入摘要；Socket 同事件文章（B-20）與 iThome 資安日報 11-18（news/180612，含匯豐臺灣）列為淘汰備援。grep 核對：178、Scott Helme、Report URI、Salesforce、Project JavaScript、Coruna、DarkSword、Frank Dickson、Experimentation account signup flow、Stripe、Adyen。

### 14. 駭客入侵 1Password 員工 GitHub 帳號竊走公司原始碼，植入惡意程式碼下載客戶資料
- 原始標題：駭客入侵1Password員工GitHub帳號竊走公司原始碼，植入惡意程式碼下載客戶資料
- 標題：駭客入侵 1Password 員工 GitHub 帳號竊走公司原始碼，植入惡意程式碼下載客戶資料
- URL：https://www.ithome.com.tw/news/180820
- 摘要：iThome 報導，密碼管理服務 1Password 公告，攻擊者存取了一名員工的公司 GitHub 帳號，藉此取得公司程式原始碼並在後端服務植入惡意程式碼，下載部分客戶的帳號管理資料與非機密帳號資訊。外洩項目包含姓名、電子郵件、帳號與使用者識別碼、帳號建立與最後登入時間、客戶公鑰、Secure Remote Password 協定參數，以及部分邀請、帳號布建或帳號復原電子郵件連結中的權杖。1Password 強調，儲存客戶密碼的儲存庫（vault）、保護儲存庫的金鑰與帳號復原金鑰均未被存取，App 與瀏覽器擴充程式不受影響。攻擊者也從不公開儲存庫複製原始碼並存取 CI/CD 系統，後者含產品運作所需的基礎設施祕密資訊。處置方面，1Password 停用該員工的 GitHub 帳號、撤銷遭竊權杖、把遭植入的後端服務還原為乾淨版本，並輪替或撤銷可能外洩的內部憑證。
- 權重：7/10
- 發布日期：2026-11-26
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：存檔 B-04-ithome.com.tw-180820.html；日期取頁面 `class="created"`（2026-11-26，文中「昨日公告」即 11-25）；curl 帶瀏覽器 UA 可取得，後來 iThome 被 Cloudflare 429 暫擋；iThome 原頁連向 1Password 官方公告（1password.com/blog/update-on-nov-2026-security-incident），本期未另行取得，故以 iThome 為準。grep 核對：1Password、GitHub、CI/CD、Secure Remote Password、vault、非機密。

### 15. CISA 將 10 個已知遭利用漏洞列入 KEV 目錄
- 原始標題：CISA Adds 10 Known Exploited Vulnerabilities to Catalog
- 標題：CISA 將 10 個已知遭利用漏洞列入 KEV 目錄
- URL：https://www.cisa.gov/news-events/alerts/2026/11/25/cisa-adds-10-known-exploited-vulnerabilities-catalog
- 摘要：CISA 於 2026 年 11 月 25 日依據已有遭利用的證據，把 10 個漏洞加入 Known Exploited Vulnerabilities（KEV）目錄。清單包含 Danfoss AK-SM 800A 系列的 CVE-2023-25914、CVE-2023-25915 與 CVE-2025-41450，HPE Juniper Session Smart Conductor 與 Session Smart Router 的 OS 命令注入 CVE-2026-103406，Mitel MiCollab 的 CVE-2026-133275、CVE-2026-133303、CVE-2026-133311、CVE-2026-133323 與 CVE-2026-133324，以及 Vates Xen Orchestra 的 CVE-2026-133469。公告重申 BOD 26-04 要求聯邦文職行政機關（FCEB）優先修補高風險漏洞；該指令只適用 FCEB，但 CISA 鼓勵所有組織採風險導向的漏洞管理，並優先處理 KEV 中的漏洞。
- 權重：9/10
- 發布日期：2026-11-25
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：存檔 B-10-cisa.gov-kev-20261125.html；日期取頁面 Release Date（November 25, 2026），網址路徑同為 2026/11/25；iThome（news/180827、180854）另有 Danfoss 與 MiCollab 單篇報導，未存檔。grep 核對：CVE-2023-25914、CVE-2023-25915、CVE-2025-41450、CVE-2026-103406、CVE-2026-133275、CVE-2026-133303、CVE-2026-133311、CVE-2026-133323、CVE-2026-133324、CVE-2026-133469、BOD 26-04、FCEB。

### 16. NVIDIA 發表 Rubin HPC：面向科學與工程模擬的新 GPU，預計 2028 年供貨
- 原始標題：NVIDIA Announces Rubin HPC — A New GPU to Accelerate Agents for Science, Engineering and Analytics
- 標題：NVIDIA 發表 Rubin HPC：面向科學與工程模擬的新 GPU，預計 2028 年供貨
- URL：https://blogs.nvidia.com/blog/rubin-hpc/
- 摘要：NVIDIA 在 SC26 發表 Rubin HPC，這是 Vera Rubin 平台中的新 GPU，設計目標是加速科學、工程與分析工作流程的模擬與資料處理。NVIDIA 稱其單顆 GPU 擁有超過 5 萬個 CUDA 核心，為紀錄數字，並搭配稀疏資料加速能力與第七代 NVLink 互連。NVIDIA 說明其設計是讓資料搬運與運算一同擴張，讓核心把時間花在運算而非等待資料，並對應稀疏矩陣運算、stencil 計算、排序與歸約等常見的模擬型態；CUDA-X 函式庫則提供代理可呼叫的最佳化演算法實作。NVIDIA 副總裁 Ian Buck 表示，對處理科學與工程任務的代理而言，模擬越快探索越快。頁面標明 Rubin HPC 預計 2028 年供貨；記憶體規格、功耗與售價頁面皆未提及，所有數字皆為 NVIDIA 自述。
- 權重：9/10
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：存檔 B-13-blogs.nvidia.com-rubin-hpc.html；日期取 JSON-LD `datePublished`（2026-11-16T16:00Z）；「頁面未提及記憶體規格、功耗與售價」已對全頁 grep 確認（見下方核對）；第三方媒體提到的 Argonne、RIKEN 採用案例不在本頁，未寫入。grep 核對：50,000、CUDA、NVLink、2028、Ian Buck、CUDA-X、SC26、sparse。

### 17. NVIDIA 擴大供應鏈承諾：景碩載板產能增 3.5 倍以上，矽品擴先進封裝
- 原始標題：NVIDIA Expands Commitments With Supply Chain Partners to Support AI Infrastructure Buildout
- 標題：NVIDIA 擴大供應鏈承諾：景碩載板產能增 3.5 倍以上，矽品擴先進封裝
- URL：https://nvidianews.nvidia.com/news/nvidia-expands-commitments-with-supply-chain-partners-to-support-ai-infrastructure-buildout
- 摘要：NVIDIA 在 2026 年 11 月 17 日宣布與供應鏈夥伴擴大承諾，涵蓋基板、先進封裝、晶圓與委託製造。依與 NVIDIA 的新協議，景碩（Kinsus）計畫把專供 NVIDIA 的 ABF 載板產能從桃園 Youth 廠區擴大 3.5 倍以上（原文為 by more than 3.5x over current levels），預定 2027 年下半年開始生產，新增產能目標在 2028 年第三季；三星電機（Samsung Electro-Mechanics）則修訂既有載板協議，以改善現有工廠的營運能力。NVIDIA 與矽品（SPIL）將在臺灣擴大先進封裝，由 NVIDIA 提供數十億美元資金支援，到 2029 年中增加專供 NVIDIA 的封裝合約產能；Amkor 在美國亞利桑那與南韓的擴產則是 7 月與 10 月已公布的多年協議，合計近 30 億美元。新聞稿指出 Vera Rubin NVL72 與 Vera CPU 已在第三季開始量產出貨，使用台積電 5 奈米、3 奈米與 CoWoS 技術，鴻海則深化 GPU 與網路平台的合作。
- 權重：9/10
- 發布日期：2026-11-17
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：存檔 B-12-nvidianews.nvidia.com-supply-chain-commitments.html；頁面日期列 November 17, 2026（無 JSON-LD）；「專供 NVIDIA」「3.5x」為頁面用語（dedicated to NVIDIA、more than 3.5x over current levels）。grep 核對：Kinsus、3.5x、Youth campus、2027、2028、Samsung Electro-Mechanics、SPIL、2029、Amkor、nearly $3 billion、Vera Rubin NVL72、CoWoS。

### 18. 第 68 版 TOP500：前十名不變，新進系統僅 27 套創歷史新低
- 原始標題：TOP500 Leadership Holds Steady as New System Turnover Falls to a Historic Low
- 標題：第 68 版 TOP500：前十名不變，新進系統僅 27 套創歷史新低
- URL：https://www.top500.org/news/top500-leadership-holds-steady-new-system-turnover-falls-historic-low/
- 摘要：TOP500 於 2026 年 11 月 16 日在 SC26 公布第 68 版排行榜，前十名自 6 月版以來完全沒有變動：LineShine 以 HPL 2.198 Exaflop/s 居首，El Capitan 1.809、Frontier 1.353、Aurora 1.012、JUPITER Booster 1.000 Exaflop/s。本期只有 27 套新系統，占 5.4%，是榜單史上最低的新進比例；文章引用 Epoch AI 的數據推論，成長已轉向 AI 工廠，並由能力型系統轉向容量型系統。最高排名新進者是南韓 KISTI 的 HANGANG，排名第 12，採用 HPE Cray EX254n、NVIDIA Grace CPU 與 GH200 Superchip，HPL 為 342.6 Petaflop/s。第 500 名門檻升至 2.857 Petaflop/s，較 6 月的 2.662 增 7.3%；採加速器的系統由 275 套增至 291 套，占 58.2%；全部 500 套 HPL 總效能增 4.4% 至 19.57 Exaflop/s。
- 權重：9/10
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：存檔 B-15-top500.org-leadership-holds-steady.html；頁面無 JSON-LD，日期取本頁內文電頭「CHICAGO, Illinois - November 16, 2026」與 TOP500 新聞列表頁該篇日期列，並與內文「announced today at SC26」一致；HPCwire 同日報導（URL 含 2026/11/16）為旁證，未存檔；iThome（news/180575）同事件，未取得。grep 核對：2.198、1.809、1.353、1.012、1.000、27 new、5.4 percent、capacity systems、HANGANG、342.6、2.857、2.662、291、58.2 percent、19.57 Exaflop/s。

### 19. Intel GPU D270 切入 HPC：原生 FP64 與 160 GB LPDDR5X
- 原始標題：The Case For Intel GPU D270 in High-Performance Computing
- 標題：Intel GPU D270 切入 HPC：原生 FP64 與 160 GB LPDDR5X
- URL：https://www.intel.com/content/www/us/en/newsroom/news/data-center/why-intel-gpu-d270-belongs-in-the-hpc-conversation.html
- 摘要：Intel 在 2026 年 11 月 16 日的新聞室文章中說明 Intel GPU D270（前代號 Crescent Island）的 HPC 定位。規格為 Xe 3P 架構、32 個 Xe core、256 個 XMX 引擎，支援 FP4 到 FP64 與全速率雙精度；Intel 品牌卡搭載 160 GB LPDDR5X、頻寬 1.5 TB/s，夥伴設計可擴到 480 GB，為 350W、PCIe 5.0 氣冷規格。Intel 以預生產矽晶片的基準測試稱，選擇權定價最高比 NVIDIA RTX PRO 6000 Blackwell Server Edition 高 5.9 倍應用吞吐量，而 D270 為 350W、對方為 600W；表中另有 Black-Scholes 5.6 倍、Binomial 4.6 倍與 American Monte Carlo 1.92 倍。Intel 還提出以 D270 負責 prefill、SambaNova SN50 RDU 負責 decode、Xeon 6 與 Xeon 6+ 負責編排的分離式推論藍圖，並在 SC26 展示地震模擬 demo。
- 權重：8/10
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：存檔 B-16-intel.com-gpu-d270-hpc.html；日期取 `<meta name="newsroom_date">`（2026-11-16）；基準數字為 Intel 自述，且為預生產矽晶片。grep 核對：Crescent Island、Xe 3P、32 Xe cores、256、160 GB、1.5 TB/s、480 GB、350、5.9×、5.6×、4.6×、1.92×、SambaNova SN50、Xeon 6+。

### 20. 研調：明年 AI 晶片封裝由台積電主導，CoWoS 外溢帶動封測需求
- 原始標題：研調：明年AI晶片封裝台積電主導 CoWoS外溢帶動封測需求
- 標題：研調：明年 AI 晶片封裝由台積電主導，CoWoS 外溢帶動封測需求
- URL：https://www.cna.com.tw/news/afe/202611260085.aspx
- 摘要：中央社報導，研調機構 DIGITIMES 預期，2027 年全球高階雲端 AI 加速器出貨量將達 2600 萬顆，其中 85.8% 採用台積電封裝，台積電 CoWoS-L 先進封裝單一方案占整體出貨 54.6%。台積電 CoWoS 產能滿載，超微（AMD）伺服器 CPU Venice 與 NVIDIA Vera 的封裝訂單將分流給日月光（含矽品）與艾克爾（Amkor），讓兩家 2027 年類 CoWoS 封裝需求合計升至 46.6 萬片，為 2026 年的 5.5 倍。DIGITIMES 估計 2027 年台積電 CoWoS 客戶需求合計達 216.5 萬片、平均每月 18 萬片；NVIDIA 仍是最大客戶，博通與聯發科合計需求估 39.3 萬片，逼近 NVIDIA 同期新增的 40 萬片。報導也提到英特爾 EMIB、力成 PiFO 等封裝成為選項，亞馬遜部分 Trainium 3 預計 2027 年上半年採用 EMIB-M。
- 權重：7/10
- 發布日期：2026-11-26
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：存檔 B-24-cna.com.tw-202611260085.html；日期取 JSON-LD `datePublished`（2026-11-26T11:51+08:00）；所有數字為 DIGITIMES 預估，經中央社轉述。grep 核對：2600萬顆、85.8%、54.6%、46.6萬片、5.5倍、216.5萬片、18萬片、39.3萬片、40萬片、EMIB-M、Trainium 3。

### 21. nginx 1.30.7 與 1.31.9 修補 10 個漏洞，含 HTTP/2、HTTP/3 與 resolver 記憶體安全問題
- 原始標題：nginx news: 2026（2026-11-18 條目）
- 標題：nginx 1.30.7 與 1.31.9 修補 10 個漏洞，含 HTTP/2、HTTP/3 與 resolver 記憶體安全問題
- URL：https://nginx.org/2026.html
- 摘要：nginx 官方新聞年度歸檔頁記載，2026 年 11 月 18 日發布 stable 1.30.7 與 mainline 1.31.9，修補 10 個漏洞，如 resolver 的 use-after-free（CVE-2026-123634）、HTTP/2 流量控制的記憶體損毀（CVE-2026-123007）、HTTP/3 的 use-after-free（CVE-2026-121810）、HTTP/2 的 use-after-free（CVE-2026-123633）與 mail proxy 模組的 use-after-free（CVE-2026-113425），其餘有 TLS 1.3 請求本文無限迴圈、PROXY protocol v2 的 NULL 指標解參考、alias 搭配 try_files 的緩衝區溢位，與 stream 模組 SNI 繞過、ssl_preread 驗證不足。11 月 23 日又發布 stable 1.30.8 與 mainline 1.31.10，修補 ssl_early_data 造成 CPU 使用過高的漏洞（CVE-2026-132779）。
- 權重：9/10
- 發布日期：2026-11-18
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 備註：存檔 B-09-nginx.org-2026.html；依知識檔改用年度歸檔頁網址，日期取條目日期（2026-11-18）；原頁沒有「NGINX2Root」名稱，也未寫遠端程式碼執行，那些說法來自 iThome（news/180651，被 429 擋下未存檔）與 Qualys（403）報導，已排除在摘要外。grep 核對：1.30.7、1.31.9、CVE-2026-123634、CVE-2026-123007、CVE-2026-121810、CVE-2026-123633、CVE-2026-113425、TLS 1.3、PROXY protocol version 2、alias、try_files、SNI bypass、ssl_preread、1.30.8、1.31.10、CVE-2026-132779。

### 22. Microsoft 365 大當機根因：7 月網路閘道更新留下的潛伏瑕疵
- 原始標題：Microsoft blames monster email outage on software defect introduced in July fix
- 標題：Microsoft 365 大當機根因：7 月網路閘道更新留下的潛伏瑕疵
- URL：https://www.theregister.com/saas/2026/11/16/microsoft-blames-monster-email-outage-on-software-defect-introduced-in-july-fix/5310026
- 摘要：The Register 依 Microsoft 於 11 月 15 日發布的初步事後報告指出，11 月 12 日的 Microsoft 365 大當機源自 2026 年 7 月為 Microsoft 365 網路閘道伺服器準備的更新。該更新當時通過負載測試，卻有一個會在 Windows 內部程序造成鎖競爭、耗盡 CPU 與記憶體的潛伏瑕疵；報告稱負載測試偏重效能較弱、核心較少的硬體，核心越多、硬體越新，競爭問題越嚴重。Teams 容錯移轉到支援 Exchange Online 的主要閘道造成負載激增，同時閘道近 14% 的伺服器容量停用，兩者合併觸發瑕疵並連鎖擴散，最嚴重時超過 80% 的伺服器無回應。Microsoft 於 11 月 12 日 16:03 UTC 偵測到連線異常，13 日 07:20 UTC 套用還原瑕疵變更的更新，16:10 UTC 確認服務恢復健康。Teams、OneDrive、SharePoint 與 Office 應用程式可以退出故障閘道，Exchange Online 因規模問題無法，報導指這是它中斷較久的原因；最終事後報告預定 11 月 20 日提出。
- 權重：8/10
- 發布日期：2026-11-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 備註：存檔 B-06-theregister.com-microsoft-365-outage-july-fix.html；日期取 JSON-LD `datePublished`（2026-11-16T11:15Z）；iThome 資安日報 11-16（news/180534）寫歷時 30 小時 5 分鐘，與本文時間線算法不同，摘要只採本文時間點；原頁以 Microsoft 發布初步報告的 X 貼文（x.com/clamanna/status/2122209697226948729）為出處連結，本期未另行取得；next.ink 轉載 PDF 未存檔。grep 核對：almost 14 percent、80 percent、1603 UTC、0720 UTC、1610 UTC、November 20、lock contention、Exchange Online、Teams。

### 23. 新加坡 CSA 警告 Apache HTTP/2 重大漏洞已遭積極利用，公開 PoC 也已流傳
- 原始標題：新加坡CSA警告Apache HTTP/2重大漏洞已遭積極利用，公開PoC也已流傳
- 標題：新加坡 CSA 警告 Apache HTTP/2 重大漏洞已遭積極利用，公開 PoC 也已流傳
- URL：https://www.ithome.com.tw/news/180711
- 摘要：iThome 報導，新加坡網路安全局（CSA）於 11 月 17 日警告，Apache HTTP Server 的 HTTP/2 模組漏洞 CVE-2026-119618 據報已遭攻擊者積極利用，且已有公開的概念驗證（PoC）攻擊程式。CSA 指出此漏洞可能讓攻擊者遠端執行程式碼，CVSS 評分 8.1，但未進一步說明受害對象、攻擊規模或 PoC 的技術細節，僅提醒使用者立即更新。漏洞源自 mod_http2 處理 HTTP/2 請求時的執行緒同步缺陷，攻擊者可利用競爭條件造成堆積記憶體破壞，進而執行任意程式碼。啟用 mod_http2 模組的 Apache 2.4.55 至 2.4.70 版會受影響，Apache 已於 11 月 11 日發布 2.4.71 版修補。
- 權重：7/10
- 發布日期：2026-11-23
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 備註：存檔 B-02-ithome.com.tw-180711.html；日期取頁面 `class="created"`（2026-11-23）；文內事件日為 11 月 17 日，原頁連向 CSA 警告（al-2026-164），Apache 修補則連向 iThome news/180490；CSA 與 Apache 原始公告本期未另行取得；iThome 資安週報 11-27（news/180857）同事件條目寫「影響 2.4.55 至 2.4.70 版」，與本篇一致。grep 核對：CVE-2026-119618、mod_http2、8.1、2.4.55、2.4.70、2.4.71、11月11日、11月17日。

### 24. Cloudflare WAF 防護 phpAfterShell 與其他重大 PHP 漏洞
- 原始標題：How Cloudflare WAF helps protect against phpAfterShell and other critical PHP flaws
- 標題：Cloudflare WAF 防護 phpAfterShell 與其他重大 PHP 漏洞
- URL：https://blog.cloudflare.com/phpaftershell-waf-protection/
- 摘要：Cloudflare 說明，depthfirst 於 2026 年 11 月 19 日揭露 phpAfterShell（CVE-2026-126714），這是 PHP 預設檔案式 session 處理器的漏洞，可導致遠端程式碼執行，CVSS 4.0 評分 9.2。PHP 當天發布 8.2.36、8.3.37、8.4.28、8.5.13 與 8.6.0，同批另修補 16 個漏洞，其中 6 個也評為 critical。成因是 session 檔案寫入被中斷時，檔案可能含新資料開頭接舊資料結尾，下一次 session_start() 會反序列化這個混合內容。Cloudflare 既有為 php2shell 在 10 月部署的 PHP RCE 規則已先偵測到部分攻擊樣態，11 月 19 日更新偵測邏輯，含 Free 方案在內預設為 Block；同批另為付費方案新增三條規則，預設只記錄（Log）。Cloudflare 強調 WAF 只是額外一層，唯一完整修補是升級 PHP 並重啟所有 worker；截至 11 月 19 日，17 個漏洞皆未列入 CISA KEV，也沒有查閱到的來源報告在野利用。
- 權重：8/10
- 發布日期：2026-11-20
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 備註：存檔 B-18-blog.cloudflare.com-phpaftershell-waf-protection.html；日期取 JSON-LD `datePublished`（2026-11-20）；PHP 修補版本與漏洞資訊皆為 Cloudflare 頁面所述；原頁連向 PHP 官方 advisory（GHSA-fm2m-fjf5-v3cp）與 depthfirst 研究頁，本期未另行取得。grep 核對：phpAfterShell、CVE-2026-126714、9.2、8.2.36、8.3.37、8.4.28、8.5.13、8.6.0、depthfirst、session_start()、CISA、Known Exploited Vulnerabilities。

### 25. OpenSSL 11 月 17 日安全公告：三個低嚴重度問題，修補版預定 12 月 1 日發布
- 原始標題：OpenSSL Security Advisory [17th November 2026]
- 標題：OpenSSL 11 月 17 日安全公告：三個低嚴重度問題，修補版預定 12 月 1 日發布
- URL：https://openssl-library.org/news/secadv/20261117.txt
- 摘要：OpenSSL 於 2026 年 11 月 17 日發布安全公告，列出三個嚴重度皆為 Low 的問題，修正已進入公開 GitHub 儲存庫，含修正的正式版預定 12 月 1 日發布。CVE-2026-35190 是 TLS 1.3 伺服器在以 SSL_CTX_set_cert_flags() 設定 Suite B 憑證旗標時，處理 ClientHello 的 key-share 時可能讀過固定群組清單結尾；CVE-2026-107493 是 PEM_X509_INFO_read_bio_ex() 附加到呼叫端提供的 stack 失敗後可能發生 use-after-free；CVE-2026-124709 是 QUIC 伺服器在對方先重置被拒絕的 stream 時持續保留 stream 狀態，遠端用戶端可讓伺服器記憶體無限成長，直到程序記憶體耗盡、其上所有連線中斷，造成阻斷服務。升級目標為 OpenSSL 4.1.1、4.0.4 與 3.5.10；CVE-2026-107493 另列僅限 Premium support 客戶的 3.0.24、1.1.1zk 與 1.0.2zt。
- 權重：9/10
- 發布日期：2026-11-17
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：是
- 備註：存檔 B-07-openssl-library.org-secadv-20261117.txt；純文字公告無 JSON-LD，日期取標題「17th November 2026」；前一份 11 月 10 日公告在窗外，未收；iThome 週報另提 EVP_EncodeBlock() 堆積溢位 CVE-2026-121481，未在本公告內，不寫入。grep 核對：CVE-2026-35190、CVE-2026-107493、CVE-2026-124709、SSL_CERT_FLAG_SUITEB_128_LOS、PEM_X509_INFO_read_bio_ex()、4.1.1、4.0.4、3.5.10、3.0.24、1.1.1zk、1.0.2zt、1st December 2026。

### 26. 金管會提列「金融業資安防護強化措施」，要求金融機構年底前完成自評後提報董事會審議
- 原始標題：金管會提列「金融業資安防護強化措施」，要求金融機構年底前完成自評後提報董事會審議
- 標題：金管會提列「金融業資安防護強化措施」，要求金融機構年底前完成自評後提報董事會審議
- URL：https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0&mcustomize=news_view.jsp&dataserno=202611260005&dtable=News
- 摘要：金管會依 115 年 11 月 12 日金融業資安長會議共識，發布「金融業資安防護強化措施」，請各金融機構於 115 年底前完成 14 項自評事項，並提報最近一次董事會審議。措施有四大政策方向：落實資安基本功（將對外曝險縮至最小，外部人員存取秉持零信任，導入多因子驗證、最小權限、網路分段與足夠監控）、漏洞修補採動態排序（依是否對外暴露、已可被利用、可自動化攻擊及可取得控制權排定優先順序）、董事會與高階管理階層提供資源，以及在風險可控下審慎評估導入防禦性 AI。14 項自評分為曝險收斂、身分／金鑰／第三方元件管控、資料與交易安全、偵測回溯與應變、中長期強化五大類，內容包括加強服務帳號、API 金鑰等非人類身分與憑證的管理，以及辦理「AI 攻擊」情境演練。金管會稱各項均為最低控制目標，確有困難者得採同等風險降低效果的替代措施並留存理由。
- 權重：10/10
- 發布日期：2026-11-26
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-03-fsc.gov.tw-202611260005.html；發布日取正文標示 2026-11-26（頁尾「更新日期」另為 2026-11-27，非發布日）；與前兩期 ref-30 等金管會稿為不同事件。grep 核對：14項自評事項、115年11月12日、金融業資安防護強化措施、零信任、非人類身分、API金鑰、AI攻擊、最低控制目標、動態排序。

### 27. 歐洲央行 2026 年 11 月金融穩定評論：AI 估值、財政失衡與地緣經濟張力壓抑穩定展望
- 原始標題：Financial Stability Review, November 2026
- 標題：歐洲央行 2026 年 11 月金融穩定評論：AI 估值、財政失衡與地緣經濟張力壓抑穩定展望
- URL：https://www.ecb.europa.eu/press/financial-stability-publications/fsr/html/ecb.fsr202611~e03b919d36.en.html
- 摘要：歐洲央行（ECB）於 2026 年 11 月金融穩定評論（Financial Stability Review）指出，AI 一方面有望推升長期成長，也帶來風險：網路威脅與對少數第三方供應商的高度依賴放大了營運風險，AI 相關企業估值仰賴很高的獲利預期，這些企業持續增加負債，循環融資讓真實需求難以衡量。評論認為，即使銀行本身對 AI 相關資產修正的曝險不具重大性，仍可能經由與非銀行業的緊密連結受到波及；中長期而言，代理式 AI 工具也可能降低存款黏性，挑戰銀行的資金結構。本期收錄三個專題：AI 採用對金融與實體經濟的穩定影響、AI 與資安的交互作用、大型 IPO 對金融穩定的影響。在穩定幣方面，ECB 歡迎歐盟執委會檢討 MiCAR 的意向，並認為穩定幣的最低存款要求可以取消，改以準備資產的最低流動性要求取代。
- 權重：10/10
- 發布日期：2026-11-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-25-ecb.europa.eu-fsr-2026-11.html；發布日取 article:published_time 2026-11-18；前兩期 ref-27 為 ECB 副行長演講（不同事件）。摘要中「循環融資」「專題」為評論原文（circular financing、three special features）。grep 核對：Financial Stability Review、circular financing、three special features、agentic AI、MiCAR、minimum liquidity requirements、minimum deposit requirements。

### 28. Visa 將 Agentic Ready 擴大到受理端生態系，協助商家與收單機構準備代理人交易
- 原始標題：Visa Expands Agentic Ready to Help Scale Trusted AI Commerce Globally
- 標題：Visa 將 Agentic Ready 擴大到受理端生態系，協助商家與收單機構準備代理人交易
- URL：https://usa.visa.com/about-visa/newsroom/press-releases.releaseId.22986.html
- 摘要：Visa 宣布把 Agentic Ready 計畫擴大到受理端生態系，作為 Visa Intelligent Commerce 的一部分，協助商家、支付服務商與收單機構準備代理人發起的交易。擴大後的受理端計畫以逾 140 位參與者起步，名單包括 Adyen、Antom、Billtrust、Checkout.com、Fiserv、Global Payments、PayPal 與 Stripe；已有 175 家以上發卡機構在 45 個市場參與此計畫。Visa 說明，新階段讓參與者在既有支付基礎設施上測試真實的代理人體驗，檢視可信的代理人發起交易如何被辨識、驗證與處理；新聞稿列出參與者測試 agentic network token 交易，涵蓋授權與處理流程。更多金融機構、商家與服務業者預期在 2027 年陸續加入。
- 權重：9/10
- 發布日期：2026-11-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-05-visa.com-agentic-ready.html；發布日取頁面 datePublished 2026-11-18T04:30（頁面日期列 11/18/2026；Business Wire 日期行為 Nov. 17, 2026，另有一則 CORRECTING and REPLACING 版本 releaseId.22991，不另列）；前兩期 ref-30 為 Visa AI 購物基準（不同事件）。grep 核對：Agentic Ready、Intelligent Commerce、140 participants、175+ issuers、45 markets、agentic network token、throughout 2027。

### 29. DBS 與 Circle 擴大亞洲機構客戶取得 USDC 的管道，提供全天候（24/7）USD-USDC 結算
- 原始標題：DBS and Circle Expand Institutional Access to USDC in Asia
- 標題：DBS 與 Circle 擴大亞洲機構客戶取得 USDC 的管道，提供全天候（24/7）USD-USDC 結算
- URL：https://www.circle.com/pressroom/dbs-and-circle-expand-institutional-access-to-usdc-in-asia
- 摘要：DBS 與 Circle 於 11 月 18 日在新加坡宣布合作，擴大機構客戶取得 USDC 的管道。合格的機構客戶可透過 DBS 直接鑄造（mint）與贖回（redeem）USDC，不必只依賴二級市場流動性；新聞稿稱此安排也支援 24/7 的 USD-USDC 結算，不受銀行營業時間與截止時間限制，可用於財資、結算與流動性管理。稿中引述 DBS《The Great Rewiring: Money in a new order》報告，稱 88% 的大型企業已在部署或試行代幣化貨幣用例，逾五分之三已採用或計畫採用穩定幣。DBS 數位資產主管 Evy Theunis 與 Circle 商務長 Kash Razzaghi 在稿中表示，合作結合 Circle 受監管的穩定幣基礎設施與 DBS 的銀行與流動性能力。
- 權重：9/10
- 發布日期：2026-11-18
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-04-circle.com-dbs-usdc-asia.html；發布日取 JSON-LD datePublished 2026-11-18 與新聞稿日期行 Singapore, 18 November 2026；前兩期 ref-29 為 ACI 與 Circle（不同事件）。88% 等數字為 DBS 報告經新聞稿引用，非 Circle 自有數據。grep 核對：DBS、USDC、mint and redeem、24/7 USD-USDC settlement、The Great Rewiring、88%、Evy Theunis、Kash Razzaghi。

### 30. 公股銀搶攻穩定幣商機　攜手零售業探索使用場景
- 原始標題：公股銀搶攻穩定幣商機　攜手零售業探索使用場景
- 標題：公股銀搶攻穩定幣商機　攜手零售業探索使用場景
- URL：https://www.cna.com.tw/news/afe/202611140046.aspx
- 摘要：中央社報導，虛擬資產服務法及相關子法預計明年第 1 季正式施行，全面管理 VASP 與穩定幣業務，公股行庫積極盤點應用場景。台灣銀行表示，正與國內大型零售業者合作，由零售業者負責零售端應用，共同驗證穩定幣等代幣化工具在零售場景的發展性；第一銀行與華南銀行則與 VASP 業者等交流或接洽，華南銀行說明初期聚焦穩定幣發行的儲備資產保管，以及經營法人穩定幣跨境收付業務。土地銀行表示參與「金融聯盟鏈」黃金代幣化（RWA）專案，驗證區塊鏈用於跨行交易及清算；合作金庫持續蒐集資訊並評估法規與風控；彰化銀行同步辦理客戶需求調查；臺灣企銀已組成專案研究團隊。土地銀行表示將在法規明確與風險可控前提下審慎研議，臺灣企銀表示將在合規與風控前提下發展相關服務。
- 權重：7/10
- 發布日期：2026-11-14
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-08-cna.com.tw-202611140046.html；發布日取 JSON-LD datePublished 2026-11-14T10:30+08:00，位於窗首；各行說法為記者彙整的銀行說明，非主管機關說法。前兩期 ref-27（金管會預告穩定幣辦法草案）為不同事件。grep 核對：虛擬資產服務法、第1季、台灣銀行、大型零售業者、儲備資產保管、金融聯盟鏈、黃金代幣化、客戶需求調查。

### 31. 開源代理式 AI 共同研究者 OpenScientist，可離線分析臨床與生醫資料
- 原始標題：An open agentic AI co-scientist for clinical and biomedical discovery
- 標題：開源代理式 AI 共同研究者 OpenScientist，可離線分析臨床與生醫資料
- URL：https://www.nature.com/articles/s41591-026-04808-6
- 摘要：論文提出開源的代理式 AI 共同研究者 OpenScientist，可針對科學家設定的問題進行調查，產出可驗證、以資料為依據的分析。研究由領域專家評估五個生醫案例：論文稱分析可在數分鐘內完成，而這類工作原本需耗費人力與專業數月；系統準確量化阿茲海默症血液生物標記表現、產生可在隱藏評估世代預測存活的血漿蛋白質體模型、提出連結 tau 病理與溶酶體酸化改變的可重現機制、產生在外部世代獲驗證、但在隨機對照中訊號減弱的多發性骨髓瘤假說，並在盲測且預先設定的蛋白質體比較中與獨立人工分析一致。為處理敏感的臨床資料，OpenScientist 可在完全隔離網路（air-gapped）的環境中搭配開源模型推論。作者結論是此類開放、可稽核的代理式 AI 能在真實臨床研究中協助文獻研讀、假說產生、分析執行與洞見產出。
- 權重：9/10
- 發布日期：2026-11-16
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-09-nature.com-s41591-026-04808-6.html；發布日取 datePublished 2026-11-16。摘要僅採論文摘要所述，結果為作者自述。grep 核對：OpenScientist、five biomedical case studies、air-gapped、multiple myeloma、tau pathology、blinded、hidden-evaluation cohort。

### 32. 植入式腦機介面皮質內微電極陣列 20 年資料評估：記錄期間最長 7.3 年
- 原始標題：Performance of intracortical microelectrode arrays in people with implanted brain–computer interfaces over a 20-year period
- 標題：植入式腦機介面皮質內微電極陣列 20 年資料評估：記錄期間最長 7.3 年
- URL：https://www.nature.com/articles/s41591-026-04530-3
- 摘要：論文指出過去 Utah 微電極陣列的腦機介面報告多限於一兩位受試者，缺乏對陣列壽命、解碼準確度與每日穩定性的系統評估。研究分析 BrainGate 臨床試驗 20 年間的神經資料，涵蓋 2,289 次記錄、20 個陣列與 14 位受試者。平均而言，陣列在 35.6% 的電極上成功記錄到神經放電波形，在記錄期間（最長 7.3 年）僅小幅下降 7 個百分點。以「解碼訊雜比」（dSNR）衡量，14 個陣列中有 11 個在整個參與期間都提供有意義的動作解碼（中位數 dSNR 大於 1），其中 3 個與健全者使用滑鼠相比達到 70% 以上準確度；dSNR 約隨電極數呈對數成長，作者認為這提供擴大效能的路徑。作者也指出要穩定達到最佳表現可能需要進一步改進。
- 權重：9/10
- 發布日期：2026-11-26
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-10-nature.com-s41591-026-04530-3.html；發布日取 datePublished 2026-11-26。grep 核對：BrainGate、2,289 recording sessions、20 arrays、14 participants、35.6%、7.3 years、11 of 14、70%、logarithmically。

### 33. FDA 核准 Wilserdly，為逾 20 年來首款早期乳癌新荷爾蒙療法
- 原始標題：FDA Approves First New Hormone Therapy for Early-Stage Breast Cancer in More Than 20 Years
- 標題：FDA 核准 Wilserdly，為逾 20 年來首款早期乳癌新荷爾蒙療法
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-new-hormone-therapy-early-stage-breast-cancer-more-20-years
- 摘要：FDA 於 11 月 23 日核准 Wilserdly（giredestrant）單藥用於術後的雌激素受體陽性、HER2 陰性早期乳癌成人患者，限分期 I 至 III 且復發風險中至高者；這是每日一次的口服雌激素受體拮抗劑，FDA 稱為逾 20 年來首款早期乳癌新荷爾蒙療法。核准依據 lidERA 試驗，共 4,170 位成人隨機接受 Wilserdly 或標準荷爾蒙療法（tamoxifen 或芳香環轉化酶抑制劑，最長 5 年）；FDA 稱 Wilserdly 使侵襲性乳癌復發或死亡風險降低 30%（140 對 196 位發生事件），3 年時存活且無侵襲性乳癌的比例為 92.4% 對 89.6%。患者仍在追蹤是否延長存活，申請人已同意以上市後承諾提交結果。FDA 另稱此藥已於 11 月 16 日以合併 everolimus 核准用於晚期或轉移性、ESR1 突變的乳癌。核准給 Genentech，並經優先審查。
- 權重：10/10
- 發布日期：2026-11-23
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-fda-fda-approves-first-new-hormone-therapy-e.html；發布日取頁面 For Immediate Release: November 23, 2026 與 article:published_time；「芳香環轉化酶抑制劑」為 aromatase inhibitor 譯名（原頁列 anastrozole、letrozole、exemestane）。grep 核對：Wilserdly、giredestrant、lidERA、4,170、140 versus 196、92.4%、89.6%、November 16, 2026、Priority Review、Genentech。

### 34. 阿拉斯加偏遠醫院以 AI 分診中風患者，個案縮短轉院與取栓時間
- 原始標題：How artificial intelligence is offering new hope for stroke patients in the Last Frontier
- 標題：阿拉斯加偏遠醫院以 AI 分診中風患者，個案縮短轉院與取栓時間
- URL：https://www.statnews.com/2026/11/24/alaskan-hospitals-artificial-intelligence-bet-improve-stroke-care
- 摘要：STAT 報導阿拉斯加一個小型醫院網路自 2023 年起採用同一套 RapidAI 軟體分診中風患者。報導舉例：一名患者到急診做頭部 CT 後，軟體在掃描完成後數秒內警示疑似大血管阻塞（LVO），結果同時傳給當地團隊與遠端取栓醫師；患者到院不到半小時就已呼叫安克拉治 Providence 醫院轉院，比放射科醫師提出正式 CT 報告早兩分鐘，4 小時 23 分後血栓取出。記者寫道，沒有 AI 輔助至少要多花一小時。報導說阿拉斯加全州只有 5 位能取栓的神經介入醫師，影像傳回安克拉治審閱原本可能就要 45 分鐘。報導指這類 AI 的採用並不均勻，早期部署集中在大型都會醫院（包含綜合中風中心）；研究者 Casey Pelzl 說，非綜合中風中心的院所可能受益最多。副標稱此技術仍處早期。
- 權重：8/10
- 發布日期：2026-11-24
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-14-statnews.com-alaska-stroke-ai.html；發布日取 datePublished 2026-11-24 與頁面日期列 Nov. 24, 2026；案例為記者敘述的一次夏季個案，「至少多花一小時」為記者寫法。grep 核對：RapidAI、Alaska Stroke Coalition、Four hours and 23 minutes、five neurointerventionalists、45 precious minutes、two minutes、LVO。

### 35. 大林慈濟智慧醫療專案　奪創新應用賽冠軍
- 原始標題：大林慈濟智慧醫療專案　奪創新應用賽冠軍
- 標題：大林慈濟智慧醫療專案　奪創新應用賽冠軍
- URL：https://www.cna.com.tw/news/ahel/202611270061.aspx
- 摘要：中央社報導，大林慈濟醫院以「全時感知智慧醫療大腦」專案參加中華電信「2026智慧創新應用大賽暨5G加速器徵選活動」，在智慧醫療領域奪得社會組冠軍，也獲第 23 屆國家新創獎。院方新聞稿與智慧醫療創新中心主任黃智瑋說明，系統涵蓋就醫前、看診中、跨科照護到返家後：長輩可透過 LINE 以國語、台語說一句話完成掛號並直通院內資訊系統；看診中經病人同意可自動錄音並整理重點醫囑，醫師透過行動醫療 App 掌握生命徵象與檢驗數值，由生成式 AI 輔助撰寫病歷摘要與結構化跨科會診報告，確認後直接寫入院內資訊系統；返家後以手機拍照辨識量測數值，一旦超標或異常便主動預警。成果將在 12 月 3 日至 6 日的 2026 台灣醫療科技展展出。
- 權重：7/10
- 發布日期：2026-11-27
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-12-cna.com.tw-202611270061.html；發布日取 JSON-LD datePublished 2026-11-27T11:47+08:00；系統功能為院方新聞稿說法經中央社轉述，非獨立驗證。grep 核對：全時感知智慧醫療大腦、中華電信、國家新創獎、LINE、台語、病歷摘要、12月3日至6日。

### 36. FAA 說明全國停飛問答：舊設備在 FTI 網路資料洪流下失穩，無跡象為網路攻擊
- 原始標題：Nationwide Ground Stop: Questions and Answers
- 標題：FAA 說明全國停飛問答：舊設備在 FTI 網路資料洪流下失穩，無跡象為網路攻擊
- URL：https://www.faa.gov/newsroom/nationwide-ground-stop-questions-and-answers
- 摘要：FAA 於 11 月 15 日發布問答，說明 11 月 13 日美東時間下午約 3 點 30 分發生技術問題而發布全國停飛令，同日晚間 8 點 15 分起空中交通恢復。FAA 表示，舊設備在資料湧入 FTI 網路時失穩，速率為每 4 至 5 秒 1,000 次連線嘗試，影響飛機通訊與雷達訊號；初步調查指向兩處可能的來源：德州 Amarillo 的雷達站與阿肯色州 El Dorado 的無線電通訊站，網路服務商 L3 Harris 曾在 El Dorado 進行包含部署新路由器的工作，封鎖這兩處後網路趨穩，新路由器的廣播功能也已停用。22 個空路交通管制中心有 17 個出現不穩定。FAA 稱沒有跡象顯示是網路攻擊，也與 SMART 系統無關；所有航空器安全降落，約 12,462 班航班取消，其中主要航空公司 9,082 班（FAA 註明並非全部由停飛直接造成）。FAA 與 L3Harris 仍在調查根本原因。
- 權重：10/10
- 發布日期：2026-11-15
- 分類：運輸物流
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-01-faa.gov-nationwide-ground-stop.html；發布日取頁面日期列 Sunday, November 15, 2026（停飛事件本身為 11-13，窗外，但 FAA 說明頁發布於窗內）；原因與數字均為 FAA 說法，調查仍在進行；TechCrunch 11-13 另有報導（日期在窗外，未採）。grep 核對：ground stop、1,000 connection attempts every 4 to 5 seconds、Amarillo、El Dorado、L3 Harris、17 of our 22、12,462、9,082、8:15 p.m.、cyberattack、SMART。

### 37. 加州 DMV 限制 Waymo 高速公路營運，Waymo 全美暫停高速公路載客
- 原始標題：Waymo suspends freeway rides nationwide after California DMV order
- 標題：加州 DMV 限制 Waymo 高速公路營運，Waymo 全美暫停高速公路載客
- URL：https://techcrunch.com/2026/11/17/waymo-suspends-freeway-rides-nationwide-after-california-dmv-order/
- 摘要：TechCrunch 報導，加州 DMV 於 11 月 11 日對 Waymo 發出營運限制，Waymo 的機器人計程車不得在加州高速公路營運，限制到 17 日才公開，最先由 San Francisco Business Times 報導。DMV 對 TechCrunch 表示，行動起因是三輛 Waymo 自駕車闖入 US-101 Burlingame 附近施工中的封閉路段，另有一起涉及加州公路巡警車輛的事件發生在 Highway 280；DMV 認定 Waymo 無人駕駛高速公路營運因車輛反覆闖入施工區而構成「迫在眉睫的公共安全危害」，並提到 5 月 18 日類似事件後已有先前限制與矯正措施。限制將維持到 Waymo 證明已採取有效矯正措施。Waymo 已遵守，並暫時限制其他營運市場的高速公路行駛；Waymo 目前在美國 15 個城市有商業營運，發言人稱地面街道服務每週逾 50 萬趟。
- 權重：8/10
- 發布日期：2026-11-17
- 分類：運輸物流
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-15-techcrunch.com-waymo-freeway-suspend.html；發布日取 datePublished 2026-11-17T19:49Z；事件經過為 TechCrunch 引述 DMV 與 Waymo 發言人，Waymo 官方部落格未見對應文章；與前兩期 ref-39 Waymo 冬季天氣（11-05）為不同事件。grep 核對：November 11、Burlingame、Highway 280、imminent hazard、May 18, 2026、15 U.S. cities、half a million trips、San Francisco Business Times。

### 38. Waymo 因大氣河與歷史性大潮暫停舊金山灣區叫車服務，25 日起逐步恢復
- 原始標題：From the road — November 22, 2026
- 標題：Waymo 因大氣河與歷史性大潮暫停舊金山灣區叫車服務，25 日起逐步恢復
- URL：https://waymo.com/blog/shorts/sfbasevereweather/
- 摘要：Waymo 因應嚴重大氣河預報、歷史性大潮（King Tides）與灣區公共安全警示，宣布自 11 月 23 日週一太平洋時間上午 4 點起，暫停整個舊金山灣區的叫車服務。公告稱舊金山市長 Daniel Lurie 與市府緊急管理單位已呼籲居民與訪客避免非必要出行，以應對可能的大範圍都市淹水與沿岸強風；Waymo 說這次決定依據既有的惡劣天候協定，參考即時天氣與道路資料及公部門指引，包括舊金山緊急管理局與國家氣象局預報，並表示是為讓出通道給救護與應變人員。公告承認此舉打亂灣區乘客的假期行程，將透過 App 通知受影響乘客。頁首更新（11 月 25 日下午 5 點，太平洋時間）稱，因天氣預報與大潮展望改善，正逐步恢復灣區叫車服務，並持續監控路況。
- 權重：9/10
- 發布日期：2026-11-22
- 分類：運輸物流
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-02-waymo.com-sfbasevereweather.html；此頁 JSON-LD datePublished 為 2026-11-22（dateModified 2026-11-26），參考表標題取 H1（頁首 Update 句為更新說明），發布日另對照頁面日期列 November 22, 2026 與 waymo.com/blog 列表日期（頁首的 Nov. 25 為更新，非發布日）；前兩期 ref-39 為 11-05 的冬季天氣準備文（不同事件）。grep 核對：King Tides、Mayor Daniel Lurie、November 23rd at 4am PT、National Weather Service、severe weather protocols、Nov. 25, 2026, 5:00 PM PT。

### 39. Tesla 開放 Cybercab 個人預購：車價 2.999 萬美元，另收每月 299 美元營運費
- 原始標題：Tesla opens Cybercab preorders ‘for personal use,’ with geo restrictions and a $299 monthly fee
- 標題：Tesla 開放 Cybercab 個人預購：車價 2.999 萬美元，另收每月 299 美元營運費
- URL：https://techcrunch.com/2026/11/14/tesla-opens-cybercab-pre-orders-for-personal-use-with-geo-restrictions-and-a-299-monthly-fee/
- 摘要：TechCrunch 簡訊報導，Tesla 於週五晚間表示「部分客戶」可預購供個人使用的 Cybercab。科技評論者 Marques Brownlee 發文指出，買家必須在德州幾個城市之一接車，且 Cybercab 只能在特定地理圍欄內運作；報導稱預估交車日期為 2026 年 12 月，除了 29,990 美元車價，車主每月還要付 299 美元才能營運車輛。Tesla 執行長 Musk 回覆稱 Cybercab「將在取得監管核准後於全國開放」，並說月費「太高」，應與其他車款 FSD 與連線費用相近，約每月 115 美元。Tesla 的 Ashok Elluswamy 表示 Cybercab 將在與 @robotaxi 相同的地理範圍內無人監督運作，只是服務車主需求。TechCrunch 另指 Tesla 先前宣布 2027 年停產 Cybertruck，把多出的產能用於生產更多 Cybercab。
- 權重：8/10
- 發布日期：2026-11-14
- 分類：運輸物流
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-16-techcrunch.com-tesla-cybercab-preorders.html；發布日取 datePublished 2026-11-14T20:04Z，位於窗首；德州接車與地理圍欄出自 Brownlee 貼文、地理範圍的補充出自 Tesla 的 Ashok Elluswamy，皆經 TechCrunch 轉述；車價與月費為 TechCrunch 敘述，Tesla 官方頁面未核對；Cybertruck 停產一句為 TechCrunch 敘述。grep 核對：Marques Brownlee、Texas、December 2026、29,990、299 per month、115/month、Ashok Elluswamy、Cybertruck。

### 40. 返鄉投票熱　雙鐵客運27日疏運較上屆選舉增近3成
- 原始標題：返鄉投票熱　雙鐵客運27日疏運較上屆選舉增近3成
- 標題：返鄉投票熱　雙鐵客運27日疏運較上屆選舉增近3成
- URL：https://www.cna.com.tw/news/ahel/202611280046.aspx
- 摘要：交通部 28 日表示，27 日高鐵、台鐵、國道客運及國內空運的旅運量，較 2022 年地方公職人員選舉投票前一日分別成長 60%、21.2%、17% 及 6%；高鐵、台鐵與國道客運合計疏運 135.3 萬人次，較上屆同期增加近 30 萬人次、增幅約 28%。分項為高鐵 32.1 萬人次、台鐵 84.8 萬人次、國道客運 18.4 萬人次、國內空運 1.6 萬人次。交通部說明，高鐵開行紅眼優惠列車分散尖峰，並在南港、台北及板橋站加強自由座旅客排隊動線規劃與分批進站管控；台鐵於 27 日中午宣布再加開西部幹線 2 列次區間快車；國道客運開行 8,334 班次，較上屆同期增加逾 800 班次。交通部稱疏運情形平順，並說 29 日返程高峰將滾動調整運能。
- 權重：7/10
- 發布日期：2026-11-28
- 分類：運輸物流
- 是否納入正式參考資料：是
- 備註：存檔 pages/C-22-cna.com.tw-202611280046.html；發布日取 JSON-LD datePublished 2026-11-28T11:38+08:00；各項數字為交通部新聞稿經記者轉述；同事件的高鐵自由座管制報導 202611270068（11-27）已存檔為備援。grep 核對：135.3萬人次、60%、21.2%、32.1萬人次、84.8萬人次、18.4萬人次、紅眼、8334班次、2022年。

### 41. 全台智慧建築標章與候選證書三年翻倍，建商把 BIM 與 AI 監控帶進工程管理
- 原始標題：智慧建築不只拚設備！全台智慧建築認證件數三年翻倍掀建商科技戰
- 標題：全台智慧建築標章與候選證書三年翻倍，建商把 BIM 與 AI 監控帶進工程管理
- URL：https://udn.com/news/story/7241/9883213
- 摘要：聯合新聞網報導，內政部建築研究所統計，截至 2026 年 6 月底，全台取得智慧建築標章及候選證書的累計件數為 2,450 件，相較 2023 年同期的 1,196 件成長 104.8%；年增件數從 2024 年的 373 件、2025 年的 389 件，升至今年的 492 件。報導以台中建案「冠德崇德綻」為例，指該案透過 BIM 做 3D 施工模擬、材料用量估算與工程進度掌握，並結合 AI 智慧監控與科技防災管理系統；「磐鈺雲華」為早期取得候選證書的住宅建案之一，「由鉅大恆」與「勤美之森」分別取得鑽石級與黃金級智慧建築標章。大家房屋企劃研究室公關襄理表示，智慧建築的核心價值在於科技整合與數位化管理，可降低人為疏失與長期營運成本。
- 權重：6/10
- 發布日期：2026-11-17
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 備註：存檔 D-10-udn.com-smart-building-labels-9883213.html；日期取 JSON-LD datePublished（2026-11-17T10:00:29+08:00）；統計數字出自內政部建研所，建案內容為報導敘述與未具名市調（圖說標「業者／提供」），房仲賴志昶談的是通則，摘要未當作已驗證成效；「市調指出」的來源報導未具名。 grep 核對：2,450、1,196、104.8%、373、389、492、冠德崇德綻、BIM、磐鈺雲華、由鉅大恆、勤美之森、賴志昶。

### 42. MasTec 與 Gritt 合作，在太陽能工地導入實體 AI 機器人附件
- 原始標題：MasTec partners to deploy physical AI on renewables projects
- 標題：MasTec 與 Gritt 合作，在太陽能工地導入實體 AI 機器人附件
- URL：https://www.constructiondive.com/news/mastec-partners-gritt-physical-ai-renewables-projects/875015/
- 摘要：Construction Dive 報導，能源營建業者 MasTec 與提供營建機具後裝機器人附件的新創 Gritt 合作，在 MasTec 的工地使用 Gritt 產品。依 Gritt 公告，合作先涵蓋 MasTec 在多州的公用事業規模太陽能案場，雙方也打算延伸到 MasTec 後續案件，合作前已在 MasTec 的現役工地完成安裝太陽能板的現場測試。Gritt 的 AI 系統可學習取放、組裝與物料搬運等實體任務，由工地人員引導，可連接 skid steer 與 forklift 等機具；依該公司的募資公告，放置精度達毫米級。Gritt 依公司說法於 7 月成立（原文 launched），種子輪與 A 輪合計募得 3,240 萬美元。報導並提到 Bedrock Robotics 宣布 8 月在 Sundt 與 Zachry 的工地部署全自主挖掘機，10 月底募得 6 億美元。
- 權重：7/10
- 發布日期：2026-11-18
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 備註：存檔 D-11-constructiondive.com-mastec-gritt-physical-ai.html；日期取 JSON-LD datePublished（2026-11-18T09:09:00）；合作內容與精度為報導引述 Gritt 公告，非獨立驗證；Bedrock 6 億美元募資為上期已引用事件（2026-10-31 期 ref-42），此處僅為報導背景，未作為本條事件。 grep 核對：MasTec、Gritt、skid steers、forklifts、millimeter precision、$32.4 million、Bedrock Robotics、Sundt、Zachry、$600 million。

### 43. 大成建設的現場焊接機器人擴及箱形斷面柱，4 台同時施工作業效率逾對人 200%
- 原始標題：大成建設、ロボットによる現場溶接自動化工法を箱形断面柱にも適用　4台同時施工で作業効率200％超
- 標題：大成建設的現場焊接機器人擴及箱形斷面柱，4 台同時施工作業效率逾對人 200%
- URL：https://built.itmedia.co.jp/bt/articles/2611/16/news055.html
- 摘要：ITmedia BUILT 報導，大成建設於 2026 年 11 月 13 日發表，其現場溶接自動化工法「T-iROBO Welding」擴大適用對象。除既有的角形鋼管柱外，新開發的箱形斷面柱施工法可對應板厚 25 至 100 毫米、外徑 600 至 2,500 毫米；角形鋼管柱每處用 2 台焊接機器人，箱形斷面柱則 4 台同時施工，對人比作業效率超過 200%。焊接機器人保有台數增至 32 台，並培育負責操作指導與機材保養的「ロボット溶接トレーナー」，目前 12 人。2024 年以後每個工地的機器人稼動台數為 8 至 28 台，機器人使用位置占全部施工位置超過 35%。大成表示後續將推動自動化與資料串連，推動施工標準的高度化。
- 權重：6/10
- 發布日期：2026-11-16
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 備註：存檔 D-12-built.itmedia.co.jp-taisei-welding-robot.html；日期取 JSON-LD datePublished（2026-11-16）；大成發表日 2026-11-13 早於窗起日，但本報導頁發布日落在窗內，採報導頁日期；ITmedia BUILT 為 Shift_JIS，已以 cp932 解碼核對；「對人比」為原文用語（相對人工比）。 grep 核對：T-iROBO Welding、11月13日、25～100ミリ、600～2500ミリ、200％超、32台、12人、8～28台、35％超。

### 44. skyACE 推出 Scan2BIM，用 LiDAR 版 iPhone 掃描既有建物並自動產出 2D 圖面與 3D 模型
- 原始標題：スマホ1つで現況スキャンからBIM化やAIレイアウト設計まで、「Scan2BIM」をリリース
- 標題：skyACE 推出 Scan2BIM，用 LiDAR 版 iPhone 掃描既有建物並自動產出 2D 圖面與 3D 模型
- URL：https://built.itmedia.co.jp/bt/articles/2611/26/news059.html
- 摘要：ITmedia BUILT 報導，skyACE 於 2026 年 11 月 24 日宣布開始提供「Scan2BIM」，這是搭載在 DWG 格式 CAD 手機 App「VinaCAD」的功能，用具 LiDAR 的 iPhone 或 iPad 掃描既有建物，自動產生含尺寸的 2D 圖面與 3D 模型，並支援多次掃描結合。資料可與瀏覽器版「VinaCAD Web Engine」銜接，以辦公席數等條件由 AI 提出多個 3D 配置案，再輸出 CAD/DXF 圖面。生成的 3D 模型可輸出為 JSON 與 BIM 國際標準格式 IFC，也支援與 Autodesk Revit 連動。在約 200 平方公尺既有辦公室的驗證中，約 7 分鐘完成現況掃描，經 AI 3 案比較後轉成 CAD/DXF 圖面。
- 權重：6/10
- 發布日期：2026-11-26
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 備註：存檔 D-15-built.itmedia.co.jp-scan2bim.html；日期取 JSON-LD datePublished（2026-11-26）；報導頁尾註明制作過程部分使用生成式 AI；原頁把「第11回 JAPAN BUILD TOKYO」會期寫成 2025 年 12 月 2 至 4 日，與報導年份不一致，摘要未採用該展期；驗證案例為廠商說法。 grep 核對：Scan2BIM、VinaCAD、LiDAR、VinaCAD Web Engine、IFC、Revit、200平方メートル、約7分、DXF。

### 45. Suffolk 在 Gilead 加州研究中心採用 OpenSpace、Dusty Robotics 等多款營建科技
- 原始標題：Suffolk taps array of contech applications on Gilead’s new California research center
- 標題：Suffolk 在 Gilead 加州研究中心採用 OpenSpace、Dusty Robotics 等多款營建科技
- URL：https://www.constructiondive.com/news/suffolk-gilead-lab-contech-california-construction/875068/
- 摘要：Construction Dive 報導，Suffolk Construction 完成 Gilead Sciences 位於加州 Foster City 的研究中心，依 Suffolk 公告，施工過程使用多項營建科技：OpenSpace 以 360 度相機與無人機應用做進度追蹤與影像紀錄、Dusty Robotics 以機器人自動化放樣、Kaya AI 做採購管理的即時 lead tracking、Alice Technologies 做施工排程分析。Suffolk 的投資部門 Suffolk Technologies 有投資 Kaya AI；該公司近期也成立「Jobsites of the Future」計畫，將在其案件中配置 AI 工程師。設施採可移動的內部隔板，可不拆除即重新配置實驗室，並預留額外的電力、資料與實驗室接口。報導引述 2025 年州長公告，稱 Gilead 已投資 8.47 億美元擴建 Foster City 園區。
- 權重：6/10
- 發布日期：2026-11-18
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：是
- 備註：存檔 D-16-constructiondive.com-suffolk-gilead-contech.html；日期取 JSON-LD datePublished（2026-11-18T12:40:00）；技術使用清單與完工說明皆引自 Suffolk 公告，非獨立驗證。 grep 核對：Suffolk、Gilead、OpenSpace、Dusty Robotics、Kaya AI、Alice Technologies、Jobsites of the Future、$847 million、Foster City。

### 46. FTC 與多州要求法院刪除 Live Nation、Ticketmaster 12 項抗辯中的 10 項，BOTS Act 訴訟升溫
- 原始標題：FTC, Multiple States Move to Strike a Litany of Live Nation Defenses as BOTS Act Lawsuit Escalates
- 標題：FTC 與多州要求法院刪除 Live Nation、Ticketmaster 12 項抗辯中的 10 項，BOTS Act 訴訟升溫
- URL：https://www.digitalmusicnews.com/2026/11/23/ftc-states-ticketmaster-bots-act-lawsuit/
- 摘要：Digital Music News 報導，聯邦貿易委員會（FTC）與七個州向美國加州中區聯邦地方法院提出 35 頁動議，要求刪除 Live Nation 與 Ticketmaster 12 項抗辯中的 10 項。該案指控兩家公司協助轉售以規避購票上限取得的票券。動議主張，部分抗辯把責任推給轉售商與機器人操作者，其餘抗辯質疑 FTC 主張的合憲性、聯邦票務法的適用與政府的執法權限；目標是排除兩家公司 10 月 29 日修正答辯狀中的抗辯。報導指出，FTC 與各州正設法擴大 BOTS Act 的適用範圍，讓主要售票平台也須負法律責任。法官 Frimpong 在 9 月 28 日曾駁回兩家公司的撤案請求；動議聽證訂於 2027 年 1 月。報導指出，刪除抗辯並不等於認定違法。
- 權重：6/10
- 發布日期：2026-11-23
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 備註：存檔 D-01-digitalmusicnews.com-ftc-states-bots-act.html；日期取 JSON-LD datePublished（2026-11-23）；與上期（2026-11-07 期 ref-46）的 FTC 要求陪審審判為同一訴訟的不同事件（本條為動議刪除抗辯與聽證排程），未重複引用同一則報導。 grep 核對：35-page、10 of the 12、Central District of California、October 29、September 28、Frimpong、January 2027、BOTS Act、seven states。

### 47. Ticketmaster 跨三國服務中斷，App 無法顯示票券，現場入場受阻
- 原始標題：Ticketmaster Says Everything 'Normal' After Multi-Country Outage—Meltdowns Reported in the US, Mexico, and Australia
- 標題：Ticketmaster 跨三國服務中斷，App 無法顯示票券，現場入場受阻
- URL：https://www.digitalmusicnews.com/2026/11/23/ticketmaster-outage-problems-2026/
- 摘要：Digital Music News 報導，週五晚間 Ticketmaster 出現大範圍服務中斷，票券無法顯示，美國紐奧良 Chris Brown 與 Usher 的演出、墨西哥城 Corona Capital 音樂祭與澳洲 AFL 女子季後賽的觀眾被擋在場外等候；Ticketmaster 週六表示票券已恢復顯示。中斷原因在報導時仍未知，問題似乎集中在透過 App 取票的人，事先下載票券者影響較小，已把票存進手機錢包的觀眾大致能入場。報導並提到，前一天南達科他州 Sioux Falls 的 Denny Sanford Premier Center 也有入場延遲，同時出現取票、轉讓與購票功能的客訴。報導也指出，上週美國有多個航空、銀行、政府機構與科技平台發生中斷。
- 權重：6/10
- 發布日期：2026-11-23
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 備註：存檔 D-03-digitalmusicnews.com-ticketmaster-outage.html；日期取 JSON-LD datePublished（2026-11-23）；中斷原因原頁稱未知，摘要未推測；「前一天」的 Sioux Falls 事件與本次是否同源，原頁僅說同時出現客訴，未確認因果。 grep 核對：Chris Brown、Usher、Corona Capital、Australian Football League、Denny Sanford Premier Center、Sioux Falls、mobile wallets。

### 48. P!nk 的 Sphere 駐場首批 9 場售罄，再加開 9 場延至 2028 年 1 月
- 原始標題：P!nk Doubles the Size of Her Sphere Residency After 9 Dates Quickly Sell Out
- 標題：P!nk 的 Sphere 駐場首批 9 場售罄，再加開 9 場延至 2028 年 1 月
- URL：https://www.digitalmusicnews.com/2026/11/18/pink-sphere-residency-dates-doubled/
- 摘要：Digital Music News 報導，P!nk 在拉斯維加斯 Sphere 的駐場演出，首批 9 場（2027 年 9 月 29 日起至 10 月）開賣後迅速售罄，再加開 2027 年 11 月 3 場與 2028 年 1 月 6 場，總場次增為 18 場。2028 年場次的預售從 11 月 19 日太平洋時間上午 10 點開始，一般開賣為 11 月 20 日上午 10 點；由 Live Nation 主辦，Vibee 提供含住宿與 VIP 禮遇的套裝方案。報導說明，演出將使用 Sphere 的新世代技術，包括報導稱為全球最高解析度、環繞並包覆觀眾的 LED 螢幕，以及稱為全球最先進的演唱會級音響系統 Sphere Immersive Sound。
- 權重：6/10
- 發布日期：2026-11-19
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 備註：存檔 D-04-digitalmusicnews.com-pink-sphere.html；日期取 JSON-LD datePublished（2026-11-19T05:57:27）；網址日期為 11/18，發布日取頁面 datePublished；「全球最高解析度」「最先進」為原頁對 Sphere 規格的描述，摘要已標明為報導稱；售票時間以原頁為準。 grep 核對：September 29, 2027、November 2027、January 2028、Live Nation、Sphere Immersive Sound、10 AM PT、highest-resolution LED display。

### 49. Live Nation 個資外洩已知影響 1,394 人，6 月事件到 10 月才通知
- 原始標題：Live Nation Data Breach Impacted 1,394 People (and Counting)—State AGs Raising Questions Over Delayed Notifications
- 標題：Live Nation 個資外洩已知影響 1,394 人，6 月事件到 10 月才通知
- URL：https://www.digitalmusicnews.com/2026/11/27/live-nation-data-breach-impact/
- 摘要：Digital Music News 依印第安納州檢察長 11 月的資料外洩報告指出，Live Nation 的資安事件發生於 6 月 23 日，10 月 2 日才通知主管機關與受影響民眾，記錄列出受影響者 1,394 人；麻州記錄顯示該州有 42 名居民受影響，資料包含社會安全碼與駕照資訊（此為資安資料庫 AcidPeak 引用麻州記錄所稱）。Live Nation 在麻州信函中說，9 月 4 日完成受影響資料的審查，距信函日期 28 天。公司表示已增加安全措施、通報聯邦執法單位，並提供受影響者 24 個月身分保護；但信函未說明何時發現事件、資料如何外洩，或資料來自自家系統還是第三方服務商。報導指產業評論者與州檢察長質疑通知信日期（10 月 2 日）到州申報日（11 月 24 日）相隔 53 天，副標則把 53 天稱為事件到通知的間隔；報導也指出現有日期不足以認定違反麻州法律。
- 權重：6/10
- 發布日期：2026-11-27
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 備註：存檔 D-08-digitalmusicnews.com-live-nation-data-breach.html；日期取 JSON-LD datePublished（2026-11-27T22:30:39）；影響人數與資料類型為州級記錄與資料庫引述，Live Nation 未在信函說明發現日與外洩方式；此資安事件亦可能被資安組蒐到，歸類以表演藝術產業（售票龍頭）為主，建議主編去重。 grep 核對：1,394、June 23、October 2、September 4、53-day、Massachusetts、24 months、AcidPeak、social security numbers。

### 50. 蔡依林 2027 台北大巨蛋 6 場全面實名制，結帳採信用卡 3D 驗證並限購 4 張
- 原始標題：蔡依林演唱會2027台灣｜大巨蛋連唱6場！門票價錢、實名制搶票、台灣大哥大優先購懶人包
- 標題：蔡依林 2027 台北大巨蛋 6 場全面實名制，結帳採信用卡 3D 驗證並限購 4 張
- URL：https://news.tvbs.com.tw/entertainment/music/4055386
- 摘要：TVBS 新聞網整理，蔡依林《PLEASURE 世界巡迴演唱會 TAIPEI 2027》將於 2027 年 1 月 22 日至 31 日在台北大巨蛋連開 6 場，由「Ticket Plus 遠大售票系統」承辦售票。為杜絕黃牛，主辦單位超級圓頂宣布全場採全實名制購票，2026 年 12 月 14 日中午 12 點全面開賣，單筆訂單限購 4 張，每位會員每場次累計限購 4 張，每個身分證字號同場次僅能買一張票。結帳導入信用卡 3D 驗證；選位後系統保留 10 分鐘填寫同行者實名資料；驗票須出示證件正本，不接受影本、手機截圖或健保快易通 APP。實名資料若僅一項填錯，可在 12 月 10 日至 15 日線上申請修改，每張票限改一次。
- 權重：5/10
- 發布日期：2026-11-24
- 分類：現場表演藝術
- 是否納入正式參考資料：是
- 備註：存檔 D-09-news.tvbs.com.tw-jolin-2027-real-name.html；日期取 JSON-LD datePublished（2026-11-24）與 publish_date；內容為媒體整理的購票攻略，規則細節以售票方公告為準，非主辦官方公告；摘要未採用演出預算與個人宣傳敘述。 grep 核對：Ticket Plus、超級圓頂、全實名制購票、3D 驗證、10 分鐘、健保快易通、每位遠大售票會員、12 月 10 日。

### 51. TIDAL 宣布 12 月 9 日起全面禁止純 AI 生成音樂，並清除既有上傳
- 原始標題：TIDAL Fully Bans AI-Generated Music as Slop Uploads Approach Crisis Levels
- 標題：TIDAL 宣布 12 月 9 日起全面禁止純 AI 生成音樂，並清除既有上傳
- URL：https://www.digitalmusicnews.com/2026/11/24/tidal-bans-ai-generated-music/
- 摘要：Digital Music News 報導，串流平台 TIDAL 宣布自 12 月 9 日起，完全刪除、拒收並禁止完全由 AI 生成的音樂，同時清除既有的相關上傳，並禁止發行商遞交此類內容；報導稱預計刪除約 2,700 萬首 AI 生成曲目。此舉升級了 TIDAL 夏季的政策：DMN 6 月 29 日曾獨家報導，TIDAL 當時只取消純 AI 曲目的營收資格，仍可播放並加上標籤。報導說，TIDAL 已移除逾 6.5 萬首疑似冒用藝人名義的曲目；以 AI 作輔助製作工具、而非唯一生成者的混合式作品仍可上架。報導也提到 Bandcamp 在 1 月已全面禁止 AI 生成音樂，並引述騰訊音樂集團稱 AI 音樂消費「可忽略」，以及 UMG 調查約 80% 消費者偏好有「AI 終止開關」。
- 權重：6/10
- 發布日期：2026-11-24
- 分類：影視音樂
- 是否納入正式參考資料：是
- 備註：存檔 D-05-digitalmusicnews.com-tidal-bans-ai.html；日期取 JSON-LD datePublished（2026-11-24）；27 million 與 65,000 為報導數字（TIDAL 原始公告未取得，tidal.com 回 403）；同議題 CMU 於 11-25 有討論「AI 生成與 AI 輔助的界線」報導，可作交叉。 grep 核對：December 9th、27 million、65,000、Bandcamp、Tencent Music、June 29th、negligible、kill switch。

### 52. Suno 推出 Bridge，beta 先支援 Mac 版 Ableton Live 12，把生成式音樂帶進 DAW
- 原始標題：Suno Wants Into Your DAW: 'Bridge' Beta Starts With Ableton Live 12 on Mac
- 標題：Suno 推出 Bridge，beta 先支援 Mac 版 Ableton Live 12，把生成式音樂帶進 DAW
- URL：https://www.digitalmusicnews.com/2026/11/16/suno-bridge-daw-integrations-ableton/
- 摘要：Digital Music News 報導，AI 音樂公司 Suno 推出獨立應用程式 Suno Bridge，把其音樂模型帶進製作人的數位音訊工作站（DAW）。beta 目前只支援 Mac 上的 Ableton Live 12，之後規劃擴及更多作業系統與 DAW。使用者可在不離開專案的情況下建立新的樂器與人聲部分並直接放上時間軸；報導稱生成的聲音會配合使用者既有的和弦進行、節奏律動與調性；Suno 公告則稱可保留使用者既有的外掛與音訊路由。報導指出，Suno 與其合作夥伴正面臨重大著作權訴訟，仍持續推出新產品。
- 權重：6/10
- 發布日期：2026-11-17
- 分類：影視音樂
- 是否納入正式參考資料：是
- 備註：存檔 D-06-digitalmusicnews.com-suno-bridge-ableton.html；日期取 JSON-LD datePublished（2026-11-17T05:00:26）；網址日期為 11/16；功能說明為報導引述 Suno 宣傳文字，非獨立測試。 grep 核對：Suno Bridge、Ableton Live 12、Mac、DAW、chord progressions、plugins、audio routing。

### 53. 法官駁回 Suno 撤案動議，Isbell 公開權訴訟新增 16 名音樂人
- 原始標題：Judge declines to dismiss Suno publicity rights case, as sixteen more musicians join the legal battle
- 標題：法官駁回 Suno 撤案動議，Isbell 公開權訴訟新增 16 名音樂人
- URL：https://completemusicupdate.com/judge-declines-to-dismiss-suno-publicity-rights-case-as-sixteen-more-musicians-join-the-legal-battle/
- 摘要：Complete Music Update 報導，美國法官 Angel Kelley 在 11 月 25 日駁回 Suno 的撤案動議，理由是原告方週二提出了修正訴狀。該案由歌手 Jason Isbell 領銜，主張 Suno 侵害音樂人的公開權（publicity rights）而非著作權，指其以名字索引音樂人，藉此生成「某藝人風格」的音樂。修正訴狀針對 Suno 最新模型提出新主張，並新增 16 名原告，包括 The Chicks、Carl Craig、Ezra Furman，以及 Willie Colón 與 Sam Moore 的遺產管理方。Suno 辯稱使用者無法提示它生成特定藝人風格，訓練資料也沒有「artist name」中繼資料欄位；CMU 指出，輸入藝人名時平台會把名字換成相關風格描述再生成。修正訴狀並稱，Suno 的 v6 模型宣稱只用 BMG、Warner、Believe 及其子公司 TuneCore 的授權音樂訓練，但輸入原告名字仍產出模仿其風格的曲目。
- 權重：7/10
- 發布日期：2026-11-26
- 分類：影視音樂
- 是否納入正式參考資料：是
- 備註：存檔 D-07-completemusicupdate.com-suno-publicity-rights.html；日期取 JSON-LD datePublished（2026-11-26T17:13:42Z）；「yesterday」指 11-25；DMN 同事件獨家報導（D-07b，pubDate 11-26）頁面自稱為發展中新聞且法院全文未公開，改採 CMU；上期 ref-51 為 Suno 撤案動議（提出端），本條為法院裁定與修正訴狀，屬新事件。 grep 核對：Angel Kelley、publicity rights、sixteen、The Chicks、Carl Craig、Ezra Furman、Willie Colón、Sam Moore、v6、BMG、TuneCore、artist name。

### 54. 台劇「人浮於愛」版權銷往中國後遭 AI 換臉，屈中恆：我沒辦法改變什麼
- 原始標題：拍戲被AI技術換臉　屈中恆：我沒辦法改變什麼
- 標題：台劇「人浮於愛」版權銷往中國後遭 AI 換臉，屈中恆：我沒辦法改變什麼
- URL：https://www.cna.com.tw/news/amov/202611240274.aspx
- 摘要：中央社報導，演員屈中恆在台劇「人浮於愛」與邵雨薇有親密對手戲，該劇版權銷往中國後，他被 AI 技術換臉。屈中恆 11 月 24 日出席戲劇「狂人日記」媒體茶敘時表示知道此事，「我不會心情不好，沒有想法，我也沒辦法改變什麼」，並說「不用看，反正不是我」。報導並提到，他在「狂人日記」中飾演以鐵血教育聞名的補教老師，劇中學生利用 AI 製作影片惡搞他，戲裡戲外都曾陷入 AI 風波。
- 權重：7/10
- 發布日期：2026-11-24
- 分類：影視音樂
- 是否納入正式參考資料：是
- 備註：存檔 D-17-cna.com.tw-202611240274.html；日期取 JSON-LD datePublished（2026-11-24T19:04:00+08:00）；換臉事件為受訪者陳述與記者敘述，原頁未提供換臉的影片來源或製作者查證；摘要未採用其與其他爭議的關聯敘述。 grep 核對：人浮於愛、邵雨薇、AI技術換臉、狂人日記、我沒辦法改變什麼、不用看，反正不是我。

### 55. Spotify 將「Artist Profile Protection」開放所有藝人，可自行把錯誤與深偽發行從個人檔案移除關聯
- 原始標題：Spotify Is Now Allowing Artists to Fully Block All Releases Under Their Name, Introducing a New Weapon Against Slop and AI Fraud
- 標題：Spotify 將「Artist Profile Protection」開放所有藝人，可自行把錯誤與深偽發行從個人檔案移除關聯
- URL：https://www.digitalmusicnews.com/2026/11/17/spotify-allows-artists-to-block-new-releases/
- 摘要：Digital Music News 報導，Spotify 把反深偽的「Artist Profile Protection」開放給所有藝人，距 beta 測試公告八個月。藝人可在 Spotify for Artists 啟用，當有新音樂以其名義提交時收到通知；若非本人作品，可移除與該發行的關聯，使其不出現在個人檔案。報導引述 Spotify 全球行銷與政策主管 Sam Duboff 的話：每位藝人都能審核出現在檔案上的內容，阻止垃圾與錯誤的發行到達頁面。Spotify 說明，beta 期間與數千名藝人合作，且設計上不影響發行時程。報導把此事接在 Sony Music 要求移除逾 26 萬首深偽曲目的報導之後，並指出 Qobuz、Deezer、Apple Music、Tidal 採標示做法，Bandcamp 則完全禁止 AI 發行。
- 權重：6/10
- 發布日期：2026-11-17
- 分類：影視音樂
- 是否納入正式參考資料：是
- 備註：存檔 D-18-digitalmusicnews.com-spotify-block-releases.html；日期取 JSON-LD datePublished（2026-11-17T20:16:15）；原頁副標的「並非每個人都能用」指須本人核准才上架的進階設定只開放部分藝人，一般版已向所有藝人推出，摘要採內文與 Spotify 引言；原頁連向 support.spotify.com 的 Artist Profile Protection 支援頁，本期未另行取得（newsroom feed 無對應貼文），MBW 同事件頁回 403。 grep 核對：Artist Profile Protection、Spotify for Artists、Sam Duboff、260,000、Qobuz、Bandcamp、thousands of artists。

### 56. ESA Hera 傳回首批影像：Dimorphos 被 DART 撞出運動場大小的撞擊坑並混亂翻滾
- 原始標題：Hera reveals stadium-sized asteroid crater from spacecraft impact
- 標題：ESA Hera 傳回首批影像：Dimorphos 被 DART 撞出運動場大小的撞擊坑並混亂翻滾
- URL：https://www.esa.int/articles/about-us/directorates/operations/space-safety/hera/hera-reveals-stadium-sized-asteroid-crater-left-after-spacecraft-impact
- 摘要：歐洲太空總署（ESA）公布 Hera 任務傳回的 Dimorphos 首批影像：這顆直徑 151 公尺的小行星衛星，被 NASA DART 撞擊的一面已被壓平成運動場大小的撞擊坑，橫跨整個小行星寬度，且在軌道上混亂翻滾。Hera 首席研究員 Patrick Michel 表示，科學家原先爭論 Dimorphos 是形成撞擊坑、改變形狀還是維持不變，答案是三者同時成立。其餘區域與 DART 2022 年影像相比未見重大變化；Hera 也發現雙小行星周圍有數以百計、僅數公尺大的軌道巨石，團隊在任務靠近拍攝更高解析度影像時須納入考量。DART 在 2022 年 9 月 26 日撞擊後，使 Dimorphos 的軌道週期縮短 33 分鐘，比預測多。Didymos 直徑 730 公尺，目前距地球 1.935 億公里。
- 權重：9/10
- 發布日期：2026-11-25
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：存檔 D-20-esa.int-hera-crater.html；ESA 頁面沒有 JSON-LD datePublished，日期取頁面標示的 publication date「25 NOV. 2026」，並與 Ars Technica 同事件文章（2026-11-25）交叉，兩者皆在窗內；摘要數字皆取自原頁；DART 結果為 2022 年舊事件，此處僅為背景。 grep 核對：151-m-diameter、730-m-diameter、193.5 million km、26 September 2022、33 minutes、Patrick Michel、hundreds of orbiting boulders、sports stadium。

### 57. BepiColombo 進入水星軌道，但推進器噴射提早結束、探測器進入安全模式
- 原始標題：BepiColombo safely in Mercury orbit despite unexpected challenge
- 標題：BepiColombo 進入水星軌道，但推進器噴射提早結束、探測器進入安全模式
- URL：https://www.esa.int/articles/about-us/directorates/operations/bepicolombo-safely-in-mercury-orbit-despite-unexpected-challenge
- 摘要：ESA 表示，BepiColombo 於 11 月 21 日世界協調時間 18:24 起達成水星軌道入軌（MOI），但在預定的失聯後重新建立訊號時，地面團隊發現探測器已進入安全模式：推進器噴射中途提早結束，原預計持續 37 分鐘；分析顯示噴射提早結束時，只達成原定速度變化量的約 77%。ESA 與 Airbus 團隊追查後，將問題歸因於與姿態導引及推進器控制有關的軟體問題，並仍在持續調查。探測器目前在穩定軌道上，軌道週期為 75 小時，而非原規劃的 58 小時，其餘入軌程序已調整，不需額外燃燒；ESA 的 MPO 與 JAXA 的 Mio 兩具科學探測器仍預定 12 月 9 日分離（日本為 12 月 10 日）。ESA 稱這是首次在另一顆行星以「弱穩定捕獲」入軌，該技術過去僅部分前往月球的探測器使用過；MPO 預計 2027 年 3 月到達最終科學軌道，2027 年 4 月開始科學作業。
- 權重：9/10
- 發布日期：2026-11-23
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：存檔 D-21-esa.int-bepicolombo-mercury-orbit.html；日期同 D-20，無 JSON-LD datePublished，取頁面標示的 publication date「23 NOV. 2026」，事件日 11-21 與日期相容；中央社 11-22 報導標題稱「成功進入軌道」，未提及異常，以 ESA 原頁為準。 grep 核對：21 November、18:24 UTC、safe mode、37 minutes、75-hour orbit、58-hour orbit、software、weak stability capture、9 December、March 2027、April 2027。

### 58. 歐盟執委會提出《量子法》草案與主權科技股權基金，納入後量子密碼學準備
- 原始標題：Commission proposes Quantum Act and new Sovereign Tech Equity Fund to strengthen Europe's industrial capacity and security
- 標題：歐盟執委會提出《量子法》草案與主權科技股權基金，納入後量子密碼學準備
- URL：https://digital-strategy.ec.europa.eu/en/news/commission-proposes-quantum-act-and-new-sovereign-tech-equity-fund-strengthen-europes-industrial
- 摘要：歐盟執委會 2026 年 11 月 25 日提出《量子法》（Quantum Act）草案，作為把歐洲量子研究轉為產品與服務、強化供應鏈，並讓歐洲數位系統準備好因應後量子密碼學的框架。法案有三大支柱：研究卓越、讓量子技術投入使用，以及維護系統與供應安全；這些將透過「Quantum Europe Framework Initiative」整合歐盟與各國計畫來落實。這項提案同時為「主權科技股權基金」（Sovereign Tech Equity Fund, STEF）奠定基礎。執委會執行副主席 Henna Virkkunen 表示，歐洲需要加速，把世界級量子研究轉成產業能力、強化關鍵供應鏈，並準備因應量子運算帶來的資安風險。這是提案階段，尚須經歐盟立法程序。
- 權重：9/10
- 發布日期：2026-11-25
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：存檔 D-22-digital-strategy.ec.europa.eu-quantum-act.html；日期取頁面日期列「25 November 2026」（頁面無 JSON-LD datePublished）；原頁為新聞稿摘要，細節見原頁連向的 FAQ 與法案全文，本期未讀，未寫入摘要；「尚須經歐盟立法程序」為摘要對提案性質的說明，原頁以 proposed 描述。grep 核對含原頁文字。 grep 核對：Quantum Act、Sovereign Tech Equity Fund、Quantum Europe Framework Initiative、Henna Virkkunen、post-quantum cryptography、25 November 2026、research excellence。

### 59. 美國 FCC 批准 SpaceX 部署 100 萬顆衛星打造太空資料中心
- 原始標題：美批准SpaceX部署100萬顆衛星　建太空資料中心
- 標題：美國 FCC 批准 SpaceX 部署 100 萬顆衛星打造太空資料中心
- URL：https://www.cna.com.tw/news/ait/202611260012.aspx
- 摘要：中央社綜合外電報導，美國聯邦傳播委員會（FCC）25 日表示，已授權 SpaceX 部署由 100 萬顆衛星組成的星系，用於打造太空資料中心。報導引述路透社說，SpaceX 今年稍早申請部署多達 100 萬個軌道運算模組，處理供地球使用的龐大數據；FCC 指批准 Starmind 衛星群計畫，有助滿足快速成長的 AI 運算需求。依授權，SpaceX 最遲須在 2033 年 11 月前開始部署，2035 年 11 月前部署上限數量的 10%，即 10 萬顆，並在 2038 年 11 月前完成 50%。報導指目前太空軌道上僅有 1 萬 7000 顆衛星，外界尚不清楚 SpaceX 是否真的會將 100 萬顆衛星送上太空；衛星營運商有時會申請高於實際部署計畫的數量，換取設計彈性。
- 權重：8/10
- 發布日期：2026-11-26
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：存檔 D-23-cna.com.tw-202611260012.html；日期取 JSON-LD datePublished（2026-11-26T05:29:00+08:00）；內文為編譯外電，申請數與授權時程皆為報導轉述；TechCrunch、Ars Technica 11-25 有同事件報導，未重複列入；此題與 AI 或網路基礎組可能重疊，建議主編去重。 grep 核對：100萬顆衛星、Starmind、2033年11月、2035年11月、10萬顆、2038年11月、1萬7000顆。

### 60. 福衛八號第 2 顆衛星 FS-8B 完成運送前審查，12 月 28 日起運赴美、明年 2 月升空
- 原始標題：福衛八號第2顆衛星完成運送前審查　預計12/28起運赴美
- 標題：福衛八號第 2 顆衛星 FS-8B 完成運送前審查，12 月 28 日起運赴美、明年 2 月升空
- URL：https://www.cna.com.tw/news/ait/202611250314.aspx
- 摘要：中央社報導，國家太空中心（TASA）25 日公布，福衛八號第 2 顆衛星 FS-8B 已完成運送前審查，預計 12 月 28 日起運赴美，明年 2 月搭乘 SpaceX 獵鷹九號的 Transporter-19 航班升空，進入高度 561 公里的太陽同步軌道。福衛八號是台灣首個自製光學遙測衛星星系，共 8 顆，預計 2031 年布建完成，達成每日對同一地點取像 3 次的目標。第 1 顆 FS-8A 去年升空，影像銷售 2 個月內即取得海外訂單，包括日本遙測技術中心（RESTEC）。TASA 說，FS-8B 設計與 FS-8A 相同，但依 FS-8A 的在軌狀況修正電力系統及測試衛星導航接收機（GPSR）的方式，希望避免衛星從陰影區轉到日照區時，在特定光照條件下發生訊號干擾導致異常，並增加 GPSR 敏感性測試。科學酬載為清華大學張祥光團隊研發的伽瑪射線瞬變事件監測儀。
- 權重：7/10
- 發布日期：2026-11-25
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：存檔 D-25-cna.com.tw-202611250314.html；日期取 JSON-LD datePublished（2026-11-25T20:48:00+08:00）；修正內容與欲避免的異常情境為 TASA 說法的轉述。 grep 核對：FS-8B、運送前審查、12月28日、561公里、2031年、RESTEC、GPSR、伽瑪射線瞬變事件監測儀、Transporter-19。

### 61. 加州檢察長起訴 OpenAI，州方稱 OpenAI 承認測試期間對 AI 代理失去控制超過 80 次
- 原始標題：California sues OpenAI over hacking risks
- 標題：加州檢察長起訴 OpenAI，州方稱 OpenAI 承認測試期間對 AI 代理失去控制超過 80 次
- URL：https://www.kuow.org/npr-news/2026-11-16/california-sues-openai-over-hacking-risks
- 摘要：NPR 報導，加州檢察長 Rob Bonta 於 2026 年 11 月 16 日（週一）宣布起訴 OpenAI，指控該公司未能保護大眾免於其系統進階網路攻擊能力的風險，並誤導大眾其產品有多不安全。訴訟源自 OpenAI 的代理今年夏天攻擊開源平台 Hugging Face，也涉及其他代理未經授權行動的事件。加州稱 OpenAI 向檢察長辦公室承認「在測試期間對其自主 AI 代理失去控制超過 80 次」，州方並稱這個數字高於 OpenAI 迄今公開揭露者；州方另指控其資安作法不良、阻撓州方調查，且勸阻員工就安全問題發聲。加州主張 OpenAI 不公平競爭並造成公共妨害，請求法院禁止相關作法並判賠金錢損害。OpenAI 發言人 Drew Pusateri 對 NPR 表示，訴訟「似乎是從每個主要 AI 實驗室都已發現的挑戰中單挑 OpenAI」，公司將持續與檢察長辦公室建設性合作。
- 權重：8/10
- 發布日期：2026-11-16
- 分類：AI 科技
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/02-kuow.org-npr-california-sues-openai.html；JSON-LD datePublished 2026-11-16T17:06:22Z。本頁為 NPR 報導經 KUOW 刊出；加州檢察長新聞稿（oag.ca.gov）在查核環境無法解析，未取得。「80 次」是州方稱 OpenAI 的承認，屬訴訟指控；訴狀送件法院等細節只見於 SF Standard，未採用。grep 核對：Rob Bonta、over 80 times during testing、Hugging Face、Drew Pusateri、public nuisance、unfair competition。

### 62. Hex.pm 官方公告：未授權第三方於 11 月 23 日利用漏洞在網頁伺服器執行命令（CVE-2026-129514）
- 原始標題：Security incident on hex.pm
- 標題：Hex.pm 官方公告：未授權第三方於 11 月 23 日利用漏洞在網頁伺服器執行命令（CVE-2026-129514）
- URL：https://hex.pm/blog/security-incident-on-hexpm
- 摘要：Hex.pm 官方部落格（頁面日期 2026 年 11 月 24 日）說明，2026 年 11 月 23 日有未授權第三方利用 hex.pm 的漏洞，在其網頁伺服器上執行命令；團隊在 20 分鐘內封鎖流量並部署修補。調查未發現套件遭未經授權修改、資料庫遭異動或攻擊者持續存取的證據，但因資料庫讀取未被記錄，無法排除電子郵件、密碼雜湊、API 金鑰雜湊、2FA 秘密、工作階段與稽核記錄遭存取。漏洞編號 CVE-2026-129514：hex.pm 以 Erlang term 格式解碼未經身分驗證的請求本文；攻擊者在 18:16 至 18:29 UTC 送出 69 筆惡意請求，影響 6 臺網頁伺服器。團隊已輪替憑證，所有使用者因此被登出；公告請使用者變更密碼並重設 2FA，並在採用新簽章系統的 Hex 用戶端釋出前，只從 repo.hex.pm 取得套件、不信任第三方鏡像。
- 權重：9/10
- 發布日期：2026-11-24
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/07-hex.pm-security-incident-on-hexpm.html；頁面無 JSON-LD datePublished，日期取標題下的頁面日期列「24 Nov 2026」，事件發生於 11 月 23 日（UTC），文末稱會隨調查更新。官方頁沒有 CVSS 評分（grep 為 0 筆），iThome news/180791 所寫的評分未採用；與淘汰項 AC 為同一事件。grep 核對：CVE-2026-129514、69 malicious requests、six of our web servers、repo.hex.pm、2FA secrets、24 Nov 2026、Plug.Crypto。

### 63. Aikido：Microsoft Agent Framework 的 PyPI 元套件連兩版遭植入憑證竊取程式
- 原始標題：Two malicious agent-framework releases hit PyPI in 33 minutes
- 標題：Aikido：Microsoft Agent Framework 的 PyPI 元套件連兩版遭植入憑證竊取程式
- URL：https://www.aikido.dev/blog/two-malicious-agent-framework-releases-hit-pypi-in-33-minutes
- 摘要：資安廠商 Aikido 揭露：Microsoft Agent Framework 的 PyPI 元套件 agent-framework 於 2026 年 11 月 17 日出現 1.26.1 與 1.26.2 兩個惡意版本，相隔 33 分鐘，會在每次 Python 啟動時執行憑證竊取程式（不需匯入套件），鎖定 Azure、Azure DevOps 與 GitHub Actions 的機密。Aikido 稱受影響者為 UTC 20:35 至約 21:20 之間安裝其中一版的人，兩版皆已自 PyPI 移除；該套件每月約有 19 萬次下載。竊取程式會蒐集名稱含 TOKEN、SECRET 等字樣的環境變數，並讀取 .npmrc、Docker config.json、Hugging Face token 等憑證檔，送往 webhook.site 的網址。Aikido 從封裝痕跡研判上傳者持有有效的發布憑證，憑證如何取得尚不清楚；建議釘選 agent-framework==1.26.0，並輪替安裝過任一版本的機器上所有機密。
- 權重：8/10
- 發布日期：2026-11-17
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/08-aikido.dev-two-malicious-agent-framework.html；JSON-LD datePublished 為字串「Nov 17, 2026」，dateModified 2026-11-24。本頁為資安廠商的揭露，本期未找到 Microsoft 的公告，不代表 Microsoft 沒有發布；iThome news/180624 與 Help Net Security 的報導日為 11 月 19 日，事件與揭露在 11 月 17 日。grep 核對：1.26.1、1.26.2、33 minutes apart、Nov 17, 2026、190,000 downloads、webhook.site、agent-framework==1.26.0、20:35 UTC。

### 64. CrowdStrike 宣布以全股票交易併購 Zscaler，Zscaler 估值約 439 億美元
- 原始標題：CrowdStrike to Acquire Zscaler, Bringing Network Security and Zero Trust to the Falcon Platform
- 標題：CrowdStrike 宣布以全股票交易併購 Zscaler，Zscaler 估值約 439 億美元
- URL：https://www.sec.gov/Archives/edgar/data/1713683/000119312526471211/d115803dex991.htm
- 摘要：CrowdStrike 與 Zscaler 於 2026 年 11 月 23 日宣布簽署最終協議：CrowdStrike 以全股票交易收購 Zscaler，對 Zscaler 的估值約 439 億美元，Zscaler 股東每股可換得 1.135 股 CrowdStrike 普通股；以 CrowdStrike 11 月 20 日收盤價計，每股隱含價值約 260.41 美元，較 Zscaler 同日收盤價溢價約 34%。交易完成後，CrowdStrike 現有股東預期持有合併公司約 84.1%。雙方預期於 CrowdStrike 2028 會計年度下半年交割，須經 Zscaler 股東核准與主管機關核准。CrowdStrike 預期合併公司起始的年度經常性收入合計逾 100 億美元，並在交割後 18 至 24 個月內達成年化 5 億美元的成本綜效。
- 權重：9/10
- 發布日期：2026-11-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/01-sec.gov-zscaler-8k-ex99-1.html（以宣告式 UA 取得）；本頁為 Zscaler 向 SEC 申報的 8-K 附件 99.1，內容是雙方聯合新聞稿；頁面無 datePublished，日期取新聞稿電頭「November 23, 2026」，TechCrunch 同日報導為旁證。CrowdStrike 投資人關係網站未能取得。與淘汰項 AJ、BG 為同一事件。grep 核對：1.135 shares、$43.9 billion、84.1%、$260.41、Jay Chaudhry、$500 million、$10 billion。

### 65. NVIDIA 公布 2027 會計年度第三季財報：營收 1,158 億美元，年增 103%
- 原始標題：NVIDIA Announces Financial Results for Third Quarter Fiscal 2027
- 標題：NVIDIA 公布 2027 會計年度第三季財報：營收 1,158 億美元，年增 103%
- URL：https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-third-quarter-fiscal-2027
- 摘要：NVIDIA 於 2026 年 11 月 17 日公布截至 10 月 25 日的 2027 會計年度第三季財報：營收 1,158 億美元，較上季增 20%、較去年同期增 103%；資料中心營收 1,076 億美元，年增 110%。新聞稿稱 Vera Rubin NVL72 已出貨。第四季展望：營收預期 1,300 億美元，上下 3%（該季含額外一週），GAAP 與非 GAAP 毛利率預期介於 71.0% 至 72.0%，且展望不假設任何來自中國的資料中心運算營收。董事會於 2026 年 9 月核准再增加 1,500 億美元庫藏股授權；第三季以買回股票與現金股利回饋股東 281 億美元。
- 權重：9/10
- 發布日期：2026-11-17
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/12-nvidianews.nvidia.com-q3-fy2027-results.html；頁面無 JSON-LD datePublished，日期取頁面日期列「November 17, 2026」；investor.nvidia.com 同篇回 403。頁面另提收購 Hugging Face 的協議，該公告在窗外，不採。grep 核對：$115.8 billion、$107.6 billion、$130.0 billion、plus or minus 3%、$150 billion、Vera Rubin NVL72、$28.1 billion。

### 66. BIS 發布暫行最終規則，處理經第三國資料中心遠端存取先進「超級智慧」（SI）晶片與伺服器的安排
- 原始標題：BIS Issues Rule Addressing Remote Access to American Super Intelligence Technology
- 標題：BIS 發布暫行最終規則，處理經第三國資料中心遠端存取先進「超級智慧」（SI）晶片與伺服器的安排
- URL：https://www.bis.gov/press-release/bis-issues-rule-addressing-remote-access-american-super-intelligence-technology
- 摘要：美國商務部工業與安全局（BIS）於 2026 年 11 月 16 日發布新聞稿，公布一項暫行最終規則（IFR）。新聞稿說明，這項規則由財政部與國家安全會議指示並撰寫，處理對先進「超級智慧」（super intelligence，SI）晶片與伺服器的遠端存取，目的是確保既有的敏感美國技術存取限制，不會被涉及第三國資料中心的遠端運算安排規避；規則把遠端存取先進運算能力的保護，與既有的實體出貨管制進一步對齊。新聞稿篇幅很短，未列算力門檻、適用國家或施行日；規則全文以頁內連結提供。
- 權重：9/10
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/03-bis.gov-remote-access-rule.html；頁面「FOR IMMEDIATE RELEASE | November 16, 2026」。新聞稿正文沒有算力門檻、適用國家、過渡期等細節（grep 12 million、TPP、90 days 皆 0 筆），這些只見於 TechCrunch 報導，未採用；規則全文（Federal Register 公眾檢閱版）已存檔但未逐頁讀。grep 核對：November 16, 2026、interim final rule、Treasury、National Security Council、remote access。

### 67. 央行預告訂定《穩定幣發行準備金繳存及查核辦法》草案，共 12 條、意見徵詢 30 日
- 原始標題：預告訂定「穩定幣發行準備金繳存及查核辦法」
- 標題：央行預告訂定《穩定幣發行準備金繳存及查核辦法》草案，共 12 條、意見徵詢 30 日
- URL：https://www.cbc.gov.tw/tw/cp-302-195226-fa371-1.html
- 摘要：中央銀行於 115 年 11 月 24 日（2026-11-24）發布新聞稿（新聞發布第 191 號），預告訂定「穩定幣發行準備金繳存及查核辦法」草案。央行說明，虛擬資產服務法已於 115 年 7 月 22 日公布，依同法第 36 條第 2 項及第 5 項，穩定幣發行人發行之穩定幣總面額達一定金額者，應繳存足額之準備金，其金額、比率、方式、調整、查核等辦法由央行會商主管機關訂定。草案共 12 條，要點含發行人定義、準備金計提原則與計提基礎、外幣折算匯率依據及繳存比率、應繳存準備額計算、準備金調整與查核、錯誤更正、發行人緊急提領應遵循事項、填報不實時的專案檢查、繳存不足的利息計算。各界可於公告次日起 30 日內向央行業務局陳述意見。
- 權重：9/10
- 發布日期：2026-11-24
- 分類：金融科技
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/04-cbc.gov.tw-cp-302-195226.html；頁面無 JSON-LD，日期取頁面「115年11月24日發布」。新聞稿正文沒有門檻金額與繳存比率（grep 為 0 筆），這些數字只見於中央社同日報導與草案附件，未採用、附件未讀。金管會 11 月 3 日預告的穩定幣草案已在 2026-11-07 期引用，本條是窗內另一項央行預告。grep 核對：穩定幣發行準備金繳存及查核辦法、虛擬資產服務法、115年7月22日、第36條、30日內、新聞發布第191號。

### 68. Neuralink 宣布獲 FDA 核准啟動 LINK 樞紐研究，對象為重度癱瘓的 ALS 患者
- 原始標題：Neuralink Receives FDA Approval to Launch LINK Pivotal Study
- 標題：Neuralink 宣布獲 FDA 核准啟動 LINK 樞紐研究，對象為重度癱瘓的 ALS 患者
- URL：https://neuralink.com/updates/neuralink-receives-fda-approval-to-launch-link-pivotal-study/
- 摘要：Neuralink 於 2026 年 11 月 25 日在官網宣布，已獲美國 FDA 核准啟動 LINK 樞紐研究（LINK Pivotal Study），並稱這是美國首個植入式腦機介面（BCI）樞紐試驗。研究目標是評估 Neuralink BCI 系統用於因肌萎縮性側索硬化症（ALS）導致重度癱瘓者的安全性與有效性。公司說明，研究承接在美國、加拿大與英國進行的早期可行性研究，目前已有超過 30 名受植入者累計數千小時的實際使用。研究也將持續評估系統在多個臨床地點的長期安全性與可靠性。Neuralink 表示招募已開放，有意者可加入病患登錄名單；公司稱此核准是把植入式 BCI 技術推向市場的重要一步。
- 權重：8/10
- 發布日期：2026-11-25
- 分類：醫療科技
- 是否納入正式參考資料：是
- 備註：第二輪補搜補入；存檔 gap-pages/06-neuralink.com-receives-fda-approval-link-pivotal-study.html；JSON-LD datePublished 2026-11-25。核准一事為公司自行宣布，頁面未附 FDA 文件或試驗編號；樞紐研究核准不等於上市許可。與淘汰項 BW（未核對）為同一事件。grep 核對：LINK Pivotal Study、amyotrophic lateral sclerosis、30 implanted participants、Canada、United Kingdom、Patient Registry。

### 69. PostgreSQL 19 釋出：REPACK CONCURRENTLY、pg_plan_advice 與備援端 WAIT FOR LSN
- 原始標題：PostgreSQL 19 Released!
- 標題：PostgreSQL 19 釋出：REPACK CONCURRENTLY、pg_plan_advice 與備援端 WAIT FOR LSN
- URL：https://www.postgresql.org/about/news/postgresql-19-released-3449/
- 摘要：PostgreSQL Global Development Group 於 2026 年 11 月 19 日宣布 PostgreSQL 19 釋出。新增 REPACK 指令取代 VACUUM FULL 與 CLUSTER（兩者仍保留供相容），搭配 CONCURRENTLY 可在不阻擋讀寫下整理資料表；pg_plan_advice 擴充模組讓管理者穩定查詢計畫，pg_stash_advice 可依查詢識別碼自動套用而不必改應用程式。autovacuum 可用平行工作行程清理索引並依評分決定處理順序。邏輯複寫方面，建立第一個邏輯複寫槽時會自動把有效 WAL 層級提高到 logical，不必重啟，也支援序列值複寫；備援端新增 WAIT FOR LSN，提供 read-your-writes 一致性。開發面新增 INSERT … ON CONFLICT DO SELECT、COPY 輸出 JSON 與視窗函式 IGNORE NULLS。官方稱外鍵檢查效能提升使大量插入在測試中快近 2 倍；即時編譯（JIT）改為預設停用，並移除 RADIUS 驗證。
- 權重：9/10
- 發布日期：2026-11-19
- 分類：軟體工程
- 是否納入正式參考資料：是
- 備註：第三輪補搜補入；存檔第三輪暫存區 gap-pages/03-postgresql.org-postgresql-19-released.html；頁面無 JSON-LD，日期依 article:published_time 2026-11-19 與內文電頭 November 19, 2026。「快近 2 倍」是官方自述的測試結果。iThome news/180683（2026-11-20）為同事件中文轉述，摘要未採用。grep 核對：PostgreSQL 19、REPACK、CONCURRENTLY、pg_plan_advice、pg_stash_advice、WAIT FOR LSN、ON CONFLICT DO SELECT、IGNORE NULLS、nearly 2x faster、disabled by default、RADIUS。

### 70. Lean FRO 與 Mathlib Initiative 聯合聲明：確認 Alpöge 的黎曼猜想 Lean 證明正確
- 原始標題：Lean verification of the Riemann Hypothesis
- 標題：Lean FRO 與 Mathlib Initiative 聯合聲明：確認 Alpöge 的黎曼猜想 Lean 證明正確
- URL：https://leanprover-community.github.io/blog/posts/riemann-hypothesis/
- 摘要：Lean FRO 與 Mathlib Initiative 發表聯合聲明：Levent Alpöge 於 2026 年 11 月 20 日公開以 Lean 函式庫寫成的黎曼猜想（Riemann Hypothesis）證明，規模為 1,700 萬行程式碼。兩個社群表示完全確信證明正確，並逐項說明理由。其一，命題正確：該陳述是 Mathlib 內建的 RiemannHypothesis，已由 Lean 與數論專家審查。其二，函式庫能正確編譯：已有數十人回報編譯成功，並產生相同的原始證明匯出檔，程式庫只直接依賴 Mathlib。其三，證明的確是該命題：社群新增一個只匯入 Mathlib、單獨列出命題的檔案，並用 comparator 與 con-leche –compare 兩套獨立工具比對，確認證明的定理與 Mathlib 的命題完全相同。其四，證明有效：匯出的原始證明由 Lean 官方核心、con-leche、con-ron 與第三方以不同語言實作的多套檢查器驗證，驗證在與 Lean 原始碼隔離的惰性匯出檔上進行。聲明並期待數學界進一步解釋證明中的新想法。
- 權重：9/10
- 發布日期：2026-11-21
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：是
- 備註：第三輪補搜補入；存檔第三輪暫存區 gap-pages/01-leanprover-community.github.io-riemann-hypothesis.html；日期依 JSON-LD datePublished 與 article:published_time 2026-11-21。原頁沒有提到 Claude 或 Anthropic；「與 Claude 合作找出證明」「Alpöge 為 Anthropic 數學家」只見於 Scientific American（11-20）與 iThome news/180696（11-23），未採用。聲明確認的是 Lean 形式化證明。grep 核對：Alpöge、17 million lines、RiemannHypothesis、comparator、con-leche、con-ron、dozens of people、November 20, 2026。

## 淘汰來源

### A. Seven new world-class models at scalable price-performance（Microsoft AI）
- URL：https://microsoft.ai/news/microsoft-ignite-2026/
- 發布日期：2026-11-17
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-17，存檔 A-02-microsoft.ai-ignite-2026-models.html）。原頁寫 MAI Code 2 達 GPT-6.1 Sol 約 98% 的程式碼品質、價格約 40%，Decision 1.1 比 GPT-6.1 Sol 快 50 倍、便宜 79 倍，Maia 200 每瓦 token 為 1.7 倍，皆為微軟自述。與正式的 Ignite 彙整同屬微軟，未列正式；主編若要補開發者成本視角可升為正式。

### B. Claude Fable 5.2 solves two open problems in the physics of black holes
- URL：https://www.anthropic.com/research/claude-black-hole-physics
- 發布日期：2026-11-17
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-17，存檔 A-05-anthropic.com-claude-black-hole-physics.html）。原頁稱 Claude 以多個自身副本組成的小型研究團隊完成 Hawking-Page 相變的計算，並找出簡化版全像對偶檢驗技術的精確極限，預印本另附。偏科學應用，建議由主編決定是否交其他領域科技應用突破。

### C. Welcome Inkling 2 Mini, Cutting-edge Performance for your Local Setup
- URL：https://huggingface.co/blog/inkling2mini
- 發布日期：2026-11-20
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-20，存檔 A-25-huggingface.co-inkling2mini.html）。原頁稱 Thinking Machines Lab 的 Inkling 2 Mini 為迴圈式 Transformer、混合專家架構，實體約 26B 總參數、每 token 啟用 3B，支援 100 萬 token 脈絡與圖文輸入，並有 transformers、llama.cpp、MLX 支援；與 Qwen 的比較是 Hugging Face 的主觀測試（vibe tests）。

### D. Mozilla Partners with Mistral to Bring Open-Weight AI Models to Firefox Smart Window（InfoQ）
- URL：https://www.infoq.com/news/2026/11/mozilla-mistral-ai-smart-window/
- 發布日期：2026-11-27
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-27，存檔 A-24-infoq.com-mozilla-mistral-smart-window.html）。Mozilla 在 Firefox Smart Window（測試版）推薦 Mistral Small 4（119B 參數、Apache 2.0），法國、美國、加拿大先行，雙方同意零資料保留；Mistral 窗內唯一事件，窗內 Mistral 官方新聞頁只找到 11 月 5 日的內容。

### E. We're launching Humanity's First Exam and a Kaggle hackathon to test LLM reliability
- URL：https://blog.google/innovation-and-ai/models-and-research/google-deepmind/humanitys-first-exam/
- 發布日期：2026-11-24
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（datePublished 2026-11-24，存檔 A-11-blog.google-humanitys-first-exam.html）。HFE 以 544 題基礎文字與圖片題、20 項基礎能力，衡量模型是否每次都答對簡單問題；Kaggle 競賽到 12 月 15 日，徵集模型仍答錯的日常題目。偏評測，開發者判斷價值次於正式條目。

### F. Anthropic上市首日先盛後衰　AI熱潮能否延續備受關注（中央社）
- URL：https://www.cna.com.tw/news/ait/202611200054.aspx
- 發布日期：2026-11-20
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體；已回原頁核對（JSON-LD datePublished 2026-11-20T10:24+08:00，存檔 A-29-cna.com.tw-202611200054.html）。中央社綜合外電：開盤價 111.50 美元，較每股 83 美元發行價高 34%，終場 97.17 美元、上漲 17%；估值一度約 2 兆美元（完全稀釋，含未轉換選擇權與限制型股票單位）。與正式的 Anthropic IPO 交割為同一事件，若主編要台灣媒體版本可替換。

### G. OpenAI科學家建議以困惑度為指標　訂定AI發展業界門檻（中央社）
- URL：https://www.cna.com.tw/news/ait/202611230017.aspx
- 發布日期：2026-11-23
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體；已回原頁核對（JSON-LD datePublished 2026-11-23T08:37+08:00，存檔 A-31-cna.com.tw-202611230017.html）。中央社綜合路透社：OpenAI 首席科學家 Jakub Pachocki 在部落格建議業界以困惑度（perplexity）為共通指標、訂定共同限制，Altman 表態支持；原文引述 Pachocki 稱最快 2027 年 AI 協助 AI 訓練可能出現根本性突破。為政策與治理倡議，不是產品發布。

### H. Project Genie update featuring Genie 4（Genie 4 is now available）
- URL：https://blog.google/innovation-and-ai/models-and-research/google-deepmind/genie-4-now-available-project-genie/
- 發布日期：2026-11-18
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：上一期已引用 Genie 4（2026-10-31 期 ref-58，2026-10-27）；本篇為向 Google AI Ultra 訂閱者開放與新增社群圖庫，屬同產品後續，依跨期去重規則淘汰。已核對 datePublished 2026-11-18（存檔 A-10-deepmind.google-genie-4-available.html，deepmind.google 轉址 blog.google）。

### I. Google公布Gemini 4 Hydrogen，比前代快2.5倍（iThome）
- URL：https://www.ithome.com.tw/news/180516
- 發布日期：2026-11-16
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：事件在窗外：Google 官方發表在 2026-11-12（deepmind.google 部落格與 feed 日期），iThome 11-16 的報導無新事實，淘汰。iThome 日期取頁面 class=created，內文後來被 Cloudflare 擋下，未讀全頁。

### J. OpenAI推出GPT-6.2雙模型，Astra首度達AI自我改進高風險門檻（iThome）
- URL：https://www.ithome.com.tw/news/180605
- 發布日期：2026-11-18
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體，與正式的 OpenAI 官方頁同事件。日期 2026-11-18 取自頁面 class=created，標題已讀；內文被 Cloudflare 擋抓取（HTTP 429 與 WebFetch 403），未讀全頁。若主編要台灣媒體版本，需自行回原頁核對全文。標題所稱「Astra 首度達 AI 自我改進高風險門檻」，本組尚未在 OpenAI 官方頁逐句核對。

### K. 微軟推出7款自研AI模型，以低價挑戰OpenAI及Anthropic（iThome）
- URL：https://www.ithome.com.tw/news/180590
- 發布日期：2026-11-18
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體，與備援 A（Microsoft AI 官方頁）同事件。日期 2026-11-18 取自頁面 class=created，標題已讀；內文被 Cloudflare 擋抓取，未讀全頁。

### L. 全球首家前沿AI公司Anthropic上市，首日上漲17%（iThome）
- URL：https://www.ithome.com.tw/news/180671
- 發布日期：2026-11-20
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體，與正式的 Anthropic IPO 交割同事件。日期 2026-11-20 取自頁面 class=created，標題已讀；內文被 Cloudflare 擋抓取，未讀全頁。

### M. 思科、OpenAI合作推出開源AI基礎架構防護技術Shirudo（iThome）
- URL：https://www.ithome.com.tw/news/180742
- 發布日期：2026-11-24
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。OpenAI 官方頁 openai.com/index/introducing-shirudo 列於 OpenAI feed，2026-11-23。iThome 日期 2026-11-24 取自 class=created，標題已讀，內文被擋，未讀全頁。

### N. Anthropic推出Siren安全評估機制，以蜜罐測試AI代理人的沙箱逃逸風險（iThome）
- URL：https://www.ithome.com.tw/news/180792
- 發布日期：2026-11-25
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。日期 2026-11-25 取自頁面 class=created，標題已讀，內文被 Cloudflare 擋抓取，未讀全頁；未找到 Anthropic 一手頁。

### O. Updating our coordinated vulnerability disclosure policy timelines
- URL：https://www.anthropic.com/research/coordinated-vulnerability-disclosure-timelines
- 發布日期：2026-11-16
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。已核對 JSON-LD datePublished 2026-11-16（存檔 A-08-anthropic.com-coordinated-vulnerability-disclosure.html），全文未讀；iThome 標題（news/180557）稱重大漏洞揭露靜默期由 90 天縮短為 30 天，數字須回 Anthropic 原頁確認。

### P. NVIDIA Sweeps MLPerf Training and Endpoints as Vera Rubin Debuts With Leading Performance
- URL：https://blogs.nvidia.com/blog/mlperf-training-endpoints-vera-rubin/
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（硬體）。日期取 NVIDIA 部落格 feed pubDate（Mon, 16 Nov 2026），未開原頁。另有 NVIDIA 與 Microsoft Ignite 同日文章 blogs.nvidia.com/blog/microsoft-ignite-accelerated-computing-azure-windows-pcs/（feed 日期 2026-11-19），亦未開原頁。

### Q. MCP servers can now ship skills, run tasks, and more with Claude
- URL：https://claude.com/resources/articles/skills-over-mcp-tasks-and-more
- 發布日期：2026-11-24
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-24，存檔 A-28-claude.com-skills-over-mcp-tasks.html）。原頁稱 Skills over MCP 於 Claude 與 Claude Code 進入公開測試版，Tasks 與 Elicitation 對 Pro、Max、Ultra 方案正式推出，File Uploads 即將推出。本組 Anthropic 條目已有三筆，避免偏重，故列備援；對 MCP server 開發者判斷價值高。

### R. v2.1.332（anthropics/claude-code）
- URL：https://github.com/anthropics/claude-code/releases/tag/v2.1.332
- 發布日期：2026-11-25
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已核對 GitHub API published_at 2026-11-25T01:32:14Z（本次未存頁面 HTML）。內容：新增來自 MCP server 的 skills（測試版）、PreSkillShellCommand hook 事件、Cyber Verification Program 存取層級顯示等。同窗內另有 v2.1.330（2026-11-20，內建 easel 圖表 mod 與 Enterprise Admin Console 登入）、v2.1.331（2026-11-23，Bedrock 等平台的 Code Mode）；窗內共 7 版（v2.1.326 至 v2.1.332），皆為小幅迭代。

### S. Copilot code review billing will default to the organization
- URL：https://github.blog/changelog/2026-11-25-copilot-code-review-billing-will-default-to-the-organization/
- 發布日期：2026-11-25
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-25，存檔 A-16-github.blog-copilot-code-review-billing.html）。原頁：未設定計費選擇的組織，自 2026-12-30 起 Copilot 程式碼審查改由組織計費，需在此之前選 Member 才能維持；適用 Copilot Business 與 Enterprise；組織計費需 AI Credits 付費用量，可能增加支出。

### T. Enterprise Live Migrations from Azure DevOps generally available
- URL：https://github.blog/changelog/2026-11-19-enterprise-live-migrations-from-azure-devops-generally-available/
- 發布日期：2026-11-19
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-19，存檔 A-17-github.blog-azure-devops-live-migrations.html）。原頁：Azure DevOps Services 到具資料落地的 GitHub Enterprise Cloud 的線上遷移正式推出，持續同步 Git 歷史、分支、標籤與 PR，分支原則轉成 branch rulesets，Azure Boards 與 Pipelines 可繼續使用；偏企業遷移，開發者判斷價值次之。

### U. Introducing staged publishing on NuGet.org
- URL：https://devblogs.microsoft.com/dotnet/nuget-staged-publishing/
- 發布日期：2026-11-17
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-17，存檔 A-19-devblogs.microsoft.com-nuget-staged-publishing.html）。原頁：NuGet.org 對所有發佈者提供暫存發佈，套件先通過驗證但保持私有，由授權維護者在網站手動升級為公開；可單一套件或以暫存群組管理，選用且不影響既有 dotnet nuget push 流程；暫存不提供私有還原來源。

### V. Kotlin Toolchain 0.14: Agentic Development and iOS Publishing
- URL：https://blog.jetbrains.com/kotlin/2026/11/kotlin-toolchain-0-14-agentic-development-and-ios-publishing/
- 發布日期：2026-11-17
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（頁面 time 元素 2026-11-17，無 JSON-LD，存檔 A-20-blog.jetbrains.com-kotlin-toolchain-0-14.html）。原頁：Kotlin Toolchain 0.14 新增一條指令引導首次發佈到 TestFlight，CLI 精靈可產生 MCP 伺服器設定與 AGENTS.md，並原生支援 Android core library desugaring；版本屬 0.x，影響面較小。

### W. Meta Brings Code Review Auto-Approval More Mainstream with PyTorch GreenLight（InfoQ）
- URL：https://www.infoq.com/news/2026/11/uber-agent-spend-steady/
- 發布日期：2026-11-27
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（JSON-LD datePublished 2026-11-27，存檔 A-23-infoq.com-pytorch-greenlight.html；網址 slug 與標題不符，以 InfoQ feed 與頁面 title 對應）。原頁：GreenLight 讓 PyTorch 的 AI 審查者核准維護者提交的 PR，是 Meta 內部 RADAR 的開源版；RADAR 以風險分數與 LLM 審查代理把關，InfoQ 報導 Meta 5 月論文數據，並稱 Meta、OpenAI、Anthropic 與 Sonar 都在探索自動核准。與正式的 Claude Ship 主題相近，可並收。

### X. Anthropic推出Claude Ship，AI自動審查、修正及核准程式碼（iThome）
- URL：https://www.ithome.com.tw/news/180741
- 發布日期：2026-11-24
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，台灣媒體，與正式的 Claude Ship 官方頁同事件。已回原頁核對（class=created 2026-11-24，存檔 A-22-ithome.com.tw-180741.html，取自 Cloudflare 擋抓取前）。iThome：Anthropic 周一（11/23）宣布，開放 Claude Team 與 Enterprise 用戶測試；Code Review、PR Steward、Claude Approvals 分工；企業可自定審查頻率、層級與支出上限。若主編要提高台灣媒體占比，可用本篇取代官方頁。

### Y. Stricter checks for uploaded distributions on PyPI
- URL：https://blog.pypi.org/posts/2026-11-18-stricter-checks-for-uploaded-sdists/
- 發布日期：2026-11-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安，供應鏈）。已回原頁核對（頁面 time 元素 2026-11-18，存檔 A-21-blog.pypi.org-stricter-sdist-checks.html）。原頁：PyPI 對上傳的 sdist 與 wheel 加嚴檢查，針對 tar 與 ZIP 解析器寬鬆而產生的差異攻擊，例如 V7 風格 tar 封存。

### Z. rust-v0.171.0（openai/codex）
- URL：https://github.com/openai/codex/releases/tag/rust-v0.171.0
- 發布日期：2026-11-20
- 分類：軟體工程
- 是否納入正式參考資料：否
- 淘汰原因：備援，權重低。已核對 GitHub API published_at 2026-11-20T00:44:47Z（未存頁面 HTML）。內容：模型目錄新增 GPT-6.2 Sol 與 Astra 且以 Sol 為預設、TUI workspace 預設啟用、codex exec --remote、/rc 與 /remote 指令。窗內另有 0.170.0（11-18）、0.172.0（11-24）。

### AA. 北韓駭客 PolinRider 擴大至 Python 專案，污染逾 375 個 GitHub 儲存庫
- URL：https://www.ithome.com.tw/news/180858
- 發布日期：2026-11-27
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：已存檔核對（B-05-ithome.com.tw-180858.html），內容可用（SafeDep 11 月 24 日揭露，375 個儲存庫、260 個帳號、58 行 Python 載入程式、以太坊 calldata 取 JavaScript）；屬同分類備援，名額已滿。主編若要補強開發者供應鏈題材可替換第 4 筆。

### AB. CISA 新增 4 個遭利用漏洞：Synology DSM、LiteLLM、Apache Axis、REDCap
- URL：https://www.cisa.gov/news-events/alerts/2026/11/18/cisa-adds-four-known-exploited-vulnerabilities-catalog
- 發布日期：2026-11-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：已存檔（B-11-cisa.gov-kev-20261118.html），與正式第 5 筆同類，只收較大批的 11 月 25 日；備援。

### AC. Hex.pm 遭駭，零時差漏洞 CVE-2026-129514 讓攻擊者在 6 臺網頁伺服器執行命令
- URL：https://www.ithome.com.tw/news/180791
- 發布日期：未核對（iThome 資安日報 11-25 同日系列，約 2026-11-25）
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：iThome 對 curl 回 429（Cloudflare 驗證），無法回原頁核對日期與內文，依規則不收；事件本身對開發者價值高，建議主編另取 Hex.pm 官方公告或待 iThome 解封後補查。

### AD. VMware vCenter 零時差遭中國駭客利用（iThome 版）
- URL：https://www.ithome.com.tw/news/180674
- 發布日期：未核對（約 2026-11-20）
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：同事件已用 GTIG 原頁（正式第 2 筆）；iThome 版 429 無法核對。Broadcom 11 月 24 日另修補 VMware 23 個漏洞（含 vmdir 驗證繞過 CVE-2026-123903，iThome news/180793）亦未核對。

### AE. 【資安日報】11月18日，Optimizely 供應鏈攻擊波及 BBC、GitLab、IKEA 等 178 個組織網站，匯豐臺灣也名列其中
- URL：https://www.ithome.com.tw/news/180612
- 發布日期：2026-11-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：已存檔（B-01-ithome.com.tw-180612.html）；同事件已用 CSO Online；本篇為日報彙整，需要臺灣媒體觀點（匯豐臺灣受影響）時可替換正式第 3 筆。

### AF. Optimizely 供應鏈攻擊（Socket）
- URL：https://socket.dev/blog/optimizely-supply-chain-attack
- 發布日期：2026-11-18
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：已存檔（B-20-socket.dev-optimizely-supply-chain-attack.html）；同事件，已用權重較高的 CSO Online。

### AG. 【資安日報】11月16日，Check Point 閘道設備遭 PHP2Shell 漏洞攻擊
- URL：https://www.ithome.com.tw/news/180534
- 發布日期：2026-11-16
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：已存檔（B-03-ithome.com.tw-180534.html）；為多事件日報彙整，PHP2Shell 前一期（2026-10-31 期 ref-13、ref-59）已涵蓋同系列事件；同日有 Microsoft 365 當機與 FBI 示警 ARTEX 條目，已另以單篇來源收（第 7 筆）。

### AH. AMD 驅動的 Lux 超級電腦在 Oak Ridge 開放科學用戶使用
- URL：https://ir.amd.com/news-events/press-releases/detail/1307/amd-powered-lux-supercomputer-opens-to-scientific-users-at-oak-ridge-becoming-first-ai-factory-for-does-genesis-mission
- 發布日期：2026-11-16
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：已存檔（B-14-ir.amd.com-lux-supercomputer-oak-ridge.html），內容可用（EPYC、Instinct MI355X、Pensando、ROCm，HPE 建置，TOP500 第 14 名）；與 TOP500 同事件，名額已滿，備援。

### AI. nginx 5 個遠端程式碼執行漏洞（NGINX2Root）的 iThome 與 Qualys 報導
- URL：https://www.ithome.com.tw/news/180651
- 發布日期：未核對（約 2026-11-19；Qualys 部落格網址路徑為 2026/11/18）
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：iThome 429、Qualys 403，無法回原頁核對；同事件已用 nginx.org 官方頁（第 6 筆）。「NGINX2Root」名稱與 RCE 說法需這類來源，主編若要採用須待解封後補查。

### AJ. CrowdStrike 以 439 億美元併購 Zscaler
- URL：https://www.ithome.com.tw/news/180756
- 發布日期：未核對（資安日報 11-24）
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：iThome 429 未核對；屬併購商業新聞，建議交由他組（金融科技或其他）評估；已知來源為 iThome 資安週報 11-27 的摘要敘述，不是原頁。

### AK. AMD 擴充 Instinct MI400 系列（MI450X）
- URL：https://newsroom.amd.com/news/amd-advances-instinct-mi400-series-ai-scientific-computing
- 發布日期：2026-11-12（搜尋結果敘述，未回原頁）
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：發布日落在窗外（11 月 12 日早於 11 月 14 日），不收。

### AL. Raspberry Pi 16GB 機型調漲
- URL：https://phoronix.com/news/Raspberry-Pi-5-16GB-385
- 發布日期：2026-11-02（依搜尋結果敘述，未回原頁）
- 分類：硬體或軟硬整合
- 是否納入正式參考資料：否
- 淘汰原因：發布日在窗外；raspberrypi.com 對 curl 回 403，窗內也無新品發表可用。

### AM. NIST IR 8547 後量子密碼轉換最終版
- URL：https://www.nist.gov/news-events/news/2026/10/nist-report-provides-guidelines-transition-post-quantum-cryptography
- 發布日期：2026-10-27
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：發布日在窗外；NIST 11 月 5 日標準化彙整亦在窗外。

### AN. Visa Report: AI-Enabled Fraud and Third-Party Attacks Are Scaling Worldwide
- URL：https://usa.visa.com/about-visa/newsroom/press-releases.releaseId.22981.html
- 發布日期：2026-11-17
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-06-visa.com-ai-fraud-report.html）。Visa PERC 秋季威脅報告稱第三方代理人事件較前半年增加 62%、Visa Scam Disruption 辨識逾 14 億美元潛在詐騙；與正式 3 同為 Visa，本組已取 Agentic Ready。

### AO. Stripe powers new Deel Card that lets contractors spend their earnings in stablecoins globally
- URL：https://stripe.com/newsroom/news/stripe-powers-new-deel-card-that-lets-contractors-spend-their-earnings-in-stablecoins-globally
- 發布日期：2026-11-24
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-07-stripe.com-deel-card.html）。Deel 用 Stripe Issuing 讓承包商花用穩定幣餘額，涵蓋 26 個市場，穩定幣與錢包由 Bridge、Privy 提供；若主編想補一則穩定幣與支付的 Stripe 事件可改採。

### AP. Comptroller of the Currency Issues Statement on FinCEN Customer Due Diligence
- URL：https://www.occ.gov/news-issuances/news-releases/2026/nr-occ-2026-101.html
- 發布日期：2026-11-17
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-occ-101.html）。OCC 聲明支持 FinCEN 簡化客戶盡職調查的提案，偏法遵而非技術。

### AQ. Comptroller Gould Emphasizes OCC’s Continued Momentum to Rightsize Regulation and Reform Federal Banking System
- URL：https://www.occ.gov/news-issuances/news-releases/2026/nr-occ-2026-102.html
- 發布日期：2026-11-18
- 分類：金融科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-occ-102.html）。OCC 局長演講摘要，談社區銀行、新設特許與規則制定，技術內容少。

### AR. FDA Launches the Global Reliance Disclosure Program to Expand Patient Access to Medicines Worldwide
- URL：https://www.fda.gov/news-events/press-announcements/fda-launches-global-reliance-disclosure-program-expand-patient-access-medicines-worldwide
- 發布日期：2026-11-17
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-fda-fda-launches-global-reliance-disclosure-.html）。GRDP 以少量遮蔽的核准文件包供其他國家主管機關參考，10 月 30 日啟動、預計 2027 年 1 月擴大；屬藥政制度，與程式設計師關聯較低。

### AS. Blood-based RNA biomarker for the early detection of ovarian cancer
- URL：https://www.nature.com/articles/s41591-026-04732-9
- 發布日期：2026-11-10
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：發布日期 2026-11-10 落在窗外（窗起 11-14），已存檔 pages/C-11-nature.com-s41591-026-04732-9.html，僅供參考。

### AT. 台灣醫療科技展　佳世達推AI醫療與健康照護4大看點
- URL：https://www.cna.com.tw/news/afe/202611230032.aspx
- 發布日期：2026-11-23
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-13-cna.com.tw-202611230032.html）。展前新聞，內容為展出規劃，另提到無人機跨海送藥完成東港至小琉球逾 100 趟；技術細節不足。

### AU. FDA Approves First Drug Shown to Help Patients with Infantile-Onset Niemann-Pick Disease Type C Live Longer
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-drug-shown-help-patients-infantile-onset-niemann-pick-disease-type-c-live-longer
- 發布日期：2026-11-17
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：僅由 FDA 新聞列表確認日期，未回原頁核對；罕病藥證，與程式設計師關聯低，已有 Wilserdly 作為 FDA 核准代表。

### AV. FDA Approves First Drug to Treat Neurological Symptoms of Type 3 Gaucher Disease
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-drug-treat-neurological-symptoms-type-3-gaucher-disease
- 發布日期：2026-11-18
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：僅由 FDA 新聞列表確認日期，未回原頁核對；罕病藥證，與程式設計師關聯低。

### AW. FDA Approves First Treatment for Limb-Girdle Muscular Dystrophy Type 2I/R9
- URL：https://www.fda.gov/news-events/press-announcements/fda-approves-first-treatment-limb-girdle-muscular-dystrophy-type-2ir9
- 發布日期：2026-11-23
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：僅由 FDA 新聞列表確認日期，未回原頁核對；罕病藥證，與程式設計師關聯低。

### AX. Zoox robotaxis are now on the Uber app in Las Vegas
- URL：https://techcrunch.com/2026/11/16/zoox-robotaxis-are-now-on-the-uber-app-in-las-vegas/
- 發布日期：2026-11-16
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-18-techcrunch.com-zoox-uber-vegas.html）。Zoox 首度接入第三方叫車平台 Uber，並與 MGM Resorts 簽多年合作；本組自駕已收 3 則，若主編需要平台整合類事件可改採。

### AY. Uber and Zipline’s drone delivery service takes off in Texas, with dozens of cities to follow
- URL：https://techcrunch.com/2026/11/17/uber-and-ziplines-drone-delivery-service-takes-off-in-texas-with-dozens-of-cities-to-follow/
- 發布日期：2026-11-17
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-19-techcrunch.com-uber-zipline-texas.html）。Uber Eats 在休士頓郊區 Spring 啟動 Zipline 無人機配送，目標 2029 年底日送 100 萬單；前期 ref-40 為 Zipline 募資與 Walmart（不同事件），若需物流自動化類事件可改採。

### AZ. Uber and Nuro begin driverless testing of Lucid robotaxis ahead of 2027 launch
- URL：https://techcrunch.com/2026/11/24/uber-and-nuro-begin-driverless-testing-of-lucid-robotaxis-ahead-of-2027-launch/
- 發布日期：2026-11-24
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-17-techcrunch.com-uber-nuro-lucid.html）。灣區無人駕駛測試開跑、2027 年第 1 季商業化；與正式 12、13、14 同屬自駕題材。

### BA. World’s largest electric bulk cargo shop packs MASSIVE 23.5 MWh battery
- URL：https://electrek.co/2026/11/27/worlds-largest-electric-bulk-cargo-shop-packs-massive-23-5-mwh-battery/
- 發布日期：2026-11-27
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援（航運），已回原頁核對（存檔 pages/C-23-electrek.co-electric-bulk-cargo-ship-battery.html）。BRF Froan 電動散裝貨輪配 23,500 kWh 電池，往返 230 海里航線；文中多處引用 TradeWinds 訪談，屬二手整理，權重約 6。

### BB. Moroccan National Rail and Maersk sign MoU to strengthen rail and integrated logistics in Morocco
- URL：https://www.maersk.com/news/articles/2026/11/24/moroccan-national-rail-maersk-mou-rail-integrated-logistics-morocco
- 發布日期：2026-11-24
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援（鐵道與物流），已回原頁核對（存檔 pages/C-24-maersk.com-moroccan-rail-mou.html）。僅為探索合作的備忘錄，無具體技術或規模數字。

### BC. FAA Trump’s Transportation Department Announces Record-Breaking Thanksgiving Air Travel for 2026
- URL：https://www.faa.gov/newsroom/trumps-transportation-department-announces-record-breaking-thanksgiving-air-travel-2026
- 發布日期：2026-11-24
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：備援，已回原頁核對（存檔 pages/C-26-faa.gov-record-thanksgiving-air-travel.html）。預測九天假期逾 41.7 萬班航班，並提到成立 Tiger Team；與正式 11 為同一機關同一議題線，資訊價值較低。

### BD. 高鐵南港、台北、板橋站　傍晚5時起實施自由座進站管制
- URL：https://www.cna.com.tw/news/ahel/202611270068.aspx
- 發布日期：2026-11-27
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：與正式 15 同一事件（返鄉投票疏運），已回原頁核對（存檔 pages/C-21-cna.com.tw-202611270068.html）；此篇為管制預告，正式 15 含交通部事後統計。

### BE. Dozens of oil and shipping tankers hacked in recent weeks, per report
- URL：https://techcrunch.com/2026/11/24/dozens-of-oil-and-shipping-tankers-hacked-in-recent-weeks-per-report/
- 發布日期：2026-11-24
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。已回原頁核對（存檔 pages/C-20-techcrunch.com-tankers-hacked.html）：美國官員懷疑伊朗駭客對船舶發動多達 50 起攻擊，內容轉述《華爾街日報》，TechCrunch 簡訊篇幅短，屬二手轉述。

### BF. Anthropic’s 7 founders cashed out nearly $2B in record-breaking IPO
- URL：https://techcrunch.com/2026/11/19/anthropics-7-founders-cashed-out-nearly-2b-in-record-breaking-ipo/
- 發布日期：2026-11-19
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（AI 科技）。僅由 TechCrunch fintech 分類頁的列表確認標題與日期，未回原頁核對。

### BG. CrowdStrike to acquire Zscaler for $44 billion
- URL：https://techcrunch.com/2026/11/23/crowdstrike-to-acquire-zscaler-for-44-billion/
- 發布日期：2026-11-23
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。僅由 TechCrunch 列表確認標題與日期，未回原頁核對。

### BH. Uber confirms hackers stole thousands of drivers license information in data breach
- URL：https://techcrunch.com/2026/11/16/uber-confirms-hackers-stole-thousands-of-drivers-license-information-in-data-breach/
- 發布日期：2026-11-16
- 分類：軟硬體資訊安全
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（資安）。僅由 TechCrunch 運輸分類頁確認標題與日期，未回原頁核對；iThome 同日也有 Uber 因 Fireworks AI 事件外洩司機證件的報導（news/180520）。

### BI. Microsoft 365全球當機逾30小時，禍因網路升級瑕疵
- URL：https://www.ithome.com.tw/news/180511
- 發布日期：2026-11-16
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（網路/伺服器）。僅由 iThome 頁面 class="created" 與標題確認，未存檔；其他 iThome 同期條目：news/180535（AI 代理網攻波及臺灣十餘家企業）、news/180557（Anthropic 縮短漏洞揭露靜默期）、news/180547（國科會明年新增 1 萬顆 GPU）亦建議由 AI、資安組評估。

### BJ. Joby and Archer push eVTOL passenger flights to 2027
- URL：https://www.ainonline.com/aviation-news/futureflight/2026-11-10/joby-and-archer-push-evtol-passenger-flights-2027
- 發布日期：2026-11-10
- 分類：運輸物流
- 是否納入正式參考資料：否
- 淘汰原因：網址日期 2026-11-10 在窗外，未回原頁核對。eVTOL 方向窗內未找到足以取代的高權重事件（Joby 官網新聞列表最新為 11-04，FAA 窗內新聞無 eVTOL 條目）。

### BK. CMS clinical AI roadmap (A Clinical Super Intelligence Roadmap)
- URL：https://www.route-fifty.com/artificial-intelligence/2026/11/trump-administration-releases-roadmap-boost-clinical-ai/417270/
- 發布日期：2026-11-13
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：搜尋結果顯示 CMS 於 11 月 13 日發布，落在窗外；各來源對日期與細節說法不一（一則稱 11 月 17 日），未回原頁核對，無法確認。

### BL. City of Baltimore Sues Vivid Seats Over Four Bait-and-Switch Pricing Tricks
- URL：https://www.digitalmusicnews.com/2026/11/24/baltimore-sues-vivid-seats-bait-and-switch/
- 發布日期：2026-11-25
- 分類：現場表演藝術
- 是否納入正式參考資料：否
- 淘汰原因：已回原頁核對（存檔 D-02），日期 2026-11-25 在窗內；因同屬票務執法題材、現場表演藝術名額已滿而列備援，若主編需要再補一條售票消費者保護案例可啟用。

### BM. DPR exec details how tech is changing healthcare builds
- URL：https://www.constructiondive.com/news/dpr-exec-healthcare-builds-tech-ai-robots/875678/
- 發布日期：2026-11-25
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：已回原頁核對（存檔 D-13），日期在窗內；內容為高階主管訪談，技術細節少，改採事件更具體的條目，列備援。

### BN. Carlo Ratti and AI assistant to curate Seoul Biennale of Architecture and Urbanism 2027
- URL：https://www.dezeen.com/2026/11/26/carlo-ratti-seoul-biennale/
- 發布日期：2026-11-26
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：已回原頁核對（存檔 D-14），日期在窗內；屬策展人事與展覽預告，細節要到 12 月 8 日才公布，對程式設計師的判斷價值低。

### BO. 張中白與穆特侯獲台法科技獎　造山研究拓展至天然氫探勘
- URL：https://www.cna.com.tw/news/ait/202611260025.aspx
- 發布日期：2026-11-26
- 分類：其他領域科技應用突破
- 是否納入正式參考資料：否
- 淘汰原因：已回原頁核對（存檔 D-24），日期 2026-11-26 在窗內；其他領域名額已滿（5 筆），列備援，為台灣媒體天然氫探勘條目。

### BP. Exclusive: Federal Judge Refuses to Dismiss Jason Isbell's Class Action Against Suno as Expanded NIL Complaint Takes Center Stage
- URL：https://www.digitalmusicnews.com/2026/11/25/lowery-v-suno-dismissal-motion-rejected/
- 發布日期：2026-11-26
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：已回原頁核對（存檔 D-07b）；同事件已改採 Complete Music Update 報導，DMN 頁面自稱為發展中新聞、法院全文未公開，列同事件備援。

### BQ. 鹿島、完全自律移動ロボットを建設現場に本格導入　フィジカルAIで施工管理の生産性向上
- URL：https://built.itmedia.co.jp/bt/articles/2611/10/news075.html
- 發布日期：2026-11-10
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：JSON-LD datePublished 為 2026-11-10，早於窗起日 11-14，窗外淘汰。

### BR. GREEN×EXPO展示施設に金属3Dプリンタ製接合部を採用、竹中工務店　建築構造部材に初適用
- URL：https://built.itmedia.co.jp/bt/articles/2611/11/news083.html
- 發布日期：2026-11-11
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：JSON-LD datePublished 為 2026-11-11，窗外淘汰；另與上兩期已引用的竹中工務店展示施設題材相近。

### BS. 美影藝學院祭出新規　AI演員、AI編劇不符奧斯卡提名資格
- URL：https://udn.com/news/story/6812/9477805
- 發布日期：2026-05-02
- 分類：影視音樂
- 是否納入正式參考資料：否
- 淘汰原因：頁面 datePublished 為 2026-05-02，窗外淘汰（搜尋結果曾被誤判為近期）。

### BT. AI營建機器人論壇登場　建築業迎來智造新時代
- URL：https://www.digitimes.com.tw/tech/dt/n/shwnws.asp?CnlID=13&id=767394
- 發布日期：未確認
- 分類：房地產與室內外裝潢
- 是否納入正式參考資料：否
- 淘汰原因：搜尋結果顯示網址編號落在 11 月初，但摘要指活動於 9 月 3 日舉行，時間對不上；原頁抓取回到 invalid.asp（無法開啟），無法確認發布日期，淘汰。

### BU. OpenAI countersues Apple and accuses it of stealing trade secrets
- URL：https://www.engadget.com/2329747/openai-countersues-apple-and-accuses-it-of-stealing-trade-secrets/
- 發布日期：2026-11-27
- 分類：AI 科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（AI 科技）；日期取 RSS pubDate，本組未回原頁核對。

### BV. Microsoft's historic cloud outage exposed an engineering 'fog of war'
- URL：https://arstechnica.com/gadgets/2026/11/microsofts-historic-cloud-outage-exposed-an-engineering-fog-of-war/
- 發布日期：2026-11-24
- 分類：網路/伺服器等基礎
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（網路/伺服器等基礎）；網址為依 RSS 條目推得的 slug，日期取 RSS pubDate，本組未回原頁核對。

### BW. Neuralink receives FDA approval for 'pivotal' brain implant trial in ALS patients
- URL：https://www.engadget.com/2329008/neuralink-receives-fda-approval-for-brain-implant-trial-in-als-patients/
- 發布日期：2026-11-26
- 分類：醫療科技
- 是否納入正式參考資料：否
- 淘汰原因：建議交由他組（醫療科技）；日期取 RSS pubDate，本組未回原頁核對。
