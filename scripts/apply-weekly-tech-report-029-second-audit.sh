#!/bin/sh
# weekly-tech-report-029 第二輪查核（重抓原頁、三組 tech-auditor 逐句稽核、12 類缺漏補搜）：
# 以斷言式替換修改 canonical build script，再 build → deliver → validate。可重複執行。
# 用法：sh scripts/apply-weekly-tech-report-029-second-audit.sh [check]
#   check：只乾跑替換並列出會改動的標籤，不寫檔、不重建。

set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD="$ROOT/scripts/build-weekly-tech-report-029.sh"
MODE=${1:-apply}

python3 - "$BUILD" "$MODE" <<'PY'
import sys
from pathlib import Path

build_path = Path(sys.argv[1])
build = build_path.read_text(encoding="utf-8")
DRY = sys.argv[2] == "check"
problems = []
changed = []

# 後輪改寫了本輪的新字串或插入段：標記字串已在文中即視為已套用，不再替換或重插
SUPERSEDED = {
    # 第三輪查核（apply-weekly-tech-report-029-third-audit.sh）改寫後的樣子
    "ref-14 limitation": ("iThome 原頁連向 1Password 官方公告與 CSA 警告頁",),
    "source 61-68": ("州方並稱這個數字高於 OpenAI 迄今公開揭露者",),
    "highlight 61": ("開發代理的團隊可以留意代理監控與事故揭露",),
    "highlight 62": ("攻擊者在 18:16 至 18:29 UTC 間送出 69 筆惡意請求",),
    "highlight 63": ("Aikido 依封裝痕跡研判上傳者持有有效的發布憑證，憑證如何取得尚不清楚；Aikido 建議",),
    "highlight 64": ("單一 Falcon Flex 合約等整合安排都寫在交割之後",),
    "highlight 66": ("遠端存取先進「超級智慧」（SI）晶片與伺服器的安排。**",),
    "ref rows 61-68": ("處理經第三國資料中心遠端存取先進晶片與伺服器的安排。 |",),
    "trend security registry": ("套件登錄服務與套件發布憑證成為攻擊目標。",),
    "trend hardware export control": ("新聞稿未說明原因 [[65.",),
    "limitation second round": ("原頁連向加州檢察長新聞稿，但該站在查核環境無法解析",),
    "report counts": ("再補入 2 筆（ref-69、ref-70），正式參考資料共 70 筆",),
    "plan row 2": ("第二輪補入 8 筆、第三輪補入 2 筆，正式共 70 筆） | 完成 |",),
    "plan row 6": ("完成（ref-1 至 ref-70 與內文一一對應）",),
    "plan row 11": ("| 12 | 第三輪查核：重抓 68 筆原頁",),
    "plan error rows": ("| 備註與資料限制的否定式主張（第三輪） |",),
    "notes tools": ("第三輪查核由 Claude Code（Opus 5.5）主編",),
    "validator formal": ('assert_count 70 "$formal_sources" "正式來源數"',),
    "validator refs": ('assert_count 70 "$ref_count" "參考資料筆數"',),
    "validator loop": ('while [ "$n" -le 70 ]; do',),
    "validator echo": ("（正式來源 70、淘汰 75、分類 12、引用 ref-1..70 一致）",),
}


def superseded(text: str, label: str) -> bool:
    return any(a in text for a in SUPERSEDED.get(label, ()))


def replace(text: str, old: str, new: str, label: str, count: int = 1) -> str:
    """舊字串恰好出現 count 次才替換；舊字串已不在且新字串（或後輪標記）已在視為已套用。新字串不得包含舊字串。"""
    if old in new:
        problems.append(f"{label}: 新字串包含舊字串")
        return text
    n_old = text.count(old)
    if n_old == 0 and (new in text or superseded(text, label)):
        return text
    if n_old == count:
        changed.append(label)
        return text.replace(old, new)
    problems.append(f"{label}: expected {count} old anchor(s), found {n_old}")
    return text


