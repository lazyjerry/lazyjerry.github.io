#!/bin/sh
# weekly-tech-report-029 撰稿後逐筆稽核（三組稽核代理對照本機原頁）：
# 以斷言式替換修改 canonical build script，再 build → deliver → validate。可重複執行。
# 用法：sh scripts/apply-weekly-tech-report-029-audit.sh [check]
#   check：只乾跑替換，不寫檔、不重建。

set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD="$ROOT/scripts/build-weekly-tech-report-029.sh"
MODE=${1:-apply}

python3 - "$BUILD" "$MODE" <<'PY'
import sys
from pathlib import Path

build_path = Path(sys.argv[1])
build = build_path.read_text(encoding="utf-8")
DRY = len(sys.argv) > 2 and sys.argv[2] == "check"
problems = []
# 後面的刪減項會改寫前面項目的新字串；這裡列出改寫後的樣子，重跑時視為已套用
SUPERSEDED = {
    "ref-22 source": ("Exchange Online 因規模問題無法，報導指這是它中斷較久的原因",),
    "ref-25 premium": ("1.1.1zk 與 1.0.2zt（僅限 Premium support 客戶）。\n", "另列僅限 Premium support 客戶的 3.0.24、1.1.1zk 與 1.0.2zt。\n"),
    # 以下為第二輪查核（apply-weekly-tech-report-029-second-audit.sh）改寫後的樣子
    "ref-3 report rollout": ("即日起陸續在 Gemini API、Gemini for business，以及 Pro 與 Ultra 訂閱者的 Gemini 應用程式推出",),
    "ref-13 Salesforce": ("並作為預防措施，正在確認預覽與正式環境的 Optimizely 腳本皆已停用",),
    "ref-16/18/19 trend": ("並稱其精度與吞吐量可承接 HPC 與 AI 匯流的工作負載，但原頁說明該 GPU 原為 AI 推論設計",),
    "ref-17/20 trend": ("「產能滿載」是 DIGITIMES 的說法",),
    "ref-27 report": ("仍可能經由與非銀行業的緊密連結受到波及",),
    "ref-34 source": ("早期部署集中在大型都會醫院（包含綜合中風中心）",),
    "ref-42 source": ("Gritt 依公司說法於 7 月成立（原文 launched）",),
    "ref-42 report": ("Gritt 依公司說法 7 月成立（原文 launched）",),
    "ref-48 trend": ("報導末段提到場館的 LED 螢幕與音響系統",),
    "ref-50 trend": ("蔡依林大巨蛋場次以全實名制對抗黃牛，並設每場次限購",),
    "ref-52 limitation": ("Spotify 報導原頁連向 Spotify 支援頁、Suno Bridge 原頁連向 Suno 公告",),
    "notes audit section": ("ref-1 至 ref-60 一致。\n\n## 第二輪查核",),
    # 以下為第三輪查核（apply-weekly-tech-report-029-third-audit.sh）改寫後的樣子
    "ref-21/23/25 trend": ("Apache 據報遭利用的漏洞在 mod_http2",),
    "ref-25 trim 2": ("另列僅限 Premium support 客戶的 3.0.24、1.1.1zk 與 1.0.2zt。\n",),
    "ref-27 trend": ("同時認為可以用準備資產的最低流動性要求取代",),
    "ref-51 report": ("數字為報導引述的 TIDAL 數據，TIDAL 原始公告未取得",),
}


def replace(text: str, old: str, new: str, label: str, count: int = 1) -> str:
    """舊字串恰好出現 count 次才替換（count=-1 表示至少一次）；舊字串已不在且新字串已在則視為已套用。新字串不得包含舊字串。"""
    if old in new:
        problems.append(f"{label}: 新字串包含舊字串")
        return text
    n_old = text.count(old)
    if n_old == 0 and (new in text or any(a in text for a in SUPERSEDED.get(label, ()))):
        return text
    if n_old == count or (count == -1 and n_old >= 1):
        return text.replace(old, new)
    problems.append(f"{label}: expected {count} old anchor(s), found {n_old}")
    return text


