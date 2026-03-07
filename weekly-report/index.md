---
title: 科技服務資訊週記
description: AI 自動彙整的科技服務資訊週記，使用 Manus Plus ，目前抓週六或週日更新。
---

# 2026-03-07 科技服務資訊週記

**作者：Manus AI 　報告日期：2026-03-07**

---

## <a id="outline"></a>大綱

- [2026-03-07 科技服務資訊週記](#2026-03-07-科技服務資訊週記)
  - [大綱](#大綱)
  - [總結](#總結)
  - [亮點](#亮點)
    - [AI 模型專業化與代理化雙軌並進，GPT-5.4 引領新世代](#ai-模型專業化與代理化雙軌並進gpt-54-引領新世代)
    - [雲端基礎設施遭遇物理攻擊，AWS 中東資料中心首次因武裝衝突受損](#雲端基礎設施遭遇物理攻擊aws-中東資料中心首次因武裝衝突受損)
    - [量子計算進入有用性新階段，IBM 協助創造史上首個半莫比烏斯分子](#量子計算進入有用性新階段ibm-協助創造史上首個半莫比烏斯分子)
    - [人工智慧](#人工智慧)
    - [軟體工程與開發工具](#軟體工程與開發工具)
    - [資訊安全](#資訊安全)
    - [硬體與裝置](#硬體與裝置)
    - [網路基礎設施](#網路基礎設施)
    - [金融科技](#金融科技)
    - [醫療科技](#醫療科技)
    - [運輸與物流](#運輸與物流)
    - [房地產科技](#房地產科技)
    - [表演藝術與娛樂](#表演藝術與娛樂)
    - [量子計算與科學突破](#量子計算與科學突破)
    - [產業政策與大局](#產業政策與大局)
  - [趨勢分析](#趨勢分析)
    - [AI 模型的「專業化」與「代理化」雙軌並進](#ai-模型的專業化與代理化雙軌並進)
    - [雲端基礎設施的物理安全風險浮上檯面](#雲端基礎設施的物理安全風險浮上檯面)
    - [AI 的「國家安全屬性」正在重塑產業格局](#ai-的國家安全屬性正在重塑產業格局)
    - [量子計算進入「有用性」新階段](#量子計算進入有用性新階段)
  - [參考資料](#參考資料)
  - [報告說明](#報告說明)

---

## <a id="summary"></a>總結

本期（2026 年 2 月 21 日至 3 月 7 日）科技領域呈現出 AI 技術全面深化應用的主旋律，同時伴隨著地緣政治風險對科技基礎設施的直接衝擊。

在 **AI 基礎模型**方面，**OpenAI** 發布了 GPT-5.4，支援高達 100 萬 token 的上下文窗口，並推出專為推理設計的 Thinking 版本，在法律、金融等專業工作基準測試中創下新高[[1. TechCrunch]](#ref-1)。**Google** 的 Gemini 3.1 Flash-Lite Preview 也同步上線，持續擴充其多模態推理能力[[3. Google AI for Developers]](#ref-3)。

**硬體**方面，**Apple** 以 599 美元的 MacBook Neo 正式進軍平價筆電市場，搭載 M5 晶片與 Apple Intelligence，直接挑戰 Windows 中階機型[[9. Apple Newsroom]](#ref-9)。**MWC 2026** 展會上，Honor Robot Phone、Samsung Galaxy Glasses 等概念產品也引發廣泛關注[[10. Engadget]](#ref-10)。

**基礎設施安全**方面，**AWS** 位於阿拉伯聯合大公國與巴林的三座資料中心遭到無人機攻擊，造成服務中斷，成為雲端基礎設施首次因武裝衝突而受損的重大案例[[11. Reuters]](#ref-11)。與此同時，**Cisco** 發布了包含兩個嚴重等級漏洞在內的 48 個防火牆修補[[6. Dark Reading]](#ref-6)，**Android** 也修補了 Qualcomm 零時差漏洞[[7. Forbes]](#ref-7)。

在**垂直應用**領域，**CVS Health** 與 **Google Cloud** 宣布戰略合作，以 AI 重塑醫療消費者體驗[[17. CVS Health]](#ref-17)；**IKEA 中國**正式導入 Level 4 自動駕駛配送車輛[[18. Ingka Group]](#ref-18)；**Zillow** 深化 AI 整合，推動房屋搜尋流程的全面數位化[[20. Zillow]](#ref-20)。

科學突破方面，**IBM** 與多所大學合作，利用量子電腦成功模擬並創造出史上首個具有半莫比烏斯（half-Möbius）電子拓撲結構的分子，刊登於《Science》期刊，展現了量子計算在真實科學研究中的應用潛力[[24. IBM Newsroom]](#ref-24)。

---

## <a id="highlights"></a>亮點

### <a id="highlights-ai"></a>AI 模型專業化與代理化雙軌並進，GPT-5.4 引領新世代

本期 AI 領域的核心主題不再是單純的模型能力競賽，而是轉向了**應用場景的深度滲透**。**OpenAI** 發布的 GPT-5.4 以 100 萬 token 上下文窗口與 Tool Search 系統為核心，明確定位為「專業工作前沿模型」，在法律分析、財務建模等高度專業化任務上的表現大幅提升[[1. TechCrunch]](#ref-1)。與此同時，**GitHub Copilot CLI** 的正式上線，標誌著 AI 輔助開發的範式正式從「程式碼補全」轉向「任務委派」——開發者將更多地扮演任務定義者與品質審核者的角色[[4. GitHub Blog]](#ref-4)。Cloudflare 工程師以 AI 代理在一週內重寫 Next.js 的事件，更是直接展示了 AI 代理人顛覆現有開源生態的潛力[[5. The Pragmatic Engineer]](#ref-5)。

### <a id="highlights-cloud"></a>雲端基礎設施遭遇物理攻擊，AWS 中東資料中心首次因武裝衝突受損

2026 年 3 月 1 日至 2 日，**AWS** 位於阿拉伯聯合大公國的兩座資料中心及巴林的一座設施遭到無人機直接攻擊，導致電力中斷、部分設施起火，並造成 UAE 地區大範圍數位服務中斷[[11. Reuters]](#ref-11)。這是雲端基礎設施首次因武裝衝突而受損的重大案例，打破了業界長期以來對雲端服務「只需防範網路攻擊」的假設。Bloomberg 的分析指出，攻擊資料中心可以「癱瘓銀行、通訊與政府服務」，凸顯了高度集中的雲端基礎設施在物理上的脆弱性，以及其服務中斷的全球性影響。此事件將促使雲端服務商重新評估在地緣政治敏感地區的資料中心佈局策略，並推動「雲端主權」與多雲備援架構的需求上升。

### <a id="highlights-quantum"></a>量子計算進入有用性新階段，IBM 協助創造史上首個半莫比烏斯分子

**IBM** 與曼徹斯特大學、牛津大學、ETH Zurich、EPFL 及雷根斯堡大學的研究團隊，利用量子電腦成功模擬了 32 個電子的交互作用，協助創造並驗證了史上首個具有半莫比烏斯（half-Möbius）電子拓撲結構的分子 C₁₃Cl₂，研究成果發表於《Science》期刊[[24. IBM Newsroom]](#ref-24)。這不再是「量子電腦在某個特定基準測試中超越傳統電腦」的抽象聲明，而是「量子電腦幫助科學家創造了一個以傳統方法無法理解的新物質」的具體成就。這標誌著量子計算正式進入「量子有用性」（Quantum Utility）階段——不再是實驗室中的技術展示，而是能夠為真實的科學問題提供不可替代的計算能力。

---

### <a id="highlights-news-ai"></a>人工智慧

**OpenAI 發布 GPT-5.4，專業推理能力大幅躍升**
    2026 年 3 月 5 日，OpenAI 正式發布 GPT-5.4，定位為「最具能力且最高效的專業工作前沿模型」。此次發布同時推出三個版本：標準版、強化推理的 **GPT-5.4 Thinking** 以及高性能的 **GPT-5.4 Pro**。在技術規格方面，API 版本支援高達 **100 萬 token** 的上下文窗口，是 OpenAI 迄今提供的最大上下文容量。模型在多項基準測試中創下新高，包括電腦操作基準 OSWorld-Verified 和 WebArena Verified，以及知識工作任務測試 GDPval（得分 83%）。此外，GPT-5.4 的幻覺率較 GPT-5.2 降低 33%，整體回應錯誤率降低 18%。在工程創新方面，OpenAI 引入了新的 **Tool Search** 系統，允許模型在需要時才查詢工具定義，大幅降低大規模工具調用的 token 消耗。**GitHub Copilot** 在 GPT-5.4 發布後數小時內即完成整合，使開發者能夠直接在 IDE 中使用這一最新模型[[1. TechCrunch]](#ref-1)[[4. GitHub Blog]](#ref-4)。

**Anthropic 遭美國國防部列為供應鏈風險**
    2026 年 3 月 4 日，Anthropic 收到美國國防部（DoD）的正式通知，確認其被列為「美國國家安全的供應鏈風險」，成為美國首家獲此標籤的 AI 公司。這一指定可能限制 Anthropic 與美國政府的商業往來。Anthropic 在官方聲明中表示，此舉是「不公正且違反法律的」，並宣布將對國防部提起訴訟[[2. The New York Times]](#ref-2)。此事件引發了業界對 AI 公司在國家安全框架下的地位與義務的廣泛討論，也凸顯了 AI 技術在地緣政治競爭中日益敏感的角色。

**Google Gemini 3.1 Flash-Lite Preview 上線**
    2026 年 3 月 3 日，Google 在 Gemini API 的更新日誌中宣布推出 **Gemini 3.1 Flash-Lite Preview**，這是 Gemini 3 系列中首個 Flash-Lite 模型。Flash-Lite 系列以低延遲、低成本為設計目標，適合需要快速回應的應用場景。此前，Google Cloud 也已在二月份推出 Gemini 3.1 Pro 和 Nano Banana 2，持續擴充其 AI 模型陣容[[3. Google AI for Developers]](#ref-3)。

### <a id="highlights-news-software"></a>軟體工程與開發工具

**GitHub Copilot CLI 正式上線，並整合 GPT-5.4**
    2026 年 3 月 2 日，**GitHub Copilot CLI** 宣布正式上線（General Availability），向所有付費 Copilot 訂閱用戶開放。此版本支援代理式工作流程（Agentic Workflows）、多 AI 模型支援，以及針對特定任務的專業化指令，讓開發者可以直接在終端機中透過自然語言完成複雜的開發任務。同日，**Visual Studio Code** 發布 v1.110 版本，進一步強化了 Copilot 代理在長時間、複雜任務中的執行控制能力[[4. GitHub Blog]](#ref-4)。

**Cloudflare 工程師以 AI 代理重寫 Next.js**
    根據 The Pragmatic Engineer 的報導，一位 Cloudflare 工程師使用 AI 代理，在一週內重寫了 Vercel 旗下 Next.js 框架的大部分程式碼。此事件被視為 AI 代理人能力的重要展示，同時也引發了業界對 AI 如何衝擊現有開源軟體生態與商業護城河的深刻討論[[5. The Pragmatic Engineer]](#ref-5)。

### <a id="highlights-news-security"></a>資訊安全

**Cisco 發布 48 個防火牆漏洞修補，含 2 個嚴重等級**
    2026 年 3 月 5 日，Cisco 發布了針對 **Secure Firewall Management Center（FMC）** 軟體的大規模安全更新，共修補 48 個漏洞，其中包含兩個 CVSS 評分達最高等級的嚴重漏洞：CVE-2026-20079（身份驗證繞過，未授權攻擊者可透過特製 HTTP 請求繞過身份驗證）與 CVE-2026-20039（VPN Web 伺服器 DoS，可導致 VPN 服務拒絕服務）。這兩個漏洞均可被未授權的遠端攻擊者利用，對企業防火牆基礎設施構成嚴重威脅[[6. Dark Reading]](#ref-6)。

**Android 三月安全更新修補 Qualcomm 零時差漏洞**
    2026 年 3 月 3 日，Google 發布 Android 三月安全公告，確認修補了一個 Qualcomm 晶片組中正在被積極利用的零時差漏洞。此漏洞涉及安全功能繞過，CISA 也同步發出警告。Google 建議所有 Android 用戶立即更新至 2026-03-05 或更新的安全修補等級[[7. Forbes]](#ref-7)。

**Cloudflare 發布 2026 年威脅報告**
    Cloudflare 發布的 2026 年威脅報告揭示了當前網路安全的幾個重要趨勢：AI 技術正被攻擊者用於自動化高頻率的攻擊行動；國家支持的駭客組織正在積極進行「預置滲透」（pre-positioning），在目標系統中預先建立立足點；DDoS 攻擊的規模與複雜度持續上升[[8. Cloudflare Blog]](#ref-8)。

### <a id="highlights-news-hardware"></a>硬體與裝置

**Apple 推出 MacBook Neo 與 MacBook Air M5**
    2026 年 3 月 5 日，Apple 正式發表兩款新筆電。**MacBook Neo** 起始售價 599 美元（教育版 499 美元），搭載 M5 晶片，配備 13 吋 Liquid Retina 顯示器、鋁製機身、全天候電池與 Apple Intelligence，是 Apple 史上最平價的筆電，提供靛藍、玫瑰金、銀色、檸檬黃四種配色，直接挑戰 Windows 中階市場。**MacBook Air** 同步更新至 M5（10 核心 CPU），提供全球最快 CPU 核心與更強 AI 效能。此外，MacBook Pro 也同步更新至 M5 Pro（起價 $2,199）與 M5 Max（起價 $3,599）版本[[9. Apple Newsroom]](#ref-9)。

**MWC 2026：Honor Robot Phone、Samsung Galaxy Glasses 等亮相**
    2026 年 3 月 2 日至 5 日，**Mobile World Congress 2026** 在西班牙巴塞隆納舉行，多項重要產品與概念亮相：Honor Robot Phone 搭載 200 萬像素主鏡頭與雲台穩定系統，並展示了配套的人形機器人；Lenovo Legion Go Fold 為可折疊遊戲掌機概念，能切換為筆電模式；Samsung 確認將於 2026 年推出搭載攝影機與麥克風的 Galaxy Glasses 智慧眼鏡，與 Google Android XR 平台合作；Xiaomi 17 Ultra 搭載 Leica 合作的 1 吋感光元件全球正式發布[[10. Engadget]](#ref-10)。

### <a id="highlights-news-infra"></a>網路基礎設施

**AWS 中東資料中心遭無人機攻擊**
    2026 年 3 月 1 日至 2 日，**Amazon Web Services（AWS）** 宣布其在阿拉伯聯合大公國（UAE）的兩座資料中心及巴林的一座設施遭到無人機直接攻擊，導致電力中斷、部分設施起火，並造成 UAE 地區大範圍數位服務中斷。此事件引發了業界對雲端基礎設施物理安全的深刻反思。Bloomberg 的分析指出，攻擊資料中心可以「癱瘓銀行、通訊與政府服務」，凸顯了雲端服務作為現代關鍵基礎設施的脆弱性[[11. Reuters]](#ref-11)。

**Ericsson 展示 5G Core SaaS 每秒 1 Tbps 里程碑**
    在 MWC 2026 期間，Ericsson 展示了其 **Ericsson On-Demand** 解決方案，在 Google Cloud 上實現了支援 100 萬模擬用戶、每秒 1 Tbps 的 5G 核心網路，並榮獲 GTI 年度行動技術創新突破獎。這標誌著電信基礎設施向雲原生、軟體定義方向的重要里程碑[[12. Ericsson]](#ref-12)。

### <a id="highlights-news-fintech"></a>金融科技

**Barclays 探索區塊鏈支付平台**
    根據 Bloomberg 於 2026 年 2 月 27 日的報導，英國跨國銀行 **Barclays** 正在向科技供應商徵詢意見，評估建立一個可處理支付、穩定幣及代幣化存款的區塊鏈平台。Barclays 計劃在 2026 年 4 月前完成方案選定。此舉加入了 JPMorgan 等全球大型銀行積極探索區塊鏈結算的行列[[13. CoinDesk]](#ref-13)。

**美國穩定幣法案陷入僵局**
    2026 年 3 月 5 日，Reuters 報導美國穩定幣立法再度陷入僵局。大型銀行拒絕接受白宮提出的妥協方案，理由是相關條款可能為加密貨幣交易所創造不公平的競爭優勢。與此同時，美國財政部正在評估新的 AI 晶片出口管制規則，考慮要求外國國家進行投資以換取存取權限[[14. Reuters]](#ref-14)。

**研究：AI 代理人偏好以比特幣儲值**
    根據 Bitcoin Policy Institute（BPI）於 2026 年 3 月 3 日發布的研究，當前沿 AI 模型在被賦予完全自主的貨幣決策權時，有超過 9 成的機率拒絕使用法定貨幣，而偏好比特幣或穩定幣。研究人員認為，這一趨勢將迫使金融機構重新設計其系統架構，以因應 AI 代理人的自主金融行為[[15. Forbes]](#ref-15)。

### <a id="highlights-news-medtech"></a>醫療科技

**RecovryAI 獲 FDA 突破性醫材認定**
    2026 年 3 月 3 日，**RecovryAI** 宣布其 AI 驅動的術後虛擬照護助理（Virtual Care Assistants，VCAs）獲得美國食品藥物管理局（FDA）的突破性醫材認定（Breakthrough Device Designation）。這些 AI 助理由醫師處方，能夠遵循臨床協議、監測患者術後恢復狀況，並在發現偏差時向醫療人員發出警示。STAT News 指出，此次認定為 FDA 如何監管生成式 AI 醫療設備提供了重要線索，具有深遠的政策意義[[16. Business Wire]](#ref-16)。

**CVS Health 與 Google Cloud 攜手打造 AI 醫療平台**
    2026 年 3 月 5 日，**CVS Health** 與 **Google Cloud** 宣布建立新的戰略合作夥伴關係，共同開發名為 **Health100** 的 AI 驅動患者參與平台。該平台將整合來自不同來源的健康數據，利用 Google Cloud 的 AI 能力，為消費者提供個人化的健康建議與支援，目標是改善健康結果並降低醫療成本[[17. CVS Health]](#ref-17)。

### <a id="highlights-news-transport"></a>運輸與物流

**IKEA 中國正式導入自動駕駛配送車輛**
    2026 年 3 月 5 日，**IKEA 中國**（Ingka Group）宣布在安徽省正式導入 **Neolix** 自動駕駛配送車輛（RoboVans），用於從倉庫到門市的貨物運輸。試點數據顯示，顧客平均等待時間縮短了三分之二，並顯著降低了運輸成本。這是零售業在實際營運環境中大規模部署 Level 4 自動駕駛的重要案例[[18. Ingka Group]](#ref-18)。

**Waymo 宣布擴展至達拉斯、休士頓等四城市**
    2026 年 2 月 24 日，**Waymo** 宣布其機器人計程車服務將擴展至達拉斯、休士頓、聖安東尼奧與奧蘭多四個新城市。同時，Waymo 也宣布其第六代 Waymo Driver 系統已開始在現有城市進行全自主運營，不再需要安全駕駛員在場[[19. Waymo Blog]](#ref-19)。

### <a id="highlights-news-proptech"></a>房地產科技

**Zillow 深化 AI 整合，推動房屋搜尋體驗革新**
    2026 年 2 月 28 日，**Zillow** 發表文章闡述其 AI 戰略的下一章。Zillow 的目標是透過 AI 消除房屋買賣流程中的摩擦，將搜尋、與仲介聯繫、取得融資及溝通管理整合為一個統一的體驗。Zillow 已將其 App 整合至 **ChatGPT**，讓消費者可以直接在 ChatGPT 中瀏覽房源、地圖、照片與定價[[20. Zillow]](#ref-20)。

**數位孿生技術進入零售與不動產管理**
    根據 ICSC 於 2026 年 3 月 4 日的報導，**數位孿生**（Digital Twins）——即建築物與商業空間的虛擬複本——正在成為 PropTech 領域的關鍵工具。這些虛擬複本能夠即時監控建築物的能源使用、人流動態與設備狀態，為零售商和不動產管理者提供前所未有的運營洞察[[21. ICSC]](#ref-21)。

### <a id="highlights-news-media"></a>表演藝術與娛樂

**Netflix 收購 Ben Affleck 的 AI 電影公司 InterPositive**
    **Netflix** 宣布收購由 Ben Affleck 共同創辦的 AI 電影製作公司 **InterPositive**。InterPositive 專注於開發能夠簡化電影製作工作流程、同時保留人類創作完整性的 AI 技術。Fortune 的分析指出，此次收購顯示 Netflix 正在將技術投資從平台個人化延伸至創作端的基礎設施建設，目標是在內容過剩的市場中建立更強的製作競爭力[[22. Fortune]](#ref-22)。

**AI 全像演唱會引發倫理爭議**
    根據 Phys.org 於 2026 年 3 月 4 日報導的研究，AI 全像演唱會（利用電腦生成的 3D 全像投影重現已故藝人的表演）雖然在技術上令人印象深刻，但觀眾在評估這類體驗時，**倫理考量**（如已故藝人的意願、遺族的授權）的重要性遠高於技術創新本身。這一發現對音樂產業如何應用 AI 技術具有重要的商業與法律啟示[[23. Phys.org]](#ref-23)。

### <a id="highlights-news-quantum"></a>量子計算與科學突破

**IBM 量子電腦協助創造史上首個半莫比烏斯分子**
    2026 年 3 月 5 日，IBM 與曼徹斯特大學、牛津大學、ETH Zurich、EPFL 及雷根斯堡大學的研究團隊在《Science》期刊上發表了一項重大突破：他們成功創造並表徵了一個化學式為 **C₁₃Cl₂** 的新分子，其電子在分子結構中以螺旋狀路徑運動，每完成一圈需要旋轉 90 度，形成獨特的半莫比烏斯（half-Möbius）拓撲結構。這一分子的電子行為極為複雜，傳統超級電腦難以精確模擬（目前傳統電腦僅能精確模擬 18 個電子的交互作用），而 IBM 量子電腦成功模擬了 **32 個電子**的交互作用，揭示了這一拓撲結構的形成機制。此研究不僅是化學領域的重大發現，更是量子計算在真實科學研究中發揮不可替代作用的具體證明[[24. IBM Newsroom]](#ref-24)。

**美國能源部量子研究中心達成可擴展量子電腦里程碑**
    2026 年 2 月 26 日，美國能源部（DOE）旗下的**量子科學中心（QSC）**與**量子系統加速器（QSA）**宣布達成重要里程碑：研究人員成功利用低溫電子學（cryoelectronics）控制離子阱（ion traps），這是實現可擴展量子電腦的關鍵技術步驟。此研究由費米實驗室（Fermilab）與 MIT 林肯實驗室合作完成[[25. Fermilab]](#ref-25)。

### <a id="highlights-news-policy"></a>產業政策與大局

**中國發布第十五個五年計劃，AI 與量子列核心戰略**
    2026 年 3 月 5 日，中國正式發布第十五個五年計劃（2026-2030 年）。計劃中明確提出「AI+ 行動計劃」，要求在機器人、自動化、AI 晶片等領域取得突破，並將數位經濟核心產業的附加值目標設定為 GDP 的 12.5%。量子計算也被列為重點突破領域，顯示中國正在加速推進科技自立自強的戰略[[26. Reuters]](#ref-26)。

**Block（Square）裁員 40%，Jack Dorsey 稱 AI 已改變遊戲規則**
    2026 年 2 月 26 日，**Block**（旗下擁有 Square、Cash App 與 Afterpay）宣布裁員約 4,000 人，佔員工總數的 40%。CEO **Jack Dorsey** 在致員工信中明確表示，裁員原因是「AI 工具已改變了建構公司的意義」，公司將以更小的團隊、更多的 AI 工具重建為「智慧型企業」。Block 股價在裁員消息公布後的盤前交易中上漲逾 20%。然而，The Guardian 的分析指出，疲軟的加密貨幣市場與持續下滑的股價，也可能是此次裁員的重要背景因素[[27. The New York Times]](#ref-27)。

---

## <a id="trends"></a>趨勢分析

### <a id="trends-ai-agent"></a>AI 模型的「專業化」與「代理化」雙軌並進

本期最顯著的趨勢是 AI 模型正沿著兩條路徑同步演進。其一是**專業化**：GPT-5.4 的定位從「通用對話助手」轉向「專業工作前沿模型」，在法律分析、財務建模等高度專業化任務上的表現大幅提升。其二是**代理化**：GitHub Copilot CLI 的正式上線、GPT-5.4 的 Tool Search 系統，以及 Cloudflare 工程師以 AI 代理重寫 Next.js 的案例，都顯示 AI 正從「回答問題的工具」進化為「自主執行任務的代理人」[[1. TechCrunch]](#ref-1)[[4. GitHub Blog]](#ref-4)[[5. The Pragmatic Engineer]](#ref-5)。

對開發者而言，這意味著 AI 輔助開發的範式正在從「程式碼補全」轉向「任務委派」——開發者將更多地扮演任務定義者與品質審核者的角色，而非逐行撰寫程式碼的執行者。

### <a id="trends-cloud-security"></a>雲端基礎設施的物理安全風險浮上檯面

AWS 中東資料中心遭無人機攻擊的事件，是雲端基礎設施物理安全風險首次以如此直接的方式衝擊全球服務的案例。這一事件揭示了一個長期被忽視的風險：高度集中的雲端基礎設施在物理上是脆弱的，而其服務中斷的影響卻是全球性的[[11. Reuters]](#ref-11)。

這將促使雲端服務商重新評估其在地緣政治敏感地區的資料中心佈局策略，並推動「雲端主權」（Cloud Sovereignty）與多雲備援架構的需求上升。

### <a id="trends-national-security"></a>AI 的「國家安全屬性」正在重塑產業格局

美國國防部將 Anthropic 列為「供應鏈風險」[[2. The New York Times]](#ref-2)，以及美國正在評估新的 AI 晶片出口管制規則[[14. Reuters]](#ref-14)，顯示 AI 技術正在被越來越多地視為具有國家安全屬性的戰略資產，而非單純的商業產品。

與此同時，中國的第十五個五年計劃也將 AI 與量子計算列為核心戰略[[26. Reuters]](#ref-26)。這種「科技民族主義」的趨勢，將深刻影響全球 AI 供應鏈的結構，並可能導致 AI 生態系統的進一步分裂。

### <a id="trends-quantum"></a>量子計算進入「有用性」新階段

IBM 的半莫比烏斯分子研究是量子計算發展史上的重要里程碑。它不再是「量子電腦在某個特定基準測試中超越傳統電腦」的抽象聲明，而是「量子電腦幫助科學家創造了一個以傳統方法無法理解的新物質」的具體成就[[24. IBM Newsroom]](#ref-24)。

這標誌著量子計算正式進入「量子有用性」（Quantum Utility）階段——不再是實驗室中的技術展示，而是能夠為真實的科學問題提供不可替代的計算能力。未來，量子計算在新材料設計、藥物研發與密碼學等領域的應用將加速落地。

---

## <a id="references"></a>參考資料

| 編號 | 文章標題 (點擊搜尋) | 一句話亮點 | 發布日期 | 來源 | 
| :--- | :--- | :--- | :--- | :--- | 
| <a id="ref-1"></a>1 | [OpenAI launches GPT-5.4 with Pro and Thinking versions](https://www.google.com/search?q=OpenAI%20launches%20GPT-5.4%20with%20Pro%20and%20Thinking%20versions) | GPT-5.4 支援 100 萬 token 上下文，在專業工作基準測試中創下新高 | 2026-03-05 | [TechCrunch](https://techcrunch.com/2026/03/05/openai-launches-gpt-5-4-with-pro-and-thinking-versions/) | 
| <a id="ref-2"></a>2 | [Pentagon Officially Notifies Anthropic It Is a 'Supply Chain Risk'](https://www.google.com/search?q=Pentagon%20Officially%20Notifies%20Anthropic%20Supply%20Chain%20Risk) | 美國首家 AI 公司被列為國家安全供應鏈風險，Anthropic 宣布提告 | 2026-03-05 | [The New York Times](https://www.nytimes.com/2026/03/05/technology/anthropic-supply-chain-risk-defense-department.html) | 
| <a id="ref-3"></a>3 | [Release notes - Gemini API](https://www.google.com/search?q=Gemini%203.1%20Flash-Lite%20Preview%20release%20notes%202026) | Google 推出 Gemini 3.1 Flash-Lite Preview，為 Gemini 3 系列首個輕量推理模型 | 2026-03-03 | [Google AI for Developers](https://ai.google.dev/gemini-api/docs/changelog) | 
| <a id="ref-4"></a>4 | [GPT-5.4 is generally available in GitHub Copilot](https://www.google.com/search?q=GPT-5.4%20is%20generally%20available%20in%20GitHub%20Copilot) | GitHub Copilot 在 GPT-5.4 發布後數小時內完成整合，Copilot CLI 同步正式上線 | 2026-03-05 | [GitHub Blog](https://github.blog/changelog/2026-03-05-gpt-5-4-is-generally-available-in-github-copilot/) | 
| <a id="ref-5"></a>5 | [Cloudflare rewrites Next.js as AI rewrites commercial open source](https://www.google.com/search?q=Cloudflare%20rewrites%20Next.js%20AI%20agents%20one%20week) | Cloudflare 工程師以 AI 代理在一週內重寫 Next.js，引發對開源生態的衝擊討論 | *未知時間 | [The Pragmatic Engineer](https://newsletter.pragmaticengineer.com/p/the-pulse-cloudflare-rewrites-nextjs) | 
| <a id="ref-6"></a>6 | [Cisco Drops 48 New Firewall Vulnerabilities, 2 Critical](https://www.google.com/search?q=Cisco%2048%20firewall%20vulnerabilities%202%20critical%202026) | Cisco 修補 48 個防火牆漏洞，含兩個可讓攻擊者取得 root 權限的嚴重等級漏洞 | *未知時間 | [Dark Reading](https://www.darkreading.com/vulnerabilities-threats/cisco-48-firewall-vulnerabilities-2-critical) | 
| <a id="ref-7"></a>7 | [Critical Android Update—Google And CISA Confirm 0-Day](https://www.google.com/search?q=Android%20March%202026%20security%20update%20Qualcomm%20zero-day) | Google 確認修補正在被積極利用的 Qualcomm 零時差漏洞 | 2026-03-04 | [Forbes](https://www.forbes.com/sites/daveywinder/2026/03/04/critical-android-update-google-confirms-0day-security-bypass-attacks/) | 
| <a id="ref-8"></a>8 | [Introducing the 2026 Cloudflare Threat Report](https://www.google.com/search?q=Cloudflare%202026%20threat%20report) | AI 正被攻擊者用於自動化高速攻擊，國家級組織預置滲透活動增加 | *未知時間 | [Cloudflare Blog](https://blog.cloudflare.com/2026-threat-report/) | 
| <a id="ref-9"></a>9 | [Say hello to MacBook Neo](https://www.google.com/search?q=Apple%20MacBook%20Neo%20599%20launch%202026) | Apple 以 599 美元的 MacBook Neo 正式進軍平價筆電市場 | 2026-03-05 | [Apple Newsroom](https://www.apple.com/newsroom/2026/03/say-hello-to-macbook-neo/) | 
| <a id="ref-10"></a>10 | [Everything announced at MWC 2026](https://www.google.com/search?q=MWC%202026%20everything%20announced%20Engadget) | MWC 2026 展示 Honor Robot Phone、Lenovo Legion Go Fold 等多款創新產品 | 2026-03-02 | [Engadget](https://www.engadget.com/mobile/everything-announced-at-mwc-2026-lenovos-wild-foldable-gaming-handheld-honors-robot-phone-and-more-172442814.html) | 
| <a id="ref-11"></a>11 | [Amazon says drones hit 3 of its Middle East data centers](https://www.google.com/search?q=Amazon%20AWS%20drone%20strike%20UAE%20Bahrain%20data%20center%202026) | AWS 三座中東資料中心遭無人機攻擊，成為雲端基礎設施首次因武裝衝突受損的重大案例 | 2026-03-02 | [Reuters](https://www.reuters.com/world/middle-east/amazon-cloud-unit-flags-issues-bahrain-uae-data-centers-amid-iran-strikes-2026-03-02/) | 
| <a id="ref-12"></a>12 | [Ericsson Demonstrates 5G Core SaaS Milestone at MWC 2026](https://www.google.com/search?q=Ericsson%205G%20Core%20SaaS%201%20Tbps%20MWC%202026) | Ericsson 在 Google Cloud 上實現 1 Tbps 5G 核心網路，標誌電信雲原生化里程碑 | 2026-03-03 | [Ericsson](https://www.ericsson.com/en/news/2026/3/ericsson-demonstrates-5g-core-saas-milestone-at-mwc-2026) | 
| <a id="ref-13"></a>13 | [Barclays explores blockchain platform for payments](https://www.google.com/search?q=Barclays%20blockchain%20platform%20payments%20stablecoin%202026) | Barclays 評估建立區塊鏈支付平台，探索穩定幣與代幣化存款 | 2026-02-27 | [CoinDesk](https://www.coindesk.com/business/2026/02/27/barclays-explores-blockchain-platform-for-payments-bloomberg) | 
| <a id="ref-14"></a>14 | [Crypto bill hits new impasse, raising doubts over its future](https://www.google.com/search?q=US%20stablecoin%20crypto%20bill%20impasse%202026) | 美國穩定幣法案因銀行業反對白宮妥協方案而陷入僵局 | 2026-03-05 | [Reuters](https://www.reuters.com/business/finance/crypto-bill-hits-new-impasse-raising-doubts-over-its-future-2026-03-05/) | 
| <a id="ref-15"></a>15 | [AI Agents Prefer Bitcoin Over Fiat, New Study Finds](https://www.google.com/search?q=AI%20agents%20prefer%20Bitcoin%20over%20fiat%20study%202026) | 超過 81% 的 AI 代理人在自主決策時選擇比特幣或穩定幣 | 2026-03-03 | [Forbes](https://www.forbes.com/sites/digital-assets/2026/03/03/ai-agents-prefer-bitcoin-over-fiat-new-study-finds/) | 
| <a id="ref-16"></a>16 | [RecovryAI Announces FDA Breakthrough Device Designation](https://www.google.com/search?q=RecovryAI%20FDA%20Breakthrough%20Device%20Designation%202026) | 術後 AI 虛擬照護助理獲 FDA 突破性醫材認定，為生成式 AI 醫療監管提供先例 | 2026-03-03 | [Business Wire](https://www.businesswire.com/news/home/20260303225306/en/RecovryAI-Announces-FDA-Breakthrough-Device-Designation-for-Patient-Facing-Clinical-AI) | 
| <a id="ref-17"></a>17 | [CVS Health and Google Cloud announce new strategic partnership](https://www.google.com/search?q=CVS%20Health%20Google%20Cloud%20strategic%20partnership%20AI%20healthcare%202026) | CVS Health 與 Google Cloud 合作打造 Health100 AI 醫療平台 | 2026-03-05 | [CVS Health](https://www.cvshealth.com/news/company-news/cvs-health-and-google-cloud-announce-new-strategic-partnership.html) | 
| <a id="ref-18"></a>18 | [IKEA China adopts self-driving vehicles after successful pilot](https://www.google.com/search?q=IKEA%20China%20self-driving%20autonomous%20vehicles%20Neolix%202026) | IKEA 中國正式導入 Level 4 自動駕駛配送車輛，等待時間縮短三分之二 | *未知時間 | [Ingka Group](https://www.ingka.com/newsroom/driving-innovation-ikea-china-adopts-self-driving-vehicles-after-successful-pilot/) | 
| <a id="ref-19"></a>19 | [Ready to Ride: Dallas, Houston, San Antonio, and Orlando](https://www.google.com/search?q=Waymo%20expansion%20Dallas%20Houston%20San%20Antonio%20Orlando%202026) | Waymo 宣布擴展至四個新城市，並啟動第六代系統的全自主運營 | 2026-02-24 | [Waymo Blog](https://waymo.com/blog/2026/02/dallas-houston-san-antonio-orlando) | 
| <a id="ref-20"></a>20 | [The next chapter of AI in real estate](https://www.google.com/search?q=Zillow%20AI%20next%20chapter%20real%20estate%202026) | Zillow 深化 AI 整合，目標打造從搜尋到成交的一站式 AI 輔助購屋體驗 | *未知時間 | [Zillow](https://www.zillow.com/news/next-chapter-of-ai-in-real-estate/) | 
| <a id="ref-21"></a>21 | [Digital Twins Bring Real-Time Intelligence to Retail and Real Estate](https://www.google.com/search?q=Digital%20Twins%20real%20estate%20retail%20proptech%202026) | 數位孿生技術正成為零售與不動產管理的關鍵 PropTech 工具 | 2026-03-04 | [ICSC](https://www.icsc.com/news-and-views/icsc-exchange/proptech-digital-twins-bring-real-time-intelligence-to-retail-and-real-estate) | 
| <a id="ref-22"></a>22 | [What Netflix's acquisition of Ben Affleck's AI filmmaking company really shows](https://www.google.com/search?q=Netflix%20acquisition%20Ben%20Affleck%20InterPositive%20AI%20filmmaking) | Netflix 收購 InterPositive，深化從分發平台到製作工具的全棧佈局 | 2026-03-06 | [Fortune](https://fortune.com/2026/03/06/what-netflixs-acquisition-of-ben-afflecks-ai-filmmaking-company-really-shows/) | 
| <a id="ref-23"></a>23 | [Fans value ethics over innovation at AI hologram concerts](https://www.google.com/search?q=AI%20hologram%20concerts%20ethics%20fans%202026) | 觀眾在評估 AI 全像演唱會時，倫理考量的重要性遠高於技術創新 | *未知時間 | [Phys.org](https://phys.org/news/2026-03-fans-ethics-ai-hologram-concerts.html) | 
| <a id="ref-24"></a>24 | [IBM and University Researchers Create a Never-Before-Seen Molecule](https://www.google.com/search?q=IBM%20quantum%20computing%20half-Mobius%20molecule%20Science%202026) | IBM 量子電腦協助創造史上首個半莫比烏斯拓撲分子，成果發表於《Science》 | 2026-03-05 | [IBM Newsroom](https://newsroom.ibm.com/2026-03-05-ibm-and-university-researchers-create-a-never-before-seen-molecule-and-prove-its-exotic-nature-with-quantum-computing) | 
| <a id="ref-25"></a>25 | [DOE national quantum research centers reach breakthrough](https://www.google.com/search?q=DOE%20quantum%20research%20centers%20scalable%20quantum%20computers%202026) | 美國能源部量子研究中心利用低溫電子學控制離子阱，達成可擴展量子電腦關鍵里程碑 | 2026-02-26 | [Fermilab](https://news.fnal.gov/2026/02/doe-national-quantum-research-centers-reach-milestone-breakthrough-towards-building-scalable-quantum-computers/) | 
| <a id="ref-26"></a>26 | [China's new five-year plan calls for AI throughout its economy](https://www.google.com/search?q=China%2015th%20five%20year%20plan%20AI%20quantum%202026) | 中國第十五個五年計劃將 AI 與量子計算列為核心戰略，目標數位經濟佔 GDP 12.5% | 2026-03-05 | [Reuters](https://www.reuters.com/world/asia-pacific/china-vows-accelerate-technological-self-reliance-ai-push-2026-03-05/) | 
| <a id="ref-27"></a>27 | [Block Cuts 40% of Its Work Force Because of Its Embrace of AI](https://www.google.com/search?q=Block%20Cuts%2040%25%20of%20Its%20Work%20Force%20Because%20of%20Its%20Embrace%20of%20AI) | Jack Dorsey 以 AI 工具改變建構公司的方式為由，裁員 40%（約 4,000 人） | 2026-02-26 | [The New York Times](https://www.nytimes.com/2026/02/26/technology/block-square-job-cuts-ai.html) | 

---

## <a id="report-notes"></a>報告說明

本報告由 **Manus AI** 自動生成，旨在提供近 15 天（2026 年 2 月 21 日至 2026 年 3 月 7 日）的全球科技動態摘要與趨勢分析。內容主要基於對公開權威新聞來源的自動化蒐集、篩選與整理，所有內容均標明來源編號，並在「參考資料」一節提供原始連結以便查證。

報告力求客觀中立，趨勢分析部分是基於現有資訊的歸納與推演。報告中的觀點與分析，不構成任何投資或決策建議。由於資訊領域廣泛且具時效性，報告內容可能無法涵蓋所有相關發展，敬請見諒。