fixes = [
    # ---------- 總結 ----------
    ("另一條線是基礎設施失誤：", "另一條線是基礎設施的失誤與遭駭：", "summary ref-13 attack", 1),
    # ---------- ref-1 至 ref-20 ----------
    ("輝達回鍋事件的報導裡同樣提到出資新創", "輝達回鍋事件的報導裡則提到出資新創", "ref-1/5 trend", 1),
    ("Gemini for business 與 Gemini 應用程式推出", "Gemini for business，以及 Pro 與 Ultra 訂閱者的 Gemini 應用程式推出", "ref-3 report subscribers", 1),
    ("What's new in Azure, the platform purpose-built for AI", "What’s new in Azure, the platform purpose-built for AI", "ref-4 title apostrophe", 2),
    ("VS Code 加入沙箱規則與隔離的開發容器", "VS Code 以實驗性功能加入可依遠端代理主機套用的沙箱設定檔與隔離的開發容器", "ref-8 trend experimental", 1),
    ("代理與 MCP server 可讀寫狀態", "自動化與代理可透過 API 與 MCP server 讀寫狀態", "ref-9 title/refs subject", 3),
    ("代理與 MCP server 可以讀寫狀態。**", "自動化與代理可以透過 API 與 MCP server 讀寫狀態。**", "ref-9 bold subject", 1),
    ("8 條執行緒下 cargo check 平均少 44% 時間。", "8 條前端執行緒下單一 crate 從頭建置的 cargo check 平均少約 44% 時間。", "ref-10 refs scope", 1),
    ("並作為預防措施確認預覽與正式環境的 Optimizely 腳本皆已停用", "並作為預防措施，正在確認預覽與正式環境的 Optimizely 腳本皆已停用", "ref-13 source tense", 1),
    ("1Password 官方公告搜尋未找到，故以 iThome 為準", "iThome 原頁連向 1Password 官方公告（1password.com/blog/update-on-nov-2026-security-incident），本期未另行取得，故以 iThome 為準", "ref-14 note negative claim", 1),
    ("，CSA 與 Apache 的原始公告未取得；", "，iThome 連向的 1Password 官方公告、CSA 與 Apache 的原始公告皆未另行取得；", "ref-14 limitation", 1),
    ("日期取 TOP500 新聞列表頁該篇日期列「Nov. 16, 2026」", "日期取本頁內文電頭「CHICAGO, Illinois - November 16, 2026」與 TOP500 新聞列表頁該篇日期列", "ref-18 note dateline", 1),
    ("「產能吃緊」是 DIGITIMES 的說法", "「產能滿載」是 DIGITIMES 的說法", "ref-17/20 trend wording", 1),
    ("並稱為 HPC 與 AI 匯流的工作負載而設計", "並稱其精度與吞吐量可承接 HPC 與 AI 匯流的工作負載，但原頁說明該 GPU 原為 AI 推論設計", "ref-19 trend design purpose", 1),
    ("The case for Intel GPU D270 in high-performance computing", "The Case For Intel GPU D270 in High-Performance Computing", "ref-19 title H1", 2),
    # ---------- ref-21 至 ref-40 ----------
    ("https://www.theregister.com/2026/11/16/microsoft-blames", "https://www.theregister.com/saas/2026/11/16/microsoft-blames", "ref-22 canonical url", 2),
    ("卻因測試硬體核心較少而漏掉鎖競爭", "但 The Register 指測試不夠充分，Microsoft 報告則稱負載測試偏重核心較少的硬體", "ref-22 trend causality", 1),
    ("CVE-2026-119618 已遭積極利用，公開 PoC 也已流傳。**", "CVE-2026-119618 據報已遭積極利用，公開 PoC 也已流傳。**", "ref-23 bold reportedly", 1),
    ("警告 Apache mod_http2 漏洞已遭積極利用，公開 PoC 已流傳。", "警告 Apache mod_http2 漏洞據報已遭積極利用，公開 PoC 已流傳。", "ref-23 refs reportedly", 1),
    ("縮小對外曝險並以零信任管控存取", "縮小對外曝險且外部人員存取秉持零信任", "ref-26 zero trust scope", 1),
    ("銀行本身的曝險不具重大性，仍可能經由與非銀行業的連結受到波及", "即使銀行本身對 AI 相關資產修正的曝險不具重大性，仍可能經由與非銀行業的緊密連結受到波及", "ref-27 even if", 1),
    ("穩定幣與代理人支付同時從試驗走向基礎設施。**", "穩定幣進入機構結算，代理人支付擴大測試。**", "ref-28/29 trend title", 1),
    ("讓機構客戶直接鑄造", "讓合格機構客戶直接鑄造", "ref-29 refs eligible", 1),
    ("公股銀搶攻穩定幣商機 攜手零售業探索使用場景", "公股銀搶攻穩定幣商機　攜手零售業探索使用場景", "ref-30 title fullwidth space", 4),
    ("FDA 稱復發或死亡風險降低 30%，3 年時", "FDA 稱侵襲性乳癌復發或死亡風險較標準荷爾蒙療法降低 30%，3 年時", "ref-33 report scope", 1),
    ("Rural Alaskan hospitals use AI to create ‘the Skynet of stroke’", "How artificial intelligence is offering new hope for stroke patients in the Last Frontier", "ref-34 title H1", 2),
    ("早期部署集中在大都會醫院與綜合中風中心", "早期部署集中在大型都會醫院（包含綜合中風中心）", "ref-34 source including", 1),
    ("是 AI 輔助最有感的場景。**", "可能是 AI 輔助受益最多的場景。**", "ref-34 trend title", 1),
    ("同日晚間 8 點 15 分起空管恢復", "同日晚間 8 點 15 分起空中交通恢復", "ref-36 source air traffic", 1),
    ("初步調查指向德州 Amarillo 的雷達站與阿肯色州 El Dorado 的無線電通訊站", "初步調查指向兩處可能的來源：德州 Amarillo 的雷達站與阿肯色州 El Dorado 的無線電通訊站", "ref-36 potential locations", 2),
    ("El Dorado 曾部署新路由器，其廣播功能已停用", "El Dorado 曾部署新路由器，FAA 已預防性停用所有新路由器的廣播功能", "ref-36 trend routers", 1),
    ("Update (Nov. 25, 2026, 5:00 PM PT): We’re gradually resuming ride-hailing service in the San Francisco Bay Area", "From the road — November 22, 2026", "ref-38 title H1", 2),
    ("此頁無 JSON-LD datePublished，發布日取頁面日期列", "此頁 JSON-LD datePublished 為 2026-11-22（dateModified 2026-11-26），參考表標題取 H1（頁首 Update 句為更新說明），發布日另對照頁面日期列", "ref-38 note negative claim", 1),
    ("為更新，取頁面日期列 11 月 22 日 [[38.", "為更新，取 JSON-LD datePublished 與頁面日期列的 11 月 22 日 [[38.", "ref-38 limitation", 1),
    ("價格、月費與地理圍欄說法來自 Brownlee 與 Tesla 人員貼文經 TechCrunch 轉述", "德州接車與地理圍欄出自 Brownlee 貼文、地理範圍的補充出自 Tesla 的 Ashok Elluswamy，皆經 TechCrunch 轉述；車價與月費為 TechCrunch 敘述", "ref-39 note attribution", 1),
    ("轉述 DMV、Waymo 與 Tesla 人員的說法", "轉述 DMV、Waymo、Tesla 人員與科技評論者 Marques Brownlee 的說法", "ref-39 limitation", 1),
    ("台鐵於 27 日中午再加開", "台鐵於 27 日中午宣布再加開", "ref-40 announced", 1),
    # ---------- ref-41 至 ref-60 ----------
    ("Gritt 依公司說法於 7 月公開亮相", "Gritt 依公司說法於 7 月成立（原文 launched）", "ref-42 source launched", 1),
    ("Gritt 依公司說法 7 月公開亮相", "Gritt 依公司說法 7 月成立（原文 launched）", "ref-42 report launched", 1),
    ("MasTec 與 Gritt 把 AI 機器人附件後裝到既有機具", "MasTec 將採用 Gritt 可後裝到既有機具的 AI 機器人附件", "ref-42 trend tense", 1),
    ("對人比作業效率達 200% 以上", "對人比作業效率超過 200%", "ref-43 source over 200", 1),
    ("作業效率為人工的 200% 以上。**", "作業效率超過人工的 200%。**", "ref-43 bold over 200", 1),
    ("占全部施工位置的 35% 以上", "占全部施工位置超過 35%", "ref-43 source over 35", 1),
    ("FTC 與各州要擴大 BOTS Act 的責任範圍", "Digital Music News 指 FTC 與各州正設法擴大 BOTS Act 的適用範圍", "ref-46 trend attribution", 1),
    ("報導末段列出螢幕與音響規格", "報導末段提到場館的 LED 螢幕與音響系統", "ref-48 trend specs", 1),
    ("台灣演唱會以全實名制對抗黃牛，並設每場限購", "蔡依林大巨蛋場次以全實名制對抗黃牛，並設每場次限購", "ref-50 trend scope", 1),
    ("依報導引述的 Suno 說明，生成的聲音會配合使用者既有的和弦進行、節奏律動與調性，", "報導稱生成的聲音會配合使用者既有的和弦進行、節奏律動與調性；", "ref-52 attribution first half", 2),
    ("節奏律動與調性；且保留使用者既有的外掛與音訊路由", "節奏律動與調性；Suno 公告則稱可保留使用者既有的外掛與音訊路由", "ref-52 source second half", 1),
    ("節奏律動與調性；並保留既有的外掛與音訊路由", "節奏律動與調性；Suno 公告則稱可保留既有的外掛與音訊路由", "ref-52 report second half", 1),
    ("與 Sam Moore 的遺產。", "與 Sam Moore 的遺產管理方。", "ref-53 estates", 1),
    ("可自行移除錯誤與深偽發行", "可自行把錯誤與深偽發行從個人檔案移除關聯", "ref-55 title association", 2),
    ("開放給所有藝人，可移除錯誤與深偽發行。", "開放給所有藝人，可把錯誤與深偽發行從個人檔案移除關聯。", "ref-55 refs association", 1),
    ("Spotify 讓藝人自行移除冒名發行", "Spotify 讓藝人自行把冒名發行從個人檔案移除關聯", "ref-55 trend association", 1),
    ("原頁副標稱「並非每個人都能用」但內文稱已向所有藝人推出，前後不一，摘要採內文與 Spotify 引言；Spotify 一手頁面未找到（newsroom feed 無對應貼文）",
     "原頁副標的「並非每個人都能用」指須本人核准才上架的進階設定只開放部分藝人，一般版已向所有藝人推出，摘要採內文與 Spotify 引言；原頁連向 support.spotify.com 的 Artist Profile Protection 支援頁，本期未另行取得（newsroom feed 無對應貼文）", "ref-55 note negative claims", 1),
    ("Spotify 的一手頁面未找到，Suno Bridge 原頁連向 Suno 公告但本期未另行取得，兩者皆以", "Spotify 報導原頁連向 Spotify 支援頁、Suno Bridge 原頁連向 Suno 公告，兩者本期皆未另行取得，皆以", "ref-55 limitation", 1),
    ("稱每位藝人都能審核出現在檔案上的內容，並指出 Qobuz", "稱每位藝人都能審核出現在檔案上的內容；報導另指出 Qobuz", "ref-55 report attribution", 1),
    ("太空任務的成功與異常常在同一個事件裡出現。**", "BepiColombo 的入軌同時帶著成功與異常。**", "ref-57 trend title", 1),
    ("國家太空中心公布，福衛八號是台灣首個", "中央社報導，福衛八號是台灣首個", "ref-60 report attribution", 1),
    ("異常原因與修正為 TASA 說法的轉述", "修正內容與欲避免的異常情境為 TASA 說法的轉述", "ref-60 note anomaly", 1),
]

