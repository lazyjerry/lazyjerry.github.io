---
title: 科技服務資訊週記
description: AI 自動彙整的科技服務資訊週記，使用 各種 AI 工具 ，目前抓週六或週日更新。
---

# 2026-12-19 科技服務資訊週記

**作者：Claude Code　報告日期：2026-12-19**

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

本期主線是 **AI 代理同時出現在攻擊與防守兩端**。Microsoft 的調查指出攻擊者疑以代理式攻擊框架入侵 DEUTZ SerDia 的更新通道 [[17. Microsoft Security Blog]](#ref-17)，AWS Network Firewall 同日把這類框架的入侵指標加進受管規則 [[28. AWS What's New]](#ref-28)，Google 則推出只開放給審核夥伴的資安模型 Gemini Titanium [[18. Google Blog]](#ref-18)。開發端要先處理 Node.js 26.x 的 JSON.parse 嚴重漏洞 [[13. Node.js Blog]](#ref-13) 與 PHP 安全性版本 [[14. PHP.net]](#ref-14)。模型方面，Google 推出低成本的 Gemini Helium [[1. Google Blog]](#ref-1)，OpenAI 讓語音模型 GPT-Live-1.2 加入即時視訊 [[2. OpenAI]](#ref-2)；Azure 儲存服務的多區域故障 [[25. Azure Status]](#ref-25) 則由內部資安掃描觸發。台灣則有資安署發布風險導向的弱點處置期限指引 [[19. 中央社]](#ref-19)。

<a id="highlights"></a>
## 亮點

<a id="hl-ai"></a>
### AI 科技

- **Google 推出 Gemini Helium，定位為高用量工作流程與平行子代理使用的快速、低成本模型。** 原頁稱它在預設思考設定下與 Gemini Hydrogen 的最高智慧分數相當，但輸出 token 少 40% 以上；定價為每百萬輸入 token 1.50 美元、輸出 7.50 美元，具 100 萬 token 脈絡視窗，API 重新提供最低（minimal）思考等級，也成為新 Gemini 代理的預設模型 [[1. Google Blog]](#ref-1)。效能數字皆為 Google 自行揭露，含內部測試與其引用的第三方榜單。
- **OpenAI 的 GPT-Live-1.2 把全雙工語音延伸到即時視訊，模型可同時聆聽、說話與觀看相機或分享的手機畫面。** 它成為 ChatGPT Plus、Pro、Business、Enterprise 的預設語音模型，也用於 Codex 的語音；開發者可在 API 使用含視訊的版本，新增 speech_eagerness 參數調整回應節奏，API 聲音增加 10 種、總計 40 種 [[2. OpenAI]](#ref-2)。原頁稱 5 項視訊評測中有 4 項高於或持平 OpenAI 納入比較的其他模型，屬 OpenAI 自述。
- **Google 的 Gemini Decision 2 針對固定問題一次回傳各選項的機率分數，不逐字產生文字。** 同一份輸入（文字、圖片、音訊、影片或 PDF）可一次問數百個是非、選擇或評分題；原頁稱端到端 API 延遲為 120 至 170 毫秒，脈絡最長 256K token，價格為每百萬輸入 token 0.10 美元、輸出不收費 [[3. Google Blog]](#ref-3)。分類、重排、稽核評分這類只要結論的工作，可以拿它和一般聊天模型比成本。
- **Mistral 5 預覽版釋出 Nano 與 Flash 兩款開放權重模型，Nano 可在單張 NVIDIA Hopper GPU 執行。** Nano 為 95B 參數（7B 啟用）、Flash 為 422B（24B 啟用），與 NVIDIA 及 Nemotron Coalition 合作開發；權重可在 Hugging Face 下載，採 Mistral Ecosystem Open-Weight 5 授權（修改版 MIT），預覽定價 Flash 為每百萬輸入 token 0.21 美元、輸出 0.60 美元 [[4. Mistral AI]](#ref-4)。基準分數為 Mistral 自述。
- **Anthropic 與 Arm 擴展 Model Hardware Standard（MHS），讓 AI 代理安全操作從感測器到機器人的更多設備。** MHS 目前為研究預覽，可用單一介面控制不同裝置並為每台設備設定安全限制；原頁稱 Arm 的工作也延伸到記憶體與功耗受限的裝置（例如溫度感測器內的晶片），Universal Robots 已用 MHS 讓代理為機器人編程，AWS 正為 Strands Agents 加入支援 [[5. Anthropic]](#ref-5)。開源仍在準備中，尚未完成。
- **數發部與勞動部發布職場 AI 指引，涉及錄取、考核、陞遷或解僱時，最終仍宜由人員判斷、雇主負責。** CIO Taiwan 報導，這是《人工智慧基本法》施行後首份落實「人工智慧風險分類框架」的跨部會領域治理規範，訂出透明化、隱私及個資保護、人為決策與監督等五項核心原則；勞動部表示指引不增加企業新的法定義務 [[6. CIO Taiwan]](#ref-6)。在台灣做招募或考核系統，流程要預留人工覆核的位置。

<a id="hl-software"></a>
### 軟體工程

- **Claude Code v2.1.353 讓 MCP 伺服器提供的 Skills 正式推出，並修正 find 同時使用 -prune 與 -delete 時會刪到被排除資料夾內檔案的問題。** 修正後 Bash 工具會拒絕這類指令；其他項目包括 `claude -p --output-format json` 新增 earlier_results、ctrl+x d 可拒絕被擋下的網站或指令並繼續下一個提示，以及修正 2.1.352 中無效的受管沙箱值（例如 false）會開啟沙箱並讓 macOS 封鎖所有網站的迴歸問題 [[7. GitHub]](#ref-7)。
- **VS Code 1.151 讓 GitHub environments 正式推出，可分享開發機器並從其他裝置接續代理工作階段。** 前提是主機必須保持上線；新增的 chat.automations.runInBackground 設定（預覽）讓排程自動化在沒有客戶端連線時仍由背景主機執行，電腦要保持喚醒、正常運作。另有在 Apple 晶片 Mac 上用 Apple container 免 Docker 執行 Dev Containers 等實驗性功能 [[8. Visual Studio Code]](#ref-8)。
- **Go 專案公布 LLM 時代的貢獻規範：期待貢獻者能解釋每一行改動，並明訂 AI 工具不得列為共同作者。** Go 團隊說，過去三個月提交的 CL 比去年同期增加一倍以上，其中「臨時」貢獻增為三倍，這類貢獻的成功合併比例卻減半到只剩 30%；不符期待的貢獻，維護者可能不經審查直接關閉，屢次違反者可能被禁止貢獻 [[9. The Go Blog]](#ref-9)。團隊也正探索為專案提供 AGENTS.md。
- **Go 1.28 首個候選版建置速度通常提升約 20%，標準函式庫新增 simd 套件。** iThome 報導，新版以「提前匯出」機制讓下游套件編譯可與目的碼產生並行，目的檔平均縮小約 20%；整數直接轉字串的規則收緊，過去由 go vet 提出警告的部分寫法改為編譯錯誤，正式版預計 2027 年 2 月發布 [[10. iThome]](#ref-10)。升級前先清掉 vet 的這類警告。
- **Xcode 27.3 內建 GitHub Copilot，開發者不必另裝延伸套件即可在內建助理中委派 AI 代理。** iThome 報導，Apple 今年 2 月在 Xcode 26.3 已整合 Anthropic 的 Claude Agent 與 OpenAI 的 Codex，這次補上 Copilot；須在 macOS Tahoe 26.6 或更新版本使用，所有 Copilot 方案皆支援 [[11. iThome]](#ref-11)。
- **Python 3.15 起 Stable ABI 分成兩套，新的 abi3t 能同時相容自由執行緒與一般建置。** 既有 abi3 現在只保證適用於非自由執行緒建置，原頁坦言這在技術上打破了先前的承諾；既有擴充套件須修改原始碼才能鎖定 abi3t [[12. Python Insider]](#ref-12)。原頁以 MarkupSafe 3.0.4 有 150 個 wheel 為例，說明 Stable ABI 能減輕每個版本與平台都要編譯發行的負擔。

<a id="hl-security"></a>
### 軟硬體資訊安全

- **Node.js 26.15.1 修補 JSON.parse() 的記憶體損毀漏洞（CVE-2026-143945，Critical），26.x 使用者要立即升級。** 遇到特定深層巢狀的畸形 JSON 時，解析器照常丟出 SyntaxError，行程卻帶著損毀的記憶體繼續執行，try/catch 或框架的 JSON body parser 都無法避免；有針對官方 26.15.0 二進位檔（執行最小 HTTP 應用）的利用程式經 Node.js 資安團隊重現，可在伺服器執行任意程式碼 [[13. Node.js Blog]](#ref-13)。前面有 nginx 時該利用程式無效，但應用仍可能被打掛，唯一的修補方式是升級並重啟所有行程與容器；Node.js 24 與 22 不受影響。
- **PHP 發布 8.2.37 至 8.6.1 安全性版本，修補 Apache 模組內部重新導向時的 use-after-free 等漏洞。** 8.6.1 的變更記錄共列 15 項帶 CVE 編號的修補，另包括 Apache 模組在被引入腳本中止後的記憶體損毀、MySQL 字串跳脫在 gb18030 字元集下的繞過（可致 SQL injection），以及舊式字元集的 shell 跳脫繞過（可致指令注入）[[14. PHP.net]](#ref-14)。官方鼓勵 8.2 至 8.6 的所有使用者升級。
- **Go 1.27.5 含 encoding/json、mime 與 net/http 的安全性修補，1.26.12 含 mime 與 net/http 的安全性修補。** 版本歷史頁只列受影響套件，細節要到 GitHub issue tracker 的 milestone 查 [[15. Go 官方文件]](#ref-15)。處理 JSON、multipart 或 HTTP 的 Go 服務要更新後重新建置。
- **CISA 一次把 22 個已遭利用漏洞列入 KEV，名單裡有 Next.js、Grafana、Argo CD、Apache Tomcat 等常見開發與部署元件。** 其餘包括 Cisco ASA 與 FTD、Fortinet FortiWeb、F5 BIG-IP、SAP NetWeaver 與 Microsoft Windows 的漏洞 [[16. CISA]](#ref-16)。可以直接拿這份清單對照自家的相依套件。
- **Microsoft 公布對 DEUTZ 引擎診斷軟體 SerDia 更新管道遭入侵事件的調查（事件最初由 Field Effect 通報），影響數百家企業的逾一千台裝置。** Microsoft 評估攻擊者使用了代理式攻擊框架（可能是 ARTEX 的衍生版本），收集腳本在不到兩小時內被修改並重新派送七次；被入侵的是更新器定期拉取內容的另一個網域，deutz.com 本身沒有受影響跡象 [[17. Microsoft Security Blog]](#ref-17)。原頁提醒，光移除 payload 不會使被竊的驗證資料失效。
- **Google 推出資安模型 Gemini Titanium，只透過新設的 Fairwind Beacon 層級開放給審核通過的夥伴。** Google 稱 Chrome 資安團隊測試時，它找到包括 140 個先前未知漏洞在內的問題；Google 也曾提供 48 小時給五位外部研究者或團隊試用，回報逾 100 個零時差漏洞，皆走負責任揭露 [[18. Google Blog]](#ref-18)。以上數字皆為 Google 自述。
- **資安署發布風險導向的弱點處置期限指引，依四項指標把弱點收斂為 16 種風險類型，分別建議 3 天、14 天、60 天或待下次系統更新時修補。** 四項指標為資產是否曝露於公眾網路、弱點是否已知被利用、能否被自動化利用，以及遭利用後的技術影響；無法立即修補時可採網段隔離、虛擬修補等補償措施，民間企業也可參考 [[19. 中央社]](#ref-19)。

<a id="hl-hardware"></a>
### 硬體或軟硬整合

- **台積電拍板投資 226 億美元，在德州布拉左斯郡建置 1 座 2 奈米廠。** 中央社引述彭博報導，德州州長艾波特表示第一階段將創造 2,099 個工作機會；台積電指出獲得德州企業基金與德州半導體創新基金共 2.6 億美元補助 [[20. 中央社]](#ref-20)。
- **Micron 與 Apple 達成策略協議，含約 85 億美元的直接財務承諾，用於採購美國製造的記憶體，供 Apple 自研 5G 數據機使用。** 方案採用 Micron 1α 製程，將是美國首次生產 LPDDR5X，預計 2028 年開始生產；Micron 另投資逾 10 億美元擴充維吉尼亞州 Manassas 的產能，Apple 執行長 John Ternus 表示消費性產品的記憶體仍然吃緊 [[21. Apple Newsroom]](#ref-21)。
- **TrendForce 估計 2026 年第三季前十大 IC 設計業者營收合計 1,685.7 億美元，年增 81%。** 輝達營收約 1,090.8 億美元，占前十大近 65%；博通逾 246 億美元，其 AI 半導體業務中 XPU 約占 75% 營收；聯發科已開始出貨首款 AI ASIC [[22. TrendForce]](#ref-22)。
- **TrendForce 估計第三季全球智慧型手機產量降至 2.63 億支，年減 19.9%。** 當季低成本記憶體庫存已大致耗盡、合約價持續上漲，產量在此背景下下滑；TrendForce 預期 2027 年上半年 DRAM 價格可能續漲，各價位手機價格面臨上行壓力 [[23. TrendForce]](#ref-23)。
- **TrendForce 預估 2031 年 EML 與 CW-DFB 雷射晶片需求分別達 8.76 億顆與 40.71 億顆。** CW-DFB LD 用於矽光子可插拔收發器、近封裝光學（NPO）與共封裝光學（CPO）；EML 的供應商僅有 Lumentum、博通等少數業者 [[24. TrendForce]](#ref-24)。

<a id="hl-infrastructure"></a>
### 網路/伺服器等基礎

- **Azure 儲存服務 12 月 13 日至 14 日多區域故障，初步事後檢討指向 Host Agent 的潛在缺陷被一次內部授權的資安掃描觸發。** 故障自 13 日 17:20 UTC 起，14 日 04:30 UTC 恢復逾 99.9% 受影響的資料存取，其餘於 11:55 UTC 全數恢復，資料持久性未受影響；VM、SQL Database、Cosmos DB、Key Vault、AKS 等相依服務都受波及 [[25. Azure Status]](#ref-25)。Microsoft 在事故期間暫停了全球的部署作業，永久修補預計 2027 年 4 月完成。
- **Cloudflare 與 RIPE NCC 分析 11 月 18 日 RPKI 信任錨憑證更新出錯時的 BGP 狀況，建議 RPKI-ROV 採 fail open。** 該憑證在生效前就進入發布流程，依賴方最多有 15 分鐘看到尚未生效的憑證；對尚未實作 RFC 10097 的驗證器而言，信任錨憑證一旦失效，底下的資料會全部從驗證結果消失，RIS 路由收集器因此多看到數以千計原本 Invalid 的前綴 [[26. Cloudflare Blog]](#ref-26)。文章也建議依 RFC 10102 不要把驗證狀態寫進會傳給 eBGP 鄰居的路由屬性。
- **Cloudflare Programmable Flow Protection 對 Magic Transit 客戶正式上市，客戶可用 C 撰寫逐封包的 UDP 過濾程式。** 程式編譯成 eBPF，在接收封包的伺服器於使用者空間執行，位於既有 DDoS 防護之後；程式無法執行時封包預設放行，另開源了驗證器 pfp-verifier [[27. Cloudflare Blog]](#ref-27)。
- **AWS Network Firewall 的主動威脅防禦受管規則群組，新增 ARTEX、HexStrike、PentAGI 等代理式攻擊框架的入侵指標。** 已使用該規則群組的客戶不必自行更新規則，防火牆會封鎖往來於這些框架相關基礎設施的流量；該規則群組在 Network Firewall 政策中預設啟用 [[28. AWS What's New]](#ref-28)。

<a id="hl-fintech"></a>
### 金融科技

- **FDIC 依 GENIUS 法案採用最終規則，建立受 FDIC 監管的存款機構透過子公司發行支付型穩定幣的核准程序。** 規則同時訂定審慎與風險管理、揭露與申報、託管與保管服務的要求，並釐清代幣化存款的處理，自 2027 年 1 月 18 日生效 [[29. Federal Register]](#ref-29)。
- **SEC 通過廢止 Regulation NMS 第 611 條與第 610(e) 條。** 第 611 條禁止 NMS 股票的穿價成交，第 610(e) 條限制鎖定與交叉報價；SEC 新聞稿預期大型機構委託單的執行品質會改善，平均零售執行品質不太可能有顯著變化 [[30. U.S. SEC]](#ref-30)。新聞稿稱券商處理客戶委託、履行最佳執行義務會有更大彈性。
- **據路透引述消息人士，摩根大通目標在明年 7 月 1 日前開始部署後量子加密，但不預期屆時能全部完成。** 中央社綜合外電報導，美銀證券分析師報告指出，銀行原先多把轉換時程訂在 2030 年或更晚，現在正重新評估；報導指銀行要先盤點現有加密技術的使用範圍；美銀分析師寫道，加密技術遍布伺服器、客戶裝置與員工筆電，工程同時涉及軟硬體 [[31. 中央社]](#ref-31)。
- **2026 台北金融科技展登場，金融業展出 AI 客服、AI 分行嚮導與人臉辨識投保等應用。** 中信銀的 AI 分行嚮導已導入 10 家分行、預計明年拓展到 60 家；國泰人壽的人臉辨識目前在創新試辦中，涵蓋 5 大場景、累計 30 萬客戶體驗；華南銀行以情境模擬展示 Deepfake 視訊防偽 [[32. 中央社]](#ref-32)。以上數字為各金融機構在展會上的說法。

<a id="hl-healthtech"></a>
### 醫療科技

- **FDA 核准 GRAIL 的 Galleri，這是第一個獲 FDA 核准的多癌種偵測血液檢測，適用於 50 歲以上成人。** 檢測分析血中游離 DNA 的甲基化型態；PATHFINDER 2 研究中偵測出 35% 的癌症、偽陽性率 0.15%，FDA 說明主要風險為偽陽性與偽陰性 [[33. U.S. FDA]](#ref-33)。
- **Nature Medicine 發表開源推理模型 RaDaR 的罕病診斷隨機化醫師輔助試驗，輔助使醫師診斷準確率比僅用網路搜尋高 21.4 個百分點。** RaDaR 參數 320 億，以公開病例與合成病例訓練；回溯性研究中，它在臨床懷疑該診斷前已把最終診斷排進前五名建議的比例為 61.1%，平均提早 1.9 個月 [[34. Nature Medicine]](#ref-34)。
- **FDA 提出近 40 年來首次大幅修改臨床試驗法規框架的規則提案，並選出九組 Expedited IND 試辦配對。** 提案要更新規定以涵蓋採用數位健康技術與新型資料來源的現代臨床試驗，並刪減部分文書要求；FDA 代理局長 Sara Brenner 表示現行法規自 1987 年以來未有重大修訂，以上仍為提案 [[35. U.S. FDA]](#ref-35)。
- **FDA 首度授權兩款 xylazine 偵測檢測，並同時建立「濫用藥物檢測系統」新分類規則。** 其中一款是五分鐘內目視判讀的側向流動試紙，可在店頭自購；授權走 De Novo 途徑，未來同類產品可走 510(k) 上市 [[36. U.S. FDA]](#ref-36)。
- **食藥署規劃事後避孕藥試辦「處方、指示」雙軌制，民眾經線上系統初步評估後持 QR Code 到指定藥局。** 中央社報導，食藥署藥品組長林意筑表示，規劃由藥師評估後給藥並完成給藥紀錄，系統建置將兼顧資料保護與隱私；食藥署表示預計 2027 年第 1 季公布試辦計畫 [[37. 中央社]](#ref-37)。

<a id="hl-logistics"></a>
### 運輸物流

- **Kodiak AI 的無人駕駛大型卡車已在德州 I-45 每天為 IKEA 運貨，車內沒有安全員。** TechCrunch 報導，目前只有一輛無人卡車上路，公司表示計畫在 2026 年底前讓五輛上路；12 月 5 日之前車上都有安全員 [[38. TechCrunch]](#ref-38)。
- **Waymo 更新安全影響資料中心，涵蓋截至 2026 年 9 月、3.39 億英里的完全自駕里程，並新增六個城市的資料。** Waymo 稱與人類駕駛相比，嚴重傷害以上事故減少 95%、任何傷害回報事故減少 84% [[39. Waymo]](#ref-39)。以上皆為 Waymo 自行揭露的數據。
- **一輛無乘客的 Tesla Cybercab 在德州 Round Rock 撞上路邊屏障，NHTSA 表示已知悉並與 Tesla 聯繫，但未展開正式調查。** TechCrunch 引述警方初步調查，該車是為閃避潛在碰撞而採取閃避動作，沒有人受傷 [[40. TechCrunch]](#ref-40)。
- **歐盟國家投票通過 Tesla 的輔助駕駛系統；德國聯邦交通部表示，Tesla 同意以限速、更名與改善駕駛監控等調整取得核准。** TechCrunch 報導，Tesla 表示待歐盟執行委員會公布核准後將開始推出；在歐洲該功能改稱 Tesla Assisted Driving [[41. TechCrunch]](#ref-41)。
- **台灣高鐵與 JR 東海簽署合作備忘錄，34 組列車汰換以 S0 系為優先參考車型，目標 2033 年開始交車。** 中央社報導，JR 東海會長表示 S0 系搭載自動駕駛系統，地震時可更早預警停車 [[42. 中央社]](#ref-42)。原頁只稱 S0 系為優先參考車型、雙方將深入討論，未提及 S0 系的採購合約。

<a id="hl-proptech"></a>
### 房地產與室內外裝潢

- **國土署說明營建土石方新制草案，清運車輛皆須裝 GPS 車機，運輸軌跡可追蹤與查核。** 新制要讓土方從產出、運送到去化全程可追蹤，只能送往合法場所，再利用須經主管機關核准；目前仍為草案說明會、徵詢意見階段 [[43. 內政部]](#ref-43)。
- **MIT 媒體實驗室以機械手臂把海藻酸鹽電紡成奈米纖維，做出每平方公尺約 2 公克的建築膜結構。** 示範亭為 3.25 公尺的圓頂，原頁稱用料約為 ETFE 薄膜的 175 分之 1，膜遇水可溶解並重複使用；目前膜材仍脆弱，較適合室內與展覽 [[44. MIT News]](#ref-44)。
- **熊谷組與住友林業施工的銀座 12 層混合木造飯店，首度在實案採用熊谷組可達 2 小時耐火的「ドレスウッドCFT柱」。** ITmedia BUILT 報導，計畫另採用拆解時可分離回收的木質耐火部材，2026 年 10 月動工、預定 2029 年 10 月開業 [[45. ITmedia BUILT]](#ref-45)。
- **MVRDV 與 Y.C. Hsu Architect & Associates 為台電在彰化濱海工業區完成「Sun Rock」，外殼幾乎全覆 2,270 片光電板。** ArchDaily 報導，大樓用來存放與維護再生能源設備，建築師預期年發電約 100 萬度 [[46. ArchDaily]](#ref-46)。發電量為建築師估算。

<a id="hl-arts"></a>
### 現場表演藝術

- **Sphere Entertainment 與環球度假村宣布有意在奧蘭多興建約 1.8 萬席的 Sphere 場館。** 新館將配備 16K x 16K 的內部 LED 媒體平面、Sphere Immersive Sound、觸覺座椅與 4D 環境特效；Sphere 與 VICI Properties 就融資達成原則協議，整案仍待簽訂正式協議 [[47. NBCUniversal]](#ref-47)。
- **「神隱少女」舞台劇新版世界巡演首站在國家戲劇院，以演員、木偶與舞台機關的精密配合呈現。** 中央社報導，演出自 12 月 17 日起，目前預計演到 2027 年 1 月 31 日，場次已從 50 場加開至 52 場 [[48. 中央社]](#ref-48)。
- **蔡依林台北大巨蛋 6 場約 24 萬張門票開賣時，售票系統一度異常，畫面跳出「偵測異常流量」警示。** 中央社報導，很多人無法登入，也有粉絲在社群留言稱一直被登出，也有人刷卡失敗，報導列出的可能原因包括發卡銀行授權壅塞、重複 3D 驗證等；原頁只稱因大批粉絲短時間湧入造成異常，未說明進一步的技術原因 [[49. 中央社]](#ref-49)。
- **美國參議員舒默要求 StubHub 撤回新的仲裁條款，否則將呼籲 FTC 調查。** TicketNews 報導，修訂條款取消先前對求償 1 萬美元以下的顧客、經請求即代付仲裁費的承諾，非正式爭議解決期由 30 天延長為 90 天；StubHub 回應修訂與其他公司的服務條款一致 [[50. TicketNews]](#ref-50)。

<a id="hl-entertainment"></a>
### 影視音樂

- **Spotify 更新 Local Files，使用者可匯入自己的音訊並在手機、電腦與電視播放。** 匯入檔案預設私人，可分享給最多 10 人；Spotify 說明匯入音訊不產生版稅、不能變現，也不會出現在搜尋、推薦或排行榜 [[51. Spotify Newsroom]](#ref-51)。
- **Deadline 報導，全 AI 長片《Gods Don't Give Gifts》將於 1 月 22 日在美加數百家戲院首映。** 片子由 AI 公司 Fable 發行，被稱為首部獲得中等規模院線上映的全 AI 長片，上映檔數未定，出資方預期少於 1,000；放映前會播放呈現人類協作者的幕後花絮 [[52. Deadline]](#ref-52)。
- **Netflix 說明如何在開發者自選框架與模型下隔離、觀測並管控 AI 代理。** 作法是在代理外加一層隔離：Linux 用 bubblewrap、macOS 用 seatbelt，搭配控管流量的 MITM 代理；代理拿不到真實憑證，政策以 protobuf 定義 [[53. Netflix TechBlog]](#ref-53)。原本由各團隊訂政策的做法讓允許清單膨脹，改用「zones」讓特定指令升級執行也沒有幫助；Netflix 稱已大致不再大規模使用該機制，改由平台統一制定政策。
- **Netflix 證實取得 2030 與 2034 年世界盃在美國的英語與西班牙語轉播權，每屆 104 場全程直播。** 中央社綜合外電報導，觀眾可透過所有訂閱方案收看；協議金額據報導最高 40 億美元，並非官方公布 [[54. 中央社]](#ref-54)。
- **文化部補助的動畫新秀孵育計畫第 4 屆成果發表，部分提案運用 AI 輔助製作，6 組全數完成台語配音版本。** 中央社報導，今年另增含 Blender 3D 零基礎培訓的職前夏令營，其中一隊以 AI 工具 Core Studio 製作提案樣片 [[55. 中央社]](#ref-55)。

<a id="hl-others"></a>
### 其他領域科技應用突破

- **NASA 讓飛機與地面站之間傳送單一光子，NASA 稱這是美國研究人員的首例。** 原頁圖說標示 2026 年 10 月的測試畫面，內文稱第一階段飛行測試於 12 月結束；地面端以屋頂望遠鏡即時追蹤 Pilatus PC-12 並維持雷射量子連結；原頁說明量子網路常用光纖、較適合短距離，飛機可望補足距離落差 [[56. NASA]](#ref-56)。
- **MIT 林肯實驗室的鑽石氮空缺向量磁感測器已技轉業界，可望在 GPS 受干擾時以地磁導航。** 它能同時量測磁場大小與方向，2022 年飛行測試中，一般條件下準確度為純量平台的 2 倍；感測器已於 2025 年轉移給 Frequency Electronics [[57. MIT News]](#ref-57)。
- **三組團隊在極端高壓下實現約 0°C（273 K）的超導，結果同日刊登於 Nature。** 材料由氫、鑭與鈧組成，須在鑽石砧壓腔中承受比海平面大氣高數百萬倍的壓力，Nature 新聞稱不太可能有實際應用；Ames 國家實驗室物理學家 Paul Canfield 表示，作為原理驗證意義重大 [[58. Nature]](#ref-58)。
- **ESA 會員國首度投票決定建立自主載人發射能力，改撥 1 億歐元用於定期往返軌道運送太空人。** Nature 報導，ESA 局長稱目標在十年內執行首次歐洲獨立載人任務，完整提案要到 2028 年下次部長級會議才表決 [[59. Nature]](#ref-59)。
- **清大與新加坡、紐西蘭團隊開發超快二維電子光譜平台，可記錄分子中電子與能量的瞬間變化。** 中央社報導，新光學模組 CLIMBS 連續量測 60 分鐘的時間差波動約 16 阿秒，平台可產生持續 3.7 飛秒的脈衝，結果刊登於 Laser & Photonics Reviews [[60. 中央社]](#ref-60)。

<a id="trends"></a>
## 趨勢分析

<a id="tr-ai"></a>
### AI 科技

- **模型越分越細，各有各的用途。** Google 同一週推出主打高用量與子代理的 Helium 與只回機率分數的 Decision 2 [[1. Google Blog]](#ref-1) [[3. Google Blog]](#ref-3)，OpenAI 則把語音模型延伸到視訊 [[2. OpenAI]](#ref-2)。高頻路由、評分分類、即時互動各有專用模型，Google 的兩款也各有計價方式，系統設計時可以按工作型態拆開，而不是全部丟給同一個旗艦模型。
- **開放權重與硬體介面都還在預覽階段。** Mistral 5 Nano 標榜單張 Hopper GPU 可跑 [[4. Mistral AI]](#ref-4)，MHS 則延伸到記憶體與功耗受限的裝置 [[5. Anthropic]](#ref-5)；前者是預覽版、後者是研究預覽且開源尚在準備，現在適合評估，不適合押上正式環境。
- **台灣的 AI 治理開始進入個別領域。** 勞動部表示職場 AI 指引不增加企業新的法定義務，但指引已寫明人事決定「最終仍宜由人員判斷」並由雇主負責 [[6. CIO Taiwan]](#ref-6)，做 HR 相關系統的人可以先把人工覆核設計進流程。

<a id="tr-software"></a>
### 軟體工程

- **AI 寫的程式碼，責任仍歸人。** Go 專案期待貢獻者先自行審閱並能解釋每一行改動，並明訂 AI 工具不得列為共同作者 [[9. The Go Blog]](#ref-9)。Claude Code 這期修掉 find 指令誤刪被排除資料夾內檔案的問題並改為拒絕執行 [[7. GitHub]](#ref-7)，也提醒代理代跑的檔案操作需要工具層的防呆。
- **IDE 正變成代理的執行場所。** Xcode 內建助理現在可選 Claude Agent、Codex 與 Copilot [[11. iThome]](#ref-11)；VS Code 讓代理工作階段跨裝置接續，排程自動化（預覽）也能在背景主機執行 [[8. Visual Studio Code]](#ref-8)。VS Code 這種做法的代價是開發主機要保持上線。
- **語言工具鏈在減輕建置與發行負擔，但都有遷移成本。** Go 1.28 候選版建置通常快約 20%，但部分整數直接轉字串的寫法改為編譯錯誤 [[10. iThome]](#ref-10)；Python abi3t 可望減少 wheel 數量，但既有擴充套件要改原始碼 [[12. Python Insider]](#ref-12)。

<a id="tr-security"></a>
### 軟硬體資訊安全

- **代理式攻擊框架出現在軟體供應鏈攻擊，防守方的產品也在同期納入相關防護。** Microsoft 評估 DEUTZ 更新通道事件的攻擊者使用了代理式攻擊框架 [[17. Microsoft Security Blog]](#ref-17)，AWS 把 ARTEX 等框架的入侵指標加進受管規則 [[28. AWS What's New]](#ref-28)，Google 則把前沿資安模型限縮給審核過的防守方 [[18. Google Blog]](#ref-18)。廠商軟體的自動更新來源，也要當成攻擊面來看。
- **修補量大，先排序再把速度用在高風險弱點。** CISA 單次列入 22 個 KEV [[16. CISA]](#ref-16)，資安署引用 FIRST 推估 2026 年公開揭露的 CVE 將超過 6 萬 6 千個，並以曝露、已知利用、可自動化與技術影響四項指標排出期限 [[19. 中央社]](#ref-19)。Node.js、PHP 與 Go 本期都有安全性版本 [[13. Node.js Blog]](#ref-13) [[14. PHP.net]](#ref-14) [[15. Go 官方文件]](#ref-15)，可以照這套指標決定先修哪一個。
- **執行環境層的漏洞，應用程式碼擋不住。** Node.js 的 JSON.parse 漏洞連 try/catch 都無法避免 [[13. Node.js Blog]](#ref-13)；這類問題只能靠升級執行環境與重建映像檔處理，容器基底映像的更新流程要跟得上。

<a id="tr-hardware"></a>
### 硬體或軟硬整合

- **記憶體吃緊出現在消費性產品。** TrendForce 指出低成本記憶體庫存已大致耗盡、合約價上漲，同期第三季手機產量年減 19.9% [[23. TrendForce]](#ref-23)；Apple 執行長也說消費性產品的記憶體仍然吃緊，並以約 85 億美元承諾向 Micron 採購美國製造的記憶體 [[21. Apple Newsroom]](#ref-21)。
- **IC 設計營收集中於輝達，同一週有兩項美國製造的擴產宣布。** 輝達占前十大 IC 設計業者營收近 65% [[22. TrendForce]](#ref-22)；台積電德州 2 奈米廠 [[20. 中央社]](#ref-20) 與 Micron 維吉尼亞州擴產 [[21. Apple Newsroom]](#ref-21) 都在同一週宣布。
- **光通訊元件成為大廠卡位的對象。** TrendForce 指出輝達、Google、Meta 為搶 AI 算力而卡位上游雷射晶片產能 [[24. TrendForce]](#ref-24)；EML 技術門檻高、供應商少，擴產不易。

<a id="tr-infrastructure"></a>
### 網路/伺服器等基礎

- **本期兩篇事故檢討的起點都在營運流程本身。** Azure 的儲存故障由一次內部授權的資安掃描觸發 Host Agent 缺陷，Azure 稱未發現惡意活動或未授權存取的證據 [[25. Azure Status]](#ref-25)；RIPE NCC 一案則是信任錨憑證的發布早於有效期開始，依賴方最多有 15 分鐘看到尚未生效的憑證 [[26. Cloudflare Blog]](#ref-26)。
- **故障時放行（fail open）是兩篇文章共同的設計選擇。** PFP 的客戶程式無法執行時預設放行 [[27. Cloudflare Blog]](#ref-27)，RPKI 分析也建議 ROV 採 fail open [[26. Cloudflare Blog]](#ref-26)；RPKI 一文稱 fail open 仍是最安全、也最常見的做法。
- **網路防護可以自己寫，也可以交給供應商管。** Cloudflare 讓客戶用 C 寫 eBPF 程式過濾自有協定 [[27. Cloudflare Blog]](#ref-27)，AWS 則由受管規則群組封鎖往來於這些框架相關基礎設施的流量 [[28. AWS What's New]](#ref-28)；前者由熟悉協定的客戶自訂判斷邏輯，後者由 AWS 代為加入指標，客戶不必自行研究或維護規則。

<a id="tr-fintech"></a>
### 金融科技

- **後量子密碼遷移在金融業提前。** 據路透引述消息人士，摩根大通目標明年 7 月前開始部署 [[31. 中央社]](#ref-31)；美銀證券分析師報告指銀行原先多訂在 2030 年或更晚，現在正重新評估。
- **美國監管同時在補規則與刪規則。** FDIC 為支付型穩定幣補上最終規則，並釐清代幣化存款在存款保險規則下的處理 [[29. Federal Register]](#ref-29)；SEC 則通過廢止 2005 年訂定的穿價成交規則，修正案在刊登 Federal Register 後 180 天生效 [[30. U.S. SEC]](#ref-30)。兩者方向不同。
- **台灣金融業在展會上展出的 AI 應用包含客服與身分驗證。** 台北金融科技展有 AI 客服、AI 分行嚮導、人臉辨識投保與 Deepfake 視訊防偽等展示，其中人臉辨識投保仍屬試辦 [[32. 中央社]](#ref-32)。

<a id="tr-healthtech"></a>
### 醫療科技

- **AI 與分子檢測都在走臨床驗證的路。** RaDaR 做了隨機化醫師輔助試驗 [[34. Nature Medicine]](#ref-34)，Galleri 依兩項大型研究取得上市前核准 [[33. U.S. FDA]](#ref-33)。
- **法規路徑在更新，數位工具出現在提案與試辦規劃裡。** FDA 的臨床試驗提案納入數位健康技術與新型資料來源 [[35. U.S. FDA]](#ref-35)，xylazine 檢測的 De Novo 建立新分類讓後續產品可走 510(k) [[36. U.S. FDA]](#ref-36)；台灣事後避孕藥試辦則規劃以線上評估與 QR Code 串起藥局流程 [[37. 中央社]](#ref-37)。

<a id="tr-logistics"></a>
### 運輸物流

- **自駕與輔助駕駛同週出現事故、核准與自揭數據。** Kodiak 拿掉安全員 [[38. TechCrunch]](#ref-38)、Cybercab 發生撞擊事故 [[40. TechCrunch]](#ref-40)、Waymo 公布自揭的安全數據 [[39. Waymo]](#ref-39)，Tesla 需駕駛監督的輔助駕駛系統則以限速、更名與駕駛監控換得歐盟國家核准 [[41. TechCrunch]](#ref-41)。
- **高鐵把車隊擴充與更新排進未來 10 年。** 高鐵的列車汰換目標 2033 年起交車，S0 系仍只是優先參考車型 [[42. 中央社]](#ref-42)。

<a id="tr-proptech"></a>
### 房地產與室內外裝潢

- **營建管理的重點在可追蹤。** 國土署說明土石方清運車輛皆須裝 GPS 車機、流向全程可查 [[43. 內政部]](#ref-43)。
- **建材與外殼的新做法分屬不同成熟度。** 木造高樓的耐火柱 [[45. ITmedia BUILT]](#ref-45)、海藻電紡膜 [[44. MIT News]](#ref-44) 與全覆光電板的外殼 [[46. ArchDaily]](#ref-46) 中，木造飯店已動工，海藻膜目前較適合室內與展覽，光電外殼已完工、發電量為建築師估算。

<a id="tr-arts"></a>
### 現場表演藝術

- **售票系統要扛的是尖峰流量與支付串接。** 蔡依林演唱會開賣時，報導稱大批粉絲短時間湧入造成系統異常，刷卡失敗的可能原因則列出發卡銀行授權壅塞與重複 3D 驗證 [[49. 中央社]](#ref-49)；票務平台的爭議也延伸到消費者條款 [[50. TicketNews]](#ref-50)。
- **沉浸式場館與舞台機關各走各的路。** Sphere 靠 16K LED 與觸覺座椅 [[47. NBCUniversal]](#ref-47)，「神隱少女」則靠演員、木偶與舞台機關的配合 [[48. 中央社]](#ref-48)；前者仍在計畫階段。

<a id="tr-entertainment"></a>
### 影視音樂

- **AI 在影視公司同時出現在製作、內容與工程端。** 動畫新秀用 AI 輔助製作提案樣片 [[55. 中央社]](#ref-55)，全 AI 長片準備院線上映 [[52. Deadline]](#ref-52)，Netflix 則替員工使用的 AI 代理建起隔離與觀測層 [[53. Netflix TechBlog]](#ref-53)。
- **串流平台持續擴充功能與內容。** Spotify 說明匯入音訊不產生版稅、不進搜尋與推薦 [[51. Spotify Newsroom]](#ref-51)；Netflix 則取得世界盃在美國的轉播權，觀眾可透過所有訂閱方案收看 [[54. 中央社]](#ref-54)。

<a id="tr-others"></a>
### 其他領域科技應用突破

- **量子技術開始做實地測試。** NASA 在飛機與地面之間傳送單一光子 [[56. NASA]](#ref-56)，MIT 的量子磁感測器已飛行測試並技轉業界 [[57. MIT News]](#ref-57)。
- **精密量測工具持續改良。** 清大的超快光譜平台是實驗室量測工具，兩道雷射的時間差波動約 16 阿秒 [[60. 中央社]](#ref-60)。
- **超導紀錄獲得重複驗證。** 約 0°C 的超導由吉林大學團隊做出、另兩個實驗室隨後確認，三組結果同日發表 [[58. Nature]](#ref-58)；Nature 新聞提到該領域曾有資料造假事件，物理學家樂見這次結果獲得重複。
- **歐洲載人太空計畫才起步。** ESA 的完整提案要等 2028 年下次部長級會議才表決 [[59. Nature]](#ref-59)。

<a id="references"></a>
## 參考資料

| 編號 | 文章標題與搜尋連結 | 一句話繁體中文結論或亮點 | 發布日期 | 來源資料網址與名稱 | 分類 |
| :--- | :--- | :--- | :--- | :--- | :--- |
| <a id="ref-1"></a>1 | [Introducing Gemini Helium](https://www.google.com/search?q=Google+Gemini+Helium) | Google 推出 Gemini Helium，定位為高用量與平行子代理用的快速、低成本模型。 | 2026-12-18 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/) | AI 科技 |
| <a id="ref-2"></a>2 | [Introducing GPT‑Live‑1.2 with full-duplex video](https://www.google.com/search?q=OpenAI+GPT-Live-1.2+full-duplex+video) | OpenAI 推出 GPT-Live-1.2，語音模型可同時聆聽、說話與觀看即時視訊。 | 2026-12-18 | [OpenAI](https://openai.com/index/introducing-gpt-live-1-2) | AI 科技 |
| <a id="ref-3"></a>3 | [Gemini Decision 2: A frontier decision model](https://www.google.com/search?q=Google+Gemini+Decision+2+decision+model) | Google 發表 Gemini Decision 2，針對固定問題一次回傳各選項的機率分數。 | 2026-12-15 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-decision-2/) | AI 科技 |
| <a id="ref-4"></a>4 | [Mistral 5. Nano and Flash](https://www.google.com/search?q=Mistral+5+Nano+Flash+open-weight) | Mistral 5 預覽版釋出 Nano 與 Flash 兩款開放權重模型。 | 2026-12-17 | [Mistral AI](https://mistral.ai/news/mistral-5/) | AI 科技 |
| <a id="ref-5"></a>5 | [Advancing the Model Hardware Standard with Arm](https://www.google.com/search?q=Anthropic+Arm+Model+Hardware+Standard) | Anthropic 與 Arm 擴展 Model Hardware Standard，目前仍為研究預覽。 | 2026-12-16 | [Anthropic](https://www.anthropic.com/news/model-hardware-standard-arm) | AI 科技 |
| <a id="ref-6"></a>6 | [數發部、勞動部發布職場 AI 指引，明定供應商責任](https://www.google.com/search?q=%E6%95%B8%E7%99%BC%E9%83%A8+%E5%8B%9E%E5%8B%95%E9%83%A8+%E9%9B%87%E4%B8%BB%E9%81%8B%E7%94%A8%E4%BA%BA%E5%B7%A5%E6%99%BA%E6%85%A7%E4%B9%8B%E5%8B%9E%E5%8B%95%E6%AC%8A%E7%9B%8A%E4%BF%9D%E9%9A%9C%E6%8C%87%E5%BC%95) | 數發部與勞動部發布職場 AI 指引，人事決定最終仍宜由人員判斷。 | 2026-12-16 | [CIO Taiwan](https://www.cio.com.tw/124791/) | AI 科技 |
| <a id="ref-7"></a>7 | [v2.1.353](https://www.google.com/search?q=Claude+Code+v2.1.353+release) | Claude Code v2.1.353 讓 MCP 伺服器的 Skills 正式推出，並修正 find 誤刪問題。 | 2026-12-18 | [GitHub](https://github.com/anthropics/claude-code/releases/tag/v2.1.353) | 軟體工程 |
| <a id="ref-8"></a>8 | [Visual Studio Code 1.151](https://www.google.com/search?q=Visual+Studio+Code+1.151+GitHub+environments) | VS Code 1.151 讓 GitHub environments 正式推出，排程自動化（預覽）可在背景主機執行。 | 2026-12-15 | [Visual Studio Code](https://code.visualstudio.com/updates/v1_151) | 軟體工程 |
| <a id="ref-9"></a>9 | [Go Contributions in the LLM Era](https://www.google.com/search?q=Go+Contributions+in+the+LLM+Era) | Go 專案明訂 LLM 時代的貢獻規範，AI 工具不得列為共同作者。 | 2026-12-14 | [The Go Blog](https://go.dev/blog/llm-era) | 軟體工程 |
| <a id="ref-10"></a>10 | [Go 1.28改善平行編譯機制，建置速度提升約20%](https://www.google.com/search?q=Go+1.28+%E5%80%99%E9%81%B8%E7%89%88+%E5%BB%BA%E7%BD%AE%E9%80%9F%E5%BA%A6+simd) | Go 1.28 首個候選版建置速度通常提升約 20%，並新增 simd 套件。 | 2026-12-18 | [iThome](https://www.ithome.com.tw/news/181467) | 軟體工程 |
| <a id="ref-11"></a>11 | [繼Claude與Codex之後，Apple Xcode正式整合GitHub Copilot](https://www.google.com/search?q=Xcode+27.3+GitHub+Copilot+%E6%95%B4%E5%90%88) | Xcode 27.3 內建 GitHub Copilot，不必另裝延伸套件。 | 2026-12-18 | [iThome](https://www.ithome.com.tw/news/181478) | 軟體工程 |
| <a id="ref-12"></a>12 | [Stable ABI for Free-Threaded Builds](https://www.google.com/search?q=Python+abi3t+PEP+803+free-threaded+stable+ABI) | Python 的 abi3t 讓 Stable ABI 能同時相容自由執行緒與一般建置。 | 2026-12-14 | [Python Insider](https://blog.python.org/2026/12/abi3t/) | 軟體工程 |
| <a id="ref-13"></a>13 | [Node.js 26.15.1 fixes a critical vulnerability in JSON.parse](https://www.google.com/search?q=Node.js+26.15.1+JSON.parse+CVE-2026-143945) | Node.js 26.15.1 修補 JSON.parse 嚴重漏洞，26.x 使用者須升級並重啟。 | 2026-12-17 | [Node.js Blog](https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability) | 軟硬體資訊安全 |
| <a id="ref-14"></a>14 | [PHP 8.2.37, PHP 8.3.38, PHP 8.4.29, PHP 8.5.14, and PHP 8.6.1 Released!](https://www.google.com/search?q=PHP+8.6.1+8.5.14+security+release) | PHP 發布 8.2.37 至 8.6.1 安全性版本，修補 Apache 模組 use-after-free 等漏洞。 | 2026-12-17 | [PHP.net](https://www.php.net/archive/2026.php#2026-12-17-1) | 軟硬體資訊安全 |
| <a id="ref-15"></a>15 | [Release History](https://www.google.com/search?q=Go+1.27.5+1.26.12+security+fix) | Go 1.27.5 含 encoding/json、mime 與 net/http 安全性修補，1.26.12 含 mime 與 net/http。 | 2026-12-08 | [Go 官方文件](https://go.dev/doc/devel/release#go1.27.5) | 軟硬體資訊安全 |
| <a id="ref-16"></a>16 | [CISA Adds 22 Known Exploited Vulnerabilities to Catalog](https://www.google.com/search?q=CISA+adds+22+known+exploited+vulnerabilities+December+2026) | CISA 將 22 個已遭利用漏洞列入 KEV，含 Next.js、Grafana、Argo CD。 | 2026-12-16 | [CISA](https://www.cisa.gov/news-events/alerts/2026/12/16/cisa-adds-22-known-exploited-vulnerabilities-catalog) | 軟硬體資訊安全 |
| <a id="ref-17"></a>17 | [Agentic offensive framework used in software supply chain attack affecting hundreds](https://www.google.com/search?q=Microsoft+agentic+offensive+framework+DEUTZ+SerDia+supply+chain) | Microsoft 調查 DEUTZ SerDia 更新通道遭入侵事件，評估攻擊者使用代理式攻擊框架。 | 2026-12-14 | [Microsoft Security Blog](https://www.microsoft.com/en-us/security/blog/2026/12/14/agentic-offensive-framework-used-software-supply-chain-attack-affecting-hundreds/) | 軟硬體資訊安全 |
| <a id="ref-18"></a>18 | [Advancing frontier cyber defense with Gemini Titanium](https://www.google.com/search?q=Google+Gemini+Titanium+Fairwind+Beacon) | Google 推出資安模型 Gemini Titanium，只開放給 Fairwind Beacon 審核夥伴。 | 2026-12-16 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-models/gemini-titanium-frontier-cyber-defense/) | 軟硬體資訊安全 |
| <a id="ref-19"></a>19 | [AI加速網攻　資安署推指引助機關依風險導向管理弱點](https://www.google.com/search?q=%E8%B3%87%E5%AE%89%E7%BD%B2+%E9%A2%A8%E9%9A%AA%E5%B0%8E%E5%90%91+%E5%BC%B1%E9%BB%9E%E8%99%95%E7%BD%AE%E6%9C%9F%E9%99%90%E8%A9%95%E4%BC%B0%E6%8C%87%E5%BC%95) | 資安署發布風險導向的弱點處置期限指引，依 16 種風險類型分級。 | 2026-12-17 | [中央社](https://www.cna.com.tw/news/afe/202612170348.aspx) | 軟硬體資訊安全 |
| <a id="ref-20"></a>20 | [台積電拍板226億美元德州建廠　魏哲家：先進晶片需求旺](https://www.google.com/search?q=%E5%8F%B0%E7%A9%8D%E9%9B%BB+%E5%BE%B7%E5%B7%9E+%E5%B8%83%E6%8B%89%E5%B7%A6%E6%96%AF%E9%83%A1+226%E5%84%84%E7%BE%8E%E5%85%83) | 台積電拍板投資 226 億美元在德州建置 2 奈米廠。 | 2026-12-16 | [中央社](https://www.cna.com.tw/news/afe/202612160031.aspx) | 硬體或軟硬整合 |
| <a id="ref-21"></a>21 | [Micron and Apple expand partnership with American‑made memory](https://www.google.com/search?q=Micron+Apple+American-made+memory+LPDDR5X+Manassas) | Micron 與 Apple 以約 85 億美元承諾合作美國製造 LPDDR5X。 | 2026-12-16 | [Apple Newsroom](https://www.apple.com/newsroom/2026/12/micron-and-apple-expand-partnership-with-american-made-memory/) | 硬體或軟硬整合 |
| <a id="ref-22"></a>22 | [Global Top Ten IC Design Houses Post 81% YoY Revenue Growth in 3Q26, with Custom Chip Business Driving Broadcom’s Industry-Leading Growth, Says TrendForce](https://www.google.com/search?q=TrendForce+top+ten+IC+design+houses+3Q26) | TrendForce：第三季前十大 IC 設計業者營收年增 81%，輝達占近 65%。 | 2026-12-18 | [TrendForce](https://www.trendforce.com/presscenter/news/20261218-13365.html) | 硬體或軟硬整合 |
| <a id="ref-23"></a>23 | [Global Smartphone Production Falls 19.9% YoY in 3Q26 Amid Soaring Memory Prices, Says TrendForce](https://www.google.com/search?q=TrendForce+smartphone+production+3Q26+memory+prices) | TrendForce：記憶體價格飆升之際，第三季全球手機產量年減 19.9%。 | 2026-12-17 | [TrendForce](https://www.trendforce.com/presscenter/news/20261217-13359.html) | 硬體或軟硬整合 |
| <a id="ref-24"></a>24 | [EML and CW-DFB LD Chips Become Strategic Assets in the AI Era, with Demand Set to Reach 4.95 Billion Units by 2031, Says TrendForce](https://www.google.com/search?q=TrendForce+EML+CW-DFB+laser+chips+2031) | TrendForce：2031 年 EML 與 CW-DFB 雷射晶片需求達 49.5 億顆。 | 2026-12-16 | [TrendForce](https://www.trendforce.com/presscenter/news/20261216-13355.html) | 硬體或軟硬整合 |
| <a id="ref-25"></a>25 | [Preliminary Post Incident Review (PIR) – Azure Storage and dependent services – Failures and unavailability in multiple regions](https://www.google.com/search?q=Azure+Storage+preliminary+PIR+YG6T-SK8) | Azure 儲存服務多區域故障，初步檢討指向內部資安掃描觸發 Host Agent 缺陷。 | 2026-12-14 | [Azure Status](https://azure.status.microsoft/en-us/status/history/?trackingId=YG6T-SK8) | 網路/伺服器等基礎 |
| <a id="ref-26"></a>26 | [Observing BGP during an RPKI outage](https://www.google.com/search?q=Cloudflare+Observing+BGP+during+an+RPKI+outage) | Cloudflare 與 RIPE NCC 分析 RPKI 信任錨憑證出錯期間的 BGP，建議 ROV 採 fail open。 | 2026-12-18 | [Cloudflare Blog](https://blog.cloudflare.com/bgp-during-rpki-outage/) | 網路/伺服器等基礎 |
| <a id="ref-27"></a>27 | [Programmable Flow Protection is now generally available](https://www.google.com/search?q=Cloudflare+Programmable+Flow+Protection+generally+available) | Cloudflare Programmable Flow Protection 正式上市，客戶可用 C 撰寫 UDP 過濾程式。 | 2026-12-14 | [Cloudflare Blog](https://blog.cloudflare.com/programmable-flow-protection-ga/) | 網路/伺服器等基礎 |
| <a id="ref-28"></a>28 | [AWS Network Firewall now detects Agentic Offensive Frameworks](https://www.google.com/search?q=AWS+Network+Firewall+agentic+offensive+frameworks) | AWS Network Firewall 受管規則新增代理式攻擊框架的入侵指標。 | 2026-12-14 | [AWS What's New](https://aws.amazon.com/about-aws/whats-new/2026/12/aws-network-firewall-agentic-offensive-frameworks) | 網路/伺服器等基礎 |
| <a id="ref-29"></a>29 | [Approval Requirements for Issuance of Payment Stablecoins by Subsidiaries of FDIC-Supervised Insured Depository Institutions and GENIUS Act Requirements and Standards for FDIC-Supervised Permitted Payment Stablecoin Issuers and Insured Depository Institutions](https://www.google.com/search?q=FDIC+GENIUS+Act+final+rule+payment+stablecoins) | FDIC 依 GENIUS 法案採用支付型穩定幣最終規則，2027 年 1 月 18 日生效。 | 2026-12-14 | [Federal Register](https://www.federalregister.gov/documents/2026/12/14/2026-25361/approval-requirements-for-issuance-of-payment-stablecoins-by-subsidiaries-of-fdic-supervised-insured) | 金融科技 |
| <a id="ref-30"></a>30 | [SEC Rescinds Regulation NMS Rules 611 and 610(e)](https://www.google.com/search?q=SEC+rescinds+Regulation+NMS+Rule+611+610%28e%29) | SEC 通過廢止 Regulation NMS 第 611 條與第 610(e) 條。 | 2026-12-18 | [U.S. SEC](https://www.sec.gov/newsroom/press-releases/2026-136-sec-rescinds-regulation-nms-rules-611-610e) | 金融科技 |
| <a id="ref-31"></a>31 | [路透：摩根大通拚明年7月導入後量子加密技術　因應AI威脅](https://www.google.com/search?q=%E6%91%A9%E6%A0%B9%E5%A4%A7%E9%80%9A+%E5%BE%8C%E9%87%8F%E5%AD%90%E5%8A%A0%E5%AF%86+%E8%B7%AF%E9%80%8F+2027%E5%B9%B47%E6%9C%88) | 據路透報導，摩根大通目標明年 7 月前開始部署後量子加密。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/ait/202612180192.aspx) | 金融科技 |
| <a id="ref-32"></a>32 | [從AI客服到人臉辨識投保　金融業秀AI應用拚提升服務體驗](https://www.google.com/search?q=2026+%E5%8F%B0%E5%8C%97%E9%87%91%E8%9E%8D%E7%A7%91%E6%8A%80%E5%B1%95+AI+%E5%88%86%E8%A1%8C%E5%9A%AE%E5%B0%8E+%E4%BA%BA%E8%87%89%E8%BE%A8%E8%AD%98%E6%8A%95%E4%BF%9D) | 台北金融科技展登場，金融業展出 AI 客服、AI 分行嚮導與人臉辨識投保等應用。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/afe/202612180215.aspx) | 金融科技 |
| <a id="ref-33"></a>33 | [First FDA Approval for Multi-Cancer Detection Blood Test for Adults Aged 50 and Older](https://www.google.com/search?q=FDA+approval+Galleri+multi-cancer+detection) | FDA 核准首個多癌種偵測血液檢測 Galleri。 | 2026-12-15 | [U.S. FDA](https://www.fda.gov/news-events/press-announcements/first-fda-approval-multi-cancer-detection-blood-test-adults-aged-50-and-older) | 醫療科技 |
| <a id="ref-34"></a>34 | [A reasoning large language model for rare-disease diagnosis: a randomized AI physician-assistance trial](https://www.google.com/search?q=RaDaR+rare+disease+reasoning+LLM+Nature+Medicine) | Nature Medicine 發表開源推理模型 RaDaR 的罕病診斷隨機化試驗。 | 2026-12-09 | [Nature Medicine](https://www.nature.com/articles/s41591-026-04765-0) | 醫療科技 |
| <a id="ref-35"></a>35 | [FDA Proposes First Major Clinical Trial Regulatory Overhaul in 40 Years, Advances Operation TrialBlazer](https://www.google.com/search?q=FDA+Operation+TrialBlazer+clinical+trial+proposed+rule) | FDA 提出近 40 年來首次大幅修改臨床試驗法規的規則提案。 | 2026-12-18 | [U.S. FDA](https://www.fda.gov/news-events/press-announcements/fda-proposes-first-major-clinical-trial-regulatory-overhaul-40-years-advances-operation-trialblazer) | 醫療科技 |
| <a id="ref-36"></a>36 | [FDA Grants First Authorizations for Xylazine Detection Tests for Human Use](https://www.google.com/search?q=FDA+xylazine+detection+tests+De+Novo) | FDA 首度授權兩款 xylazine 偵測檢測，並建立新分類規則。 | 2026-12-18 | [U.S. FDA](https://www.fda.gov/news-events/press-announcements/fda-grants-first-authorizations-xylazine-detection-tests-human-use) | 醫療科技 |
| <a id="ref-37"></a>37 | [事後避孕藥試辦雙軌制　線上取碼到指定藥局服用](https://www.google.com/search?q=%E4%BA%8B%E5%BE%8C%E9%81%BF%E5%AD%95%E8%97%A5+%E9%9B%99%E8%BB%8C%E5%88%B6+%E8%A9%A6%E8%BE%A6+QR%E7%A2%BC+%E8%97%A5%E5%B1%80) | 食藥署規劃事後避孕藥雙軌制試辦，以線上評估與 QR Code 串接藥局。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/ahel/202612180344.aspx) | 醫療科技 |
| <a id="ref-38"></a>38 | [Kodiak AI makes the leap to commercial driverless trucking on public highways](https://www.google.com/search?q=Kodiak+AI+driverless+trucking+IKEA+I-45) | Kodiak AI 的無人駕駛卡車在德州高速公路為 IKEA 運貨，車內無安全員。 | 2026-12-14 | [TechCrunch](https://techcrunch.com/2026/12/14/kodiak-ai-makes-the-leap-to-commercial-driverless-trucking-on-public-highways/) | 運輸物流 |
| <a id="ref-39"></a>39 | [339 Million Miles Later: New Data Shows Waymo Prevents Over Two Injury Crashes Every Day](https://www.google.com/search?q=Waymo+Safety+Impact+Data+Hub+339+million+miles) | Waymo 更新安全影響資料中心，涵蓋 3.39 億英里並新增六個城市。 | 2026-12-16 | [Waymo](https://waymo.com/blog/shorts/dec2026safetyhub/) | 運輸物流 |
| <a id="ref-40"></a>40 | [Tesla Cybercab crash in Texas comes amid robotaxi expansion](https://www.google.com/search?q=Tesla+Cybercab+crash+Round+Rock+NHTSA) | Tesla Cybercab 在德州 Round Rock 撞上路邊屏障，NHTSA 表示已知悉。 | 2026-12-17 | [TechCrunch](https://techcrunch.com/2026/12/17/tesla-cybercab-crash-in-texas-comes-amid-robotaxi-expansion/) | 運輸物流 |
| <a id="ref-41"></a>41 | [Tesla gets green light to sell its assisted-driving software across the EU](https://www.google.com/search?q=Tesla+assisted+driving+EU+approval+RDW) | 歐盟國家投票通過 Tesla 輔助駕駛系統，Tesla 以多項調整換得核准。 | 2026-12-15 | [TechCrunch](https://techcrunch.com/2026/12/15/tesla-gets-green-light-to-sell-its-assisted-driving-software-across-the-eu/) | 運輸物流 |
| <a id="ref-42"></a>42 | [高鐵34組列車汰換鎖定「S0系」　目標2033年起交車](https://www.google.com/search?q=%E5%8F%B0%E7%81%A3%E9%AB%98%E9%90%B5+JR%E6%9D%B1%E6%B5%B7+S0%E7%B3%BB+%E5%82%99%E5%BF%98%E9%8C%84) | 台灣高鐵與 JR 東海簽署備忘錄，34 組列車汰換以 S0 系為優先參考。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/ahel/202612180281.aspx) | 運輸物流 |
| <a id="ref-43"></a>43 | [建立土石方新制嚴格把關流向與再利用 國土署：廣徵各界意見 共同守護國土及農地安全](https://www.google.com/search?q=%E5%9C%8B%E5%9C%9F%E7%BD%B2+%E7%87%9F%E5%BB%BA%E5%9C%9F%E7%9F%B3%E6%96%B9%E5%86%8D%E7%94%9F%E5%88%A9%E7%94%A8%E7%AE%A1%E7%90%86%E8%BE%A6%E6%B3%95+GPS) | 國土署說明土石方新制草案，清運車輛須裝 GPS 車機全程追蹤。 | 2026-12-17 | [內政部](https://www.moi.gov.tw/News_Content.aspx?n=2&s=343985) | 房地產與室內外裝潢 |
| <a id="ref-44"></a>44 | [From waste to walls: Growing buildings out of seaweed](https://www.google.com/search?q=MIT+Electrospun+Pavilion+seaweed+alginate) | MIT 以機械手臂電紡海藻奈米纖維，做出每平方公尺約 2 公克的建築膜。 | 2026-12-17 | [MIT News](https://news.mit.edu/2026/waste-walls-growing-buildings-out-seaweed-1217) | 房地產與室內外裝潢 |
| <a id="ref-45"></a>45 | [銀座に12階建てハイブリッド木造ホテル　熊谷組と住友林業が施工](https://www.google.com/search?q=%E7%86%8A%E8%B0%B7%E7%B5%84+%E4%BD%8F%E5%8F%8B%E6%9E%97%E6%A5%AD+%E9%8A%80%E5%BA%A7+%E6%9C%A8%E9%80%A0%E3%83%9B%E3%83%86%E3%83%AB+%E3%83%89%E3%83%AC%E3%82%B9%E3%82%A6%E3%83%83%E3%83%89CFT%E6%9F%B1) | 熊谷組與住友林業的銀座混合木造飯店，首度實案採用熊谷組的 2 小時耐火 CFT 柱。 | 2026-12-17 | [ITmedia BUILT](https://built.itmedia.co.jp/bt/articles/2612/17/news082.html) | 房地產與室內外裝潢 |
| <a id="ref-46"></a>46 | [MVRDV and Y.C. Hsu Architect & Associates Complete Photovoltaic Building for Clean Energy Harvesting in Taiwan](https://www.google.com/search?q=MVRDV+Sun+Rock+Taipower+Changhua+photovoltaic) | MVRDV 為台電在彰化完成全覆光電板的 Sun Rock。 | 2026-12-18 | [ArchDaily](https://www.archdaily.com/1190545/mvrdv-and-yc-hsu-architect-and-associates-complete-photovoltaic-building-for-clean-energy-harvesting-in-taiwan) | 房地產與室內外裝潢 |
| <a id="ref-47"></a>47 | [Sphere Entertainment and Universal Destinations & Experiences Announce Intent to Develop a Sphere Venue at Universal Orlando](https://www.google.com/search?q=Sphere+Universal+Orlando+Epic+Universe+venue) | Sphere 與環球度假村宣布有意在奧蘭多興建約 1.8 萬席的 Sphere。 | 2026-12-16 | [NBCUniversal](https://www.nbcuniversal.com/article/sphere-entertainment-and-universal-destinations-experiences-announce-intent-develop-sphere-venue) | 現場表演藝術 |
| <a id="ref-48"></a>48 | [「神隱少女」舞台劇新版登場  世界巡演第一站在台灣](https://www.google.com/search?q=%E7%A5%9E%E9%9A%B1%E5%B0%91%E5%A5%B3+%E8%88%9E%E5%8F%B0%E5%8A%87+%E5%9C%8B%E5%AE%B6%E6%88%B2%E5%8A%87%E9%99%A2+%E4%B8%96%E7%95%8C%E5%B7%A1%E6%BC%94) | 「神隱少女」舞台劇新版世界巡演首站在國家戲劇院。 | 2026-12-16 | [中央社](https://www.cna.com.tw/news/acul/202612160346.aspx) | 現場表演藝術 |
| <a id="ref-49"></a>49 | [蔡依林演唱會售票爆災情　系統異常粉絲無法登入](https://www.google.com/search?q=%E8%94%A1%E4%BE%9D%E6%9E%97+%E5%A4%A7%E5%B7%A8%E8%9B%8B+%E5%94%AE%E7%A5%A8+%E7%B3%BB%E7%B5%B1%E7%95%B0%E5%B8%B8) | 蔡依林大巨蛋演唱會開賣時售票系統一度異常。 | 2026-12-14 | [中央社](https://www.cna.com.tw/news/amov/202612140174.aspx) | 現場表演藝術 |
| <a id="ref-50"></a>50 | [Schumer Demands StubHub Scrap New Arbitration Rules, Threatens FTC Investigation](https://www.google.com/search?q=Schumer+StubHub+arbitration+FTC) | 舒默要求 StubHub 撤回新仲裁條款，否則呼籲 FTC 調查。 | 2026-12-18 | [TicketNews](https://www.ticketnews.com/2026/12/schumer-stubhub-arbitration-ftc/) | 現場表演藝術 |
| <a id="ref-51"></a>51 | [Bring Your Audio to Spotify and Listen Across All Your Devices](https://www.google.com/search?q=Spotify+Local+Files+import+your+audio) | Spotify 更新 Local Files，可匯入自己的音訊並跨裝置播放。 | 2026-12-17 | [Spotify Newsroom](https://newsroom.spotify.com/2026-12-17/local-files-import-your-audio/) | 影視音樂 |
| <a id="ref-52"></a>52 | [Gossip Goblin AI Film ‘Gods Don’t Give Gifts’ Preps For Historic Theatrical Bow With Fan Site, Foreign Pre-Sales, Early Screenings](https://www.google.com/search?q=Gods+Don%27t+Give+Gifts+AI+film+theatrical+release) | 全 AI 長片《Gods Don't Give Gifts》將於 1 月 22 日在北美院線首映。 | 2026-12-18 | [Deadline](https://deadline.com/2026/12/gossip-goblin-ai-film-gods-dont-give-gifts-screenings-1237254240/) | 影視音樂 |
| <a id="ref-53"></a>53 | [Isolating, observing and controlling AI agents](https://www.google.com/search?q=Netflix+isolating+observing+controlling+AI+agents) | Netflix 以 bubblewrap、seatbelt 與 MITM 代理隔離並管控 AI 代理。 | 2026-12-15 | [Netflix TechBlog](https://netflixtechblog.com/isolating-observing-and-controlling-ai-agents-c8f6e4c505e7) | 影視音樂 |
| <a id="ref-54"></a>54 | [Netflix取得未來兩屆世足美國轉播權　觀眾收看恐得付費](https://www.google.com/search?q=Netflix+%E4%B8%96%E7%95%8C%E7%9B%83+%E7%BE%8E%E5%9C%8B%E8%BD%89%E6%92%AD%E6%AC%8A+2030+2034) | Netflix 證實取得 2030 與 2034 年世界盃美國轉播權。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/aspt/202612180289.aspx) | 影視音樂 |
| <a id="ref-55"></a>55 | [畢製直通業界　動畫新秀孵育計畫助挑戰國際舞台](https://www.google.com/search?q=%E5%8B%95%E7%95%AB%E6%96%B0%E7%A7%80%E5%AD%B5%E8%82%B2%E8%A8%88%E7%95%AB+%E7%AC%AC4%E5%B1%86+%E6%88%90%E6%9E%9C%E7%99%BC%E8%A1%A8) | 動畫新秀孵育計畫第 4 屆成果發表，部分提案運用 AI 輔助製作。 | 2026-12-18 | [中央社](https://www.cna.com.tw/news/acul/202612180274.aspx) | 影視音樂 |
| <a id="ref-56"></a>56 | [NASA Takes Quantum Communications to Skies](https://www.google.com/search?q=NASA+quantum+communications+aircraft+single+photon) | NASA 在飛機與地面站之間傳送單一光子，稱為美國研究人員首例。 | 2026-12-18 | [NASA](https://www.nasa.gov/aeronautics/quantum-communications-first/) | 其他領域科技應用突破 |
| <a id="ref-57"></a>57 | [Quantum magnetic sensor enables navigation in GPS-denied environments](https://www.google.com/search?q=MIT+Lincoln+Laboratory+quantum+magnetic+sensor+GPS-denied+navigation) | MIT 林肯實驗室的量子磁感測器技轉業界，可望在無 GPS 時導航。 | 2026-12-18 | [MIT News](https://news.mit.edu/2026/quantum-magnetic-sensor-enables-navigation-in-gps-denied-environments-1218) | 其他領域科技應用突破 |
| <a id="ref-58"></a>58 | [Superconductors achieve temperature milestone after decades](https://www.google.com/search?q=superconductor+273+K+lanthanum+scandium+hydride+Nature) | 三組團隊在極端高壓下實現約 0°C 的超導，同日刊登於 Nature。 | 2026-12-16 | [Nature](https://www.nature.com/articles/d41586-026-04102-y) | 其他領域科技應用突破 |
| <a id="ref-59"></a>59 | [Europe embarks on human spaceflight programme in ‘historic’ move](https://www.google.com/search?q=ESA+human+spaceflight+programme+ministerial+2026) | ESA 會員國首度投票決定建立歐洲自主載人運輸能力，改撥 1 億歐元。 | 2026-12-16 | [Nature](https://www.nature.com/articles/d41586-026-04137-1) | 其他領域科技應用突破 |
| <a id="ref-60"></a>60 | [清大攜國際團隊　「超高速攝影機」捕捉分子變化](https://www.google.com/search?q=%E6%B8%85%E5%A4%A7+%E8%B6%85%E9%AB%98%E9%80%9F%E6%94%9D%E5%BD%B1%E6%A9%9F+CLIMBS+%E4%BA%8C%E7%B6%AD%E9%9B%BB%E5%AD%90%E5%85%89%E8%AD%9C) | 清大與國際團隊開發超快二維電子光譜平台，兩道雷射的時間差波動約 16 阿秒。 | 2026-12-17 | [中央社](https://www.cna.com.tw/news/ait/202612170068.aspx) | 其他領域科技應用突破 |

<a id="notes"></a>
## 報告說明

本期報告的時間範圍為 2026-12-05 至 2026-12-19（今天起往前 15 天，含首尾）。來源優先序為官方公告與一手技術部落格 > 權威科技媒體 > 台灣主流媒體 > 二手轉載；中國來源與社群平台內容優先以高權重來源替換，無可替換者刪除。候選來源合計 109 筆，採用 60 筆、淘汰 49 筆，筆數以 `source.md` 的條目數為準。正式來源逐筆以原頁核對標題、發布日期、來源網站名稱與報告引用的數字；Netflix TechBlog 一篇以同站 RSS 的標題、pubDate 與全文核對，其餘原頁無法取得且沒有可驗證替代材料、或日期無法確認者淘汰。

本期距上一期（2026-12-12）7 天，窗期 2026-12-05 至 2026-12-19 與上一期窗期（2026-11-28 至 2026-12-12）重疊 2026-12-05 至 2026-12-12 共 8 天。篩選前比對了 2026-12-12 與 2026-12-05 兩期的 `references.md`，候選網址與前兩期正式來源沒有重複。同一事件的後續報導若無新事實即淘汰，例如 12 月 9 日的 Node.js 安全性釋出與 12 月 10 日的 NemesIIS 漏洞（上一期已引用）；12 月 17 日的 Node.js JSON.parse 漏洞是另一個新公告，本期收錄。

<a id="limitations"></a>
### 資料限制與判讀提醒

- **非一手來源的使用。** 職場 AI 指引以 CIO Taiwan 的整理稿為準，數發部原始新聞稿未另行取得 [[6. CIO Taiwan]](#ref-6)；Go 1.28 候選版與 Xcode 27.3 以 iThome 報導為準，Xcode 27.3 的發布日為報導敘述，未回 Apple 原頁核對 [[10. iThome]](#ref-10) [[11. iThome]](#ref-11)；資安署指引、台積電德州廠、台北金融科技展、事後避孕藥試辦與高鐵備忘錄皆以中央社報導為準 [[19. 中央社]](#ref-19) [[20. 中央社]](#ref-20) [[32. 中央社]](#ref-32) [[37. 中央社]](#ref-37) [[42. 中央社]](#ref-42)；摩根大通一則為中央社編譯路透報導，消息來源為匿名人士，並非摩根大通官方公告 [[31. 中央社]](#ref-31)；Kodiak、Cybercab 與 Tesla 歐盟核准以 TechCrunch 為準，NHTSA 與德國交通部的說法為 TechCrunch 轉述 [[38. TechCrunch]](#ref-38) [[40. TechCrunch]](#ref-40) [[41. TechCrunch]](#ref-41)；熊谷組一則以 ITmedia BUILT 報導為準 [[45. ITmedia BUILT]](#ref-45)；Netflix TechBlog 原頁對自動抓取回 403，標題與內文取自同站 RSS 的全文 [[53. Netflix TechBlog]](#ref-53)；超導與 ESA 兩則為 Nature 新聞，原頁後段有登入牆，只引用可見段落 [[58. Nature]](#ref-58) [[59. Nature]](#ref-59)。
- **供應商自評與主管說法未經第三方驗證。** Gemini Helium、Gemini Decision 2 與 Gemini Titanium 的效能與漏洞數字 [[1. Google Blog]](#ref-1) [[3. Google Blog]](#ref-3) [[18. Google Blog]](#ref-18)、GPT-Live-1.2 的視訊評測 [[2. OpenAI]](#ref-2)、Mistral 5 的基準分數 [[4. Mistral AI]](#ref-4)、TrendForce 的營收、產量估計與需求預估 [[22. TrendForce]](#ref-22) [[23. TrendForce]](#ref-23) [[24. TrendForce]](#ref-24)、金融科技展各機構的導入數字 [[32. 中央社]](#ref-32)、Waymo 的安全數據（Waymo 稱獲第三方保險理賠資料佐證，本報告未取得該資料）[[39. Waymo]](#ref-39)、Sun Rock 的發電量 [[46. ArchDaily]](#ref-46)，皆屬公司、研究機構或建築師自行揭露，本報告照原文引用並標明出處。
- **說法不一或計數口徑不同之處。** CISA 的 KEV 公告為 22 個漏洞，本報告以 CISA 官方頁為準，未採用轉載媒體的計數 [[16. CISA]](#ref-16)；Netflix 世界盃轉播權的金額為媒體報導，並非官方公布 [[54. 中央社]](#ref-54)。
- **稀疏分類的來源組成。** 現場表演藝術 4 筆中，兩廳院、國表藝與衛武營窗內沒有科技類新聞，「神隱少女」與 StubHub 兩筆科技成分偏低 [[48. 中央社]](#ref-48) [[50. TicketNews]](#ref-50)；影視音樂的音樂 AI 授權與訴訟在窗內只找到個人提起的訴訟，權重不足而淘汰；房地產與室內外裝潢的 KKG ONE 一篇因展期在窗外而淘汰。
- **未來事件與已發生事件的區別。** Mistral 5 為預覽版，MHS 為研究預覽且開源仍在準備 [[4. Mistral AI]](#ref-4) [[5. Anthropic]](#ref-5)；Go 1.28 為候選版，正式版預計 2027 年 2 月 [[10. iThome]](#ref-10)；Azure 的永久修補預計 2027 年 4 月完成 [[25. Azure Status]](#ref-25)；FDIC 規則自 2027 年 1 月 18 日生效 [[29. Federal Register]](#ref-29)；摩根大通的後量子加密為明年 7 月前開始部署的目標 [[31. 中央社]](#ref-31)；SEC 修正案在刊登 Federal Register 後 180 天生效 [[30. U.S. SEC]](#ref-30)；FDA 臨床試驗法規為提案 [[35. U.S. FDA]](#ref-35)；事後避孕藥雙軌制預計 2027 年第 1 季公布試辦計畫 [[37. 中央社]](#ref-37)；Kodiak 的五輛無人卡車為公司計畫 [[38. TechCrunch]](#ref-38)；Tesla 在歐盟的推出待執委會公布核准 [[41. TechCrunch]](#ref-41)；高鐵 S0 系為優先參考車型，原頁未提及採購合約 [[42. 中央社]](#ref-42)；土石方新制為草案 [[43. 內政部]](#ref-43)；Sphere 奧蘭多案仍待正式協議 [[47. NBCUniversal]](#ref-47)；StubHub 新條款一般排定 2027 年 1 月 8 日生效 [[50. TicketNews]](#ref-50)；Spotify 匯入功能正在部分市場推出 [[51. Spotify Newsroom]](#ref-51)；AI 長片的院線首映在 1 月 22 日 [[52. Deadline]](#ref-52)；ESA 的完整提案要到 2028 年才表決 [[59. Nature]](#ref-59)。
- **日期判定的特例。** OpenAI 原頁沒有 JSON-LD，日期取頁面日期列並與官方 RSS 核對 [[2. OpenAI]](#ref-2)；Claude Code 的 release 頁沒有 JSON-LD，日期取 release 時間與 releases.atom [[7. GitHub]](#ref-7)；VS Code 頁面的 JSON-LD 為網站固定值，日期取頁面「Release date」[[8. Visual Studio Code]](#ref-8)；Node.js 公告頁只有頁尾的 Last Updated（Dec 17, 2026），日期取官方 RSS 的 pubDate，兩者一致 [[13. Node.js Blog]](#ref-13)；Go 的版本歷史頁取條目的 released 日期 [[15. Go 官方文件]](#ref-15)；Azure 狀態頁沒有獨立發布時間欄，條目標示事故起始日 12 月 13 日，內文含 14 日 11:55 UTC 全面恢復，發布日取 12 月 14 日 [[25. Azure Status]](#ref-25)；Cloudflare 的 RPKI 分析在 12 月 18 日發表，事故本身發生在 11 月 18 日 [[26. Cloudflare Blog]](#ref-26)；FDIC 規則取 Federal Register 的刊登日，文末簽署日為 12 月 10 日 [[29. Federal Register]](#ref-29)；Nature Medicine 的 RaDaR 發布日 12 月 9 日落在與上期重疊的區間，前兩期未引用 [[34. Nature Medicine]](#ref-34)；內政部取發布日期 115-12-17 [[43. 內政部]](#ref-43)；熊谷組原始發表日為 12 月 7 日，取報導日 [[45. ITmedia BUILT]](#ref-45)；Sphere 的頁面日期為 12 月 16 日、JSON-LD 為 12 月 15 日 23:00 UTC，取頁面日期 [[47. NBCUniversal]](#ref-47)；Netflix TechBlog 取 RSS 的 pubDate [[53. Netflix TechBlog]](#ref-53)；NASA 的圖說標示 10 月測試、內文稱第一階段 12 月結束，取文章發布日 [[56. NASA]](#ref-56)。
- **原頁未提供的資訊一律不補。** Go 版本歷史頁未列 CVE 編號 [[15. Go 官方文件]](#ref-15)；AWS 與 Microsoft 的兩則公告都沒有說明彼此的關聯，本報告不推論 [[17. Microsoft Security Blog]](#ref-17) [[28. AWS What's New]](#ref-28)；蔡依林演唱會的售票系統異常，原頁只稱因大批粉絲短時間湧入，未說明進一步的技術原因 [[49. 中央社]](#ref-49)。以上皆不以其他報導的內容替代原頁。

<a id="disclaimer"></a>
## 免責聲明

本報告由 AI 工具彙整公開資訊而成，內容僅供參考，不構成投資、法律、醫療或任何專業建議。所有數據與敘述均以參考資料所列來源為準，讀者應自行回溯原始來源確認。報告中涉及的產品規格、價格、時程與政策內容可能隨時變動，實際情形請以各官方公告為準。
