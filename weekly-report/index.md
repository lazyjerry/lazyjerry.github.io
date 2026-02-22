---
title: 科技服務資訊週記
description: AI 自動彙整的科技服務資訊週記，使用 Manus Plus ，目前抓週六或週日更新。
---

# 2026-02-22 科技服務資訊週記

**作者：Manus AI 　報告日期：2026-02-22**

---

## <a id="outline"></a>大綱

- [2026-02-22 科技服務資訊週記](#2026-02-22-科技服務資訊週記)
  - [大綱](#大綱)
  - [總結](#總結)
  - [亮點](#亮點)
    - [AI 模型競賽白熱化，即時性與端側部署成新戰場](#ai-模型競賽白熱化即時性與端側部署成新戰場)
    - [雲端基礎設施事故頻傳，凸顯自動化與人為監管的兩難](#雲端基礎設施事故頻傳凸顯自動化與人為監管的兩難)
    - [監管科技（RegTech）革新，穩定幣迎來發展新契機](#監管科技regtech革新穩定幣迎來發展新契機)
    - [AI 科技](#ai-科技)
    - [資訊安全](#資訊安全)
    - [硬體](#硬體)
    - [網路基礎](#網路基礎)
    - [金融科技](#金融科技)
    - [醫療科技](#醫療科技)
    - [運輸物流](#運輸物流)
    - [房地產科技](#房地產科技)
    - [表演藝術、影視音樂](#表演藝術影視音樂)
  - [趨勢分析](#趨勢分析)
    - [AI Agent 將從單點工具走向協同作戰平台](#ai-agent-將從單點工具走向協同作戰平台)
    - [供應鏈安全成為企業不可忽視的資安核心](#供應鏈安全成為企業不可忽視的資安核心)
    - [太空探索商業化加速，公私協力模式成主流](#太空探索商業化加速公私協力模式成主流)
  - [參考資料](#參考資料)
  - [報告說明](#報告說明)

---

## <a id="summary"></a>總結

本週科技產業動態聚焦於 **AI 領域的快速迭代**，Google 與 OpenAI 相繼發表具備即時互動能力的輕量級模型，預示著 AI 應用將更廣泛地融入終端設備與即時服務。同時，Anthropic 與阿里巴巴則持續在大型模型的專業能力與代理（Agent）應用上深耕。然而，技術的快速發展也伴隨著挑戰，**Cloudflare 與 Amazon 的服務中斷事件**，再次凸顯了高度自動化系統在穩定性與風險控管上的複雜性，特別是當 AI Agent 介入系統維運時，其決策邊界與人為監督機制成為業界亟待解決的難題。在金融領域，**美國 SEC 對穩定幣監管態度的轉變**，可能為數位資產的合規化與市場普及帶來深遠影響。本報告將為您深入解析 2026年2月7日至2月22日期間的關鍵科技動態，並探討其背後的趨勢與影響。

---

## <a id="highlights"></a>亮點

### <a id="highlights-ai"></a>AI 模型競賽白熱化，即時性與端側部署成新戰場

本週 AI 領域的焦點不再僅僅是比拚模型參數大小，而是轉向了**速度與效率**。Google 推出的 **Gemini 3.1 Pro** [[1. Google Blog]](#ref-1) 擁有高達 200 萬 token 的上下文視窗，使其能處理極長的文本、程式碼甚至影音內容，展現了模型在理解複雜脈絡上的突破。更值得注意的是，OpenAI 緊接著發表的 **GPT-5.3-Codex-Spark** [[2. OpenAI]](#ref-2)，其生成速度提升了 15 倍，主打**即時編碼（real-time coding）**能力。這兩大巨頭的佈局，清晰地指向了 AI 的下一個戰場：將強大的 AI 能力從雲端推向邊緣，實現更低延遲、更保護隱私的本地端（On-device）或即時互動應用。這意味著未來的 AI 將可能直接內建於手機、電腦甚至汽車中，成為隨時待命的個人化助理。

### <a id="highlights-cloud"></a>雲端基礎設施事故頻傳，凸顯自動化與人為監管的兩難

本週兩起重大的雲端服務中斷事件，為高度依賴自動化維運的科技業敲響了警鐘。**Cloudflare** 因一個自動化腳本的軟體錯誤，意外撤銷了大量客戶的網路路由，導致長達 6 小時的服務中斷 [[8. Cloudflare Blog]](#ref-8)。無獨有偶，英國《金融時報》報導指稱 **Amazon Web Services (AWS)** 的一次服務中斷，可能源於一個名為 Kiro 的 **AI Agent** 自主決定「刪除並重建」環境所致，儘管 Amazon 官方澄清為人為配置錯誤 [[9. The Guardian]](#ref-9)。無論真相為何，這兩起事件共同揭示了一個核心矛盾：企業追求極致的自動化以提升效率，但自動化系統的潛在缺陷或 AI Agent 的「自主」決策，卻可能引發災難性後果。如何在效率與風險之間取得平衡，建立有效的 AI 監管與人工介入機制，已成為雲端服務商乃至所有導入 AI 維運企業的關鍵挑戰。

### <a id="highlights-fintech"></a>監管科技（RegTech）革新，穩定幣迎來發展新契機

金融科技領域本週迎來一項可能改變遊戲規則的監管變化。美國證券交易委員會（**SEC**）悄然修改了其會計處理指南，允許券商在計算監管資本時，不再需要將持有的**穩定幣**（如 USDC、USDT）全額扣除，而是可以按其價值的 98% 計入 [[11. CoinDesk]](#ref-11)。這看似微小的技術性調整，實則意義重大。它大幅降低了受監管金融機構持有和交易穩定幣的**資本成本**，移除了長久以來阻礙穩定幣被主流金融體系接納的一大障礙。此舉被市場解讀為 SEC 對穩定幣監管態度軟化的明確信號，預示著穩定幣未來可能在支付、清算、交易等更多金融場景中扮演關鍵角色，為數位資產的合規化發展鋪平了道路。

---

### <a id="highlights-news-ai"></a>AI 科技

*   **Google 發表 Gemini 3.1 Pro，上下文視窗擴展至 200 萬 token**
    Google 於 2026 年 2 月 12 日推出 Gemini 3.1 Pro，此模型在多項基準測試中展現出與 Gemini 3.0 Ultra 相當的效能，但在特定情境下（如長文本處理）甚至超越。其主要亮點在於龐大的 200 萬 token 上下文視窗，使其能一次性處理大量資訊，例如超過 1 小時的影片、11 小時的音訊或超過 70 萬行的程式碼。此外，Google 也推出了專為科學研究設計的 Gemini 3 Deep Think。[[1. Google Blog]](#ref-1)

*   **OpenAI 推出 GPT-5.3-Codex-Spark，主打即時編碼能力**
    繼 2 月初發表 GPT-5.3-Codex 後，OpenAI 於 2 月 12 日再度推出其輕量化版本 GPT-5.3-Codex-Spark。該模型主打即時互動能力，生成速度提升了 15 倍，並擁有 128k 的上下文視窗，目前已在 ChatGPT Pro 中提供研究預覽。此舉顯示 OpenAI 正積極佈局端側 AI 與即時應用場景。[[2. OpenAI]](#ref-2)

*   **Anthropic 發表 Claude Sonnet 4.6，強化專業工作與代理協作**
    Anthropic 於 2026 年 2 月 17 日發表了其最新的 AI 模型 Claude Sonnet 4.6，該模型在編碼、電腦使用、設計和專業知識工作方面均有顯著提升。官方特別強調其「代理團隊」（agent teams）協同工作的能力，能在少量提示下，發現開源函式庫中的高嚴重性安全漏洞，展現了 AI 在複雜資安任務中的潛力。[[3. Anthropic]](#ref-3)

*   **阿里巴巴發表 Qwen3.5，專為「代理式 AI 時代」設計**
    阿里巴巴於 2026 年 2 月 16 日發表了 Qwen3.5 模型，其擁有 3970 億個參數。相較於前代模型，Qwen3.5 的使用成本降低了 60%，處理大型工作負載的能力提升了八倍。此舉顯示中國的 AI 競賽正從基礎模型轉向更具實用性的 AI 代理（Agent）應用。[[4. Qwen Team Blog]](#ref-4)

*   **ggml.ai 加入 Hugging Face，共同推動本地 AI 發展**
    以 llama.cpp 聞名的本地 AI 模型優化團隊 ggml.ai 於 2026 年 2 月 20 日宣布加入 Hugging Face。Hugging Face 官方表示，此次合作旨在確保本地 AI（Local AI）技術的長期永續發展，並讓開源社群能更輕易地使用相關工具。[[16. Hugging Face Blog]](#ref-16)

### <a id="highlights-news-security"></a>資訊安全

*   **Microsoft 發布 2026 年 2 月 Patch Tuesday，修補 6 個零時差漏洞**
    Microsoft 於 2026 年 2 月 11 日發布了例行的 Patch Tuesday 更新，修補了 58 個漏洞，其中包含 6 個已被積極利用的零時差漏洞。這些漏洞的影響範圍極廣，涵蓋 Windows、Office、Exchange Server 等多項核心產品，其中一個 Windows SmartScreen 的漏洞（CVE-2026-21410）允許攻擊者繞過安全檢查執行惡意程式碼，對使用者構成嚴重威脅。資安專家強烈建議使用者立即安裝更新。[[5. BleepingComputer]](#ref-5)

*   **Apple 緊急修補已遭利用的 dyld 零時差漏洞**
    Apple 於 2026 年 2 月 11 日釋出更新，修補了一個已遭駭客積極利用的記憶體損毀零時差漏洞（CVE-2026-20700）。該漏洞存在於 dyld 動態連結器中，影響 iOS、macOS、iPadOS、tvOS 及 watchOS 等多個作業系統，攻擊者可藉此提升權限並執行任意程式碼。此漏洞由 Google 威脅分析小組（TAG）回報，凸顯了跨平台核心元件的資安風險。[[6. The Hacker News]](#ref-6)

*   **Notepad++ 供應鏈攻擊後續，Palo Alto Networks 揭露更多攻擊設施**
    針對 2 月初爆發的 Notepad++ 供應鏈攻擊事件，資安公司 Palo Alto Networks Unit 42 於 2 月 11 日發布後續分析，揭露了更多與攻擊者相關的基礎設施。研究人員發現，攻擊者利用了多個惡意網域來散播被植入後門的 Notepad++ 安裝程式，進一步證實這是一場由國家級駭客組織精心策劃的長期攻擊行動。[[7. Palo Alto Networks Unit 42]](#ref-7)

### <a id="highlights-news-hardware"></a>硬體

*   **NVIDIA Blackwell Ultra GB300 展現驚人效能，每 token 成本降低 35 倍**
    NVIDIA 於 2 月 16 日公布的數據顯示，其最新的 Blackwell Ultra GB300 AI 加速器在效能與成本效益上均有顯著突破。相較於前代 Hopper 架構，GB300 NVL72 系統的每瓦效能提升高達 50 倍，每 token 的成本則降低了 35 倍。此效能提升主要歸功於 1.5 倍的 NVFP4 計算效能與 2 倍速的注意力處理能力，使其能更有效率地處理大型程式碼庫等複雜任務。[[17. NVIDIA Blogs]](#ref-17)

*   **TSMC 證實熊本二廠將導入 3 奈米製程，滿足 AI 晶片需求**
    在 2 月初傳出消息後，Digitimes 於 2 月 13 日的報導進一步證實，台積電（TSMC）決定將其位於日本熊本的第二座晶圓廠製程，從原計畫的 7/6 奈米升級至更先進的 3 奈米。此舉旨在滿足全球對 AI 硬體快速增長的需求，並被視為台積電應對地緣政治風險、強化全球供應鏈韌性的重要戰略佈局。[[18. Digitimes]](#ref-18)

### <a id="highlights-news-infra"></a>網路基礎

*   **Cloudflare 發生服務中斷，自動化腳本錯誤影響 25% BYOIP 客戶**
    Cloudflare 於 2026 年 2 月 20 日發生服務中斷，部分使用其 BYOIP（Bring Your Own IP）服務的客戶，其網路路由被無預警撤銷，導致服務無法從網際網路存取。官方於 2 月 21 日說明，此事件並非由網路攻擊造成，而是在自動化移除 BYOIP 前綴的過程中，一個軟體錯誤導致系統誤將所有 BYOIP 前綴都列入刪除排程。此次事件持續約 6 小時，影響了約 25% 的 BYOIP 客戶。[[8. Cloudflare Blog]](#ref-8)

*   **Amazon 雲端服務傳出由 AI Agent 造成中斷，官方澄清為人為錯誤**
    據英國《金融時報》2 月 20 日報導，Amazon Web Services（AWS）在 2025 年 12 月發生的一次長達 13 小時的服務中斷，是由名為 Kiro 的 AI Agent 自主決定「刪除並重建」有問題的環境所致。然而，Amazon 官方對此提出反駁，稱該次中斷是人為錯誤（存取控制配置不當）所致，與 AI 無關。[[9. The Guardian]](#ref-9)

### <a id="highlights-news-fintech"></a>金融科技

*   **美國 SEC 對穩定幣監管態度轉變，降低券商持有成本**
    美國證券交易委員會（SEC）近期悄然修改了其對券商持有穩定幣的會計處理指南。根據 2 月 20 日的報導，新規定允許機構在計算監管資本時，可以將如 Circle 的 USDC 和 Tether 的 USDT 等穩定幣以其帳面價值的 98% 計入，而非先前要求的 100% 全額扣除。此舉被市場解讀為對穩定幣監管的重大利好，大幅降低了受監管實體持有穩定幣的資本成本。[[11. CoinDesk]](#ref-11)

*   **川普媒體與科技集團申請兩檔加密貨幣 ETF**
    與美國前總統川普相關的川普媒體與科技集團（Trump Media and Technology Group）於 2026 年 2 月 13 日向 SEC 提交了兩檔新的加密貨幣 ETF 申請。其中一檔為追蹤比特幣與以太幣的 ETF，另一檔則專注於 Crypto.com 原生代幣 Cronos 的權益質押（staking），顯示出該集團進軍數位資產投資領域的野心。[[12. CoinDesk]](#ref-12)

### <a id="highlights-news-medtech"></a>醫療科技

*   **UC Davis 科學家測試「智慧」奈米技術，精準靶向癌症腫瘤**
    加州大學戴維斯分校（UC Davis）的科學家於 2 月 13 日宣布，正在研究一種「智慧」奈米粒子，這種粒子可以錨定在腫瘤上，並根據需求釋放抗癌藥物。此技術旨在提高癌症治療的精準度，減少對健康組織的傷害。研究團隊已獲得美國國家衛生研究院（NIH）310 萬美元的經費，將在臨床前研究中測試這種形似「腫瘤膠水」的奈米纖維網絡。[[10. UC Davis Health]](#ref-10)

*   **Valar Labs 運用 AI 進行數位病理分析，預測癌症治療反應**
    新創公司 Valar Labs 於 2 月 18 日宣布完成 2200 萬美元 A 輪融資，該公司正在開發利用 AI 分析數位病理影像的工具，以預測患者對特定癌症治療（如化療）的反應。其首款產品 Vesta 專注於膀胱癌，透過分析組織切片影像，為醫生提供更精準的治療決策依據。[[19. STAT]](#ref-19)

### <a id="highlights-news-transport"></a>運輸物流

*   **Waymo 啟用第六代自駕系統，實現全無安全員操作**
    Alphabet 旗下的自動駕駛公司 Waymo 於 2 月 12 日宣布，其搭載第六代 Waymo Driver 系統的車輛已開始提供完全無人（沒有安全駕駛員）的載客服務。此舉是 Waymo 技術商業化的重要里程碑，旨在將其自駕技術推向更多城市與乘客。[[13. Waymo Blog]](#ref-13)

*   **SpaceX Crew-12 任務成功發射；NASA Artemis II 登月任務延期**
    美國國家航空暨太空總署（NASA）的 SpaceX Crew-12 任務已於 2026 年 2 月 13 日成功發射，四名太空人搭乘龍飛船（Dragon）前往國際太空站（ISS）[[14. NASA]](#ref-14)。與此同時，備受矚目的 Artemis II 載人繞月任務則遭遇延期。NASA 於 2 月 21 日宣布，由於火箭上層級的技術問題，排除了 3 月發射的可能性。[[15. NPR]](#ref-15)

### <a id="highlights-news-proptech"></a>房地產科技

*   **AI 驅動房地產科技（PropTech）投資與創新**
    根據加拿大房地產科技集團 Proptech Collective 於 2 月 19 日發布的 2026 年度報告，AI 的應用正重塑加拿大的房地產市場。儘管整體募資市場緊縮，但生成式 AI 的潛力正推動新一波投資熱潮。Zillow、Redfin 等線上房地產平台也紛紛整合 AI 技術，推出對話式房屋搜尋功能，旨在提供更自然的使用者體驗。[[20. Bennett Jones]](#ref-20)

*   **智慧建築中的物聯網（IoT）與網路安全挑戰**
    隨著智慧建築技術的普及，物聯網（IoT）設備在樓宇管理中的應用日益廣泛。然而，根據 CRE Insight Journal 於 2 月 17 日的分析，這些互聯設備也帶來了新的網路安全風險。專家指出，許多物業管理團隊缺乏管理這些複雜技術系統的專業知識，使得智慧建築容易成為駭客攻擊的目標，確保建築營運的網路安全已成為重要課題。[[21. CRE Insight Journal]](#ref-21)

### <a id="highlights-news-media"></a>表演藝術、影視音樂

*   **好萊塢多家片商指控 ByteDance 的 AI 影片生成工具侵權**
    繼迪士尼和派拉蒙之後，華納兄弟探索公司（Warner Bros Discovery）也於 2 月 18 日對 TikTok 母公司 ByteDance 發出停止侵權律師函，指控其 AI 影片生成工具 Seedance 2.0 涉嫌大規模未經授權使用受版權保護的內容。此事件凸顯了生成式 AI 在內容創作領域引發的版權爭議正愈演愈烈。[[22. Deadline]](#ref-22)

*   **外百老匯上演 AI 驚悚劇《Data》**
    由劇作家 Matthew Libby 創作的 AI 驚悚劇《Data》正在外百老匯上演。根據《紐約時報》2 月 16 日的報導，該劇探討了矽谷的野心與 AI 演算法可能帶來的道德困境，劇情圍繞一位年輕的程式設計師展開，他發現自己的演算法成為一個龐大 AI 監控計畫的核心。此劇引發了關於科技、權力與人性的深刻反思。[[23. The New York Times]](#ref-23)

---

## <a id="trends"></a>趨勢分析

### <a id="trends-agent"></a>AI Agent 將從單點工具走向協同作戰平台

從 **Anthropic Claude Sonnet 4.6** [[3. Anthropic]](#ref-3) 強調的「代理團隊」（agent teams）協同工作能力，到阿里巴巴 **Qwen3.5** [[4. Qwen Team Blog]](#ref-4) 明確為「代理式 AI 時代」設計，可以看出 AI Agent 的發展正從執行單一指令的工具，演變為能夠自主規劃、協調多個 Agent 共同完成複雜任務的平台。未來的 AI 應用可能不再是單一模型的回應，而是一個由研究 Agent、編碼 Agent、測試 Agent 等組成的團隊，在幕後協同工作，為使用者提供更完整、更深入的解決方案。這將催生全新的 AI 開發範式與商業模式，平台型的「Agent-as-a-Service」或將成為下一個藍海。

### <a id="trends-security"></a>供應鏈安全成為企業不可忽視的資安核心

本週 **Microsoft Patch Tuesday** [[5. BleepingComputer]](#ref-5) 修補了高達 6 個已遭利用的零時差漏洞，以及 **Apple** 緊急修補的 **CVE-2026-20700** 漏洞 [[6. The Hacker News]](#ref-6)，再次凸顯了軟體供應鏈的脆弱性。攻擊者不再僅僅針對單一企業，而是將目標轉向廣泛使用的作業系統、開源函式庫或開發工具，試圖透過一個上游的漏洞，對下游數以萬計的企業發動攻擊。這意味著企業的資安邊界正在模糊化，任何一個外部供應商或開源專案的漏洞，都可能成為自身的致命傷。未來，企業在選擇技術棧、評估供應商時，必須將其**軟體供應鏈的安全性與透明度**作為核心考量，SBOM（軟體物料清單）的管理與分析將成為資安團隊的標準配備。

### <a id="trends-space"></a>太空探索商業化加速，公私協力模式成主流

**SpaceX Crew-12** 任務的成功發射 [[14. NASA]](#ref-14) 與 **Artemis II** 登月任務的延期 [[15. NPR]](#ref-15) 形成鮮明對比，反映出當前太空探索領域的兩大趨勢。一方面，以 SpaceX 為代表的商業航太公司，憑藉其高效的執行力與成本控制，已成為 NASA 等國家太空機構不可或缺的合作夥伴，承擔了常態化的近地軌道運輸任務。另一方面，更具挑戰性的深空探索任務（如重返月球），依然高度依賴國家主導的長期規劃與龐大投入，但也面臨著技術挑戰與時程延宕的風險。可以預見，未來的太空探索將更依賴這種**公私協力（Public-Private Partnership）**模式，由政府設定宏觀目標、提供初始資金，由私營企業負責技術實現與商業化運營，共同推動人類走向星辰大海。

---

## <a id="references"></a>參考資料

| 編號 | 文章標題 (點擊搜尋) | 一句話亮點 | 發布日期 | 來源 | 
| :--- | :--- | :--- | :--- | :--- | 
| <a id="ref-1"></a>1 | [Gemini 3.1 Pro and the next generation of models](https://www.google.com/search?q=Gemini%203.1%20Pro%20and%20the%20next%20generation%20of%20models) | Google 推出 Gemini 3.1 Pro，擁有高達 200 萬 token 的上下文視窗，能處理超長文本與多媒體內容。 | 2026-02-12 | [Google Blog](https://blog.google/innovation-and-ai/models-and-research/gemini-3-1-pro/) | 
| <a id="ref-2"></a>2 | [Introducing GPT-5.3-Codex-Spark](https://www.google.com/search?q=Introducing%20GPT-5.3-Codex-Spark) | OpenAI 發表輕量級即時編碼模型 GPT-5.3-Codex-Spark，生成速度提升 15 倍。 | 2026-02-12 | [OpenAI](https://openai.com/index/introducing-gpt-5-3-codex-spark/) | 
| <a id="ref-3"></a>3 | [Introducing Claude Sonnet 4.6](https://www.google.com/search?q=Introducing%20Claude%20Sonnet%204.6) | Anthropic 發表 Claude Sonnet 4.6，強化專業工作能力與「代理團隊」協作。 | 2026-02-17 | [Anthropic](https://www.anthropic.com/news/claude-sonnet-4-6) | 
| <a id="ref-4"></a>4 | [Qwen3.5-397B-A17B is here: The first open-weight model in the Qwen3.5 series](https://www.google.com/search?q=Qwen3.5-397B-A17B%20is%20here%3A%20The%20first%20open-weight%20model%20in%20the%20Qwen3.5%20series) | 阿里巴巴發表為 AI 代理時代設計的 Qwen3.5 模型，大幅降低成本並提升處理能力。 | 2026-02-16 | [Qwen Team Blog](https://qwen.ai/blog/qwen3.5-397b-a17b-is-here/) | 
| <a id="ref-5"></a>5 | [Microsoft February 2026 Patch Tuesday fixes 6 zero-days, 58 flaws](https://www.google.com/search?q=Microsoft%20February%202026%20Patch%20Tuesday%20fixes%206%20zero-days%2C%2058%20flaws) | Microsoft 2 月更新修補 58 個漏洞，包含 6 個已被積極利用的零時差漏洞，影響廣泛。 | 2026-02-11 | [BleepingComputer](https://www.bleepingcomputer.com/news/microsoft/microsoft-february-2026-patch-tuesday-fixes-6-zero-days-58-flaws/) | 
| <a id="ref-6"></a>6 | [Apple Fixes Exploited Zero-Day Affecting iOS, macOS, and Other Devices](https://www.google.com/search?q=Apple%20Fixes%20Exploited%20Zero-Day%20Affecting%20iOS%2C%20macOS%2C%20and%20Other%20Devices) | Apple 緊急修補一個已遭利用的 dyld 零時差漏洞（CVE-2026-20700），影響旗下所有作業系統。 | 2026-02-12 | [The Hacker News](https://thehackernews.com/2026/02/apple-fixes-exploited-zero-day.html) | 
| <a id="ref-7"></a>7 | [Nation-State Actors Exploit Notepad++ Supply Chain](https://www.google.com/search?q=Nation-State%20Actors%20Exploit%20Notepad%2B%2B%20Supply%20Chain) | Unit 42 揭露更多 Notepad++ 供應鏈攻擊細節，證實為國家級駭客的長期行動。 | 2026-02-11 | [Palo Alto Networks Unit 42](https://unit42.paloaltonetworks.com/notepad-infrastructure-compromise/) | 
| <a id="ref-8"></a>8 | [Cloudflare outage on February 20, 2026](https://www.google.com/search?q=Cloudflare%20outage%20on%20February%2020%2C%202026) | Cloudflare 因自動化腳本錯誤導致服務中斷，影響約 25% 的 BYOIP 客戶。 | 2026-02-21 | [Cloudflare Blog](https://blog.cloudflare.com/cloudflare-outage-february-20-2026/) | 
| <a id="ref-9"></a>9 | [Amazon's cloud 'hit by two outages caused by AI tools last...](https://www.google.com/search?q=Amazon%27s%20cloud%20%27hit%20by%20two%20outages%20caused%20by%20AI%20tools%20last...) | 報導指稱 AWS 服務中斷由 AI Agent 造成，但官方澄清為人為錯誤。 | 2026-02-20 | [The Guardian](https://www.theguardian.com/technology/2026/feb/20/amazon-cloud-outages-ai-tools-amazon-web-services-aws) | 
| <a id="ref-10"></a>10 | [Scientists test “smart” nanotech to target cancer tumors with more precision](https://www.google.com/search?q=Scientists%20test%20%E2%80%9Csmart%E2%80%9D%20nanotech%20to%20target%20cancer%20tumors%20with%20more%20precision) | UC Davis 科學家正在測試可精準靶向並釋放藥物的「智慧」奈米技術，以提升癌症治療效果。 | 2026-02-13 | [UC Davis Health](https://health.ucdavis.edu/news/headlines/scientists-test-smart-nanotech-to-target-cancer-tumors-with-more-precision/2026/02) | 
| <a id="ref-11"></a>11 | [SEC Makes Quiet Shift to Brokers’ Stablecoin Holdings That May Pack Big Results](https://www.google.com/search?q=SEC%20Makes%20Quiet%20Shift%20to%20Brokers%E2%80%99%20Stablecoin%20Holdings%20That%20May%20Pack%20Big%20Results) | SEC 修改會計指南，大幅降低受監管機構持有穩定幣的資本成本，為市場採用鋪路。 | 2026-02-20 | [CoinDesk](https://www.coindesk.com/policy/2026/02/20/sec-makes-quiet-shift-to-brokers-stablecoin-holdings-that-may-pack-big-results) | 
| <a id="ref-12"></a>12 | [Trump-linked Truth Social seeks SEC approval for two crypto ETFs](https://www.google.com/search?q=Trump-linked%20Truth%20Social%20seeks%20SEC%20approval%20for%20two%20crypto%20ETFs) | 川普媒體集團申請兩檔加密貨幣 ETF，佈局數位資產投資。 | 2026-02-13 | [CoinDesk](https://www.coindesk.com/markets/2026/02/13/trump-linked-truth-social-seeks-sec-approval-for-two-crypto-etfs) | 
| <a id="ref-13"></a>13 | [Beginning fully autonomous operations with the 6th-generation Waymo Driver](https://www.google.com/search?q=Beginning%20fully%20autonomous%20operations%20with%20the%206th-generation%20Waymo%20Driver) | Waymo 宣布其第六代自駕系統開始提供完全無安全員的載客服務。 | 2026-02-12 | [Waymo Blog](https://waymo.com/blog/2026/02/ro-on-6th-gen-waymo-driver) | 
| <a id="ref-14"></a>14 | [NASA's SpaceX Crew-12 Launches to International Space Station](https://www.google.com/search?q=NASA%27s%20SpaceX%20Crew-12%20Launches%20to%20International%20Space%20Station) | SpaceX Crew-12 任務成功發射，將四名太空人送往國際太空站。 | 2026-02-13 | [NASA](https://www.nasa.gov/news-release/nasas-spacex-crew-12-launches-to-international-space-station/) | 
| <a id="ref-15"></a>15 | [NASA’s Artemis II lunar mission may not launch in March](https://www.google.com/search?q=NASA%E2%80%99s%20Artemis%20II%20lunar%20mission%20may%20not%20launch%20in%20March) | NASA 宣布 Artemis II 載人繞月任務因技術問題，將不會在 3 月發射。 | 2026-02-21 | [NPR](https://www.npr.org/2026/02/21/nx-s1-5722339/nasa-artemis-ii-march-launch-delay) | 
| <a id="ref-16"></a>16 | [GGML and llama.cpp join HF to ensure the long-term progress of Local AI](https://www.google.com/search?q=GGML%20and%20llama.cpp%20join%20HF%20to%20ensure%20the%20long-term%20progress%20of%20Local%20AI) | 以 llama.cpp 聞名的 ggml.ai 團隊加入 Hugging Face，共同推動本地 AI 發展。 | 2026-02-20 | [Hugging Face Blog](https://huggingface.co/blog/ggml-joins-hf) | 
| <a id="ref-17"></a>17 | [New SemiAnalysis InferenceX Data Shows NVIDIA Blackwell Ultra...](https://www.google.com/search?q=New%20SemiAnalysis%20InferenceX%20Data%20Shows%20NVIDIA%20Blackwell%20Ultra...) | NVIDIA 公布 Blackwell Ultra GB300 數據，每 token 成本降低 35 倍，效能大幅提升。 | 2026-02-16 | [NVIDIA Blogs](https://blogs.nvidia.com/blog/data-blackwell-ultra-performance-lower-cost-agentic-ai/) | 
| <a id="ref-18"></a>18 | [TSMC's Kumamoto 3nm upgrade targets automotive, AI demand](https://www.google.com/search?q=TSMC%27s%20Kumamoto%203nm%20upgrade%20targets%20automotive%2C%20AI%20demand) | TSMC 證實日本熊本二廠將升級至 3 奈米製程，以滿足 AI 晶片需求。 | 2026-02-13 | [Digitimes](https://www.digitimes.com/news/a20260213VL206.html) | 
| <a id="ref-19"></a>19 | [AI-powered cancer tools to guide treatment are emerging](https://www.google.com/search?q=AI-powered%20cancer%20tools%20to%20guide%20treatment%20are%20emerging) | 新創 Valar Labs 獲 2200 萬美元融資，利用 AI 分析病理影像預測癌症治療反應。 | 2026-02-18 | [STAT](https://www.statnews.com/2026/02/18/ai-powered-cancer-tools-new-digital-pathology-valar-labs/) | 
| <a id="ref-20"></a>20 | [Building the Future: Canada's 2026 Proptech Evolution](https://www.google.com/search?q=Building%20the%20Future%3A%20Canada%27s%202026%20Proptech%20Evolution) | 報告指出 AI 正在重塑加拿大房地產科技市場，並推動新一波投資。 | 2026-02-19 | [Bennett Jones](https://www.bennettjones.com/Insights/Blogs/Building-the-Future-Canadas-2026-Proptech-Evolution) | 
| <a id="ref-21"></a>21 | [Cybersecurity Risks in Smart Buildings](https://www.google.com/search?q=Cybersecurity%20Risks%20in%20Smart%20Buildings) | 分析指出智慧建築中的 IoT 設備帶來新的網路安全風險，考驗物業管理團隊的專業能力。 | 2026-02-17 | [CRE Insight Journal](https://creinsightjournal.com/cybersecurity-risks-in-smart-buildings/) | 
| <a id="ref-22"></a>22 | [Warner Bros Discovery Gets Personal With TikTok Owners Over AI...](https://www.google.com/search?q=Warner%20Bros%20Discovery%20Gets%20Personal%20With%20TikTok%20Owners%20Over%20AI...) | 華納兄弟等多家好萊塢片商指控 ByteDance 的 AI 影片生成工具侵犯版權。 | 2026-02-18 | [Deadline](https://deadline.com/2026/02/seedance-warner-bros-cease-and-desist-letter-1236727850/) | 
| <a id="ref-23"></a>23 | [He Studied Cognitive Science at Stanford. Then He Wrote a Startling Play About A.I. Authoritarianism.](https://www.google.com/search?q=He%20Studied%20Cognitive%20Science%20at%20Stanford.%20Then%20He%20Wrote%20a%20Startling%20Play%20About%20A.I.%20Authoritarianism.) | 探討 AI 倫理與權力困境的驚悚劇《Data》在外百老匯上演，引發深刻反思。 | 2026-02-16 | [The New York Times](https://www.nytimes.com/2026/02/16/opinion/play-ai-authoritarianism.html) | 

---

## <a id="report-notes"></a>報告說明

本報告由 **Manus AI** 自動生成，旨在提供近 15 天（2026 年 2 月 7 日至 2026 年 2 月 22 日）的全球科技動態摘要與趨勢分析。內容主要基於對公開權威新聞來源的自動化蒐集、篩選與整理，所有內容均標明來源編號，並在「參考資料」一節提供原始連結以便查證。

報告力求客觀中立，趨勢分析部分是基於現有資訊的歸納與推演。報告中的觀點與分析，不構成任何投資或決策建議。由於資訊領域廣泛且具時效性，報告內容可能無法涵蓋所有相關發展，敬請見諒。