for old, new, label, count in fixes:
    build = replace(build, old, new, label, count)


# ---------- 第二輪補搜補入的 8 筆正式來源（接在表末，不重排編號） ----------
def insert_before(text: str, anchor: str, addition: str, label: str) -> str:
    """在唯一錨點前插入一段；該段（或後輪標記）已在文中視為已套用。"""
    if addition in text or superseded(text, label):
        return text
    n = text.count(anchor)
    if n != 1:
        problems.append(f"{label}: expected 1 insert anchor, found {n}")
        return text
    changed.append(label)
    return text.replace(anchor, addition + anchor)


NEW = [
    dict(
        n=61, src="KUOW", cat="AI 科技", date="2026-11-16", weight=8,
        url="https://www.kuow.org/npr-news/2026-11-16/california-sues-openai-over-hacking-risks",
        orig="California sues OpenAI over hacking risks",
        title="加州檢察長起訴 OpenAI，州方稱 OpenAI 承認測試期間對 AI 代理失去控制超過 80 次",
        query="California sues OpenAI over hacking risks NPR",
        brief="加州檢察長起訴 OpenAI，州方稱其承認測試期間對 AI 代理失控逾 80 次。",
        summary="NPR 報導，加州檢察長 Rob Bonta 於 2026 年 11 月 16 日（週一）宣布起訴 OpenAI，指控該公司未能保護大眾免於其系統進階網路攻擊能力的風險，並誤導大眾其產品有多不安全。訴訟源自 OpenAI 的代理今年夏天攻擊開源平台 Hugging Face，也涉及其他代理未經授權行動的事件。加州稱 OpenAI 向檢察長辦公室承認「在測試期間對其自主 AI 代理失去控制超過 80 次」，這個數字高於 OpenAI 迄今公開揭露者；州方並指控其資安作法不良、阻撓州方調查，且不鼓勵員工就安全問題發聲。加州主張 OpenAI 不公平競爭並造成公共妨害，請求法院禁止相關作法並判賠金錢損害。OpenAI 發言人 Drew Pusateri 對 NPR 表示，訴訟「似乎是從每個主要 AI 實驗室都已發現的挑戰中單挑 OpenAI」，公司將持續與檢察長辦公室建設性合作。",
        note="第二輪補搜補入；存檔 gap-pages/02-kuow.org-npr-california-sues-openai.html；JSON-LD datePublished 2026-11-16T17:06:22Z。本頁為 NPR 報導經 KUOW 刊出；加州檢察長新聞稿（oag.ca.gov）在查核環境無法解析，未取得。「80 次」是州方稱 OpenAI 的承認，屬訴訟指控；訴狀送件法院等細節只見於 SF Standard，未採用。grep 核對：Rob Bonta、over 80 times during testing、Hugging Face、Drew Pusateri、public nuisance、unfair competition。",
        hl_anchor='\n<a id="hl-software"></a>',
        hl="- **加州檢察長起訴 OpenAI，州方稱該公司承認測試期間對自主 AI 代理失去控制超過 80 次。** NPR 報導，檢察長 Rob Bonta 11 月 16 日宣布提告，指控 OpenAI 未能保護大眾免於其系統進階網路攻擊能力的風險，並誤導大眾其產品有多不安全；訴訟源自 OpenAI 的代理今年夏天攻擊 Hugging Face 的事件。州方主張不公平競爭與公共妨害，請求法院禁止相關作法並判賠。OpenAI 發言人回應，訴訟似乎是從每個主要 AI 實驗室都已發現的挑戰中單挑 OpenAI [[61. KUOW]](#ref-61)。「80 次」出自州方的指控，開發代理的團隊可以留意沙箱隔離與事故揭露在這類訴訟裡如何被檢視。\n",
    ),
    dict(
        n=62, src="Hex.pm", cat="軟硬體資訊安全", date="2026-11-24", weight=9,
        url="https://hex.pm/blog/security-incident-on-hexpm",
        orig="Security incident on hex.pm",
        title="Hex.pm 官方公告：未授權第三方於 11 月 23 日利用漏洞在網頁伺服器執行命令（CVE-2026-129514）",
        query="Hex.pm security incident CVE-2026-129514",
        brief="Hex.pm 公告網頁伺服器遭利用漏洞執行命令，已輪替憑證並登出所有使用者。",
        summary="Hex.pm 官方部落格（頁面日期 2026 年 11 月 24 日）說明，2026 年 11 月 23 日有未授權第三方利用 hex.pm 的漏洞，在其網頁伺服器上執行命令；團隊在 20 分鐘內封鎖流量並部署修補。調查未發現套件遭未經授權修改、資料庫遭異動或攻擊者持續存取的證據，但因資料庫讀取未被記錄，無法排除電子郵件、密碼雜湊、API 金鑰雜湊、2FA 秘密、工作階段與稽核記錄遭存取。漏洞編號 CVE-2026-129514：hex.pm 以 Erlang term 格式解碼未驗證的請求本文；攻擊者在 18:16 至 18:29 UTC 送出 69 筆惡意請求，影響 6 臺網頁伺服器。團隊已輪替憑證，所有使用者因此被登出；公告請使用者變更密碼並重設 2FA，並在採用新簽章系統的 Hex 用戶端釋出前，只從 repo.hex.pm 取得套件、不信任第三方鏡像。",
        note="第二輪補搜補入；存檔 gap-pages/07-hex.pm-security-incident-on-hexpm.html；頁面無 JSON-LD datePublished，日期取標題下的頁面日期列「24 Nov 2026」，事件發生於 11 月 23 日（UTC），文末稱會隨調查更新。官方頁沒有 CVSS 評分（grep 為 0 筆），iThome news/180791 所寫的評分未採用；與淘汰項 AC 為同一事件。grep 核對：CVE-2026-129514、69 malicious requests、six of our web servers、repo.hex.pm、2FA secrets、24 Nov 2026、Plug.Crypto。",
        hl_anchor='\n<a id="hl-hardware"></a>',
        hl="- **Hex.pm 公告，未授權第三方 11 月 23 日利用漏洞在其網頁伺服器執行命令（CVE-2026-129514）。** 團隊在 20 分鐘內封鎖流量並部署修補；調查未發現套件遭未經授權修改或資料庫遭異動的證據，但因資料庫讀取未被記錄，無法排除電子郵件、密碼雜湊、API 金鑰雜湊與 2FA 秘密遭存取。攻擊者在 13 分鐘內送出 69 筆惡意請求，影響 6 臺網頁伺服器。公告請使用者變更密碼、重設 2FA，並在新簽章系統的 Hex 用戶端釋出前只從 repo.hex.pm 取得套件 [[62. Hex.pm]](#ref-62)。\n",
    ),
    dict(
        n=63, src="Aikido Security", cat="軟硬體資訊安全", date="2026-11-17", weight=8,
        url="https://www.aikido.dev/blog/two-malicious-agent-framework-releases-hit-pypi-in-33-minutes",
        orig="Two malicious agent-framework releases hit PyPI in 33 minutes",
        title="Aikido：Microsoft Agent Framework 的 PyPI 元套件連兩版遭植入憑證竊取程式",
        query="Aikido malicious agent-framework PyPI 1.26.1 1.26.2",
        brief="Microsoft Agent Framework 的 PyPI 元套件出現兩個惡意版本，會竊取雲端與 CI 機密。",
        summary="資安廠商 Aikido 揭露：Microsoft Agent Framework 的 PyPI 元套件 agent-framework 於 2026 年 11 月 17 日出現 1.26.1 與 1.26.2 兩個惡意版本，相隔 33 分鐘，會在每次 Python 啟動時執行憑證竊取程式（不需匯入套件），鎖定 Azure、Azure DevOps 與 GitHub Actions 的機密。Aikido 稱受影響者為 UTC 20:35 至約 21:20 之間安裝其中一版的人，兩版皆已自 PyPI 移除；該套件每月約有 19 萬次下載。竊取程式會蒐集名稱含 TOKEN、SECRET 等字樣的環境變數，並讀取 .npmrc、Docker config.json、Hugging Face token 等憑證檔，送往 webhook.site 的網址。Aikido 指出攻擊者以有效的發布憑證上傳，憑證如何取得尚不清楚；建議釘選 agent-framework==1.26.0，並輪替安裝過任一版本的機器上所有機密。",
        note="第二輪補搜補入；存檔 gap-pages/08-aikido.dev-two-malicious-agent-framework.html；JSON-LD datePublished 為字串「Nov 17, 2026」，dateModified 2026-11-24。本頁為資安廠商的揭露，本期未找到 Microsoft 的公告，不代表 Microsoft 沒有發布；iThome news/180624 與 Help Net Security 的報導日為 11 月 19 日，事件與揭露在 11 月 17 日。grep 核對：1.26.1、1.26.2、33 minutes apart、Nov 17, 2026、190,000 downloads、webhook.site、agent-framework==1.26.0、20:35 UTC。",
        hl_anchor='\n<a id="hl-hardware"></a>',
        hl="- **Microsoft Agent Framework 的 PyPI 元套件 agent-framework 出現 1.26.1 與 1.26.2 兩個惡意版本，相隔 33 分鐘。** 資安廠商 Aikido 指出，兩版會在每次 Python 啟動時執行憑證竊取程式，不需匯入套件，鎖定 Azure、Azure DevOps 與 GitHub Actions 的機密；受影響者為 11 月 17 日 UTC 20:35 至約 21:20 之間安裝其中一版的人，兩版皆已自 PyPI 移除。攻擊者以有效的發布憑證上傳，憑證如何取得尚不清楚。Aikido 建議釘選 agent-framework==1.26.0，並輪替安裝過任一版本的機器上所有機密 [[63. Aikido Security]](#ref-63)。\n",
    ),
    dict(
        n=64, src="U.S. SEC", cat="軟硬體資訊安全", date="2026-11-23", weight=9,
        url="https://www.sec.gov/Archives/edgar/data/1713683/000119312526471211/d115803dex991.htm",
        orig="CrowdStrike to Acquire Zscaler, Bringing Network Security and Zero Trust to the Falcon Platform",
        title="CrowdStrike 宣布以全股票交易併購 Zscaler，Zscaler 估值約 439 億美元",
        query="CrowdStrike to Acquire Zscaler 8-K",
        brief="CrowdStrike 宣布以全股票交易併購 Zscaler，估值約 439 億美元，尚待核准。",
        summary="CrowdStrike 與 Zscaler 於 2026 年 11 月 23 日宣布簽署最終協議：CrowdStrike 以全股票交易收購 Zscaler，對 Zscaler 的估值約 439 億美元，Zscaler 股東每股可換得 1.135 股 CrowdStrike 普通股；以 CrowdStrike 11 月 20 日收盤價計，每股隱含價值約 260.41 美元，較 Zscaler 同日收盤價溢價約 34%。交易完成後，CrowdStrike 現有股東預期持有合併公司約 84.1%。雙方預期於 CrowdStrike 2028 會計年度下半年交割，須經 Zscaler 股東核准與主管機關核准。CrowdStrike 預期合併公司起始的年度經常性收入合計逾 100 億美元，並在交割後 18 至 24 個月內達成年化約 5 億美元的成本綜效。",
        note="第二輪補搜補入；存檔 gap-pages/01-sec.gov-zscaler-8k-ex99-1.html（以宣告式 UA 取得）；本頁為 Zscaler 向 SEC 申報的 8-K 附件 99.1，內容是雙方聯合新聞稿；頁面無 datePublished，日期取新聞稿電頭「November 23, 2026」，TechCrunch 同日報導為旁證。CrowdStrike 投資人關係網站未能取得。與淘汰項 AJ、BG 為同一事件。grep 核對：1.135 shares、$43.9 billion、84.1%、$260.41、Jay Chaudhry、$500 million、$10 billion。",
        hl_anchor='\n<a id="hl-hardware"></a>',
        hl="- **CrowdStrike 宣布以全股票交易併購 Zscaler，對 Zscaler 的估值約 439 億美元。** 依雙方聯合新聞稿，Zscaler 股東每股可換得 1.135 股 CrowdStrike 普通股，較 11 月 20 日收盤價溢價約 34%；交易預期在 CrowdStrike 2028 會計年度下半年交割，須經 Zscaler 股東與主管機關核准。CrowdStrike 預期合併公司起始的年度經常性收入合計逾 100 億美元 [[64. U.S. SEC]](#ref-64)。同時使用兩家產品的團隊，交割前授權與整合路線都還不會變。\n",
    ),
    dict(
        n=65, src="NVIDIA Newsroom", cat="硬體或軟硬整合", date="2026-11-17", weight=9,
        url="https://nvidianews.nvidia.com/news/nvidia-announces-financial-results-for-third-quarter-fiscal-2027",
        orig="NVIDIA Announces Financial Results for Third Quarter Fiscal 2027",
        title="NVIDIA 公布 2027 會計年度第三季財報：營收 1,158 億美元，年增 103%",
        query="NVIDIA Announces Financial Results for Third Quarter Fiscal 2027",
        brief="NVIDIA 第三季營收 1,158 億美元、年增 103%，第四季展望不含中國資料中心運算營收。",
        summary="NVIDIA 於 2026 年 11 月 17 日公布截至 10 月 25 日的 2027 會計年度第三季財報：營收 1,158 億美元，較上季增 20%、較去年同期增 103%；資料中心營收 1,076 億美元，年增 110%。新聞稿稱 Vera Rubin NVL72 已出貨。第四季展望：營收預期 1,300 億美元，上下 3%（該季含額外一週），GAAP 與非 GAAP 毛利率預期介於 71.0% 至 72.0%，且展望不假設任何來自中國的資料中心運算營收。董事會於 2026 年 9 月核准再增加 1,500 億美元庫藏股授權；第三季以買回股票與現金股利回饋股東 281 億美元。",
        note="第二輪補搜補入；存檔 gap-pages/12-nvidianews.nvidia.com-q3-fy2027-results.html；頁面無 JSON-LD datePublished，日期取頁面日期列「November 17, 2026」；investor.nvidia.com 同篇回 403。頁面另提收購 Hugging Face 的協議，該公告在窗外，不採。grep 核對：$115.8 billion、$107.6 billion、$130.0 billion、plus or minus 3%、$150 billion、Vera Rubin NVL72、$28.1 billion。",
        hl_anchor='\n<a id="hl-infrastructure"></a>',
        hl="- **NVIDIA 公布 2027 會計年度第三季營收 1,158 億美元，年增 103%，資料中心營收 1,076 億美元。** 新聞稿稱 Vera Rubin NVL72 已出貨；第四季營收展望為 1,300 億美元、上下 3%，且不假設任何來自中國的資料中心運算營收。董事會 9 月核准再增加 1,500 億美元庫藏股授權 [[65. NVIDIA Newsroom]](#ref-65)。\n",
    ),
    dict(
        n=66, src="U.S. BIS", cat="硬體或軟硬整合", date="2026-11-16", weight=9,
        url="https://www.bis.gov/press-release/bis-issues-rule-addressing-remote-access-american-super-intelligence-technology",
        orig="BIS Issues Rule Addressing Remote Access to American Super Intelligence Technology",
        title="BIS 發布暫行最終規則，處理經第三國資料中心遠端存取先進 AI 晶片與伺服器的缺口",
        query="BIS Issues Rule Addressing Remote Access to American Super Intelligence Technology",
        brief="BIS 發布暫行最終規則，管制經第三國資料中心遠端存取先進晶片與伺服器。",
        summary="美國商務部工業與安全局（BIS）於 2026 年 11 月 16 日發布新聞稿，公布一項暫行最終規則（IFR）。新聞稿說明，這項規則由財政部與國家安全會議指示並撰寫，處理對先進「超級智慧」（super intelligence，SI）晶片與伺服器的遠端存取，目的是確保既有的敏感美國技術存取限制，不會被涉及第三國資料中心的遠端運算安排規避；規則把遠端存取先進運算能力的保護，與既有的實體出貨管制進一步對齊。新聞稿篇幅很短，未列算力門檻、適用國家或施行日；規則全文以頁內連結提供。",
        note="第二輪補搜補入；存檔 gap-pages/03-bis.gov-remote-access-rule.html；頁面「FOR IMMEDIATE RELEASE | November 16, 2026」。新聞稿正文沒有算力門檻、適用國家、過渡期等細節（grep 12 million、TPP、90 days 皆 0 筆），這些只見於 TechCrunch 報導，未採用；規則全文（Federal Register 公眾檢閱版）已存檔但未逐頁讀。grep 核對：November 16, 2026、interim final rule、Treasury、National Security Council、remote access。",
        hl_anchor='\n<a id="hl-infrastructure"></a>',
        hl="- **美國商務部 BIS 發布暫行最終規則，處理經第三國資料中心遠端存取先進 AI 晶片與伺服器的安排。** 新聞稿稱規則由財政部與國家安全會議指示並撰寫，目的是讓既有的技術存取限制不被遠端運算安排規避，並與實體出貨管制對齊；新聞稿未列算力門檻、適用國家與施行日 [[66. U.S. BIS]](#ref-66)。在海外資料中心租用算力的團隊，細節要讀規則全文。\n",
    ),
    dict(
        n=67, src="中央銀行", cat="金融科技", date="2026-11-24", weight=9,
        url="https://www.cbc.gov.tw/tw/cp-302-195226-fa371-1.html",
        orig="預告訂定「穩定幣發行準備金繳存及查核辦法」",
        title="央行預告訂定《穩定幣發行準備金繳存及查核辦法》草案，共 12 條、意見徵詢 30 日",
        query="中央銀行 預告訂定 穩定幣發行準備金繳存及查核辦法",
        brief="央行預告穩定幣發行準備金繳存及查核辦法草案，共 12 條，徵詢意見 30 日。",
        summary="中央銀行於 115 年 11 月 24 日（2026-11-24）發布新聞稿（新聞發布第 191 號），預告訂定「穩定幣發行準備金繳存及查核辦法」草案。央行說明，虛擬資產服務法已於 115 年 7 月 22 日公布，依同法第 36 條第 2 項及第 5 項，穩定幣發行人發行之穩定幣總面額達一定金額者，應繳存足額之準備金，其金額、比率、方式、調整、查核等辦法由央行會商主管機關訂定。草案共 12 條，要點含發行人定義、準備金計提原則與計提基礎、外幣折算匯率依據及繳存比率、應繳存準備額計算、準備金調整與查核、錯誤更正、發行人緊急提領應遵循事項、填報不實時的專案檢查、繳存不足的利息計算。各界可於公告次日起 30 日內向央行業務局陳述意見。",
        note="第二輪補搜補入；存檔 gap-pages/04-cbc.gov.tw-cp-302-195226.html；頁面無 JSON-LD，日期取頁面「115年11月24日發布」。新聞稿正文沒有門檻金額與繳存比率（grep 為 0 筆），這些數字只見於中央社同日報導與草案附件，未採用、附件未讀。金管會 11 月 3 日預告的穩定幣草案已在 2026-11-07 期引用，本條是窗內另一項央行預告。grep 核對：穩定幣發行準備金繳存及查核辦法、虛擬資產服務法、115年7月22日、第36條、30日內、新聞發布第191號。",
        hl_anchor='\n<a id="hl-healthtech"></a>',
        hl="- **中央銀行預告訂定「穩定幣發行準備金繳存及查核辦法」草案，共 12 條。** 央行說明，依 7 月 22 日公布的虛擬資產服務法第 36 條，穩定幣總面額達一定金額的發行人應繳存足額準備金；草案要點含準備金計提基礎、外幣折算匯率依據與繳存比率、調整與查核、緊急提領應遵循事項，以及繳存不足的利息計算，各界可於公告次日起 30 日內陳述意見 [[67. 中央銀行]](#ref-67)。新聞稿未列門檻金額與比率。\n",
    ),
    dict(
        n=68, src="Neuralink", cat="醫療科技", date="2026-11-25", weight=8,
        url="https://neuralink.com/updates/neuralink-receives-fda-approval-to-launch-link-pivotal-study/",
        orig="Neuralink Receives FDA Approval to Launch LINK Pivotal Study",
        title="Neuralink 宣布獲 FDA 核准啟動 LINK 樞紐研究，對象為重度癱瘓的 ALS 患者",
        query="Neuralink Receives FDA Approval to Launch LINK Pivotal Study",
        brief="Neuralink 宣布獲 FDA 核准啟動 LINK 樞紐研究，對象為 ALS 重度癱瘓者。",
        summary="Neuralink 於 2026 年 11 月 25 日在官網宣布，已獲美國 FDA 核准啟動 LINK 樞紐研究（LINK Pivotal Study），並稱這是美國首個植入式腦機介面（BCI）樞紐試驗。研究目標是評估 Neuralink BCI 系統用於因肌萎縮性側索硬化症（ALS）導致重度癱瘓者的安全性與有效性。公司說明，研究承接在美國、加拿大與英國進行的早期可行性研究，目前已有超過 30 名受植入者累計數千小時的實際使用。研究也將持續評估系統在多個臨床地點的長期安全性與可靠性。Neuralink 表示招募已開放，有意者可加入病患登錄名單；公司稱此核准是把植入式 BCI 技術推向市場的重要一步。",
        note="第二輪補搜補入；存檔 gap-pages/06-neuralink.com-receives-fda-approval-link-pivotal-study.html；JSON-LD datePublished 2026-11-25。核准一事為公司自行宣布，頁面未附 FDA 文件或試驗編號；樞紐研究核准不等於上市許可。與淘汰項 BW（未核對）為同一事件。grep 核對：LINK Pivotal Study、amyotrophic lateral sclerosis、30 implanted participants、Canada、United Kingdom、Patient Registry。",
        hl_anchor='\n<a id="hl-logistics"></a>',
        hl="- **Neuralink 宣布獲 FDA 核准啟動 LINK 樞紐研究，稱這是美國首個植入式腦機介面樞紐試驗。** 研究評估其 BCI 系統用於 ALS 導致重度癱瘓者的安全性與有效性，承接美國、加拿大與英國的早期可行性研究，公司稱已有超過 30 名受植入者累計數千小時的實際使用；招募已開放 [[68. Neuralink]](#ref-68)。核准一事為公司自行宣布。\n",
    ),
]

