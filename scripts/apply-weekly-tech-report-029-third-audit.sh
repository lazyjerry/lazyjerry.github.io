#!/bin/sh
# weekly-tech-report-029 第三輪查核（重抓 68 筆原頁、三組 tech-auditor 逐句稽核、補搜缺漏）：
# 以斷言式替換修改 canonical build script，再 build → deliver → validate。可重複執行。
# 用法：sh scripts/apply-weekly-tech-report-029-third-audit.sh [check]
#   check：只乾跑替換並列出會改動的標籤，不寫檔、不重建。

set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD="$ROOT/scripts/build-weekly-tech-report-029.sh"
MODE=${1:-apply}

python3 - "$BUILD" "$MODE" <<'PY'
import re
import sys
from pathlib import Path

build_path = Path(sys.argv[1])
build = build_path.read_text(encoding="utf-8")
DRY = sys.argv[2] == "check"
problems = []
changed = []


def replace(text: str, old: str, new: str, label: str, count: int = 1) -> str:
    """舊字串恰好出現 count 次才替換；舊字串已不在且新字串已在視為已套用。
    新字串不得包含舊字串；新字串已在而舊字串也還在（並存）時報錯。"""
    if old in new:
        problems.append(f"{label}: 新字串包含舊字串")
        return text
    n_old = text.count(old)
    if n_old == 0 and new in text:
        return text
    if n_old and new in text:
        problems.append(f"{label}: 新舊字串並存")
        return text
    if n_old == count:
        changed.append(label)
        return text.replace(old, new)
    problems.append(f"{label}: expected {count} old anchor(s), found {n_old}")
    return text


