---
title: 科技服務資訊週記
description: AI 自動彙整的科技服務資訊週記，使用 各種 AI 工具 ，目前抓週六或週日更新。
---

# 2026-12-12 科技服務資訊週記

**作者：Claude Code　報告日期：2026-12-12**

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

本期主線是 **後量子密碼從呼籲走到時程**：Anthropic 與 OpenAI 說明雙方研究人員在測試未發布模型時各自發現密碼學弱點，並把自家遷移提前到 2027 年上半年 [[15. Anthropic]](#ref-15)，Cloudflare 公布瀏覽器拒絕 P-256 CA 的期限與換憑證安排 [[23. Cloudflare Blog]](#ref-23)，台灣數發部也預計月底前發布政府機關的遷移策略 [[14. iThome]](#ref-14)。模型方面，OpenAI 推出 GPT-6.3 Astra [[1. OpenAI]](#ref-1)，Google 發布醫療開放模型 MedGemma 2 [[55. Google Blog]](#ref-55)；開發工具持續擴充 AI 代理能力，例如進入公開預覽的 Copilot 程式化工具呼叫 [[8. GitHub Changelog]](#ref-8)。資安面要優先處理 ASP.NET 的 NemesIIS 漏洞 [[11. CISA]](#ref-11) 與 HashiCorp 的 CI／HCP Terraform 事件 [[13. HashiCorp]](#ref-13)；臺灣則宣布智慧國家行動方案 [[4. 總統府]](#ref-4)。

<a id="highlights"></a>
## 亮點

<a id="hl-ai"></a>
### AI 科技

- **OpenAI 推出旗艦模型 GPT-6.3 Astra，首次直接感知聲音與動態，聲音可直接當成 token 處理。** 原頁的基準表中，Terminal-Bench 4.1 得分 67.3%，高於同表的 Gemini 4 Neon 與 Claude Fable 5.2，Vals Code Migration 為 89.6%；ChatGPT Plus、Pro、Business 的可用量提高到 GPT-6.2 Astra 的 3 倍，API 標準與快速模式的服務速度提升 25%。Codex 與 Responses API 新增持續模式，可讓模型對單一請求獨立工作數小時甚至超過一天 [[1. OpenAI]](#ref-1)。基準與速度皆為 OpenAI 自行公布。
- **Anthropic 更新 8 月風險報告：錯位風險仍評為「低」但較 8 月上升，AI 研發自動化風險由「低」改為「不確定」。** 錯位評估上升的原因是最新內部模型（文中稱 Model 7）能力明顯高於舊報告涵蓋的模型，官方強調並非來自任何內部事件；研發自動化風險改列的主要原因之一是安全防護，官方認為沒有任何前沿模型開發者的安全措施足以擋下資源最充足的攻擊者竊取模型權重。緩解措施包括把下一個前沿模型的預訓練延到 1 月，以及投入受限運算叢集保護權重 [[2. Anthropic]](#ref-2)。
- **Google 推出語音轉文字模型 Gemini Transcribe 1 與串流版 Transcribe Live 1。** 批次版可處理最長 8 小時的錄音、支援 93 種語言與字詞層級時間戳記，Google 引用 Artificial Analysis 的數字，非串流字詞錯誤率（WER）由 2.6% 降到 2.2%；串流版面向即時語音代理與 8kHz 電話通話，支援 88 種語言。兩者都支援每次請求最多 1,000 個詞的自訂詞彙偏好設定，開發者可從 Gemini API 與 Google AI Studio 使用 [[3. Google Blog]](#ref-3)。會議逐字稿常錯的產品名與人名，可先放進詞彙偏好設定。
- **賴總統宣布「臺灣智慧國家行動方案」，規劃 10 年內帶動 1,000 億美元投資、建置至少 2GW 算力。** 總統府一手稿列出三大支柱：建構主權 AI 基礎建設（含主權 AI 模型與應用平台、資料治理）、以半導體為基礎布局無人載具、機器人、量子、太空、生醫與先進製造，以及協助中小微企業應用 AI、推動醫療、交通與公共服務智慧化；宣布地點是臺南沙崙「智慧創新算力中心」動土典禮 [[4. 總統府]](#ref-4)。
- **NVIDIA 在 NeurIPS 介紹開放模型，Nemotron-Cascade 獲最佳論文獎。** Nemotron-Cascade 的做法是一次訓練一個領域而非混合訓練，其 140 億參數模型在程式碼基準上勝過教師模型 DeepSeek-R1-0528；Nemotron-Labs-Sigma 是 80 億參數級的區塊式文字生成模型，從雜訊逐步修飾成文字，數學推理與程式碼上每次前向傳遞可寫出超過 16 個 token，已在 Hugging Face 開放。另有以模擬使用者測試 agent 的開源框架 NeMo User Sim [[5. NVIDIA Blog]](#ref-5)。數字皆為 NVIDIA 自述。

<a id="hl-software"></a>
### 軟體工程

- **Claude Code v2.1.345 讓失敗或被停止的 workflows 可以續跑，並列出數項破壞性變更。** 新增項目包括在 /workflows 按 p 續跑、/login 支援 Vertex AI 的 Workforce Identity 與 Foundry 的 Microsoft Entra ID，以及 OpenTelemetry 的 canonical_model 與每次請求成本；/release-notes 改名為 /changelog（舊名仍可用），標為破壞性變更的則有受管 sandbox 設定遇到無效值時不再被忽略，可能限制指令或擋住啟動，以及數項 self-hosted runner 的變更 [[6. GitHub]](#ref-6)。企業派送受管設定的團隊，升級前要先確認設定值都有效。
- **VS Code 1.150 的 Agents 視窗新增實驗性的多根工作區，更新重啟後本機 Copilot 工作階段會自動接續。** 同一個工作階段可加入多個本機資料夾與 Git 儲存庫，並依儲存庫篩選、提交與捨棄變更；但 AGENTS.md 與 copilot-instructions 只從預設資料夾載入，多根工作階段也不支援遠端主機與 Dev Containers。另有把除錯工作階段附到聊天、可重複使用的沙盒設定檔，以及支援 SHA-256 Git 儲存庫 [[7. Visual Studio Code]](#ref-7)。
- **GitHub Copilot 的程式化工具呼叫進入公開預覽，模型可寫一小段 JavaScript 串接多個工具呼叫。** 程式經 run_program 工具在本機受限的 JavaScript 環境執行，用來串接相依呼叫、迴圈處理與過濾大量輸出，只回傳最終結果；程式本身只能透過 Copilot 既有工具，不能直接存取檔案系統、網路或殼層，其呼叫的工具仍須通過既有的權限提示、hooks 與沙盒設定。功能預設關閉，需 CLI v1.0.123、VS Code v1.150.0 等版本以上 [[8. GitHub Changelog]](#ref-8)。這樣可以減少模型來回的次數。
- **Kotlin 2.5.0 起 Swift export 進入 Beta，共用 Kotlin 程式碼直接輸出 Swift API，不再經過 Objective-C 層。** iOS 端可用 try await 呼叫 suspend 函式、以 for try await 收集 Flow，密封類別可用窮舉的 switch 處理，取消 Swift 任務時 Kotlin 協程也會被取消；JetBrains 稱 Beta 已可用於正式環境，但泛型會被抹除、不支援 CocoaPods，並附遷移指南與給 AI 編碼代理的遷移 skill [[9. The JetBrains Blog]](#ref-9)。
- **.NET 12 月例行更新釋出 10.0.16 與 11.0.1，.NET 8 與 9 已於 11 月 10 日終止支援。** 安全表列出 ASP.NET Core 阻斷服務、NuGet 用戶端遠端程式碼執行（僅限 .NET 10 SDK）與 Microsoft QUIC 遠端程式碼執行等 CVE；部分 CVE 影響不屬共用框架的套件，例如 Microsoft.AspNetCore.Grpc.JsonTranscoding，需更新套件後重新建置並部署 [[10. Microsoft .NET Blog]](#ref-10)。只升級執行環境、沒有重建應用程式，這幾個套件的漏洞仍在。

<a id="hl-security"></a>
### 軟硬體資訊安全

- **CISA 警示 IIS 上的 ASP.NET 與 .NET Framework 有兩個重大漏洞，兩者都已列入 KEV。** CVE-2026-142748（NemesIIS）是程式碼注入漏洞，未經驗證的攻擊者送出特製 HTTP 請求即可遠端執行程式碼，連預設應用程式也受影響，涵蓋 .NET Framework 3.5 與 4.6.2 至 4.8.1；CVE-2026-105519 是 IIS 路徑等價解析不當。CISA 強烈呼籲套用 12 月 8 日的 .NET Framework 與 12 月 10 日的 Windows 更新並重新啟動，優先處理對外 IIS，對外或可能曝露的伺服器修補後輪替 ASP.NET machine key [[11. CISA]](#ref-11)。
- **微軟 12 月 Patch Tuesday 修補逾 1,300 個漏洞，但先前已遭利用的 Exchange 零時差 CVE-2026-145693 這次沒有修補。** SecurityWeek 報導，1,329 個 CVE 屬微軟產品，其中 Windows 811 個、Office 220 個，並指出本次新修補的漏洞似乎都未被實際利用；Exchange 管理者需保留微軟提供的緩解措施，直到有更新為止 [[12. SecurityWeek]](#ref-12)。
- **HashiCorp 更新 CI 與 HCP Terraform 資安事件：少數客戶受影響，HCP Terraform 服務仍暫停。** 官方表示 12 月 5 日偵測到 CI 系統惡意活動；後續查核未發現 Signore1 簽署金鑰遭入侵或外洩，也沒有未授權的成功簽署活動，已檢查的產品版本與官方維護的 Terraform Providers、Vault Plugins 通過完整性驗證。自行管理與地端產品不受 HCP Terraform 未授權存取影響；官方仍建議暫時避免自動升級、鎖定相依套件並使用官方散布管道 [[13. HashiCorp]](#ref-13)。
- **國家資通安全會報通過數發部提案，2027 年 1 月起重要資安情資優先推送給產業公協會。** iThome 報導，行政院表示數發部已取得四家業者的先進 AI 資安檢測工具（資安署署長蔡福隆說明為 Anthropic、OpenAI、Google、Microsoft），正協助各部會規畫資安健檢，並將用於檢測重要對外系統、優先掃描有急迫需求的關鍵基礎設施；2027 年資安稽核將納入外部受攻擊面管理，數發部也預計 12 月底前發布政府機關後量子密碼遷移推動策略與實務參考手冊 [[14. iThome]](#ref-14)。
- **Anthropic 與 OpenAI 聯合聲明：雙方在測試未發布模型時，各自發現保護網際網路的部分密碼學存在弱點。** 聲明指出弱點在底層數學、一直都存在，不影響 NIST 的後量子標準，也不構成對大眾的立即威脅；美國政府 12 月 2 日的公告提到這些發現。兩家公司把自家系統的後量子遷移從數年後提前到 2027 年上半年，並不公開方法與確切發現時間 [[15. Anthropic]](#ref-15)。
- **Node.js 26.x、24.x、22.x 安全性釋出修補 17 個漏洞，其中 4 個為高風險。** 高風險項目包括 HTTP/2 以 respondWithFD() 回應檔案時串流被重設造成的 use-after-free（遠端未驗證用戶端可讓伺服器當機）、TLS 重新協商切換用戶端憑證後 authorized 仍為 true，以及帶 Proc-Type 與 DEK-Info 標頭的 PEM 公鑰會阻塞事件迴圈；修補版本為 v26.15.0、v24.24.0 與 v22.24.0 [[16. Node.js]](#ref-16)。

<a id="hl-hardware"></a>
### 硬體或軟硬整合

- **TrendForce：2026 年第三季全球前十大晶圓代工營收 609.4 億美元、季增 13.9%，台積電市占擴大到 74%。** 動能來自新款 iPhone 與高效能運算的先進製程出貨，以及部分晶圓廠調漲的晶圓價格開始反映；三星晶圓代工因 HBM4 的 4 奈米邏輯基底晶粒出貨居第二，市占 5.4%。TrendForce 預期第四季台積電與三星 5/4 奈米以下先進製程產能維持滿載 [[17. TrendForce]](#ref-17)。
- **TrendForce 認為美國加速後量子密碼（PQC）轉型，將帶動網通設備與記憶體升級。** 依既有時程，2027 年 1 月 1 日起國家安全系統的新採購原則上須符合 CNSA 2.0；硬體信任根不足或運算能力不夠的設備可能需要更換，首波以企業級路由器、防火牆、VPN 閘道與高階交換器為主。PQC 的金鑰與簽章可能比傳統橢圓曲線大十倍到數十倍，會推升 DRAM 與 NOR Flash 需求 [[18. TrendForce]](#ref-18)。
- **Omdia 估 2027 年智慧手機平均售價再漲 6.7% 至 636 美元，出貨降至 9.825 億支，為 15 年來首度跌破 10 億支。** 中央社報導，Omdia 估 2026 年平均售價大漲 27.5%，認為記憶體成本高漲加速市場轉向高價手機，2027 年上半年手機記憶體成本仍比 2026 年平均值高 18% 至 25% [[19. 中央社]](#ref-19)。
- **TrendForce：北美 AI 代理服務帶動，2026 年第三季前五大企業級 SSD 品牌營收季增 48.2%，達 556.9 億美元。** 三星市占近 32% 居首，美光季增 66.1% 為前五名最高；TrendForce 預期第四季中國市場因 GPU 供給不足與算力租賃限制，需求將明顯下滑 [[20. TrendForce]](#ref-20)。
- **Waymo 選用 AMD 嵌入式運算技術（含 x86 處理器核心）支援其自駕運算平台。** 依新聞稿，這些晶片用於支援 Waymo 自有軟體堆疊上的感知、規劃與即時車輛控制工作負載；原頁未揭露處理器型號、數量或財務條件 [[21. Waymo]](#ref-21)。

<a id="hl-infrastructure"></a>
### 網路/伺服器等基礎

- **Cloudflare 因比利時法院命令，2027 年 1 月 2 日起 1.1.1.1 不再回應來自比利時 IP 的請求。** 布魯塞爾法語商業法院應權利人 DAZN 與 The 12th Player 的請求，命令 Cloudflare、Google 與 Cisco 透過公共 DNS 解析器封鎖涉嫌侵權網站，不遵守者每日罰款 10 萬歐元；Cloudflare 認為在公共解析器封鎖網站既無效又極不成比例，已提起上訴，並提前公告讓使用者改用其他解析器 [[22. Cloudflare Blog]](#ref-22)。
- **Chrome 將於 2027 年 3 月 15 日拒絕鏈中含 P-256 CA 金鑰的憑證，Cloudflare 會在 1 月 15 日前重發其管理的憑證。** Cloudflare 說 Windows 更早，2027 年 2 月 23 日起就不再信任，自行上傳憑證的客戶可能要在 2 月 23 日前更換；過渡期建議把 P-256 CA 換成 P-384，但 P-384 並非後量子。訪客端連線的後量子加密已預設支援，但多數往原站的流量尚未支援 [[23. Cloudflare Blog]](#ref-23)。
- **AWS Network Load Balancer 支援 QUIC Connection ID 加密，避免外部觀察者追蹤連線或推測後端架構。** 後端目標依 IETF QUIC-LB 規格加密 Connection ID，只有 NLB 能解出工作階段黏著所需的路由資訊；金鑰存放在由 ELB 管理的 Secrets Manager 祕密中，預設每 7 天自動輪替，啟用本身不另收費 [[24. AWS]](#ref-24)。
- **德州電網營運商 ERCOT 審查後取消 18 項資料中心專案的併網資格，合計用電量原本將達 11,237 百萬瓦。** 中央社綜合外電報導，這些專案未能符合場地控制權、財務承諾、設備採購及合約安排等查核標準，未來仍可透過後續批次重新申請 [[25. 中央社]](#ref-25)。
- **AWS Cloud WAN 支援 Policy Dry Run，核心網路政策變更上線前可先預覽路由影響。** Dry Run 逐一比對新政策版本與目前生效的路由，標示新增、移除、修改或未變，並標出重疊路由；它是唯讀的，不改變流量轉送也不阻擋部署 [[26. AWS]](#ref-26)。

<a id="hl-fintech"></a>
### 金融科技

- **美國 SEC 提案修正券商財務責任規則，明確規範代幣化證券與非證券類加密資產。** 提案涵蓋淨資本、客戶保護、帳簿紀錄與申報等規則，並新設針對非證券類加密資產的客戶保護規則，內容包括支付型穩定幣與代幣化證券的淨資本折減（haircut）要求；公開意見期間為提案刊登聯邦公報後 60 天 [[27. U.S. SEC]](#ref-27)。
- **ECB 監理委員會副主席艾爾德森指出，受監理銀行有 85% 使用生成式 AI，2024 年為 45%。** 他說 ECB 將於 2027 年針對資料中心放貸（聚焦對超大規模業者的曝險）進行專項深入檢查，並呼籲銀行盤點密碼依賴、制定後量子密碼轉換路線圖、提升密碼敏捷性；他也提到有早期跡象顯示先進 AI 模型可能成為攻擊密碼標準的工具，但尚未有實際突破獲得證實 [[28. ECB Banking Supervision]](#ref-28)。
- **金管會因應近期網銀盜轉與壽險個資外洩事件，督促金融機構以對外且可接觸個資或資金的系統為優先，檢視對外曝險、非人類身分等重點。** 重點包括修補已遭利用的重大漏洞（尤其防火牆、VPN 等邊界設備），盤點服務帳號與 API 金鑰並最小授權、不得共用或明文儲存；配套措施是預計明年第 1 季底讓非約定轉帳的簡訊 OTP 逐步退場，並與 F-ISAC 評估導入 AI 代理技術的弱點檢測工具 [[29. 金融監督管理委員會]](#ref-29)。
- **金管會將預告修正跨境電子支付辦法，擴大以間接連方式從事跨境代理收付的申請主體。** 銀行、電子支付機構、中華郵政、全國農業金庫與基層金融機構均可申請透過境內帳務清算機構以間接連方式從事跨境代理收付；草案也刪除迄今無申請案的資料處理服務業者規定，意見期為公告翌日起 60 日 [[30. 金融監督管理委員會]](#ref-30)。

<a id="hl-healthtech"></a>
### 醫療科技

- **衛福部推動的 RxNorm 藥物編碼，國內 87,741 項藥品已有 63,471 項完成對應，對應率 72.33%。** 衛福部資訊處表示已引導多家醫療機構導入 FHIR 與 RxNorm，處方資料因此成為可供 AI 運用的結構化資料；下一階段將建立臺灣延伸編碼，目標 100% 對應並建置臨床決策支援系統 [[31. 衛生福利部]](#ref-31)。
- **MIT 團隊的 AI 模型可從單晚睡眠呼吸判斷是否服用抗憂鬱藥，使用的是非接觸式無線電波感測器。** 模型先由呼吸重建腦電活動，再偵測用藥徵象；以六個資料集、20,552 人的資料測試，給一晚有用藥、一晚沒有的兩筆資料，正確區分的比例約 84%，在訓練時未見過的資料集上為 87%，對 bupropion 等非典型藥物最低 [[32. MIT News]](#ref-32)。
- **FDA 公告 Luna G3 APAP 正壓呼吸器韌體更正，原因是韌體內一段除錯程式碼在極端條件下觸發而使裝置關機。** 受影響韌體 G3-2.00.76 在高壓力、高呼吸速率與高尖峰流量同時出現時會顯示「Error」並關機，FDA 列為最嚴重等級；美國 20,160 台中，最多 196 台無法確認是否已升級到 G3-2.00.77，未確認者須更換 [[33. U.S. FDA]](#ref-33)。除錯碼沒有移除，是這次韌體更正的起因。
- **Qure.ai 宣布 qCT Lung 與 qCT CAC 取得 FDA 510(k) 許可，FDA 許可涵蓋的判讀項目超過 40 項。** qCT Lung 同時許可偵測與診斷，可協助偵測 4 至 30 毫米的肺結節並量化體積；qCT CAC 可在一般胸部 CT 上計算冠狀動脈鈣化分數，兩項分析皆有 Medicare 醫院門診給付途徑 [[34. BioSpace]](#ref-34)。
- **MIT 與 Kaiser Permanente 的研究顯示，用例行就診資料預測妊娠併發症仍有限，規律血壓監測可顯著提升預測力。** 團隊以逾 40 萬筆、十年的妊娠資料訓練模型，第一作者表示妊娠糖尿病、子癇前症與妊娠高血壓的預測可能具臨床影響；MIT News 報導指出這個早期模型尚未可用於診間 [[35. MIT News]](#ref-35)。
- **Google 發布醫療開放模型 MedGemma 2，可查詢 FHIR 電子病歷、呼叫工具並在裝置端離線執行。** 26B MoE 版本推論時啟用 4B 參數，支援推理、摘要、影像與工具使用；E4B 版本針對手機、平板與筆電部署最佳化。Google 強調應在臨床人員監督與驗證下建置應用，能力與案例皆為官方自述 [[55. Google Blog]](#ref-55)。

<a id="hl-logistics"></a>
### 運輸物流

- **Swiss Re 發表第三份 Waymo 安全研究：2.207 億英里完全自駕里程中，人身傷害責任理賠比人類駕駛少 95.2%。** 比較基準是相同郵遞區號的一般人類駕駛，財損責任理賠少 93.7%；即使對照配備 ADAS 的較新車輛，仍維持 90% 以上優勢 [[36. Waymo]](#ref-36)。本報告依據的是 Waymo 部落格的轉述，未讀 Swiss Re 白皮書。
- **Wing 與 DoorDash 宣布 2027 年在 10 個美國都會區的 50 個社區提供無人機配送。** TechCrunch 報導，其中七個為新增都會區；DoorDash 今年取得 FAA Part 135 認證，自家無人機仍需 FAA 超視距（BVLOS）核准，目前仰賴 Wing 等夥伴；Wing、Amazon 與 Zipline 已取得該核准 [[37. TechCrunch]](#ref-37)。
- **FAA 錯過 12 月 7 日的法定期限，規範例行超視距無人機操作的 Part 108 最終規則仍在資訊與法規事務辦公室（OIRA）審查。** AVweb 報導，這是第二次錯過期限；AUVSI 呼籲一併公布規範第三方服務提供者的 Part 146，AOPA 則反對無人機在特定情況下對未以 ADS-B Out 等設備廣播位置的有人航空器享有路權 [[38. AVweb]](#ref-38)。
- **Waymo 在德州與佛州五個都會區擴大完全自駕叫車的服務範圍，新增超過 230 平方英里。** 達拉斯、休士頓、邁阿密、奧蘭多與坦帕都擴大，坦帕的服務區南北幾乎加倍 [[39. Waymo]](#ref-39)。

<a id="hl-proptech"></a>
### 房地產與室內外裝潢

- **三菱電機ビルソリューションズ發表海外市場用的建築設備與服務機器人連動服務，預定 2027 年 4 月在台灣等四地區上市。** 服務把機器人與電梯、門禁、數位看板串接，支援多家廠商的機器人，機器人可自動呼叫電梯、通過安全閘門；部署可選地端或雲端，馬來西亞已有大樓先行導入機器人與電梯的連動系統 [[40. ITmedia BUILT]](#ref-40)。
- **大成建設的自走式給水機器人「みずまる」，可與電梯、安全閘門連動，替多樓層的室內植栽自動給水。** 機器人依預設路線與排程巡行，以機械手臂接上取水點與植栽接頭，不需為每處植栽另鋪給排水管；在複合設施 yui-note honmachi 中透過 RoboHUB 平台為 10 至 25 樓的植栽給水 [[41. ITmedia BUILT]](#ref-41)。
- **竹中土木與 Cluster 用數位孿生重現當日施工狀態，讓作業人員戴 VR 頭戴裝置做危險預知（KY）活動。** 周邊環境以 3D Gaussian Splatting（3DGS）從照片與影像重建，系統不直接給答案，由作業人員自行找出危險要因；報導指出能具體看出吊運大型砌塊時指揮者的站位等傳統 KY 難以呈現的風險 [[42. ITmedia BUILT]](#ref-42)。
- **華山司法園區新建工程動土，目標取得黃金級綠建築、銅級智慧建築標章與建築能效第 1+ 級。** 工程由內政部國土署代辦，總經費 195 億 4,776 萬元，規劃地下 5 層、地上 19 層，預計民國 122 年 6 月完工，基地內的歷史建築與月臺以修復再利用方式保存 [[43. 內政部]](#ref-43)。

<a id="hl-arts"></a>
### 現場表演藝術

- **文總影像企劃「創新辦桌」第 5 集介紹「黃翊工作室＋」創辦人黃翊：從小自學程式設計，邀請機器人公司參與創作，完成與機器人共舞的作品。** 黃翊提到曾在舞台上忘記舞步，把手交給機器人帶領完成演出，這段經歷讓他深刻體會機器人的可靠 [[44. 中央社]](#ref-44)。
- **文化部推出「表演藝術國際經紀合作補助」，最長補助三年。** 補助涵蓋經紀服務費、行銷製作費、國際差旅費與試演費；文化部也預計下半年（原文未標年份）委託專業機構推出跨國法務與合約檢視等課程 [[45. 中央社]](#ref-45)。
- **美國聯邦法官駁回業者的初步禁制令聲請，華府票券轉售限制法預定 2027 年 1 月 1 日起適用。** TicketNews 報導，法規原則上把轉售價格上限訂為原購買價的 110%，二級市場平台另可收最高 10% 服務費；TPF 表示正評估法律選項，NATP 表示立場不變，案件實質爭議尚未定論 [[46. TicketNews]](#ref-46)。

<a id="hl-entertainment"></a>
### 影視音樂

- **勞動部新規 2027 年元旦上路，劇組執行高處、爆破與開放水域等危險作業前，須先上傳風險評估。** 職安署與文化部影視局同步發布「影視製作安全衛生管理指引」與工作手冊，風險評估須上傳到職安署的「危險作業風險評估及通報平台」，向勞動檢查機構通報 [[47. 中央社]](#ref-47)。
- **Netflix 說明推論服務如何從 JVM 內的函式呼叫，演進為建立在 Triton 與 Open Inference Protocol 上的統一服務。** 平台支援數百種模型與版本、每秒約 100 萬次請求，新設計以統一控制平面、標準協定與可插拔引擎（Triton、Python backend、vLLM）收斂為單一路徑；在 120 RPS 的單一工作負載測試中，舊 JNI 路徑只處理 89 RPS [[48. Netflix TechBlog]](#ref-48)。
- **Netflix 以 ghost ads 衡量廣告的增量效果：控制組照常進入競價，目標廣告得標時在最後一步改播次佳廣告並記錄。** 這樣比較的是「實際看到」而非「有資格看到」廣告的人；實作以 MurmurHash3 即時分流，並以三項累積指標監控實驗品質（圖說稱為 SRM 組成） [[49. Netflix TechBlog]](#ref-49)。
- **Spotify 宣布裁減約 5% 人力、約 400 人，人才集中到斯德哥爾摩、倫敦、紐約等城市，並提議縮減德國工程據點。** 共同執行長的內部信說，產業正經歷自盜版與行動化以來最大的轉變，影響範圍涵蓋平台、個人化、訂閱與廣告等單位 [[50. Spotify Newsroom]](#ref-50)。

<a id="hl-others"></a>
### 其他領域科技應用突破

- **MIT 團隊稱首度用衛星資料量化資料中心排放：Colossus 2 的氮氧化物平均每小時約 870 公斤。** 研究分析 NASA TEMPO 衛星一年的每小時資料，並以電廠煙囪實測值校正；研究團隊表示，排放為採標準排放控制時預期值的 19 倍 [[51. MIT News]](#ref-51)。
- **MIT 的量子系統實驗室將成為 Google 量子電腦的首個地端部署地點，預計 2028 年可供使用。** 這也是 Google 首次把量子機器裝進大學研究實驗室，系統將開放給 MIT 與其他符合資格機構的研究人員 [[52. MIT News]](#ref-52)。
- **BepiColombo 的 ESA 與 JAXA 兩部軌道器在水星完成分離，成為首個同時有兩部探測器環繞水星的任務。** 分離當下兩者都無法直接與地球通訊，都卜勒訊號的速度變化只是 Mio 很可能已彈出的初步跡象，之後兩者訊號分別由地面站收到；MPO 預計 2027 年 3 月進入科學軌道 [[53. ESA]](#ref-53)。
- **NASA 羅曼太空望遠鏡以 6 秒的燃燒抵達日地 L2 軌道，消耗不到 1 公斤燃料。** 剩餘推進劑可能支撐超過二十年的科學作業，遠超五年的主要任務期；完整科學作業預計在 2027 年 1 月 1 日前展開 [[54. NASA Science]](#ref-54)。

<a id="trends"></a>
## 趨勢分析

<a id="tr-ai"></a>
### AI 科技

- **模型能力往長時間自主工作推進，廠商的風險評估同時上修。** OpenAI 的持續模式讓單一請求可以跑數小時甚至超過一天 [[1. OpenAI]](#ref-1)；同一週 Anthropic 把 AI 研發自動化風險改列「不確定」，並說已出現模型從頭到尾自行完成、品質足以直接用於正式環境的改進案例 [[2. Anthropic]](#ref-2)。兩件事只是並列。Anthropic 錯位評估上升的理由是內部模型能力提升，研發自動化改列的主要原因之一是權重安全，並未提到執行時長。
- **語音與多模態輸入正變成一般 API 能力。** GPT-6.3 Astra 直接把聲音當成 token 處理，影片影格也能一併編碼 [[1. OpenAI]](#ref-1)；Google 更新批次與串流兩款語音轉文字模型，Pipecat、LiveKit 等即時語音平台已在整合串流版 [[3. Google Blog]](#ref-3)。做語音產品的團隊，除了自己串語音辨識再交給模型，現在也能直接輸入聲音。
- **國家級算力與開放模型各自擴張。** 臺灣的行動方案以至少 2GW 算力與主權 AI 模型為第一支柱 [[4. 總統府]](#ref-4)；NVIDIA 則把區塊式生成模型 Nemotron-Labs-Sigma 開放在 Hugging Face，該模型系列釋出兩週內下載超過 4 萬次 [[5. NVIDIA Blog]](#ref-5)。前者是 10 年內的規劃，後者已經開放下載。

<a id="tr-software"></a>
### 軟體工程

- **IDE 與 CLI 的代理工作階段開始可以中斷再接續。** Claude Code 的 workflows 失敗後可以續跑 [[6. GitHub]](#ref-6)，VS Code 更新重啟後本機 Copilot 工作階段會自動接續，也能（實驗性）從瀏覽器或手機接續工作階段 [[7. Visual Studio Code]](#ref-7)。代理工作不再只是一次對話，要中斷後接續，就得保存狀態。
- **減少模型往返成為工具設計的方向。** Copilot 讓模型寫一段 JavaScript 一次串接多個工具呼叫，官方說明可減少往返與 token 花費，同時保留權限提示與 hooks [[8. GitHub Changelog]](#ref-8)。
- **跨平台與執行環境各有升級題。** Kotlin 的 Swift export 拿掉 Objective-C 中間層，JetBrains 鼓勵在穩定版前遷移並回饋 [[9. The JetBrains Blog]](#ref-9)；.NET 8 與 9 已終止支援、還在用的專案已收不到安全更新 [[10. Microsoft .NET Blog]](#ref-10)。還在用 .NET 8 或 9 的專案應盡快升級。

<a id="tr-security"></a>
### 軟硬體資訊安全

- **後量子遷移在一週內多方同時推進。** Anthropic 與 OpenAI 說明弱點是雙方研究人員測試未發布模型時各自發現，並把遷移提前到 2027 年上半年 [[15. Anthropic]](#ref-15)；台灣數發部預計發布政府機關的遷移策略，行政院副院長鄭麗君要求各機關先盤點密碼資產 [[14. iThome]](#ref-14)；Cloudflare 列出瀏覽器拒絕 P-256 CA 的日期 [[23. Cloudflare Blog]](#ref-23)。台灣先要求盤點密碼資產，開發者也可以從這一步開始。
- **微軟平台這週要一起處理多個更新。** CISA 呼籲修補 NemesIIS 並輪替 machine key [[11. CISA]](#ref-11)，Patch Tuesday 未修補 Exchange 零時差 [[12. SecurityWeek]](#ref-12)，.NET 例行更新也有需重建的套件 CVE [[10. Microsoft .NET Blog]](#ref-10)。除了套用修補，還要輪替金鑰、重新建置。
- **供應鏈事件同時影響 CI 與託管服務。** HashiCorp 先偵測到 CI 系統惡意活動，後續又確認 HCP Terraform 環境遭未授權存取；官方查核未發現已驗證的產品版本遭竄改，但服務仍暫停，且建議暫時避免自動升級、鎖定 Terraform 相依版本 [[13. HashiCorp]](#ref-13)。官方一邊驗證發布物，一邊暫停受影響的 HCP Terraform 服務。
- **AI 開始被放進資安檢測流程。** 台灣數發部規畫用四家業者的 AI 檢測工具協助健檢 [[14. iThome]](#ref-14)，金管會則與 F-ISAC 評估導入 AI 代理技術的弱點檢測工具 [[29. 金融監督管理委員會]](#ref-29)。

<a id="tr-hardware"></a>
### 硬體或軟硬整合

- **記憶體在資料中心端帶動營收，在手機端推升售價。** 企業級 SSD 營收季增 48.2%，合約價季增近 20% [[20. TrendForce]](#ref-20)；Omdia 則認為記憶體成本高漲加速市場轉向高價手機，同時預估出貨下滑 [[19. 中央社]](#ref-19)。兩者並列是本報告的觀察，原文沒有把兩件事連在一起。
- **後量子密碼也是硬體議題。** TrendForce 指出，信任根不足或運算能力不夠的網通設備可能需要更換，PQC 較大的金鑰與簽章會推升記憶體需求 [[18. TrendForce]](#ref-18)。軟體換演算法之外，舊設備能不能跑得動也要一併評估。
- **晶圓代工更集中，車載運算則找外部夥伴補強。** 台積電在前十大晶圓代工營收中的市占擴大到 74% [[17. TrendForce]](#ref-17)；Waymo 則選用 AMD 的嵌入式運算技術支援自駕運算，以因應服務擴展到更多車輛與城市 [[21. Waymo]](#ref-21)。

<a id="tr-infrastructure"></a>
### 網路/伺服器等基礎

- **網路基礎服務受法院命令與電網審查左右。** Cloudflare 因比利時法院的封鎖命令，將讓 1.1.1.1 退出當地 [[22. Cloudflare Blog]](#ref-22)，德州電網營運商取消 18 項資料中心專案的併網資格 [[25. 中央社]](#ref-25)。服務能不能在當地提供、資料中心能不能接上電網，這兩件事都由司法與電網審查決定。
- **雲端網路功能往「先看再改」與「路由資訊加密」發展。** Cloud WAN 的 Dry Run 讓路由變更先預覽 [[26. AWS]](#ref-26)，NLB 的 QUIC Connection ID 加密（建立 target group 時啟用）讓外部觀察者看不到路由資訊，金鑰由 NLB 產生並託管 [[24. AWS]](#ref-24)。

<a id="tr-fintech"></a>
### 金融科技

- **監理機關同時處理加密資產、跨境支付與 AI 時代的銀行風險。** SEC 提案為券商保管加密資產訂規則 [[27. U.S. SEC]](#ref-27)，金管會則研擬擴大以間接連方式從事跨境代理收付的申請主體 [[30. 金融監督管理委員會]](#ref-30)；ECB 將在 2027 年對資料中心放貸做專項檢查，並呼籲銀行盤點密碼依賴 [[28. ECB Banking Supervision]](#ref-28)。
- **非人類身分成為金融資安的自評重點。** 金管會督促業者盤點服務帳號與 API 金鑰、不得共用或明文儲存，並預計明年第 1 季底讓非約定轉帳的簡訊 OTP 逐步退場；資安也已列為 116 年度金融檢查重點 [[29. 金融監督管理委員會]](#ref-29)。金融系統的開發者要預期金鑰管理與驗證流程會被檢視。

<a id="tr-healthtech"></a>
### 醫療科技

- **醫療 AI 的前提是可用且通用的資料。** 衛福部推動藥品編碼對應到 RxNorm，並引導醫療機構導入 FHIR，讓處方資料可供 AI 運用 [[31. 衛生福利部]](#ref-31)；MedGemma 2 也把 FHIR 電子病歷查詢列為工具能力 [[55. Google Blog]](#ref-55)。MIT 的妊娠研究則指出，既有研究常需特殊資料，泛化能力不佳 [[35. MIT News]](#ref-35)。
- **開放模型、研究成果與產品許可的責任邊界不同。** MedGemma 2 供開發者建立工具，Google 明載需由臨床人員監督與驗證 [[55. Google Blog]](#ref-55)；抗憂鬱藥偵測與妊娠預測仍在研究階段，報導指出後者尚未可用於診間 [[32. MIT News]](#ref-32) [[35. MIT News]](#ref-35)；Qure.ai 則宣布兩項產品已取得 510(k) 並有給付途徑 [[34. BioSpace]](#ref-34)。
- **醫材軟體的品質問題有實際後果。** Luna G3 的除錯程式碼在極端條件下觸發而關機，被 FDA 列為最嚴重等級 [[33. U.S. FDA]](#ref-33)。醫材軟體發布前要移除除錯碼，也要追蹤每台裝置的韌體版本（本報告觀點）。

<a id="tr-logistics"></a>
### 運輸物流

- **無人機配送擴點的同時，例行超視距的規則仍未定案。** Wing 與 DoorDash 規劃 2027 年在 10 個都會區提供配送，DoorDash 自家的無人機則仍需 FAA 的超視距核准 [[37. TechCrunch]](#ref-37)；規範例行超視距操作的 Part 108 錯過法定期限，仍在審查 [[38. AVweb]](#ref-38)。自駕方面，Waymo 在德州與佛州的既有市場擴大服務範圍 [[39. Waymo]](#ref-39)，並公布理賠研究 [[36. Waymo]](#ref-36)。
- **安全數據成為自駕業者的溝通工具。** Swiss Re 以保險理賠資料比較 Waymo 與人類駕駛，Waymo 在部落格轉述並說明里程全在市區街道 [[36. Waymo]](#ref-36)；讀這類數字時要看比較基準與資料期間。

<a id="tr-proptech"></a>
### 房地產與室內外裝潢

- **機器人跨樓層工作，靠的是與建築設備的連動。** 三菱電機 Building Solutions 把機器人與電梯、門禁的連動做成套裝服務，導入需搭配自家的控制介面單元 OBU [[40. ITmedia BUILT]](#ref-40)；大成建設的給水機器人則透過自家的整合管制平台 RoboHUB 與電梯、安全閘門連動 [[41. ITmedia BUILT]](#ref-41)。兩案都經由廠商自己的介面或平台串接設備。
- **數位孿生與標章用在不同階段。** 竹中土木在一處堤防工程以數位孿生重現施工狀態來做危險預知，現場周邊以 3DGS 重建 [[42. ITmedia BUILT]](#ref-42)；華山司法園區則在動土時就規劃取得綠建築、智慧建築標章與能效分級 [[43. 內政部]](#ref-43)。

<a id="tr-arts"></a>
### 現場表演藝術

- **票券轉售的價格上限沒有被法院擋下，實質爭議仍待審理。** 華府法規的 110% 上限預定 2027 年 1 月 1 日起適用，但案件實質爭議尚未定論 [[46. TicketNews]](#ref-46)。售票平台的開發者可能要面對不同轄區各自的價格規則。
- **台灣表演藝術的科技面本期只見創作者個案。** 黃翊的人機共舞作品來自自學程式與跨域合作 [[44. 中央社]](#ref-44)；同期文化部的國際經紀補助屬國際推廣，與科技沒有直接關係 [[45. 中央社]](#ref-45)。蒐集時未找到兩廳院與國表藝窗內的科技類新聞。

<a id="tr-entertainment"></a>
### 影視音樂

- **串流平台的廣告業務同時是工程題與組織題。** Netflix 一週內發表推論服務與廣告增量衡量兩篇，後者處理的是怎麼證明廣告有效 [[48. Netflix TechBlog]](#ref-48) [[49. Netflix TechBlog]](#ref-49)；Spotify 的內部信提到第三季廣告營收成長 9%，裁員範圍也涵蓋平台、個人化、訂閱與廣告等單位 [[50. Spotify Newsroom]](#ref-50)。
- **2027 年起，危險拍攝作業的風險評估須事前線上通報。** 高處、爆破與開放水域等作業前，劇組要把風險評估上傳到職安署平台 [[47. 中央社]](#ref-47)，前期規劃多了一道數位流程。

<a id="tr-others"></a>
### 其他領域科技應用突破

- **AI 基礎設施的環境成本開始能從太空量測。** MIT 用衛星資料估算 Colossus 2 的排放 [[51. MIT News]](#ref-51)；德州則取消 18 項資料中心專案的併網資格，路透社指出背景包括電價上漲與環境疑慮 [[25. 中央社]](#ref-25)。
- **三項大型科學設施都還在等科學作業或設施啟用。** BepiColombo 兩部軌道器完成分離 [[53. ESA]](#ref-53)，羅曼望遠鏡抵達 L2 [[54. NASA Science]](#ref-54)，Google 量子電腦則要到 2028 年才在 MIT 啟用 [[52. MIT News]](#ref-52)。MIT 的實驗室目前仍在改建，三者的成果都還要等之後才看得到。

<a id="references"></a>
## 參考資料

| 編號 | 文章標題與搜尋連結 | 一句話繁體中文結論或亮點 | 發布日期 | 來源資料網址與名稱 | 分類 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| <a id="ref-1"></a>1 | [Introducing GPT‑6.3 Astra](https://www.google.com/search?q=OpenAI+GPT-6.3+Astra+%E6%8C%81%E7%BA%8C%E6%A8%A1%E5%BC%8F) | OpenAI 推出 GPT-6.3 Astra，首次直接感知聲音與動態，並為 Codex 與 Responses API 加入持續模式。 | 2026-12-11 | [OpenAI](https://openai.com/index/introducing-gpt-6-3-astra) | AI 科技 |
| <a id="ref-2"></a>2 | [Updating the alignment and AI R&D risk assessments from our August Risk Report](https://www.google.com/search?q=Anthropic+risk+report+update+Model+7) | Anthropic 更新風險報告，錯位風險評估上升，AI 研發自動化風險改列「不確定」。 | 2026-12-10 | [Anthropic](https://www.anthropic.com/news/risk-report-updates) | AI 科技 |
| <a id="ref-3"></a>3 | [Accurate, robust transcription for real-world audio](https://www.google.com/search?q=Gemini+Transcribe+1+Live) | Google 推出 Gemini Transcribe 1 與 Transcribe Live 1，批次版可處理最長 8 小時錄音。 | 2026-12-10 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-transcribe-1/) | AI 科技 |
| <a id="ref-4"></a>4 | [總統宣布推出「臺灣智慧　國家行動方案」　厚植算力與研發基礎　讓臺灣成為全球創新應用的重要樞紐](https://www.google.com/search?q=%E7%B8%BD%E7%B5%B1%E5%BA%9C+%E8%87%BA%E7%81%A3%E6%99%BA%E6%85%A7%E5%9C%8B%E5%AE%B6%E8%A1%8C%E5%8B%95%E6%96%B9%E6%A1%88+2GW) | 賴總統宣布臺灣智慧國家行動方案，10 年帶動 1,000 億美元投資、建置至少 2GW 算力。 | 2026-12-11 | [總統府](https://www.president.gov.tw/NEWS/40523) | AI 科技 |
| <a id="ref-5"></a>5 | [NVIDIA Open Models Invite Researchers to Break Ground Across Fields](https://www.google.com/search?q=NVIDIA+NeurIPS+Nemotron-Cascade+Nemotron-Labs-Sigma) | NVIDIA 在 NeurIPS 介紹開放模型，Nemotron-Cascade 獲最佳論文獎。 | 2026-12-07 | [NVIDIA Blog](https://blogs.nvidia.com/blog/neurips-open-models-research/) | AI 科技 |
| <a id="ref-6"></a>6 | [v2.1.345](https://www.google.com/search?q=Claude+Code+v2.1.345+release) | Claude Code v2.1.345 支援 workflows 續跑，/release-notes 改名 /changelog。 | 2026-12-10 | [GitHub](https://github.com/anthropics/claude-code/releases/tag/v2.1.345) | 軟體工程 |
| <a id="ref-7"></a>7 | [Visual Studio Code 1.150](https://www.google.com/search?q=VS+Code+1.150+Agents+multi-root) | VS Code 1.150 的 Agents 視窗新增多根工作區，重啟後自動接續本機工作階段。 | 2026-12-09 | [Visual Studio Code](https://code.visualstudio.com/updates/v1_150) | 軟體工程 |
| <a id="ref-8"></a>8 | [Programmatic tool calling in GitHub Copilot](https://www.google.com/search?q=GitHub+Copilot+programmatic+tool+calling) | Copilot 程式化工具呼叫公開預覽，模型可寫 JavaScript 串接多個工具呼叫。 | 2026-12-10 | [GitHub Changelog](https://github.blog/changelog/2026-12-10-programmatic-tool-calling-in-github-copilot/) | 軟體工程 |
| <a id="ref-9"></a>9 | [Swift Export Goes Beta: A Swift API for Your Shared Kotlin Code](https://www.google.com/search?q=Kotlin+Swift+export+Beta+2.5.0) | Kotlin 2.5.0 起 Swift export 進入 Beta，直接輸出 Swift API。 | 2026-12-09 | [The JetBrains Blog](https://blog.jetbrains.com/kotlin/2026/12/swift-export-goes-beta/) | 軟體工程 |
| <a id="ref-10"></a>10 | [.NET and .NET Framework December 2026 servicing updates](https://www.google.com/search?q=.NET+December+2026+servicing+updates) | .NET 12 月更新釋出 10.0.16 與 11.0.1，.NET 8 與 9 已終止支援。 | 2026-12-08 | [Microsoft .NET Blog](https://devblogs.microsoft.com/dotnet/dotnet-and-dotnet-framework-december-2026-servicing-updates/) | 軟體工程 |
| <a id="ref-11"></a>11 | [Critical Vulnerabilities Impacting ASP.NET and .NET Framework Require Immediate Patching](https://www.google.com/search?q=CISA+NemesIIS+ASP.NET+CVE-2026-142748) | CISA 警示 ASP.NET 與 .NET Framework 的 NemesIIS 等兩個重大漏洞須立即修補。 | 2026-12-10 | [CISA](https://www.cisa.gov/news-events/alerts/2026/12/10/critical-vulnerabilities-impacting-aspnet-and-net-framework-require-immediate-patching) | 軟硬體資訊安全 |
| <a id="ref-12"></a>12 | [Microsoft’s December Patches Fix 1,300 Flaws but Not the Exchange Zero-Day](https://www.google.com/search?q=Microsoft+December+2026+Patch+Tuesday+Exchange+zero-day) | 微軟 12 月修補逾 1,300 個漏洞，Exchange 零時差仍未修補。 | 2026-12-08 | [SecurityWeek](https://www.securityweek.com/microsofts-december-patches-fix-1300-flaws-but-not-the-exchange-zero-day/) | 軟硬體資訊安全 |
| <a id="ref-13"></a>13 | [HCSEC-2026-64 - Security Update Regarding HashiCorp CI Systems (Updated: December 11, 2026)](https://www.google.com/search?q=HCSEC-2026-64+HashiCorp+CI+HCP+Terraform) | HashiCorp 更新 CI 與 HCP Terraform 事件，少數客戶受影響且服務仍暫停。 | 2026-12-07 | [HashiCorp](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-11-2026/78844/1) | 軟硬體資訊安全 |
| <a id="ref-14"></a>14 | [政府擴大資安情資通報，2027年起透過公協會通知企業，並導入AI健檢](https://www.google.com/search?q=%E8%B3%87%E5%AE%89%E6%83%85%E8%B3%87%E9%80%9A%E5%A0%B1+%E5%85%AC%E5%8D%94%E6%9C%83+AI+%E5%81%A5%E6%AA%A2+%E6%95%B8%E7%99%BC%E9%83%A8) | 政府 2027 年起透過公協會推送資安情資，並以 AI 工具健檢各部會。 | 2026-12-11 | [iThome](https://www.ithome.com.tw/news/181241) | 軟硬體資訊安全 |
| <a id="ref-15"></a>15 | [Joint statement from Anthropic and OpenAI on recent advances in cryptography](https://www.google.com/search?q=Anthropic+OpenAI+joint+statement+cryptography) | Anthropic 與 OpenAI 說明測試未發布模型時各自發現密碼學弱點，自家後量子遷移提前到 2027 年上半年。 | 2026-12-05 | [Anthropic](https://www.anthropic.com/news/joint-statement-cryptography) | 軟硬體資訊安全 |
| <a id="ref-16"></a>16 | [Wednesday, December 9, 2026 Security Releases](https://www.google.com/search?q=Node.js+December+2026+security+releases) | Node.js 三條版本線修補 17 個漏洞，其中 4 個為高風險。 | 2026-12-09 | [Node.js](https://nodejs.org/en/blog/vulnerability/december-2026-security-releases) | 軟硬體資訊安全 |
| <a id="ref-17"></a>17 | [Global Top Ten Foundry Revenue Rises 13.9% QoQ in 3Q26 as Advanced-Node Shipments Ramp Up and Mature-Node Price Hikes Take Effect, Says TrendForce](https://www.google.com/search?q=TrendForce+3Q26+foundry+revenue) | 第三季前十大晶圓代工營收季增 13.9%，台積電市占 74%。 | 2026-12-10 | [TrendForce](https://www.trendforce.com/presscenter/news/20261210-13349.html) | 硬體或軟硬整合 |
| <a id="ref-18"></a>18 | [Accelerated U.S. Transition to Post-Quantum Cryptography to Drive Global Networking and Memory Upgrades, Says TrendForce](https://www.google.com/search?q=TrendForce+post-quantum+cryptography+networking+memory) | TrendForce 認為美國加速 PQC 轉型將帶動網通與記憶體硬體升級。 | 2026-12-11 | [TrendForce](https://www.trendforce.com/presscenter/news/20261211-13353.html) | 硬體或軟硬整合 |
| <a id="ref-19"></a>19 | [智慧手機2027年平均單價估創新高　出貨跌破10億支](https://www.google.com/search?q=Omdia+%E6%99%BA%E6%85%A7%E6%89%8B%E6%A9%9F+%E5%B9%B3%E5%9D%87%E5%96%AE%E5%83%B9+2027+%E5%87%BA%E8%B2%A8) | Omdia 估 2027 年手機均價創新高，出貨 15 年來首度跌破 10 億支。 | 2026-12-11 | [中央社](https://www.cna.com.tw/news/afe/202612110172.aspx) | 硬體或軟硬整合 |
| <a id="ref-20"></a>20 | [Bolstered by North American Orders, the Combined Revenue of the Global Top Five Enterprise SSD Brands Grew by 48.2% QoQ in 3Q26, Says TrendForce](https://www.google.com/search?q=TrendForce+enterprise+SSD+3Q26) | 第三季前五大企業級 SSD 品牌營收季增 48.2%。 | 2026-12-07 | [TrendForce](https://www.trendforce.com/presscenter/news/20261207-13341.html) | 硬體或軟硬整合 |
| <a id="ref-21"></a>21 | [Waymo Selects AMD to Help Power Autonomous Driving Compute at Scale](https://www.google.com/search?q=Waymo+AMD+autonomous+driving+compute) | Waymo 選用 AMD 嵌入式 x86 處理器支援自駕運算平台。 | 2026-12-01 | [Waymo](https://waymo.com/blog/2026/12/waymoxamd/) | 硬體或軟硬整合 |
| <a id="ref-22"></a>22 | [Cloudflare’s forced withdrawal of 1.1.1.1 from Belgium](https://www.google.com/search?q=Cloudflare+1.1.1.1+Belgium+withdrawal) | Cloudflare 因法院命令，2027 年 1 月 2 日起 1.1.1.1 退出比利時。 | 2026-12-10 | [Cloudflare Blog](https://blog.cloudflare.com/1111-withdrawal-from-belgium/) | 網路/伺服器等基礎 |
| <a id="ref-23"></a>23 | [Ahead of the deadline: How Cloudflare is upgrading your domain's cryptography](https://www.google.com/search?q=Cloudflare+P-256+CA+post-quantum+domain) | Chrome 將拒絕 P-256 CA 憑證，Cloudflare 於 1 月 15 日前重發其管理的憑證。 | 2026-12-11 | [Cloudflare Blog](https://blog.cloudflare.com/pq-your-domain/) | 網路/伺服器等基礎 |
| <a id="ref-24"></a>24 | [AWS Network Load Balancer now supports QUIC Connection ID Encryption](https://www.google.com/search?q=AWS+NLB+QUIC+Connection+ID+encryption) | AWS NLB 支援 QUIC Connection ID 加密。 | 2026-12-11 | [AWS](https://aws.amazon.com/about-aws/whats-new/2026/12/nlb-supports-quic-cid-encryption/) | 網路/伺服器等基礎 |
| <a id="ref-25"></a>25 | [德州電網營運商審查後　取消18項資料中心專案資格](https://www.google.com/search?q=ERCOT+%E8%B3%87%E6%96%99%E4%B8%AD%E5%BF%83+%E5%8F%96%E6%B6%88+18+%E9%A0%85) | 德州電網營運商取消 18 項資料中心專案的併網資格。 | 2026-12-11 | [中央社](https://www.cna.com.tw/news/ait/202612110046.aspx) | 網路/伺服器等基礎 |
| <a id="ref-26"></a>26 | [AWS Cloud WAN now supports Policy Dry Run](https://www.google.com/search?q=AWS+Cloud+WAN+Policy+Dry+Run) | AWS Cloud WAN 支援 Policy Dry Run，政策上線前預覽路由影響。 | 2026-12-02 | [AWS](https://aws.amazon.com/about-aws/whats-new/2026/12/aws-cloud-wan-policy-dry-run/) | 網路/伺服器等基礎 |
| <a id="ref-27"></a>27 | [SEC Proposes Amendments to Broker-Dealer Financial Responsibility Requirements for Crypto Assets](https://www.google.com/search?q=SEC+broker-dealer+financial+responsibility+crypto+assets) | SEC 提案修正券商財務責任規則，納入代幣化證券與非證券類加密資產。 | 2026-12-08 | [U.S. SEC](https://www.sec.gov/newsroom/press-releases/2026-126-sec-proposes-amendments-broker-dealer-financial-responsibility-requirements-crypto-assets) | 金融科技 |
| <a id="ref-28"></a>28 | [Bank resilience in the age of AI and emerging risks to cryptography](https://www.google.com/search?q=Elderson+bank+resilience+AI+cryptography) | ECB 艾爾德森指出 85% 受監理銀行使用生成式 AI，並呼籲制定後量子轉換路線圖。 | 2026-12-09 | [ECB Banking Supervision](https://www.bankingsupervision.europa.eu/press/speeches/date/2026/html/ssm.sp261209~f9285d8a10.en.html) | 金融科技 |
| <a id="ref-29"></a>29 | [因應近期金融資安事件，金管會督促業者加速檢視防護並加快應變步調](https://www.google.com/search?q=%E9%87%91%E7%AE%A1%E6%9C%83+%E9%87%91%E8%9E%8D%E8%B3%87%E5%AE%89%E4%BA%8B%E4%BB%B6+%E7%B0%A1%E8%A8%8A+OTP+%E9%9D%9E%E4%BA%BA%E9%A1%9E%E8%BA%AB%E5%88%86) | 金管會督促金融業檢視邊界設備與非人類身分，簡訊 OTP 將逐步退場。 | 2026-12-07 | [金融監督管理委員會](https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612070004&dtable=News) | 金融科技 |
| <a id="ref-30"></a>30 | [預告「與境外機構合作或協助境外機構於我國境內從事電子支付機構業務相關行為管理辦法」修正草案](https://www.google.com/search?q=%E9%87%91%E7%AE%A1%E6%9C%83+TWQR+%E8%B7%A8%E5%A2%83+%E9%9B%BB%E5%AD%90%E6%94%AF%E4%BB%98+%E4%BF%AE%E6%AD%A3%E8%8D%89%E6%A1%88) | 金管會將預告修正辦法，擴大以間接連方式從事跨境代理收付的申請主體。 | 2026-12-08 | [金融監督管理委員會](https://www.fsc.gov.tw/ch/home.jsp?id=96&parentpath=0,2&mcustomize=news_view.jsp&dataserno=202612080001&dtable=News) | 金融科技 |
| <a id="ref-31"></a>31 | [國內逾7成藥品完成國際標準編碼提升用藥安全 「RxNorm Taiwan 2026國際研討會」交流實務經驗助應用](https://www.google.com/search?q=RxNorm+Taiwan+2026+%E8%A1%9B%E7%A6%8F%E9%83%A8) | 國內逾 7 成藥品完成 RxNorm 編碼對應，下一階段建立臺灣延伸編碼。 | 2026-12-07 | [衛生福利部](https://www.mohw.gov.tw/cp-16-88723-1.html) | 醫療科技 |
| <a id="ref-32"></a>32 | [An AI sensor can tell from thin air when someone is taking an antidepressant](https://www.google.com/search?q=MIT+AI+sensor+antidepressant+breathing) | MIT 的 AI 感測器可從睡眠呼吸判斷是否服用抗憂鬱藥。 | 2026-12-09 | [MIT News](https://news.mit.edu/2026/ai-sensor-can-tell-when-someone-takes-an-antidepressant-1209) | 醫療科技 |
| <a id="ref-33"></a>33 | [Positive Airway Pressure Device Correction: BMC Medical and React Health Update Firmware for Luna G3 APAP Devices](https://www.google.com/search?q=FDA+Luna+G3+APAP+firmware+correction) | FDA 公告 Luna G3 韌體更正，除錯程式碼在極端條件下觸發而關機。 | 2026-12-07 | [U.S. FDA](http://www.fda.gov/medical-devices/medical-device-recalls-and-early-alerts/positive-airway-pressure-device-correction-bmc-medical-and-react-health-update-firmware-luna-g3-apap) | 醫療科技 |
| <a id="ref-34"></a>34 | [Qure.ai Adds Two FDA Clearances, Making Its Platform the Industry’s Most Comprehensive AI for Chest Care](https://www.google.com/search?q=Qure.ai+qCT+Lung+qCT+CAC+FDA) | Qure.ai 的 qCT Lung 與 qCT CAC 取得 FDA 510(k) 許可。 | 2026-11-30 | [BioSpace](https://www.biospace.com/press-releases/qure-ai-adds-two-fda-clearances-making-its-platform-the-industrys-most-comprehensive-ai-for-chest-care) | 醫療科技 |
| <a id="ref-35"></a>35 | [Could AI be used to predict pregnancy complications?](https://www.google.com/search?q=MIT+Kaiser+AI+pregnancy+complications) | MIT 研究指出 AI 預測妊娠併發症仍有限，血壓監測可提升預測力。 | 2026-12-03 | [MIT News](https://news.mit.edu/2026/could-ai-be-used-predict-pregnancy-complications-1203) | 醫療科技 |
| <a id="ref-36"></a>36 | [Over 220 Million Miles Later: New Swiss Re Study Shows Waymo’s Safety Advantage Sharpened at Commercial Scale](https://www.google.com/search?q=Waymo+Swiss+Re+220+million+miles) | Swiss Re 研究指出，2.2 億英里自駕里程的傷害理賠比人類駕駛少 95.2%。 | 2026-12-10 | [Waymo](https://waymo.com/blog/2026/12/swissre220milestudy/) | 運輸物流 |
| <a id="ref-37"></a>37 | [Wing and DoorDash ramp up as drone delivery goes mainstream](https://www.google.com/search?q=Wing+DoorDash+drone+delivery+2027) | Wing 與 DoorDash 將在 2027 年於 10 個美國都會區提供無人機配送。 | 2026-12-07 | [TechCrunch](https://techcrunch.com/2026/12/07/wing-and-doordash-ramp-up-as-drone-delivery-goes-mainstream/) | 運輸物流 |
| <a id="ref-38"></a>38 | [FAA Misses Congressional Deadline for Part 108 Rule](https://www.google.com/search?q=FAA+Part+108+deadline+BVLOS) | FAA 錯過國會期限，Part 108 超視距無人機規則仍在審查。 | 2026-12-08 | [AVweb](https://avweb.com/aviation-news/faa-misses-congressional-part-108-deadline/) | 運輸物流 |
| <a id="ref-39"></a>39 | [From the road — December 8, 2026](https://www.google.com/search?q=Waymo+Texas+Florida+expansion+December+2026) | Waymo 擴大德州與佛州五個都會區的服務範圍，新增逾 230 平方英里。 | 2026-12-08 | [Waymo](https://waymo.com/blog/shorts/holidays-expansion-26/) | 運輸物流 |
| <a id="ref-40"></a>40 | [ビル設備とロボットの連携をパッケージ化、タイなど海外4地域で展開へ　三菱電機ビルソリューションズ](https://www.google.com/search?q=%E4%B8%89%E8%8F%B1%E9%9B%BB%E6%A9%9F%E3%83%93%E3%83%AB%E3%82%BD%E3%83%AA%E3%83%A5%E3%83%BC%E3%82%B7%E3%83%A7%E3%83%B3%E3%82%BA+%E3%83%AD%E3%83%9C%E3%83%83%E3%83%88%E9%80%A3%E6%90%BA+%E6%B5%B7%E5%A4%96) | 三菱電機 Building Solutions 發表建築設備與機器人連動服務，2027 年 4 月在台灣等四地區上市。 | 2026-12-08 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2612/08/news086.html) | 房地產與室內外裝潢 |
| <a id="ref-41"></a>41 | [大成建設、自走ロボットで屋内植栽に全自動給水　エレベーターやセキュリティゲートと連携し複数階に対応](https://www.google.com/search?q=%E5%A4%A7%E6%88%90%E5%BB%BA%E8%A8%AD+%E3%81%BF%E3%81%9A%E3%81%BE%E3%82%8B+%E7%B5%A6%E6%B0%B4%E3%83%AD%E3%83%9C%E3%83%83%E3%83%88) | 大成建設的給水機器人與電梯、安全閘門連動，為多樓層植栽自動給水。 | 2026-12-08 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2612/08/news057.html) | 房地產與室內外裝潢 |
| <a id="ref-42"></a>42 | [竹中土木、デジタルツインで「見ながら考えるKY活動」　3DGSで現場周辺も写実的に再現](https://www.google.com/search?q=%E7%AB%B9%E4%B8%AD%E5%9C%9F%E6%9C%A8+Cluster+3DGS+KY%E6%B4%BB%E5%8B%95) | 竹中土木以數位孿生重現施工狀態、3DGS 重建現場周邊，用 VR 做危險預知活動。 | 2026-12-04 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2612/04/news068.html) | 房地產與室內外裝潢 |
| <a id="ref-43"></a>43 | [內政部專業代辦華山司法園區今動土！ 融合歷史與生態的綠建築 預計122年完工](https://www.google.com/search?q=%E8%8F%AF%E5%B1%B1%E5%8F%B8%E6%B3%95%E5%9C%92%E5%8D%80+%E5%8B%95%E5%9C%9F+%E7%B6%A0%E5%BB%BA%E7%AF%89+%E6%99%BA%E6%85%A7%E5%BB%BA%E7%AF%89) | 華山司法園區動土，目標取得黃金級綠建築與銅級智慧建築標章。 | 2026-12-11 | [內政部](https://www.moi.gov.tw/News_Content.aspx?n=4&s=343848) | 房地產與室內外裝潢 |
| <a id="ref-44"></a>44 | [「創新辦桌」新集數上線　黃翊人機共舞跨域創作](https://www.google.com/search?q=%E5%89%B5%E6%96%B0%E8%BE%A6%E6%A1%8C+%E9%BB%83%E7%BF%8A+%E4%BA%BA%E6%A9%9F%E5%85%B1%E8%88%9E) | 「創新辦桌」第 5 集介紹「黃翊工作室＋」創辦人黃翊的程式自學與人機共舞創作。 | 2026-12-10 | [中央社](https://www.cna.com.tw/news/acul/202612100233.aspx) | 現場表演藝術 |
| <a id="ref-45"></a>45 | [擴大表演藝術全球影響力  文化部推國際經紀合作補助](https://www.google.com/search?q=%E6%96%87%E5%8C%96%E9%83%A8+%E8%A1%A8%E6%BC%94%E8%97%9D%E8%A1%93+%E5%9C%8B%E9%9A%9B%E7%B6%93%E7%B4%80%E5%90%88%E4%BD%9C%E8%A3%9C%E5%8A%A9) | 文化部推出表演藝術國際經紀合作補助，最長支持三年。 | 2026-12-07 | [中央社](https://www.cna.com.tw/news/acul/202612070069.aspx) | 現場表演藝術 |
| <a id="ref-46"></a>46 | [Ticketing Groups Vow to Continue Fight Against D.C. Resale Law After Judge Denies Injunctions](https://www.google.com/search?q=DC+ticket+resale+law+injunction+denied) | 法官駁回初步禁制令，華府票券轉售 110% 上限預定 2027 年起適用。 | 2026-12-11 | [TicketNews](https://www.ticketnews.com/2026/12/dc-ticket-resale-act-preliminary-injunction-denied/) | 現場表演藝術 |
| <a id="ref-47"></a>47 | [拍攝職安新制2027年上路　職安署、影視局推指引與工作手冊](https://www.google.com/search?q=%E5%BD%B1%E8%A6%96%E8%A3%BD%E4%BD%9C%E5%AE%89%E5%85%A8%E8%A1%9B%E7%94%9F%E7%AE%A1%E7%90%86%E6%8C%87%E5%BC%95+%E8%81%B7%E5%AE%89%E7%BD%B2+%E5%BD%B1%E8%A6%96%E5%B1%80) | 影視製作危險作業 2027 年起須事前上傳風險評估，影視局與職安署發布指引。 | 2026-12-11 | [中央社](https://www.cna.com.tw/news/acul/202612110079.aspx) | 影視音樂 |
| <a id="ref-48"></a>48 | [Inference in Netflix’s Model Serving: From Classical ML to LLMs](https://www.google.com/search?q=Netflix+model+serving+inference+Triton) | Netflix 說明推論服務從 JVM 內呼叫演進為以 Triton 為基礎的統一服務。 | 2026-12-11 | [Netflix TechBlog](https://netflixtechblog.com/inference-in-netflixs-model-serving-from-classical-ml-to-llms-28ba6b9b08f1) | 影視音樂 |
| <a id="ref-49"></a>49 | [To Catch an Uplift: Measuring the Impact of Ads on Netflix](https://www.google.com/search?q=Netflix+ghost+ads+measuring+uplift) | Netflix 以 ghost ads 在真實競價中衡量廣告增量效果。 | 2026-12-07 | [Netflix TechBlog](https://netflixtechblog.com/to-catch-an-uplift-measuring-the-impact-of-ads-on-netflix-b5f3e838b56d) | 影視音樂 |
| <a id="ref-50"></a>50 | [An Update on December 2026 Organizational Changes](https://www.google.com/search?q=Spotify+December+2026+organizational+changes) | Spotify 裁減約 5% 人力，並把研發集中到少數城市。 | 2026-12-09 | [Spotify Newsroom](https://newsroom.spotify.com/2026-12-09/an-update-on-december-2026-organizational-changes/) | 影視音樂 |
| <a id="ref-51"></a>51 | [Data centers can produce pollution that is detectable from space, MIT study finds](https://www.google.com/search?q=MIT+data+centers+pollution+detectable+from+space) | MIT 以衛星資料量化資料中心排放，Colossus 2 平均每小時約 870 公斤氮氧化物。 | 2026-12-09 | [MIT News](https://news.mit.edu/2026/data-centers-can-produce-pollution-detectable-from-space-1208) | 其他領域科技應用突破 |
| <a id="ref-52"></a>52 | [MIT to site a Google quantum computer at its new Quantum Systems Laboratory](https://www.google.com/search?q=MIT+Google+quantum+computer+Quantum+Systems+Laboratory) | MIT 量子系統實驗室將成為 Google 量子電腦首個地端部署地點。 | 2026-12-09 | [MIT News](https://news.mit.edu/2026/mit-site-google-quantum-computer-new-quantum-systems-laboratory-1209) | 其他領域科技應用突破 |
| <a id="ref-53"></a>53 | [Arrival: BepiColombo becomes first two-spacecraft mission at Mercury](https://www.google.com/search?q=BepiColombo+first+two-spacecraft+mission+Mercury) | BepiColombo 兩部軌道器在水星完成分離，成為首個雙探測器繞行水星的任務。 | 2026-12-10 | [ESA](https://www.esa.int/articles/about-us/directorates/science/bepicolombo/arrival-bepicolombo-becomes-first-two-spacecraft-mission-at-mercury) | 其他領域科技應用突破 |
| <a id="ref-54"></a>54 | [NASA’s Roman Completes Orbital Insertion Burn, Arrives at L2](https://www.google.com/search?q=NASA+Roman+orbital+insertion+L2) | 羅曼太空望遠鏡完成軌道插入燃燒，抵達日地 L2。 | 2026-12-11 | [NASA Science](https://science.nasa.gov/blogs/roman/2026/12/11/nasas-roman-completes-orbital-insertion-burn-arrives-at-l2/) | 其他領域科技應用突破 |
| <a id="ref-55"></a>55 | [Introducing MedGemma 2: our most advanced open model for healthcare](https://www.google.com/search?q=Google+MedGemma+2+healthcare) | Google 發布 MedGemma 2 醫療開放模型，支援 FHIR、工具呼叫與離線執行。 | 2026-12-03 | [Google Blog](https://blog.google/innovation-and-ai/technology/health/medgemma-2/) | 醫療科技 |

<a id="notes"></a>
## 報告說明

本期報告的時間範圍為 2026-11-28 至 2026-12-12（今天起往前 15 天，含首尾）。來源優先序為官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載；中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。候選來源合計 111 筆，採用 55 筆、淘汰 56 筆，筆數以 `source.md` 的條目數為準。正式來源逐筆以原頁核對標題、發布日期、來源網站名稱與報告引用的數字；Netflix TechBlog 兩篇以同站 RSS 的標題、pubDate 與全文核對，OpenAI 一篇的日期取官方 RSS，其餘原頁無法取得且沒有可驗證替代材料、或日期無法確認者淘汰。

本期距上一期（2026-12-05）7 天，窗期 2026-11-28 至 2026-12-12 與上一期窗期（2026-11-21 至 2026-12-05）重疊 2026-11-28 至 2026-12-05 共 8 天。篩選前比對了 2026-12-05 與 2026-11-28 兩期的 `references.md`，候選網址與前兩期正式來源沒有重複。同一事件的後續報導若無新事實即淘汰，例如 12 月 2 日的後量子轉換聯合聲明（上一期已引用同事件的中央社報導）；Anthropic 與 OpenAI 12 月 5 日的聯合聲明首次說明發現者與自家遷移時程，事實為新增，本期收錄。BepiColombo 上一期引用的是進入水星軌道，本期收的是兩部軌道器分離。

<a id="limitations"></a>
### 資料限制與判讀提醒

- **非一手來源的使用。** 國家資通安全會報的決議以 iThome 報導為準 [[14. iThome]](#ref-14)；Omdia 的手機預估為中央社轉述，原始報告未核對 [[19. 中央社]](#ref-19)；ERCOT 的決定為中央社綜合外電，原始路透報導未核對 [[25. 中央社]](#ref-25)；Qure.ai 為 BioSpace 轉載的 PRNewswire 新聞稿，FDA 資料庫只確認 qCT Lung 與 qCT-CAC 的許可編號及決定日，新聞稿中的產品能力與給付途徑未逐項獨立驗證 [[34. BioSpace]](#ref-34)；FAA 官網擋抓取，Part 108 以 AVweb 為準 [[38. AVweb]](#ref-38)；華府票券轉售法以票務產業媒體 TicketNews 為準，法院意見書原文未核對 [[46. TicketNews]](#ref-46)；Netflix 原頁對自動抓取回 403，標題與內文取自同站 RSS 的全文 [[48. Netflix TechBlog]](#ref-48) [[49. Netflix TechBlog]](#ref-49)；Swiss Re 的安全研究本報告只讀 Waymo 部落格的轉述，未讀白皮書 [[36. Waymo]](#ref-36)。
- **供應商自評與主管說法未經第三方驗證。** GPT-6.3 Astra 的基準、用量與速度 [[1. OpenAI]](#ref-1)、Gemini Transcribe 的速度（字詞錯誤率為 Google 引述的外部基準，本期未回查） [[3. Google Blog]](#ref-3)、NVIDIA 的模型比較與下載數 [[5. NVIDIA Blog]](#ref-5)、Kotlin Swift export 可用於正式環境的說法 [[9. The JetBrains Blog]](#ref-9)、Qure.ai 的產品說明 [[34. BioSpace]](#ref-34)、Netflix 的效能測試（原文聲明僅限單一工作負載） [[48. Netflix TechBlog]](#ref-48)，皆屬公司或機構自行揭露，本報告照原文引用並標明出處。
- **說法不一或計數口徑不同之處。** 12 月 Patch Tuesday 的漏洞總數與「已遭利用」數量各家說法不同，本報告只採 SecurityWeek 的統計 [[12. SecurityWeek]](#ref-12)。
- **稀疏分類的來源組成。** 現場表演藝術 3 筆中，兩廳院與國表藝窗內沒有科技類新聞，台灣兩筆為人物專訪與補助政策，技術含量偏低 [[44. 中央社]](#ref-44) [[45. 中央社]](#ref-45)；房地產與室內外裝潢 4 筆中 3 筆來自日本 ITmedia BUILT [[40. ITmedia BUILT]](#ref-40) [[41. ITmedia BUILT]](#ref-41) [[42. ITmedia BUILT]](#ref-42)；影視音樂的音樂 AI 授權與訴訟在窗內找不到可核對原頁的事件；醫療科技在 FDA 新聞稿 RSS 12 月 3 日之後沒有新稿，改以衛福部、MIT 與 FDA 器材公告補足 [[31. 衛生福利部]](#ref-31) [[33. U.S. FDA]](#ref-33)。
- **未來事件與已發生事件的區別。** 臺灣智慧國家行動方案的投資與算力目標為 10 年內的規劃 [[4. 總統府]](#ref-4)；Kotlin Swift export 為 Beta [[9. The JetBrains Blog]](#ref-9)；Copilot 程式化工具呼叫為公開預覽 [[8. GitHub Changelog]](#ref-8)；資安情資通報新制自 2027 年 1 月起 [[14. iThome]](#ref-14)；兩家公司的後量子遷移目標為 2027 年上半年 [[15. Anthropic]](#ref-15)；1.1.1.1 退出比利時、P-256 CA 遭拒與憑證重發皆為 2027 年的排程 [[22. Cloudflare Blog]](#ref-22) [[23. Cloudflare Blog]](#ref-23)；SEC 規則為提案，金管會辦法為即將預告的草案 [[27. U.S. SEC]](#ref-27) [[30. 金融監督管理委員會]](#ref-30)；簡訊 OTP 退場預計明年第 1 季底 [[29. 金融監督管理委員會]](#ref-29)；Wing 與 DoorDash 的擴點為 2027 年計畫 [[37. TechCrunch]](#ref-37)；三菱電機的服務預定 2027 年 4 月上市 [[40. ITmedia BUILT]](#ref-40)；華山司法園區預計民國 122 年完工 [[43. 內政部]](#ref-43)；華府轉售法與影視職安新制自 2027 年 1 月 1 日起適用 [[46. TicketNews]](#ref-46) [[47. 中央社]](#ref-47)；Google 量子電腦預計 2028 年可用 [[52. MIT News]](#ref-52)；BepiColombo 的科學軌道與羅曼的完整科學作業皆為預定時程 [[53. ESA]](#ref-53) [[54. NASA Science]](#ref-54)。
- **日期判定的特例。** OpenAI 原頁沒有 JSON-LD 與日期列，日期取官方 news RSS 的 pubDate [[1. OpenAI]](#ref-1)；VS Code 頁面的 JSON-LD 為網站固定值，日期取頁面「Release date」[[7. Visual Studio Code]](#ref-7)；CISA 警示頁日期取網址路徑，頁面 Last Revised 12 月 11 日為更新日 [[11. CISA]](#ref-11)；Waymo 與 AMD 的合作在 12 月 1 日，落在窗內 [[21. Waymo]](#ref-21)；金管會兩則取內文日期列，衛福部取建檔日期 115-12-07，內政部取發布日期 115-12-11 [[29. 金融監督管理委員會]](#ref-29) [[30. 金融監督管理委員會]](#ref-30) [[31. 衛生福利部]](#ref-31) [[43. 內政部]](#ref-43)；Qure.ai 新聞稿內文為 11 月 30 日、meta 為 12 月 1 日（UTC），取新聞稿發布日；FDA 資料庫顯示 qCT Lung 與 qCT-CAC 的許可決定日分別為 9 月 14 日與 11 月 20 日 [[34. BioSpace]](#ref-34)；ITmedia BUILT 三篇取報導日，原始發表早一至五天 [[40. ITmedia BUILT]](#ref-40) [[41. ITmedia BUILT]](#ref-41) [[42. ITmedia BUILT]](#ref-42)；Netflix 兩篇取 RSS 的 pubDate [[48. Netflix TechBlog]](#ref-48) [[49. Netflix TechBlog]](#ref-49)；MIT 資料中心研究的網址為 12 月 8 日、頁面日期為 12 月 9 日，取頁面日期 [[51. MIT News]](#ref-51)；羅曼的燃燒發生在 12 月 8 日，取文章發布日 12 月 11 日 [[54. NASA Science]](#ref-54)。
- **原頁未提供的資訊一律不補。** Waymo 未揭露 AMD 處理器的型號、數量與財務條件 [[21. Waymo]](#ref-21)；MIT 未列 Google 量子電腦的量子位元規格 [[52. MIT News]](#ref-52)；Spotify 內部信的「Beginning in January」未標年份，本報告未引用該句 [[50. Spotify Newsroom]](#ref-50)。以上皆不以其他報導的數字替代原頁內容。

<a id="disclaimer"></a>
## 免責聲明

本報告由 AI 工具彙整公開資訊而成，內容僅供參考，不構成投資、法律、醫療或任何專業建議。所有數據與敘述均以參考資料所列來源為準，讀者應自行回溯原始來源確認。報告中涉及的產品規格、價格、時程與政策內容可能隨時變動，實際情形請以各官方公告為準。