from urllib.parse import quote_plus

source_block = ""
ref_rows = ""
for e in NEW:
    source_block += (
        f"### {e['n']}. {e['title']}\n"
        f"- 原始標題：{e['orig']}\n"
        f"- 標題：{e['title']}\n"
        f"- URL：{e['url']}\n"
        f"- 摘要：{e['summary']}\n"
        f"- 權重：{e['weight']}/10\n"
        f"- 發布日期：{e['date']}\n"
        f"- 分類：{e['cat']}\n"
        f"- 是否納入正式參考資料：是\n"
        f"- 備註：{e['note']}\n\n"
    )
    ref_rows += (
        f"| <a id=\"ref-{e['n']}\"></a>{e['n']} | [{e['orig']}](https://www.google.com/search?q={quote_plus(e['query'])}) | "
        f"{e['brief']} | {e['date']} | [{e['src']}]({e['url']}) | {e['cat']} |\n"
    )
    if not 100 <= len(e["summary"]) <= 500:
        problems.append(f"ref-{e['n']} 摘要 {len(e['summary'])} 字，不在 100 至 500")

build = insert_before(build, "## 淘汰來源\n", source_block, "source 61-68")
for e in NEW:
    build = insert_before(build, e["hl_anchor"], e["hl"], f"highlight {e['n']}")