fixes = [
    # ---------- ref-1 至 ref-23 ----------
    ("- **模型賣點從分數轉向「每個任務的成本」。** OpenAI 一次發前沿款與日常款兩種規格，並強調 Astra 比前代便宜 20% [[2. OpenAI]]",
     "- **模型賣點在分數之外，加上「每個任務的成本」。** OpenAI 一次發前沿款與日常款兩種規格，並強調 Astra 的 API 輸入與輸出 token 價格比 GPT-6 Astra 低 20% [[2. OpenAI]]", "ref-2/3 trend", 1),
    ("Azure HorizonDB（PostgreSQL）正式推出", "Azure HorizonDB（PostgreSQL 相容）正式推出", "ref-4 HorizonDB", 2),
    ("雲端平台把「代理維運」寫進產品線。", "Azure 把「代理維運」寫進產品線。", "ref-4 trend title", 1),
    ("開發者可在 Claude Code 用新的 /ship 指令。Anthropic 自述 Claude Code 團隊 6 月到 9 月合併的 PR 增加超過一倍，被撤回的比例下降逾 40%。",
     "開發者可在 Claude Code 用新的 /ship 指令。Anthropic 在 Code Review 的說明中自述，Claude Code 團隊 6 月到 9 月合併的 PR 增加超過一倍、被撤回的比例下降逾 40%，並註明 Claude 的審查只是整體流程的一層。", "ref-6 source", 1),
    ("開發者可用新的 /ship 指令；Anthropic 自述 Claude Code 團隊 6 月到 9 月合併的 PR 增加超過一倍 [[6. Claude]]",
     "開發者可用新的 /ship 指令。Anthropic 在 Code Review 的說明中自述，Claude Code 團隊 6 月到 9 月合併的 PR 增加超過一倍，並註明 Claude 的審查只是整體流程的一層 [[6. Claude]]", "ref-6 report", 1),
    ("代理成為 PR、議題與編輯器的一等公民，工具先替代理設好護欄。", "代理進入 PR、議題與編輯器的流程，部分工具同時替代理設好護欄。", "ref-6/8/9 trend title", 1),
    ("停用 AVX-512 路徑，可作為暫時性的 workaround，測試中可避免越界寫入。",
     "停用 AVX-512 路徑，可作為暫時性的 workaround，測試中可避免越界寫入；原頁另列影響面較窄的 -XX:-UseBASE64Intrinsics。", "ref-11 source", 1),
    ("可作為暫時性的 workaround，測試中可避免越界寫入 [[11. Datadog Security Labs]]",
     "可作為暫時性的 workaround，測試中可避免越界寫入；原頁另列影響面較窄的 -XX:-UseBASE64Intrinsics [[11. Datadog Security Labs]]", "ref-11 report", 1),
    ("- **日期判定的特例。** FAA 說明頁",
     "- **日期判定的特例。** ARMORY CASTLE 一文的頁面日期列為 11 月 20 日，JSON-LD datePublished 為 11 月 19 日，取後者 [[12. Google Cloud Blog]](#ref-12)；FAA 說明頁", "ref-12 date limitation", 1),
    ("Scott Helme 的團隊指出，攻擊者", "Scott Helme 的報告指出，攻擊者", "ref-13 report attribution", 1),
    ("冒充使用者，路徑已封鎖並部署修補 [[13. CSO Online]]",
     "冒充使用者，路徑已封鎖並部署修補；Helme 受訪時表示尚無法驗證修補是否有效 [[13. CSO Online]]", "ref-13 fix unverified", 1),
    ("Optimizely 事件以 CSO Online 為來源 [[13. CSO Online]]",
     "Optimizely 事件以 CSO Online 為來源，原頁連向 Helme 的報告與 Optimizely 狀態頁，本期未另行取得 [[13. CSO Online]]", "ref-13 limitation", 1),
    ("AI 算力的供應鏈競爭延伸到載板與封裝。", "AI 算力的產能布局延伸到載板與封裝。", "ref-17/20 trend title", 1),
    ("Microsoft 原始報告未取得，最終事後報告",
     "原頁以連結指向 Microsoft 發布初步報告的 X 貼文，本期未另行取得，最終事後報告", "ref-22 limitation", 1),
    ("Microsoft 原始事後報告未取得（next.ink 轉載 PDF 未存檔）",
     "原頁以 Microsoft 發布初步報告的 X 貼文（x.com/clamanna/status/2122209697226948729）為出處連結，本期未另行取得；next.ink 轉載 PDF 未存檔", "ref-22 note", 1),
    ("Apache 的遭利用漏洞在 mod_http2", "Apache 據報遭利用的漏洞在 mod_http2", "ref-23 trend", 1),
    ("iThome 連向的 1Password 官方公告、CSA 與 Apache 的原始公告皆未另行取得",
     "iThome 原頁連向 1Password 官方公告與 CSA 警告頁，Apache 2.4.71 的修補說明則連向 iThome 另一則報導；1Password、CSA 與 Apache 的原始公告本期皆未另行取得", "ref-14/23 limitation", 1),
    ("CSA 與 Apache 原始公告未取得（僅 iThome 轉述）",
     "原頁連向 CSA 警告（al-2026-164），Apache 修補則連向 iThome news/180490；CSA 與 Apache 原始公告本期未另行取得", "ref-23 note", 1),
    # ---------- ref-24 至 ref-46 ----------
    ("PHP 修補版本與漏洞資訊皆為 Cloudflare 頁面所述，PHP 官方公告未取得。",
     "PHP 修補版本與漏洞資訊皆為 Cloudflare 頁面所述；原頁連向 PHP 官方 advisory（GHSA-fm2m-fjf5-v3cp）與 depthfirst 研究頁，本期未另行取得。", "ref-24 note", 1),
    ("Cloudflare WAF 規則預設 Block phpAfterShell，完整修補", "Cloudflare WAF 規則預設 Block 已知的 phpAfterShell 攻擊樣態，完整修補", "ref-24 table", 1),
    ("CVE-2026-107493 另列 3.0.24、1.1.1zk 與 1.0.2zt（僅限 Premium support 客戶）",
     "CVE-2026-107493 另列僅限 Premium support 客戶的 3.0.24、1.1.1zk 與 1.0.2zt", "ref-25 source", 1),
    ("漏洞修補依是否對外暴露與已可被利用動態排序", "漏洞修補依是否對外暴露、已可被利用等因子動態排序", "ref-26 report", 1),
    ("金管會的修補排序也以是否對外暴露與已可被利用為依據",
     "金管會的自評事項也要求優先修補已遭利用的重大漏洞，動態排序則看是否對外暴露、已可被利用等因子", "ref-26 trend", 1),
    ("同時建議以準備資產的最低流動性要求取代", "同時認為可以用準備資產的最低流動性要求取代", "ref-27 trend", 1),
    ("且 Cybercab 只能在特定地理圍欄內運作，預估交車日期為 2026 年 12 月；",
     "且 Cybercab 只能在特定地理圍欄內運作；報導稱預估交車日期為 2026 年 12 月，", "ref-39 source", 1),
    ("不過報導中的成效多是建商與房仲說法", "不過報導中的建案內容多是報導敘述與未具名市調，另有房仲的通則說法", "ref-41 trend", 1),
    ("建案內容為報導引述的建商與房仲說法", "建案內容為報導敘述與未具名市調（圖說標「業者／提供」），房仲賴志昶談的是通則", "ref-41 note", 1),
    ("on Gilead's new California", "on Gilead’s new California", "ref-45 title apostrophe", 2),
    ("報導強調，刪除抗辯並不等於認定違法", "報導指出，刪除抗辯並不等於認定違法", "ref-46 wording", 2),
    # ---------- ref-47 至 ref-68 ----------
    ("蔡依林的開賣日為 12 月 14 日", "蔡依林的全面開賣日為 12 月 14 日", "ref-50 limitation", 1),
    ("數字為 TIDAL 提供給 Digital Music News 的內部數據", "數字為報導引述的 TIDAL 數據", "ref-51 report", 1),
    ("TIDAL 全面禁止純 AI 曲目 [[51.", "TIDAL 宣布 12 月 9 日起全面禁止純 AI 曲目 [[51.", "ref-51 trend", 1),
    ("Tidal 採標示做法，Bandcamp 則完全禁止 AI 發行 [[55.",
     "Tidal 採標示做法（該報導刊於 TIDAL 宣布禁令之前），Bandcamp 則完全禁止 AI 發行 [[55.", "ref-55 report", 1),
    ("採購時程等細節在 FAQ 頁，未寫入摘要", "細節見原頁連向的 FAQ 與法案全文，本期未讀，未寫入摘要", "ref-58 note", 1),
    ("FCC 的授權時程拉到 2033 至 2038 年，是否真的部署仍未可知",
     "FCC 授權的里程碑從 2033 年開始部署排到 2038 年完成 50%，SpaceX 是否真的部署到 100 萬顆仍未可知", "ref-59 trend", 1),
    ("FCC 授權的部署時程到 2038 年 [[59.", "FCC 授權列出的里程碑排到 2038 年（完成 50%） [[59.", "ref-59 limitation", 1),
    ("」，這個數字高於 OpenAI 迄今公開揭露者；州方並指控其資安作法不良、阻撓州方調查，且不鼓勵員工就安全問題發聲。",
     "」，州方並稱這個數字高於 OpenAI 迄今公開揭露者；州方另指控其資安作法不良、阻撓州方調查，且勸阻員工就安全問題發聲。", "ref-61 source", 1),
    ("開發代理的團隊可以留意沙箱隔離與事故揭露", "開發代理的團隊可以留意代理監控與事故揭露", "ref-61 report", 1),
    ("加州檢察長新聞稿與訴狀未取得", "原頁連向加州檢察長新聞稿，但該站在查核環境無法解析，新聞稿與訴狀皆未取得", "ref-61 limitation", 1),
    ("以 Erlang term 格式解碼未驗證的請求本文", "以 Erlang term 格式解碼未經身分驗證的請求本文", "ref-62 source", 1),
    ("攻擊者在 13 分鐘內送出 69 筆惡意請求", "攻擊者在 18:16 至 18:29 UTC 間送出 69 筆惡意請求", "ref-62 report", 1),
    ("套件登錄服務與發布管線本身成為攻擊目標。", "套件登錄服務與套件發布憑證成為攻擊目標。", "ref-62/63 trend title", 1),
    ("agent-framework 的兩個惡意版本以有效的發布憑證上傳，Aikido 稱憑證如何取得尚不清楚",
     "agent-framework 的兩個惡意版本，Aikido 依封裝痕跡研判上傳者持有有效的發布憑證，但憑證如何取得尚不清楚", "ref-63 trend", 1),
    ("兩份公告給使用者的處置", "兩頁給使用者的處置", "ref-62/63 trend wording", 1),
    ("Aikido 指出攻擊者以有效的發布憑證上傳，", "Aikido 從封裝痕跡研判上傳者持有有效的發布憑證，", "ref-63 source", 1),
    ("攻擊者以有效的發布憑證上傳，憑證如何取得尚不清楚。Aikido 建議",
     "Aikido 依封裝痕跡研判上傳者持有有效的發布憑證，憑證如何取得尚不清楚；Aikido 建議", "ref-63 report", 1),
    ("年化約 5 億美元的成本綜效", "年化 5 億美元的成本綜效", "ref-64 source", 1),
    ("較 11 月 20 日收盤價溢價約 34%", "以 CrowdStrike 11 月 20 日收盤價計，較 Zscaler 同日收盤價溢價約 34%", "ref-64 report premium", 1),
    ("同時使用兩家產品的團隊，交割前授權與整合路線都還不會變。",
     "新聞稿稱交割前兩家公司仍各自獨立營運，單一 Falcon Flex 合約等整合安排都寫在交割之後。", "ref-64 report closing", 1),
    ("NVIDIA 的第四季展望則不假設任何來自中國的資料中心運算營收 [[65.",
     "NVIDIA 的第四季展望則不假設任何來自中國的資料中心運算營收，新聞稿未說明原因 [[65.", "ref-65 trend", 1),
    ("遠端存取先進 AI 晶片與伺服器的缺口", "遠端存取先進「超級智慧」（SI）晶片與伺服器的安排", "ref-66 source title", 2),
    ("遠端存取先進 AI 晶片與伺服器的安排。**", "遠端存取先進「超級智慧」（SI）晶片與伺服器的安排。**", "ref-66 report", 1),
    ("BIS 發布暫行最終規則，管制經第三國資料中心遠端存取先進晶片與伺服器。",
     "BIS 發布暫行最終規則，處理經第三國資料中心遠端存取先進晶片與伺服器的安排。", "ref-66 table", 1),
]