fixes = [
    # ---------- ref-1 至 ref-5 ----------
    ("Anthropic 的同步私募由晶片與雲端夥伴認購", "Anthropic 的同步私募由 AMD、Broadcom、Google、Micron、Microsoft、NVIDIA 與 TSMC Partners 認購", "ref-1 trend", 1),
    ("與 Claude Fable 5.2 等其他模型的比較同樣出自 OpenAI 自述，並非第三方獨立結果。",
     "GDPval v2 為 OpenAI 內部評測；其餘與 Claude Fable 5.2 等模型的比較為頁面引述的基準（部分註明出自 Artificial Analysis），本報告未另行查證。", "ref-2 source", 1),
    ("與其他模型的比較同樣出自 OpenAI 自述，並非第三方獨立結果 [[2. OpenAI]]",
     "GDPval v2 為 OpenAI 內部評測，其餘與其他模型的比較為頁面引述的基準，本報告未另行查證 [[2. OpenAI]]", "ref-2 report", 1),
    ("處理最困難專案的新旗艦模型", "處理最困難專案的新前沿（frontier）模型", "ref-2 flagship source", 1),
    ("處理最困難專案的新旗艦，Sol", "處理最困難專案的新前沿模型，Sol", "ref-2 flagship report", 1),
    ("OpenAI 一次發旗艦與日常款兩種規格", "OpenAI 一次發前沿款與日常款兩種規格", "ref-2 trend", 1),
    ("GPT-6.2 的評測比較 [[2. OpenAI]](#ref-2)、Gemini 4 Neon 的基準 [[3. Google Blog]](#ref-3)",
     "GPT-6.2 頁面引述的評測比較（GDPval v2 為 OpenAI 內部評測）[[2. OpenAI]](#ref-2)、Gemini 4 Neon 頁面引述的基準與第三方排名 [[3. Google Blog]](#ref-3)", "ref-2/3 limitation", 1),
    ("兩家的比較基準都是自家選的", "兩家頁面引述的比較基準都由各自挑選", "ref-2/3 trend", 1),
    ("模型即日起在 Google AI Studio 的 Gemini API", "模型即日起陸續在 Google AI Studio 的 Gemini API", "ref-3 source rollout", 1),
    ("已在 Gemini API、Gemini for business 與 Gemini 應用程式推出", "即日起陸續在 Gemini API、Gemini for business 與 Gemini 應用程式推出", "ref-3 report rollout", 1),
    ("也新增讓代理維運雲端與資料庫的能力", "也新增協助維持雲端與資料庫運作的能力（部分為預覽），並保留人員控制", "ref-4 summary/report", 2),
    ("讓代理直接維運雲端與資料庫", "協助維持雲端與資料庫運作並保留人員控制", "ref-4 trend", 1),
    ("另有連結分析與 AI 的 Fabric HorizonDB", "另有公開預覽的 Fabric HorizonDB（連結分析與 AI）", "ref-4 Fabric preview", 1),
    ("華爾街有人警告這會形成", "華爾街許多人士警告這會形成", "ref-5 report", 1),
    ("黃仁勳閃電回鍋輝達，凸顯他對 AI 產業的龐大影響力", "黃仁勳閃電回鍋輝達，凸顯對 AI 產業龐大掌控力", "ref-5 title", 2),
    # ---------- ref-7 至 ref-14 ----------
    ("核心路徑一週就寫出初版，卻花力氣處理與舊實作耦合的測試，最後用正式流量當驗證者",
     "核心路徑約一週寫出初版，但既有測試與舊實作耦合、不足以驗證，最後改用正式流量當驗證者", "ref-7 trend", 1),
    ("VS Code 1.148：代理聊天回應快 30%、新增保持喚醒", "VS Code 1.148：代理聊天回應平均提早 30% 開始、新增保持喚醒", "ref-8 title", 2),
    ("平均比前一個穩定版快 30%。** 新增", "平均比前一個穩定版提早 30% 開始。** 新增", "ref-8 bold", 1),
    ("VS Code 1.148 代理聊天回應快 30%，Local harness", "VS Code 1.148 代理聊天回應平均提早 30% 開始，Local harness", "ref-8 refs", 1),
    ("沙箱規則，Create Dev Containers 則讓代理取得隔離的 Linux 工作區而不必撰寫容器設定", "沙箱規則，同為實驗性的 Create Dev Containers 則讓代理取得隔離的 Linux 工作區而不必撰寫容器設定", "ref-8 source experimental", 1),
    ("沙箱規則，Create Dev Containers 讓代理取得隔離的 Linux 工作區", "沙箱規則，同為實驗性的 Create Dev Containers 讓代理取得隔離的 Linux 工作區", "ref-8 report experimental", 1),
    ("將於 2027 年 2 月移除，需改用 Copilot harness。", "將於 2027 年 2 月移除，並附上遷往 Copilot harness 的說明。", "ref-8 source harness", 1),
    ("將於 2027 年 2 月移除，需改用 Copilot harness [[8.", "將於 2027 年 2 月移除，並附上遷往 Copilot harness 的說明 [[8.", "ref-8 report harness", 1),
    ("8 條執行緒下 cargo check 近 2 倍快", "8 條執行緒下部分 crate 的 cargo check 約 2 倍快", "ref-10 title", 2),
    ("對 nalgebra、cargo、diesel 做 cargo check 最多近三倍快", "對 nalgebra、cargo 或 diesel 做 leaf cargo check，8 條執行緒下近三倍快", "ref-10 source", 1),
    ("影響 OpenJDK 17.0.6 之後的版本", "影響 OpenJDK 17.0.6 及之後的版本", "ref-11 affected", 2),
    ("停用 AVX-512 路徑，測試中可避免越界寫入", "停用 AVX-512 路徑，可作為暫時性的 workaround，測試中可避免越界寫入", "ref-11 workaround source", 1),
    ("停用該路徑，測試中可避免越界寫入", "停用該路徑，可作為暫時性的 workaround，測試中可避免越界寫入", "ref-11 workaround report", 1),
    ("該組織最早在 2026 年 9 月初就以 Golang", "該組織在 2026 年 9 月初即以 Golang", "ref-12 source", 1),
    ("前，最早 9 月初就已利用這個 vCenter", "前的 9 月初就已利用這個 vCenter", "ref-12 bold", 1),
    ("疑似中國關聯組織最早 9 月初就利用", "疑似中國關聯組織 9 月初就利用", "ref-12 refs", 1),
    ("Optimizely 供應鏈攻擊：178 個網站遭植入竊取惡意程式", "Optimizely 第三方腳本遭竄改：至少 178 個網站遭植入竊取惡意程式", "ref-13 title", 2),
    ("Optimizely 供應鏈攻擊讓 178 個網站載入同一組竊取惡意程式", "Optimizely 第三方腳本遭竄改，至少 178 個網站載入同一組竊取惡意程式", "ref-13 bold/refs", 2),
    ("Optimizely 供應鏈攻擊波及 178 個網站", "Optimizely 的第三方腳本遭竄改，至少 178 個網站受影響", "ref-13 summary para", 1),
    ("Salesforce 聲明已在預覽與正式環境停用 Optimizely 腳本", "Salesforce 聲明正在調查，並作為預防措施確認預覽與正式環境的 Optimizely 腳本皆已停用", "ref-13 Salesforce", 1),
    ("1Password 的事件從員工 GitHub 帳號進入 CI/CD", "1Password 的攻擊者存取員工 GitHub 帳號，並存取了 CI/CD 系統", "ref-14 trend", 1),
    # ---------- ref-16 至 ref-20 ----------
    ("文章分析指出，新增硬體多流向 AI 工廠，成長由能力型系統轉向容量型系統", "文章引用 Epoch AI 的數據推論，成長已轉向 AI 工廠，並由能力型系統轉向容量型系統", "ref-18 source/report", 2),
    ("- **HPC 與 AI 市場分流，原生雙精度成為差異化賣點。** TOP500 新進系統比例創新低，新增硬體多流向 AI 工廠 [[18. TOP500]](#ref-18)；NVIDIA 的 Rubin HPC 與 Intel 的 D270 都以模擬工作負載為訴求，Intel 強調原生 FP64 [[16. NVIDIA Blog]](#ref-16) [[19. Intel Newsroom]](#ref-19)。",
     "- **HPC 新系統放緩、算力轉向 AI 工廠，兩家晶片商仍把模擬與 AI 並列為訴求。** TOP500 新進系統比例創新低，文章引用 Epoch AI 的數據推論成長已轉向 AI 工廠 [[18. TOP500]](#ref-18)；NVIDIA 的 Rubin HPC 瞄準科學與工程模擬，並提到供代理呼叫的函式庫 [[16. NVIDIA Blog]](#ref-16)，Intel 的 D270 強調原生 FP64，並稱為 HPC 與 AI 匯流的工作負載而設計 [[19. Intel Newsroom]](#ref-19)。",
     "ref-16/18/19 trend", 1),
    ("從桃園青年廠區擴大到現有水準的 3.5 倍以上", "從桃園 Youth 廠區擴大 3.5 倍以上（原文為 by more than 3.5x over current levels）", "ref-17 source", 1),
    ("涵蓋基板、先進封裝、晶圓與代工", "涵蓋基板、先進封裝、晶圓與委託製造", "ref-17 contract mfg", 1),
    ("ABF 載板產能將擴大到現有水準的 3.5 倍以上", "ABF 載板產能將擴大 3.5 倍以上", "ref-17 bold", 1),
    ("景碩專供載板產能將增至 3.5 倍以上", "景碩專供載板產能將擴大 3.5 倍以上", "ref-17 refs", 1),
    ("- **AI 算力的瓶頸從晶片移到載板與封裝。** NVIDIA 與景碩、矽品簽下專供自己的載板與封裝產能，矽品的擴建由 NVIDIA 出資 [[17. NVIDIA Newsroom]](#ref-17)；DIGITIMES 預期台積電 CoWoS 滿載後，訂單將分流到封測廠 [[20. 中央社]](#ref-20)。兩則都顯示產能卡在載板與封裝這一段。",
     "- **AI 算力的供應鏈競爭延伸到載板與封裝。** NVIDIA 與景碩、矽品簽下專供自己的載板與封裝產能，矽品的擴建有 NVIDIA 數十億美元資金支援 [[17. NVIDIA Newsroom]](#ref-17)；DIGITIMES 則稱台積電 CoWoS 產能滿載，AMD Venice 與 NVIDIA Vera 的封裝訂單將分流到封測廠 [[20. 中央社]](#ref-20)。「產能吃緊」是 DIGITIMES 的說法，NVIDIA 的新聞稿沒有這樣表述。",
     "ref-17/20 trend", 1),
    ("台積電-L 先進封裝", "台積電 CoWoS-L 先進封裝", "ref-20 source", 1),
    ("85.8% 的高階 AI 加速器", "85.8% 的高階雲端 AI 加速器", "ref-20 refs", 1),
    # ---------- ref-21 至 ref-25 ----------
    ("- **協定實作的記憶體安全問題集中在新協定。** 這期 nginx 的修補涵蓋 HTTP/2、HTTP/3 [[21. nginx.org]](#ref-21)，Apache 的遭利用漏洞在 mod_http2 [[23. iThome]](#ref-23)，OpenSSL 的阻斷服務問題出在 QUIC [[25. OpenSSL]](#ref-25)。新協定的實作歷史短、狀態機複雜，升級排程應優先涵蓋這些模組。",
     "- **這期多項修補落在 HTTP/2、HTTP/3 與 QUIC 的實作。** nginx 的修補涵蓋 HTTP/2、HTTP/3 [[21. nginx.org]](#ref-21)，Apache 的遭利用漏洞在 mod_http2 [[23. iThome]](#ref-23)，OpenSSL 的阻斷服務問題出在 QUIC，原頁註明該問題不造成記憶體損毀或洩漏 [[25. OpenSSL]](#ref-25)。排程升級時，可以先檢查有沒有啟用這幾個模組。",
     "ref-21/23/25 trend", 1),
    ("後續 1.30.8 再修一個", "後續 1.30.8 與 1.31.10 再修一個", "ref-21 refs", 1),
    ("最嚴重時超過 80% 的閘道伺服器無回應", "最嚴重時超過 80% 的伺服器無回應", "ref-22 bold", 1),
    ("Exchange Online 因規模問題無法，因此受害最久", "Exchange Online 因規模問題無法，報導指這說明了它中斷時間較長的原因", "ref-22 source", 1),
    ("Exchange Online 因規模無法退出故障閘道，受害最久", "Exchange Online 因規模無法退出故障閘道，報導指這說明了它中斷時間較長的原因", "ref-22 report", 1),
    ("前面 Microsoft 365 的瑕疵也是在負載激增時才擴散", "前面 Microsoft 365 的瑕疵，是在負載上升與容量下降同時發生時才被觸發", "ref-22 trend", 1),
    ("遠端用戶端可讓記憶體無限成長直到程序耗盡", "遠端用戶端可讓伺服器記憶體無限成長，直到程序記憶體耗盡、其上所有連線中斷", "ref-25 memory", 2),
    ("1.1.1zk 與 1.0.2zt。公告", "1.1.1zk 與 1.0.2zt（僅限 Premium support 客戶）。公告", "ref-25 premium", 1),
    ("處理 ClientHello 的 key-share 會讀過靜態陣列結尾", "處理 ClientHello 的 key-share 時可能讀過固定群組清單結尾", "ref-25 key-share", 1),
    # ---------- ref-26 至 ref-30 ----------
    ("即使銀行本身對 AI 相關資產修正的直接曝險不大", "即使銀行本身對 AI 相關資產修正的曝險不具重大性", "ref-27 source", 1),
    ("銀行本身直接曝險不大", "銀行本身的曝險不具重大性", "ref-27 report", 1),
    ("- **監管端同時從兩側收緊。** 歐洲央行把 AI 估值與循環融資視為風險，同時建議調整穩定幣的準備資產要求 [[27. European Central Bank]](#ref-27)；金管會要求董事會審議資安自評 [[26. 金融監督管理委員會]](#ref-26)。新技術上線的同時，治理要求也在增加。",
     "- **監管端一邊提高風險關注，一邊調整規則。** 歐洲央行把 AI 估值與循環融資視為風險，同時建議以準備資產的最低流動性要求取代穩定幣的最低存款要求、給發行人更多彈性 [[27. European Central Bank]](#ref-27)；金管會則要求董事會審議資安自評 [[26. 金融監督管理委員會]](#ref-26)。",
     "ref-27 trend", 1),
    ("計畫啟動時有逾 140 位參與者", "擴大後的受理端計畫以逾 140 位參與者起步", "ref-28 participants", 2),
    ("新階段讓參與者在既有支付基礎設施上測試 agentic network token 交易的授權與處理流程",
     "新階段讓參與者在既有支付基礎設施上測試真實的代理人體驗，新聞稿列出收單機構與金融機構類參與者測試 agentic network token 交易的授權與處理流程", "ref-28 report", 1),
    ("提供 24 小時 USD-USDC 結算", "提供全天候（24/7）USD-USDC 結算", "ref-29 title", 2),
    ("並支援 24 小時 USD-USDC 結算", "並支援全天候（24/7）USD-USDC 結算", "ref-29 bold", 1),
    ("支援 24 小時結算", "支援全天候結算", "ref-29 refs", 1),
    ("合作金庫、彰化銀行與臺灣企銀仍在蒐集資訊、調查需求或評估法規與風控",
     "合作金庫仍在蒐集資訊並評估法規與風控，彰化銀行同步辦理客戶需求調查，臺灣企銀已組成專案研究團隊", "ref-30 report", 1),
    # ---------- ref-31 至 ref-35 ----------
    ("產生經外部世代驗證的多發性骨髓瘤假說", "產生在外部世代獲驗證、但在隨機對照中訊號減弱的多發性骨髓瘤假說", "ref-31 source", 1),
    ("開源代理式 AI 研究者 OpenScientist", "開源代理式 AI 共同研究者 OpenScientist", "ref-31 refs", 1),
    ("最長穩定記錄 7.3 年", "記錄期間最長 7.3 年", "ref-32 stable", 4),
    ("- **AI 進入醫療的各個環節，但證據層級差很多。** FDA 的 Wilserdly 核准有 4,170 人的隨機試驗支持 [[33. U.S. FDA]](#ref-33)；OpenScientist 與 BrainGate 是同儕審查論文，成果多為作者自述 [[31. Nature Medicine]](#ref-31) [[32. Nature Medicine]](#ref-32)；",
     "- **醫療科技消息的證據層級差很多。** FDA 的 Wilserdly 核准有 4,170 人的隨機試驗支持，與 AI 無關 [[33. U.S. FDA]](#ref-33)；OpenScientist 與 BrainGate 是 Nature Medicine 論文（OpenScientist 為提前上線版本），成果多為作者自述 [[31. Nature Medicine]](#ref-31) [[32. Nature Medicine]](#ref-32)；",
     "ref-31/32/33 trend", 1),
    ("報導也引述研究者指出，這類 AI 的採用並不均勻，早期集中在大都會與綜合中風中心，而非綜合中風中心的患者可能受益最多",
     "報導指這類 AI 的採用並不均勻，早期部署集中在大都會醫院與綜合中風中心；研究者 Casey Pelzl 說，非綜合中風中心的院所可能受益最多", "ref-34 source", 1),
    ("報導也引述研究者指出，這類 AI 的採用並不均勻 [[34.", "報導指這類 AI 的採用並不均勻，研究者 Casey Pelzl 則說非綜合中風中心的院所可能受益最多 [[34.", "ref-34 report", 1),
    ("以 AI 分診中風患者，縮短轉院與取栓時間", "以 AI 分診中風患者，個案縮短轉院與取栓時間", "ref-34 title", 2),
    ("AI 讓轉院決策提早", "個案裡 AI 讓轉院呼叫比放射科的正式 CT 報告早兩分鐘", "ref-34 trend", 1),
    # ---------- ref-36 至 ref-40 ----------
    ("舊設備遭 FTI 網路資料洪流壓垮", "舊設備在 FTI 網路資料洪流下失穩", "ref-36 title", 2),
    ("起於舊設備被網路資料洪流壓垮", "起於舊設備在網路資料洪流下失穩", "ref-36 summary para", 1),
    ("起於舊設備被 FTI 網路資料洪流壓垮", "起於舊設備在 FTI 網路資料洪流下失穩", "ref-36 refs", 1),
    ("起因是三輛 Waymo 自駕車闖入 US-101 有效施工封閉路段，並認定", "起因是三輛 Waymo 自駕車闖入 US-101 施工中的封閉路段，另有 Highway 280 涉及公路巡警車輛的事件，並認定", "ref-37 report", 1),
    ("有效施工封閉路段", "施工中的封閉路段", "ref-37 source", 1),
    ("- **無人車營運商以「暫停」作為安全閥。** Waymo 因 DMV 限制暫停高速公路載客 [[37. TechCrunch]](#ref-37)，也因天候協定暫停灣區叫車 [[38. Waymo]](#ref-38)；Tesla 則以限定地理圍欄開放 Cybercab 預購 [[39. TechCrunch]](#ref-39)。服務範圍收窄、再逐步擴大，成了這個產業的常態節奏。",
     "- **無人車營運商的服務範圍，會隨監管與天候收窄再擴大。** Waymo 在加州受 DMV 限制，並自行暫停其他市場的高速公路行駛 [[37. TechCrunch]](#ref-37)，也依天候協定暫停灣區叫車 [[38. Waymo]](#ref-38)；Tesla 則以限定地理圍欄開放 Cybercab 預購 [[39. TechCrunch]](#ref-39)。",
     "ref-37/38/39 trend", 1),
    ("這些價格、德州接車與地理圍欄限制出自科技評論者 Marques Brownlee 的貼文；",
     "德州接車與地理圍欄限制出自科技評論者 Marques Brownlee 的貼文，預估交車日為 2026 年 12 月，車價與月費則是 TechCrunch 的敘述；", "ref-39 report", 1),
    ("Tesla 官方頁面與 Waymo 官方部落格沒有對應文章", "Tesla 官方貼文與預購頁、Waymo 官方部落格本期未核對", "ref-39 limitation 1", 1),
    ("Cybercab 的價格與月費為 Brownlee 貼文經 TechCrunch 轉述，未以 Tesla 官方頁面核對",
     "Cybercab 的車價與月費為 TechCrunch 的敘述，德州接車與地理圍欄為 Brownlee 貼文經 TechCrunch 轉述，皆未以 Tesla 官方頁面核對", "ref-39 limitation 2", 1),
    ("Tesla Cybercab 的交車日與全國開放取決於監管核准", "Tesla Cybercab 的預估交車日為 2026 年 12 月，全國開放取決於監管核准", "ref-39 limitation 3", 1),
    ("並說 28 日返程高峰將滾動調整運能", "並說 29 日返程高峰將滾動調整運能", "ref-40 source", 1),
    # ---------- ref-41 至 ref-45 ----------
    ("建案成效是報導引述的建商與房仲說法，並非驗證結果", "建案內容為報導敘述與未具名的市調，房仲談的是通則，皆非驗證結果", "ref-41 report", 1),
    ("台灣的智慧建築數量成長快", "台灣的智慧建築標章與候選證書件數成長快", "ref-41 trend", 1),
    ("為早期取得候選證書的住宅建案，", "為早期取得候選證書的住宅建案之一，", "ref-41 source", 1),
    ("Gritt 於 7 月成立", "Gritt 依公司說法於 7 月公開亮相", "ref-42 source", 1),
    ("Gritt 7 月成立", "Gritt 依公司說法 7 月公開亮相", "ref-42 report", 1),
    ("Bedrock Robotics 8 月在 Sundt", "Bedrock Robotics 宣布 8 月在 Sundt", "ref-42 Bedrock", 1),
    ("提高施工標準化程度", "推動施工標準的高度化", "ref-43 standardisation", 1),
    ("溶接機器人", "焊接機器人", "ref-43 welding term", -1),
    ("經 AI 3 案比較後落成 CAD/DXF 圖面", "經 AI 3 案比較後轉成 CAD/DXF 圖面", "ref-44 luocheng", 2),
    ("於 2026 年 11 月 24 日開始提供", "於 2026 年 11 月 24 日宣布開始提供", "ref-44 tense", 1),
    ("串接 OpenSpace、Dusty Robotics 等多款營建科技", "採用 OpenSpace、Dusty Robotics 等多款營建科技", "ref-45 integration", -1),
    ("Suffolk 則把多款工具串進同一個案場", "Suffolk 則在同一個案場並用多款工具", "ref-45 trend", 1),
    ("Kaya AI 做採購管理的即時線索追蹤", "Kaya AI 做採購管理的即時 lead tracking", "ref-45 lead", 1),
    # ---------- ref-46 至 ref-50 ----------
    ("售票平台集中度越高，單點故障的影響範圍越大。", "", "ref-47 trend", 1),
    ("由 Live Nation 主辦，並提供含 VIP 禮遇的套裝方案。報導說明", "由 Live Nation 主辦，Vibee 提供含住宿與 VIP 禮遇的套裝方案。報導說明", "ref-48 Vibee source", 1),
    ("由 Live Nation 主辦並提供含 VIP 禮遇的套裝方案。", "由 Live Nation 主辦，Vibee 提供含住宿與 VIP 禮遇的套裝方案。", "ref-48 Vibee report", 1),
    ("報導以螢幕與音響規格作為宣傳重點", "報導末段列出螢幕與音響規格", "ref-48 trend", 1),
    ("報導標題稱事件與通知間隔 53 天，並指出現有日期不足以認定違反麻州法律",
     "報導指產業評論者與州檢察長質疑通知信日期（10 月 2 日）到州申報日（11 月 24 日）相隔 53 天，副標則把 53 天稱為事件到通知的間隔；報導也指出現有日期不足以認定違反麻州法律", "ref-49 source", 1),
    ("報導指出現有日期不足以認定違反麻州法律 [[49.",
     "報導提到產業評論者與州檢察長質疑通知信日期與 11 月 24 日的州申報日相隔 53 天，也指出現有日期不足以認定違反麻州法律 [[49.", "ref-49 report", 1),
    ("且報導標題的「53 天」與記錄上的事件日、通知日對不上，本報告不採用該數字",
     "報導副標把 53 天寫成事件到通知的間隔，內文則指通知信日期（10 月 2 日）到州申報日（11 月 24 日），本報告採內文定義", "ref-49 limitation", 1),
    ("遠大售票導入 3D 驗證並限購 4 張", "結帳採信用卡 3D 驗證並限購 4 張", "ref-50 title", 2),
    ("單筆限購 4 張並導入信用卡 3D 驗證", "單筆限購 4 張，結帳採信用卡 3D 驗證", "ref-50 bold", 1),
    ("單筆限購 4 張並導入 3D 驗證", "單筆限購 4 張，結帳採 3D 驗證", "ref-50 refs", 1),
    ("以全實名制、3D 驗證與限購對抗黃牛", "以全實名制對抗黃牛，並設每場限購", "ref-50 trend", 1),
    # ---------- ref-51 至 ref-55 ----------
    ("TIDAL 的政策只見 Digital Music News 報導，tidal.com 對抓取回 403", "TIDAL 的政策以 Digital Music News 為來源，TIDAL 原始公告未取得（tidal.com 對抓取回 403）", "ref-51 limitation", 1),
    ("數字出自報導，TIDAL 原始公告未取得", "數字為 TIDAL 提供給 Digital Music News 的內部數據，TIDAL 原始公告未取得", "ref-51 report", 1),
    ("Spotify 與 Suno Bridge 的一手頁面未找到，以 Digital Music News 為準", "Spotify 的一手頁面未找到，Suno Bridge 原頁連向 Suno 公告但本期未另行取得，兩者皆以 Digital Music News 為準", "ref-52 limitation", 1),
    ("Suno 則把生成功能嵌進 DAW", "另一方面 Suno 的獨立應用程式把生成功能帶進 DAW 工作流程", "ref-52 trend", 1),
    ("Isbell 肖像權集體訴訟新增 16 名音樂人", "Isbell 公開權訴訟新增 16 名音樂人", "ref-53 title", 2),
    ("Isbell 公開權集體訴訟新增 16 名音樂人", "Isbell 公開權訴訟新增 16 名音樂人", "ref-53 refs", 1),
    ("領銜的公開權集體訴訟新增 16 名音樂人", "領銜的公開權訴訟新增 16 名音樂人", "ref-53 bold", 1),
    ("- **訴訟從著作權延伸到公開權與肖像。** Isbell 案主張的是公開權而非著作權 [[53. Complete Music Update]](#ref-53)，屈中恆被換臉的例子則顯示影視端也面臨類似問題，且當事人感到無力 [[54. 中央社]](#ref-54)。",
     "- **AI 音樂的爭議從著作權延伸到公開權，影視端也出現 AI 換臉。** Isbell 案主張的是公開權而非著作權 [[53. Complete Music Update]](#ref-53)；屈中恆則是劇作版權銷往中國後臉被 AI 換掉，他回應「我也沒辦法改變什麼」 [[54. 中央社]](#ref-54)。",
     "ref-53/54 trend", 1),
    ("距 beta 測試公告約八個月", "距 beta 測試公告八個月", "ref-55 source", 1),
    ("距 beta 公告約八個月", "距 beta 公告八個月", "ref-55 bold", 1),
    ("Spotify 報導的副標稱並非所有人都能用、內文卻稱已向所有藝人推出，本報告採內文",
     "Spotify 報導副標的「並非所有人都能用」，指的是須本人核准才上架的進階設定只開放部分藝人，一般版已向所有藝人推出", "ref-55 limitation", 1),
    # ---------- ref-56 至 ref-60 ----------
    ("Dimorphos 的軌道縮短 33 分鐘", "Dimorphos 的軌道週期縮短 33 分鐘", "ref-56 orbit", 2),
    ("ESA 兩頁由前端渲染，原始 HTML 沒有日期欄位，日期取頁面標示", "ESA 兩頁沒有 JSON-LD datePublished，日期取頁面標示的 publication date", "ref-56/57 limitation date", 1),
    ("ESA 頁面的日期由前端渲染，原始 HTML 無 datePublished；以 WebFetch 讀頁面標示為 25 NOV. 2026，",
     "ESA 頁面沒有 JSON-LD datePublished，日期取頁面標示的 publication date「25 NOV. 2026」，", "ref-56 note", 1),
    ("日期同 D-20，由前端渲染，WebFetch 讀得頁面標示 23 NOV. 2026，原始 HTML 無日期欄位，事件日 11-21 與日期相容",
     "日期同 D-20，無 JSON-LD datePublished，取頁面標示的 publication date「23 NOV. 2026」，事件日 11-21 與日期相容", "ref-57 note", 1),
    ("；搜尋結果摘要中的「約 77% 速度變化」未在原頁文字出現，故未寫入", "", "ref-57 77% note", 1),
    ("一度進入安全模式", "進入安全模式", "ref-57 safe mode", -1),
    ("原預計持續 37 分鐘。", "原預計持續 37 分鐘；分析顯示噴射提早結束時，只達成原定速度變化量的約 77%。", "ref-57 77% source", 1),
    ("將問題歸因於與姿態導引及推進器控制有關的軟體問題。", "將問題歸因於與姿態導引及推進器控制有關的軟體問題，並仍在持續調查。", "ref-57 source investigating", 1),
    ("把問題歸因於與姿態導引及推進器控制有關的軟體問題；", "把問題歸因於與姿態導引及推進器控制有關的軟體問題，仍在持續調查；", "ref-57 report investigating", 1),
    ("；這是提案階段，尚須經歐盟立法程序", "；目前為提案階段", "ref-58 report", 1),
    ("歐盟《量子法》為提案，尚須經立法程序", "歐盟《量子法》為提案", "ref-58 limitation", 1),
    ("；原頁內文把 Transporter-19 寫成「porter-19」（疑似漏字），摘要採標題段之 Transporter-19", "", "ref-60 porter note", 1),
    ("台灣的 FS-8B 也依 FS-8A 的在軌狀況修正設計", "台灣的 FS-8B 與 FS-8A 設計相同，但依 FS-8A 的在軌狀況修正電力系統與 GPSR 測試方式", "ref-60 trend", 1),
    # ---------- 資料限制與說明 ----------
    ("營建三則為", "營建四則為", "limitation 營建四則", 1),
    ("報導為 11 月 23 日 [[23. iThome]](#ref-23)。\n- **原頁未提供的資訊一律不補。**",
     "報導為 11 月 23 日 [[23. iThome]](#ref-23)；Digital Music News 的 ref-48 與 ref-52，網址與頁面署名日期比 JSON-LD datePublished 早一天，沿用本專案慣例取 datePublished，兩種讀法都在窗內 [[48. Digital Music News]](#ref-48) [[52. Digital Music News]](#ref-52)。\n- **原頁未提供的資訊一律不補。**",
     "DMN date limitation", 1),

    # ---------- notes.md ----------
    ("主編只改一處：ref-49 的標題原稿把報導標題的「53 天」寫成州檢察長質疑，且與記錄上的事件日 6 月 23 日、通知日 10 月 2 日對不上，改以 `overrides.tsv` 覆寫為「6 月事件到 10 月才通知」。",
     "主編只改一處：ref-49 的標題原稿寫成「州檢察長質疑通知延遲 53 天」，把內文的「通知信日期到州申報日相隔 53 天」說成事件到通知的間隔，改以 `overrides.tsv` 覆寫為「6 月事件到 10 月才通知」（依印第安納州檢察長報告：事件 6 月 23 日、10 月 2 日通知）。", "notes ref-49", 1),
    ("ESA 兩頁日期由前端渲染，取頁面標示並以同日報導交叉", "ESA 兩頁無 JSON-LD，取頁面標示的 publication date 並以同日報導交叉", "notes ESA", 1),
    ("## 待辦\n\n- 撰稿後逐筆稽核（稽核包與三組稽核代理）\n- 第二輪原頁查核",
     """## 撰稿後逐筆稽核

- **原頁重抓**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓正式來源原頁並做 12 類缺漏補搜；ref-19（Intel）重抓回 403，改用蒐集代理存檔的版本；ref-25 因參考表標題含方括號未被腳本解析，另以 curl 補抓；ref-43、44 以 cp932 解碼。再以 `scripts/build-weekly-tech-report-audit-packets.sh` 產生 60 份稽核包。
- **三組逐筆稽核**：三組稽核代理（fable，因 `tech-auditor` 未註冊而以 general-purpose 代入）各負責 20 筆，只讀稽核包與本機原頁、以文字回報；主編逐條回原頁 grep 核對後採納，修正入口 `scripts/apply-weekly-tech-report-029-audit.sh`。
- **修正類型**：歸因（ref-34 的採用不均勻是記者敘述、ref-39 的車價月費是 TechCrunch 敘述而德州接車與地理圍欄才是 Brownlee 貼文、ref-48 的套裝方案由 Vibee 提供）；語意精度（ref-8 的 30% 指回應開始時間、ref-13 的 178 為至少、ref-12 沒有「最早」、ref-28 的 140 位參與者指擴大後的計畫、ref-36 的「壓垮」改「失穩」）；原頁沒有的定性（ref-13 的「供應鏈攻擊」、ref-17 的「瓶頸」、ref-32 的「穩定」、ref-45 的「串接」、ref-54 的「感到無力」）；方向相反（ref-27 的 ECB 穩定幣建議是給發行人更多彈性，不是收緊；ref-16 與 19 兩頁講的是 HPC 與 AI 匯流，不是分流）；錯字與日期（ref-20 的「台積電-L」應為 CoWoS-L、ref-40 的返程高峰是 29 日）；趨勢段的 AI 分類誤置（ref-32、33 非 AI 研究）。
- **推翻蒐集代理備註的否定式主張**：ref-57 的「約 77% 速度變化」原頁有；ref-60 的「porter-19」原頁沒有；ref-49 的「53 天」出處是內文的信函日期到州申報日；ref-55 副標與內文並不矛盾，副標指的是須本人核准才上架的進階設定；ESA 兩頁的日期在原始 HTML 內，不是前端渲染。
- **未採納**：ref-5「聖克拉拉」出自電頭，保留；ref-17 的 Youth 廠區改保留原文；ref-48 與 52 的日期維持 JSON-LD datePublished（網址與署名日早一天，沿用專案慣例，已在資料限制段補說明）；ref-46 的「強調」、ref-52 句內歸因拆分、ref-18 與 19 的備註補充屬低優先，未改。
- **結果**：正式 60、淘汰 75、12 分類、ref-1 至 ref-60 一致；第二輪原頁查核尚未進行。""", "notes audit section", 1),
    # ---------- task_plan.md ----------
    ("| 10 | 撰稿後逐筆稽核（稽核包與三組稽核代理對照本機原頁） | 待辦 |",
     "| 10 | 撰稿後逐筆稽核（稽核包與三組稽核代理對照本機原頁） | 完成（主編逐條 grep 核對後採納；`scripts/apply-weekly-tech-report-029-audit.sh`） |", "plan row 10", 1),
    ("| 標題歸因與記錄不符 | ref-49 原稿標題把報導的「53 天」寫成州檢察長質疑，且與事件日、通知日對不上 | 以 overrides 改標題，正文不採 53 天 |",
     "| 標題把 53 天說成事件到通知 | ref-49 原稿標題寫成州檢察長質疑通知延遲 53 天，內文的 53 天是信函日期到州申報日 | 以 overrides 改標題，正文照內文定義 |\n| 歸因與定性 | 稽核找出趨勢段方向相反（ref-27）、AI 分類誤置（ref-32、33）、原頁沒有的「供應鏈攻擊」「瓶頸」「穩定」等定性 | 改寫為原頁用語或明示為報導敘述 |\n| 蒐集代理備註的否定式主張錯誤 | ref-57 的 77%、ref-60 的 porter-19、ref-55 的副標矛盾、ESA 日期由前端渲染 | 回原頁 grep 後刪改備註，並補進摘要或資料限制段 |\n| 稽核腳本漏解析 | ref-25 標題含方括號，`audit-weekly-tech-report-sources.sh` 少抓一筆 | 以 curl 補抓並手動轉文字 |", "plan errors", 1),
    # ---------- 補字後摘要超過 500 字，只刪不補 ----------
    ("已封鎖路徑並部署修補；分析師 Frank Dickson 指出 Optimizely 與研究者公布的首次惡意寫入時間差了三個半小時。", "已封鎖路徑並部署修補。", "ref-13 trim", 1),
    ("報導指這說明了它中斷時間較長的原因；最終事後報告", "報導指這是它中斷較久的原因；最終事後報告", "ref-22 trim", 1),
    ("，只影響傳入既有 stack 的應用程式；CVE-2026-124709", "；CVE-2026-124709", "ref-25 trim 1", 1),
    ("（僅限 Premium support 客戶）。公告註明只分析了仍受支援的版本。", "（僅限 Premium support 客戶）。", "ref-25 trim 2", 1),
]

for old, new, label, count in fixes:
    build = replace(build, old, new, label, count)

if problems:
    print("\n".join(problems))
    raise SystemExit(1)
if not DRY:
    build_path.write_text(build, encoding="utf-8")
print("ok", len(fixes))
PY

[ "$MODE" = "check" ] && exit 0

sh "$ROOT/scripts/build-weekly-tech-report-029.sh"
sh "$ROOT/scripts/deliver-weekly-tech-report.sh" weekly-tech-report-029 2026-11-28
sh "$ROOT/scripts/validate-weekly-tech-report-029.sh"
git -C "$ROOT" diff --check

echo "weekly-tech-report-029 稽核修正已套用、重建、同步與驗證"