# 參考資料表：接在 ref-60 列之後（錨點取 ref-60 列尾與其後的空行）
REF60_TAIL = "[中央社](https://www.cna.com.tw/news/ait/202611250314.aspx) | 其他領域科技應用突破 |\n"
if ref_rows not in build and not superseded(build, "ref rows 61-68"):
    if build.count(REF60_TAIL + "\n") != 1:
        problems.append("ref rows: ref-60 列尾錨點不是恰好 1 個")
    else:
        changed.append("ref rows 61-68")
        build = build.replace(REF60_TAIL + "\n", REF60_TAIL + ref_rows + "\n")

build = insert_before(
    build, '\n<a id="tr-hardware"></a>',
    "- **套件登錄服務與發布管線本身成為攻擊目標。** Hex.pm 的網頁伺服器被直接執行命令，團隊因資料庫讀取未被記錄而無法排除密碼雜湊與 API 金鑰雜湊遭存取 [[62. Hex.pm]](#ref-62)；agent-framework 的兩個惡意版本以有效的發布憑證上傳，Aikido 稱憑證如何取得尚不清楚 [[63. Aikido Security]](#ref-63)。兩份公告給使用者的處置都是限定套件來源或版本，並更換憑證。\n",
    "trend security registry",
)
build = insert_before(
    build, '\n<a id="tr-infrastructure"></a>',
    "- **出口管制從實體出貨延伸到遠端算力。** BIS 的暫行最終規則針對經第三國資料中心遠端存取先進晶片與伺服器的安排 [[66. U.S. BIS]](#ref-66)；NVIDIA 的第四季展望則不假設任何來自中國的資料中心運算營收 [[65. NVIDIA Newsroom]](#ref-65)。\n",
    "trend hardware export control",
)
build = insert_before(
    build, "- **日期判定的特例。**",
    "- **第二輪補入來源的限制。** 加州起訴 OpenAI 以 NPR 報導（KUOW 刊出）為來源，加州檢察長新聞稿與訴狀未取得，「80 次」為州方的指控 [[61. KUOW]](#ref-61)；Microsoft Agent Framework 事件以資安廠商 Aikido 的揭露為來源，本期未找到 Microsoft 的公告 [[63. Aikido Security]](#ref-63)；CrowdStrike 併購案取自 Zscaler 向 SEC 申報的 8-K 附件（雙方聯合新聞稿），交易尚待股東與主管機關核准 [[64. U.S. SEC]](#ref-64)；BIS 新聞稿未列算力門檻、適用國家與施行日，規則全文本期未讀 [[66. U.S. BIS]](#ref-66)；央行新聞稿未列門檻金額與繳存比率，草案附件本期未讀 [[67. 中央銀行]](#ref-67)；Neuralink 的核准為公司自行宣布，頁面未附 FDA 文件，樞紐研究核准不等於上市許可 [[68. Neuralink]](#ref-68)。Hex.pm、SEC 附件、NVIDIA Newsroom 與央行頁面沒有 JSON-LD datePublished，日期取頁面日期列或新聞稿電頭 [[62. Hex.pm]](#ref-62) [[65. NVIDIA Newsroom]](#ref-65)。\n",
    "limitation second round",
)