for old, new, label, count in fixes:
    build = replace(build, old, new, label, count)


# ---------- 第三輪補搜補入的 2 筆正式來源（接在表末，不重排編號） ----------
def insert_before(text: str, anchor: str, addition: str, label: str) -> str:
    """在唯一錨點前插入一段；該段已在文中視為已套用。"""
    if addition in text:
        return text
    n = text.count(anchor)
    if n != 1:
        problems.append(f"{label}: expected 1 insert anchor, found {n}")
        return text
    changed.append(label)
    return text.replace(anchor, addition + anchor)


NEW = [
    dict(
        n=69, src="PostgreSQL", cat="軟體工程", date="2026-11-19", weight=9,
        url="https://www.postgresql.org/about/news/postgresql-19-released-3449/",
        orig="PostgreSQL 19 Released!",
        title="PostgreSQL 19 釋出：REPACK CONCURRENTLY、pg_plan_advice 與備援端 WAIT FOR LSN",
        query="PostgreSQL 19 Released",
        brief="PostgreSQL 19 釋出，REPACK CONCURRENTLY 不阻擋讀寫、JIT 改為預設停用。",
        summary="PostgreSQL Global Development Group 於 2026 年 11 月 19 日宣布 PostgreSQL 19 釋出。新增 REPACK 指令取代 VACUUM FULL 與 CLUSTER（兩者仍保留供相容），搭配 CONCURRENTLY 可在不阻擋讀寫下整理資料表；pg_plan_advice 擴充模組讓管理者穩定查詢計畫，pg_stash_advice 可依查詢識別碼自動套用而不必改應用程式。autovacuum 可用平行工作行程清理索引並依評分決定處理順序。邏輯複寫方面，建立第一個邏輯複寫槽時會自動把有效 WAL 層級提高到 logical，不必重啟，也支援序列值複寫；備援端新增 WAIT FOR LSN，提供 read-your-writes 一致性。開發面新增 INSERT … ON CONFLICT DO SELECT、COPY 輸出 JSON 與視窗函式 IGNORE NULLS。官方稱外鍵檢查效能提升使大量插入在測試中快近 2 倍；即時編譯（JIT）改為預設停用，並移除 RADIUS 驗證。",
        note="第三輪補搜補入；存檔第三輪暫存區 gap-pages/03-postgresql.org-postgresql-19-released.html；頁面無 JSON-LD，日期依 article:published_time 2026-11-19 與內文電頭 November 19, 2026。「快近 2 倍」是官方自述的測試結果。iThome news/180683（2026-11-20）為同事件中文轉述，摘要未採用。grep 核對：PostgreSQL 19、REPACK、CONCURRENTLY、pg_plan_advice、pg_stash_advice、WAIT FOR LSN、ON CONFLICT DO SELECT、IGNORE NULLS、nearly 2x faster、disabled by default、RADIUS。",
        hl_anchor='\n<a id="hl-security"></a>',
        hl="- **PostgreSQL 19 釋出，REPACK (CONCURRENTLY) 可在不阻擋讀寫下整理資料表，JIT 改為預設停用。** 官方公告稱 REPACK 取代 VACUUM FULL 與 CLUSTER（兩者仍保留供相容），新的 pg_plan_advice 擴充模組協助穩定查詢計畫；建立第一個邏輯複寫槽時會自動把有效 WAL 層級提高到 logical，不必為此重啟伺服器；備援端可用 WAIT FOR LSN 取得 read-your-writes 一致性。開發面新增 INSERT … ON CONFLICT DO SELECT；外鍵檢查效能提升，官方稱測試中大量插入快近 2 倍。這版也移除 RADIUS 驗證，md5 密碼驗證成功後會發出警告 [[69. PostgreSQL]](#ref-69)。升級前要確認依賴 JIT 的分析查詢，以及仍用 md5 或 RADIUS 的連線設定。\n",
    ),
    dict(
        n=70, src="Lean community blog", cat="其他領域科技應用突破", date="2026-11-21", weight=9,
        url="https://leanprover-community.github.io/blog/posts/riemann-hypothesis/",
        orig="Lean verification of the Riemann Hypothesis",
        title="Lean FRO 與 Mathlib Initiative 聯合聲明：確認 Alpöge 的黎曼猜想 Lean 證明正確",
        query="Lean verification of the Riemann Hypothesis Lean FRO Mathlib",
        brief="Lean FRO 與 Mathlib Initiative 聯合聲明，確認 1,700 萬行的黎曼猜想 Lean 證明正確。",
        summary="Lean FRO 與 Mathlib Initiative 發表聯合聲明：Levent Alpöge 於 2026 年 11 月 20 日公開以 Lean 函式庫寫成的黎曼猜想（Riemann Hypothesis）證明，規模為 1,700 萬行程式碼。兩個社群表示完全確信證明正確，並逐項說明理由。其一，命題正確：該陳述是 Mathlib 內建的 RiemannHypothesis，已由 Lean 與數論專家審查。其二，函式庫能正確編譯：已有數十人回報編譯成功，並產生相同的原始證明匯出檔，程式庫只直接依賴 Mathlib。其三，證明的確是該命題：社群新增一個只匯入 Mathlib、單獨列出命題的檔案，並用 comparator 與 con-leche –compare 兩套獨立工具比對，確認證明的定理與 Mathlib 的命題完全相同。其四，證明有效：匯出的原始證明由 Lean 官方核心、con-leche、con-ron 與第三方以不同語言實作的多套檢查器驗證，驗證在與 Lean 原始碼隔離的惰性匯出檔上進行。聲明並期待數學界進一步解釋證明中的新想法。",
        note="第三輪補搜補入；存檔第三輪暫存區 gap-pages/01-leanprover-community.github.io-riemann-hypothesis.html；日期依 JSON-LD datePublished 與 article:published_time 2026-11-21。原頁沒有提到 Claude 或 Anthropic；「與 Claude 合作找出證明」「Alpöge 為 Anthropic 數學家」只見於 Scientific American（11-20）與 iThome news/180696（11-23），未採用。聲明確認的是 Lean 形式化證明。grep 核對：Alpöge、17 million lines、RiemannHypothesis、comparator、con-leche、con-ron、dozens of people、November 20, 2026。",
        hl_anchor='\n<a id="trends"></a>',
        hl="- **Lean FRO 與 Mathlib Initiative 聯合聲明，確認 Levent Alpöge 的黎曼猜想 Lean 證明正確。** Alpöge 11 月 20 日公開以 Lean 函式庫寫成、規模 1,700 萬行的證明。聲明列出查核方式：命題是 Mathlib 既有、經專家審查的 RiemannHypothesis；數十人重現編譯並得到相同的原始證明匯出檔；社群以兩套獨立工具比對，確認證明的定理與 Mathlib 的命題完全一致；匯出的證明再由 Lean 官方核心與多套不同語言實作的檢查器驗證 [[70. Lean community blog]](#ref-70)。聲明確認的是形式化證明，並期待數學界進一步解釋證明中的新想法。\n",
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

build = insert_before(build, "## 淘汰來源\n", source_block, "source 69-70")
for e in NEW:
    build = insert_before(build, e["hl_anchor"], e["hl"], f"highlight {e['n']}")

# 參考資料表：接在 ref-68 列之後
REF68_TAIL = "[Neuralink](https://neuralink.com/updates/neuralink-receives-fda-approval-to-launch-link-pivotal-study/) | 醫療科技 |\n"
if ref_rows not in build:
    if build.count(REF68_TAIL + "\n") != 1:
        problems.append("ref rows: ref-68 列尾錨點不是恰好 1 個")
    else:
        changed.append("ref rows 69-70")
        build = build.replace(REF68_TAIL + "\n", REF68_TAIL + ref_rows + "\n")

build = insert_before(
    build, '\n<a id="tr-security"></a>',
    "- **資料庫改版瞄準維運時的鎖表與重啟。** PostgreSQL 19 的 REPACK (CONCURRENTLY) 整理資料表時不阻擋讀寫，啟用邏輯複寫也不必再為調整 WAL 層級重啟伺服器 [[69. PostgreSQL]](#ref-69)。\n",
    "trend software postgres",
)
build = insert_before(
    build, '\n<a id="references"></a>',
    "- **形式化驗證成為大型證明的查核方式。** 1,700 萬行的黎曼猜想 Lean 證明，由社群以兩套獨立工具比對命題、多套檢查器在隔離的匯出檔上驗證 [[70. Lean community blog]](#ref-70)；要評估大型程式碼庫正確性的團隊，可以參考這種分層查核。\n",
    "trend others lean",
)
build = insert_before(
    build, "- **日期判定的特例。**",
    "- **第三輪補入來源的限制。** PostgreSQL 19 的效能數字為官方公告自述的測試結果 [[69. PostgreSQL]](#ref-69)；黎曼猜想以 Lean FRO 與 Mathlib Initiative 的聯合聲明為來源，聲明確認的是 Lean 形式化證明，Alpöge 與 Claude 合作等說法只見於媒體報導，本期未採用 [[70. Lean community blog]](#ref-70)。\n",
    "limitation third round",
)

# ---------- 總結、筆數、說明、notes、task_plan ----------
records = [
    ("(#ref-26)。\n\n<a id=\"highlights\"></a>",
     "(#ref-26)。另外，Lean 社群確認一份 1,700 萬行的黎曼猜想 Lean 證明正確 [[70. Lean community blog]](#ref-70)。\n\n<a id=\"highlights\"></a>", "summary lean", 1),
    ("並補入 8 筆正式來源（ref-61 至 ref-68），正式參考資料共 68 筆，",
     "並補入 8 筆正式來源（ref-61 至 ref-68）；第三輪查核重抓 68 筆原頁逐句稽核，再補入 2 筆（ref-69、ref-70），正式參考資料共 70 筆，", "report counts", 1),
    ("第二輪補入 8 筆，正式共 68 筆） | 完成 |", "第二輪補入 8 筆、第三輪補入 2 筆，正式共 70 筆） | 完成 |", "plan row 2", 1),
    ("完成（ref-1 至 ref-68 與內文一一對應）", "完成（ref-1 至 ref-70 與內文一一對應）", "plan row 6", 1),
    ("`scripts/apply-weekly-tech-report-029-second-audit.sh`） |\n\n## 已知風險與對策",
     "`scripts/apply-weekly-tech-report-029-second-audit.sh`） |\n| 12 | 第三輪查核：重抓 68 筆原頁、三組 `tech-auditor` 逐句稽核、12 類缺漏補搜 | 完成（採納 53 條替換、補入 ref-69、ref-70；`scripts/apply-weekly-tech-report-029-third-audit.sh`） |\n\n## 已知風險與對策", "plan row 12", 1),
    ("| 淘汰，改採窗內的央行準備金辦法預告 |\nEOF",
     "| 淘汰，改採窗內的央行準備金辦法預告 |\n| 備註與資料限制的否定式主張（第三輪） | ref-22、23、24、61 寫一手頁面「未取得」，原頁其實有連結 | 改為「原頁連向、本期未另行取得」 |\n| 後輪改寫前輪插入的段落 | 第三輪改了第二輪插入的 ref-61 至 68 內容，第二輪腳本重跑會再插一次 | 第二輪腳本加 `SUPERSEDED` 標記，插入前先比對 |\nEOF", "plan error rows", 1),
    ("補搜缺漏\n\n## 知識庫查閱",
     "補搜缺漏；第三輪查核由 Claude Code（Opus 5.5）主編，同樣以三組 `tech-auditor`（fable）逐句稽核、一組 `tech-collector`（sonnet）補搜\n\n## 知識庫查閱", "notes tools", 1),
    ("- **結果**：正式 68、淘汰 75、12 分類、ref-1 至 ref-68 一致。\nEOF",
     """- **結果**：正式 68、淘汰 75、12 分類、ref-1 至 ref-68 一致。

## 第三輪查核（`audit-tech-weekly-report` skill）

- **原頁與元資料**：以 `scripts/audit-weekly-tech-report-sources.sh` 重抓 ref-1 至 ref-68。ref-19（Intel）與 ref-64（SEC）帶瀏覽器 UA 回 403，分別改用 curl 預設 UA 與宣告式 UA 取得 200；ref-25 另以 curl 補抓；ref-43、44 以 cp932 解碼。ref-1 至 60 與第二輪副本比對，差異只有側欄與瀏覽數；ref-61 至 68 逐筆核對 H1 與日期，ref-62 的日期取頁面日期列「24 Nov 2026」。標題、日期、媒體名稱與數字零差異。
- **三組逐句稽核**：三組 `tech-auditor`（fable）分 ref-1 至 23、24 至 46、47 至 68，回報 25 處確定問題與 32 項待判斷；主編逐條 grep 原頁後寫成 53 條斷言式替換。類型：否定式主張（ref-22、23、24、61 寫一手頁面未取得，原頁其實有連結）、歸因（ref-13「團隊指出」應為報告、ref-41 的建案內容是報導敘述與未具名市調、ref-61 的「高於公開揭露」是州方說法、ref-63 的有效憑證是 Aikido 研判）、語意精度（ref-2 的 20% 是 token 單價、ref-26 的「已遭利用」與「已可被利用」、ref-62 的未經身分驗證、ref-64 的收盤價主體與綜效數字、ref-66 的「超級智慧」晶片）、狀態與時態（ref-23 趨勢段掉了「據報」、ref-51 禁令 12 月 9 日起生效）、原頁沒有的定性（ref-61 的沙箱隔離、ref-64 交割前路線不變、ref-65 放在出口管制下的因果暗示）、標題撇號（ref-45）。
- **採納的待判斷項**：四個趨勢標題（AI、Azure 代理維運、軟體工程的代理流程、載板與封裝）改為來源撐得住的說法；ref-4 改為 PostgreSQL 相容、ref-11 補上影響面較窄的 workaround、ref-12 列入日期特例、ref-13 補 Helme 尚無法驗證修補與原頁連結、ref-24 已知攻擊樣態、ref-25 Premium 限定的範圍、ref-27「認為可以」、ref-39 交車日的歸屬、ref-46「指出」、ref-50 全面開賣日、ref-51 數據出處、ref-55 報導刊於 TIDAL 禁令前、ref-58 FAQ 未讀、ref-59 的 2038 年是完成 50% 的期限。
- **未採納**：ref-3「主打」、ref-5「聖克拉拉」、ref-17「將擴大」、ref-22 標題的「根因」、ref-29「提供」、ref-41 的媒體名、ref-42 的公告日、ref-49 補述，屬寫法取捨，維持原文。
- **12 類缺漏補搜**：`tech-collector` 盤點 iThome、中央社、TechCrunch 列表與 40 多個 RSS，正式建議 8 筆。採用 2 筆：PostgreSQL 19 釋出（ref-69，官方公告）、Lean FRO 與 Mathlib Initiative 確認黎曼猜想 Lean 證明（ref-70）。未採用：Kubernetes v1.38 只是預告；RETN 光網路設備缺貨的數字全為業者自述；義大利核准 Tesla 輔助駕駛只有 Electrek 轉述；MIT 超音波貼片、Google 量子脈絡性論文與 Shortical 微短劇的權重不高於同分類現有選材。這幾則未另建淘汰條目。補入後另行獨立回原頁複核，兩筆的標題、日期、摘要數字與 `grep 核對` 詞均一致。
- **腳本相容**：第三輪改寫了第一輪 5 條、第二輪 1 條替換的新字串與第二輪插入的 ref-61 至 68 段落；兩支舊腳本補上 `SUPERSEDED` 標記，第二輪腳本的插入與參考表追加也先比對標記，避免重插。
- **結果**：正式 70、淘汰 75、12 分類、ref-1 至 ref-70 一致。
EOF""", "notes third audit", 1),
]
for old, new, label, count in records:
    build = replace(build, old, new, label, count)

# ---------- 驗證腳本的筆數 ----------
validate_path = build_path.with_name("validate-weekly-tech-report-029.sh")
validate = validate_path.read_text(encoding="utf-8")
for old, new, label in [
    ('assert_count 68 "$formal_sources" "正式來源數"', 'assert_count 70 "$formal_sources" "正式來源數"', "validator formal"),
    ('assert_count 68 "$ref_count" "參考資料筆數"', 'assert_count 70 "$ref_count" "參考資料筆數"', "validator refs"),
    ('while [ "$n" -le 68 ]; do', 'while [ "$n" -le 70 ]; do', "validator loop"),
    ("（正式來源 68、淘汰 75、分類 12、引用 ref-1..68 一致）", "（正式來源 70、淘汰 75、分類 12、引用 ref-1..70 一致）", "validator echo"),
]:
    validate = replace(validate, old, new, label, 1)

# ---------- 摘要字數 ----------
source_part = build.split("## 淘汰來源", 1)[0]
for m in re.finditer(r"^### (\d+)\. .*?\n- 摘要：(.*?)\n", source_part, re.M | re.S):
    if not 100 <= len(m.group(2)) <= 500:
        problems.append(f"ref-{m.group(1)} 摘要 {len(m.group(2))} 字，不在 100 至 500")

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

echo "weekly-tech-report-029 第三輪查核修正已套用、重建、同步與驗證"