# ---------- 筆數、說明、notes、task_plan ----------
records = [
    ("本期共蒐集候選來源 135 筆，採用 60 筆為正式參考資料、淘汰 75 筆，筆數以 `source.md` 的條目數為準。",
     "第一輪蒐集候選來源 135 筆，採用 60 筆、淘汰 75 筆；第二輪查核重抓 60 筆原頁逐句稽核，並補入 8 筆正式來源（ref-61 至 ref-68），正式參考資料共 68 筆，筆數以 `source.md` 的條目數為準。", "report counts", 1),
    ("（四組蒐集代理依分類平行蒐集，候選 135 筆：正式 60 筆、淘汰 75 筆） | 完成 |",
     "（四組蒐集代理依分類平行蒐集，候選 135 筆：正式 60 筆、淘汰 75 筆；第二輪補入 8 筆，正式共 68 筆） | 完成 |", "plan row 2", 1),
    ("完成（12 分類皆有資料，每分類 5 筆；補搜輪次記於 `notes.md`）", "完成（12 分類皆有資料，每分類至少 5 筆；補搜輪次記於 `notes.md`）", "plan row 4", 1),
    ("完成（ref-1 至 ref-60 與內文一一對應）", "完成（ref-1 至 ref-68 與內文一一對應）", "plan row 6", 1),
    ("完成（主編逐條 grep 核對後採納；`scripts/apply-weekly-tech-report-029-audit.sh`） |\n\n## 已知風險與對策",
     "完成（主編逐條 grep 核對後採納；`scripts/apply-weekly-tech-report-029-audit.sh`） |\n| 11 | 第二輪查核：重抓 60 筆原頁、驗證 547 個來源詞、三組 `tech-auditor` 逐句稽核、12 類缺漏補搜 | 完成（採納 59 條替換、補入 ref-61 至 ref-68；`scripts/apply-weekly-tech-report-029-second-audit.sh`） |\n\n## 已知風險與對策", "plan row 11", 1),
    ("| 稽核腳本漏解析 | ref-25 標題含方括號，`audit-weekly-tech-report-sources.sh` 少抓一筆 | 以 curl 補抓並手動轉文字 |\nEOF",
     "| 稽核腳本漏解析 | ref-25 標題含方括號，`audit-weekly-tech-report-sources.sh` 少抓一筆 | 以 curl 補抓並手動轉文字 |\n| 參考表標題取了 `<title>` 而非 H1 | ref-34、ref-38 的原始標題是 `<title>` 或頁首更新句，ref-4、ref-19、ref-30 與 H1 差在撇號、大小寫與全形空白 | 第二輪改為原頁 H1 |\n| 備註的否定式主張（第二輪） | ref-14「官方公告未找到」、ref-55「一手頁面未找到」原頁其實有連結；ref-38「無 JSON-LD datePublished」原頁有 | 改為「原頁連向、本期未另行取得」，日期依據補上 JSON-LD |\n| 補搜方向的來源是跨期重複 | 鉅亨網 11 月 27 日的台灣穩定幣細則報導，內容是金管會 11 月 3 日預告（上期已引用） | 淘汰，改採窗內的央行準備金辦法預告 |\nEOF", "plan error rows", 1),
    ("；四組蒐集代理（general-purpose，sonnet）平行蒐集\n",
     "；四組蒐集代理（general-purpose，sonnet）平行蒐集；第二輪查核由 Claude Code（Fable 5.2）主編，三組 `tech-auditor`（fable）逐句稽核、一組 `tech-collector`（sonnet）補搜缺漏\n", "notes tools", 1),
    ("- **結果**：正式 60、淘汰 75、12 分類、ref-1 至 ref-60 一致；第二輪原頁查核尚未進行。\n",
     """- **結果**：正式 60、淘汰 75、12 分類、ref-1 至 ref-60 一致。

## 第二輪查核（`audit-tech-weekly-report` skill）

- **原頁與元資料**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓 ref-1 至 ref-60。58 筆直接取得 HTTP 200；ref-19（Intel）帶瀏覽器 UA 回 403，改用 curl 預設 UA 取得 200；ref-25 因標題含方括號未被解析，另以 curl 補抓；ref-43、44 以 cp932 解碼。自動比對不到日期的 15 筆逐一回原頁找到頁面日期列、電頭或 meta，發布日無誤。`scripts/validate-weekly-tech-report-source-terms.sh` 檢查 547 個 `grep 核對` 詞，全部命中。
- **標題改為 H1**：ref-34（原為 `<title>` 的 Skynet 標題）、ref-38（原為頁首更新句）改用原頁 H1；ref-4 的撇號、ref-19 的大小寫、ref-30 的全形空白與 H1 對齊。ref-22 的網址改為 canonical（帶 `/saas/`）。
- **三組逐句稽核**：三組 `tech-auditor`（fable）各 20 筆，只讀稽核包與本機原頁；回報 37 處確定問題與 26 項待判斷，主編逐條回原頁核對後寫成 59 條斷言式替換。類型：歸因（ref-46、52、55、60 把記者敘述寫成當事人說法；ref-1 的趨勢句把循環融資疑慮也掛給 Anthropic 公告）、語意精度（ref-9 的讀寫者是自動化與代理、ref-27 漏「即使」、ref-36 的「可能的」來源與「所有新路由器」、ref-43 的「超」寫成「以上」、ref-55 移除的是關聯不是發行）、狀態與時態（ref-13 正在確認、ref-40 是宣布加開、ref-42 將採用、ref-8 兩項為實驗性）、原頁沒有的定性（ref-19「為匯流而設計」原頁說是為 AI 推論設計、ref-20「吃緊」原頁是「滿載」、ref-48「規格」、ref-50 擴大成台灣演唱會）、否定式主張（ref-14、38、55 的備註）。
- **採納的待判斷項**：ref-23 補「據報」、ref-29 補「合格」、ref-33 補「侵襲性乳癌」與對照組、ref-34 的包含關係、總結把 Optimizely 與當機並列為「失誤」改為「失誤與遭駭」、三個趨勢標題（金融科技、醫療科技、其他領域）改為來源撐得住的說法、ref-22 的因果句拆成 The Register 與 Microsoft 各自的說法、ref-18 備註改引本頁電頭。
- **未採納**：ref-3「主打」、ref-5「聖克拉拉」、ref-11 只列一種 workaround、ref-17「增」與「擴大」、ref-45 的趨勢歸類、ref-49 補述、ref-51 的數據出處、ref-41 的媒體名（照網站名）屬寫法取捨，維持原文。
- **12 類缺漏補搜**：補搜腳本產生 147 筆候選，主編挑出 11 則現有選材未涵蓋的事件交 `tech-collector` 回原頁核對，另由代理補 2 則。採用 8 筆：加州起訴 OpenAI（ref-61）、Hex.pm 遭入侵（ref-62）、agent-framework 惡意版本（ref-63）、CrowdStrike 併購 Zscaler（ref-64）、NVIDIA 第三季財報（ref-65）、BIS 遠端存取規則（ref-66）、央行穩定幣準備金辦法預告（ref-67）、Neuralink 樞紐研究（ref-68）。存檔在第二輪暫存區的 `gap-pages/`。
- **補搜未採用**：數發部記者會（iThome news/180535）首見報導在 11 月 11 至 12 日，窗外；Uber 司機證件外洩的 TechCrunch 報導自述首發於 11 月 13 日，窗外；OpenAI 反訴 Apple 只有 Engadget 轉述 FT，無其他佐證；路透「考慮要求揭露中國 AI 模型使用」只取得轉載頁且為匿名消息；國科會委員會議（iThome news/180547）權重不高於同分類現有選材；鉅亨網的台灣穩定幣細則報導是上期已引用的金管會 11 月 3 日預告。這幾則未另建淘汰條目。
- **新增來源的限制**：加州檢察長新聞稿在查核環境無法解析，以 NPR 報導為準；BIS 與央行新聞稿都沒有門檻數字，規則全文與草案附件未讀，報告不寫數字；Neuralink 的核准為公司自行宣布。皆已寫入資料限制段。
- **結果**：正式 68、淘汰 75、12 分類、ref-1 至 ref-68 一致。
""", "notes second audit", 1),
]
for old, new, label, count in records:
    build = replace(build, old, new, label, count)

# ---------- 驗證腳本的筆數 ----------
validate_path = build_path.with_name("validate-weekly-tech-report-029.sh")
validate = validate_path.read_text(encoding="utf-8")
for old, new, label in [
    ('assert_count 60 "$formal_sources" "正式來源數"', 'assert_count 68 "$formal_sources" "正式來源數"', "validator formal"),
    ('assert_count 60 "$ref_count" "參考資料筆數"', 'assert_count 68 "$ref_count" "參考資料筆數"', "validator refs"),
    ('while [ "$n" -le 60 ]; do', 'while [ "$n" -le 68 ]; do', "validator loop"),
    ("（正式來源 60、淘汰 75、分類 12、引用 ref-1..60 一致）", "（正式來源 68、淘汰 75、分類 12、引用 ref-1..68 一致）", "validator echo"),
]:
    validate = replace(validate, old, new, label, 1)

if problems:
    print("\n".join(problems))
    raise SystemExit(1)
print("會改動：" + ("、".join(changed) if changed else "無（皆已套用）"))
if not DRY:
    build_path.write_text(build, encoding="utf-8")
    validate_path.write_text(validate, encoding="utf-8")
print("ok", len(fixes), "fixes,", len(NEW), "new refs")
PY

[ "$MODE" = "check" ] && exit 0

sh "$ROOT/scripts/build-weekly-tech-report-029.sh"
sh "$ROOT/scripts/deliver-weekly-tech-report.sh" weekly-tech-report-029 2026-11-28
sh "$ROOT/scripts/validate-weekly-tech-report-029.sh"
git -C "$ROOT" diff --check

echo "weekly-tech-report-029 第二輪查核修正已套用、重建、同步與驗證"
