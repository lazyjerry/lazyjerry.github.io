#!/bin/sh

set -eu

TARGET=${1:-scripts/build-weekly-tech-report-030.sh}

python3 - "$TARGET" <<'PY'
from pathlib import Path
import sys

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8")


def replace_exact(label: str, old: str, new: str) -> None:
    global text
    old_count = text.count(old)
    new_count = text.count(new)
    if old_count == 1:
        text = text.replace(old, new, 1)
        print(f"applied: {label}")
        return
    if old_count == 0 and new_count == 1:
        print(f"already applied: {label}")
        return
    raise SystemExit(
        f"{label}: expected one old string or one applied string; "
        f"found old={old_count}, new={new_count}"
    )


replace_exact(
    "task plan audit status",
    "| 10 | 撰稿後逐筆稽核（稽核包與三組 `tech-auditor` 對照本機原頁） | 待辦 |",
    "| 10 | 撰稿後逐筆稽核（稽核包與三組稽核代理對照本機原頁） | 完成（修正 ref-18、20、21、28、30、31、32、33、34、45、46、51；ref-52 保留同站 RSS 查核限制） |",
)

replace_exact(
    "notes date exceptions",
    "- 日期特例見報告的資料限制段（Gemini 4 Live 的 RSS 與原頁日期不符、AWS 開發者彙整的 PST 與 UTC 差一天、華威大學原頁無發布日、民國日期等）",
    "- 日期特例見報告的資料限制段（Gemini 4 Live 的 RSS 與原頁日期不符、AWS 開發者彙整的 PST 與 UTC 差一天、民國日期等）",
)

replace_exact(
    "notes audit summary",
    "尚未進行；完成後於此補記。",
    """以 `scripts/audit-weekly-tech-report-sources.sh` 抓取正式來源，並用 `scripts/build-weekly-tech-report-audit-packets.sh` 建立 60 份稽核包；三組稽核代理分別檢查 ref-1 至 20、21 至 40、41 至 60。修正 ref-18、20、21、28、30、31、32、33、34、45、46、51 的範圍、時態、歸因與推論強度；ref-34 改用具有 `datePublished` 的 NIHR Cambridge BRC 一手頁；ref-52 原頁仍回 403，標題、日期與全文維持以同站 RSS 核對並揭露限制。

補搜 12 分類後，另以官方與權威來源交叉檢查 Android 17、AMD Versal RF、ECB 數位歐元標準及 SMART 超音波材料等窗內事件；未發現重要性明顯高於同分類既有正式來源者，因此不新增來源。""",
)

replace_exact(
    "ref-18 source scope",
    "文章指出英特爾尚未公布實際頻寬、AI 運算效能提升幅度與商用時程。",
    "文章指出英特爾尚未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度；DRAM 直接堆疊與第三代 CPO 尚未公布商用時程。",
)

replace_exact(
    "ref-18 highlight scope",
    "文章指出英特爾尚未公布實際頻寬、AI 運算效能提升幅度與商用時程 [[18. iThome]](#ref-18)。",
    "文章未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度；DRAM 直接堆疊與第三代 CPO 尚未公布商用時程 [[18. iThome]](#ref-18)。",
)

replace_exact(
    "ref-18 limitation scope",
    "英特爾尚未公布 EMIB-T 的實際頻寬、AI 運算效能提升幅度與商用時程 [[18. iThome]](#ref-18)",
    "英特爾尚未公布 EMIB-T 封裝規模擴大後的實際頻寬與 AI 運算效能提升幅度，DRAM 直接堆疊與第三代 CPO 尚未公布商用時程 [[18. iThome]](#ref-18)",
)

replace_exact(
    "ref-20 exemption status",
    "美國新創則在保留中國致動器與外殼的同時尋求進口豁免 [[20. 中央社]](#ref-20)",
    "Lightberry 在保留中國致動器與外殼的同時，已取得美國政府有條件豁免，可申請進口與商業銷售所需的設備認證 [[20. 中央社]](#ref-20)",
)

replace_exact(
    "ref-21 ECH scope",
    "**OpenSSL 本次公告的四個問題中，有兩項出在 ECH 功能。** 其中一項是 HelloRetryRequest 之後的伺服器名稱驗證繞過，另一項是重複 ClientHello 造成的緩衝區無限成長 [[21. OpenSSL]](#ref-21)。IETF 127 另新設 AGENTPROTO 等四個工作組，並記錄過去三個月郵件論壇約四分之一內容為 AI 生成或輔助 [[22. IETF]](#ref-22)。使用 ECH 的服務，升級要一併排進維運節奏。",
    "**OpenSSL 本次公告的四個問題中，有兩項與 ECH 相關。** 其中一項是 HelloRetryRequest 之後的伺服器名稱驗證繞過，另一項是重複 ClientHello 造成緩衝區無限成長；後者即使伺服器未使用 ECH 也可能發生 [[21. OpenSSL]](#ref-21)。IETF 127 另新設 AGENTPROTO 等四個工作組，並記錄過去三個月郵件論壇約四分之一內容為 AI 生成或輔助 [[22. IETF]](#ref-22)。維運排程應依受影響版本安排升級。",
)

replace_exact(
    "ref-28 effective date",
    "聯準會讓 FedNow 能經由中介機構處理跨境支付的國際段 [[28. Federal Reserve]](#ref-28)",
    "聯準會定案規則；規則生效後，FedNow 參與者可經中介機構處理跨境支付的國際段 [[28. Federal Reserve]](#ref-28)",
)

replace_exact(
    "ref-30 source modality",
    "報告檢視大型科技公司參與開放金融如何影響這三項條件",
    "報告檢視大型科技公司參與開放金融可能如何影響這三項條件",
)

replace_exact(
    "ref-30 highlight modality",
    "**BIS FSI Insights：大型科技公司參與開放金融，會影響誘因、責任分配與績效衡量三個條件。**",
    "**BIS FSI Insights：大型科技公司參與開放金融，可能影響誘因、責任分配與績效衡量三個條件。**",
)

replace_exact(
    "ref-30 reference modality",
    "BIS FSI：大型科技公司參與開放金融，影響誘因、責任分配與績效衡量。",
    "BIS FSI：大型科技公司參與開放金融，可能影響誘因、責任分配與績效衡量。",
)

replace_exact(
    "ref-31 and ref-32 trend scope",
    "**罕病新藥的核准仍集中在「首款」與加速核准。**",
    "**本期兩則罕病新藥消息，分別是首款療法與加速核准。**",
)

replace_exact(
    "ref-33 trend scope",
    "**AI 在醫療的角色仍定位為輔助，人類審閱保留在流程裡。**",
    "**EDITH 與 Acura ARDS 都把 AI 定位為專業人員的輔助。**",
)

old_ref34 = """### 34. 全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- 標題：全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- URL：https://warwick.ac.uk/news/pressreleases/first-women-join-edith-trial/
- 發布日期：2026-11-23
- 分類：醫療科技
- 權重：8/10
- 是否納入正式參考資料：是
- 摘要：華威大學（Warwick）主導的 EDITH 試驗，是全球最大的人工智慧輔助乳房篩檢試驗，現已開始邀請數百位女性參加。未來三年，將有近 70 萬名參加英國 NHS 例行乳房篩檢的女性受邀加入，檢驗 AI 輔助工具能否改善早期癌症偵測，並讓專科醫師有更多時間照護癌症病人。試驗經費為 1,000 萬英鎊，由 NIHR 出資，與 NHS England 合作；招募已在劍橋大學醫院（Cambridge University Hospitals）展開，這是 30 個據點中的第一個。目前每份乳房 X 光片由兩位專科放射科醫師審閱，試驗將探索 AI 能否讓許多 X 光片只需一位醫師審閱，但每份仍至少由一位人類醫師審閱。主持人表示已嚴格測試四套 AI 系統的準確度，臨床決定仍由 NHS 人員負責。試驗並由 NHS England 以近 600 萬英鎊建置的 AI 研究篩檢平台 AIR-SP 支援。
- 備註：存檔 pages/C13-warwick-ac-uk-first-women-join-edith-trial.html；curl 200；原頁只顯示「Last revised: Sun 22 Nov 2026」，沒有發布日期欄位（grep 全頁僅此一處 2026 日期）；發布日 11-23 取自交叉來源 LBC（datePublished 2026-11-23T05:58，同事件報導），兩個日期都落在窗內；已刪除先前誤抓的 gov.uk 2025-02-04 公告頁（舊事件）；若主編要求原頁日期，可改以 NIHR 或 NHS 官方頁補核。
- 原始標題：First women join world’s largest AI assisted breast screening trial"""
new_ref34 = """### 34. 全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- 標題：全球最大 AI 輔助乳房篩檢試驗 EDITH 首批受試者加入
- URL：https://cambridgebrc.nihr.ac.uk/2026/11/23/cambridgeshire-women-are-first-to-join-world-leading-ai-breast-screening-trial/
- 發布日期：2026-11-23
- 分類：醫療科技
- 權重：9/10
- 是否納入正式參考資料：是
- 摘要：NIHR Biomedical Research Centre: Cambridge 公告，EDITH 是全球規模最大的 AI 輔助乳房篩檢試驗，劍橋郡成為首個啟動地點，之後將擴及英國 30 個乳房篩檢據點，近 70 萬名女性參與。試驗經費為 1,000 萬英鎊，由 NIHR 資助；目前每份乳房 X 光片由兩位專科人員審閱，試驗將測試 AI 輔助工具能否讓許多影像只需一位放射科醫師審閱，同時維持專業監督。AI 工具會與專業人員並行，尋找太小而難以看見或觸及的癌症。試驗進行期間，NHS England 以近 600 萬英鎊政府資金建置的 AI 研究篩檢平台 AIR-SP 將提供支援。
- 備註：存檔 pages/ref-34-nihr.html；curl 200；原頁 JSON-LD headline 為「Cambridgeshire women are first to join world-leading AI breast screening trial」，datePublished 為 2026-11-23T07:22:25+00:00；近 70 萬人、30 個據點、1,000 萬英鎊與 AIR-SP 近 600 萬英鎊皆見原頁。取代原先沒有發布日、僅有 2026-11-22 Last revised 的 Warwick 頁，避免移植 LBC 的發布日期。
- 原始標題：Cambridgeshire women are first to join world-leading AI breast screening trial"""
replace_exact("ref-34 source replacement", old_ref34, new_ref34)

replace_exact(
    "ref-34 highlight source",
    "**華威大學主導的 EDITH 試驗開始邀請女性參加，為全球最大的 AI 輔助乳房篩檢試驗。** 未來三年將有近 70 萬名參加英國 NHS 例行篩檢的女性受邀，招募已在劍橋大學醫院展開，這是 30 個據點中的第一個；試驗探索 AI 能否讓許多 X 光片只需一位醫師審閱，但每份仍至少由一位人類醫師審閱。試驗經費為 1,000 萬英鎊，由 NIHR 出資 [[34. University of Warwick]](#ref-34)。",
    "**NIHR Cambridge BRC 公告，EDITH 已在劍橋郡啟動，為全球規模最大的 AI 輔助乳房篩檢試驗。** 試驗將擴及英國 30 個據點、近 70 萬名女性；AI 工具與專業人員並行，探索許多 X 光片能否只需一位放射科醫師審閱，同時維持專業監督。試驗經費為 1,000 萬英鎊，由 NIHR 資助 [[34. NIHR Cambridge BRC]](#ref-34)。",
)

replace_exact(
    "ref-34 trend citation",
    "EDITH 試驗探索 AI 讓許多乳房 X 光片只需一位醫師審閱，但每份仍至少由一位人類醫師審閱 [[34. University of Warwick]](#ref-34)",
    "EDITH 試驗探索 AI 讓許多乳房 X 光片只需一位放射科醫師審閱，同時維持專業監督 [[34. NIHR Cambridge BRC]](#ref-34)",
)

replace_exact(
    "ref-34 reference row",
    "| <a id=\"ref-34\"></a>34 | [First women join world’s largest AI assisted breast screening trial](https://www.google.com/search?q=EDITH+trial+AI+breast+screening+Warwick) | 華威大學主導的 EDITH 試驗開始邀請女性參加，為全球最大 AI 輔助乳房篩檢試驗。 | 2026-11-23 | [University of Warwick](https://warwick.ac.uk/news/pressreleases/first-women-join-edith-trial/) | 醫療科技 |",
    "| <a id=\"ref-34\"></a>34 | [Cambridgeshire women are first to join world-leading AI breast screening trial](https://www.google.com/search?q=NIHR+Cambridge+EDITH+AI+breast+screening+trial) | NIHR Cambridge BRC 公告 EDITH 在劍橋郡啟動，為全球規模最大的 AI 輔助乳房篩檢試驗。 | 2026-11-23 | [NIHR Cambridge BRC](https://cambridgebrc.nihr.ac.uk/2026/11/23/cambridgeshire-women-are-first-to-join-world-leading-ai-breast-screening-trial/) | 醫療科技 |",
)

old_ref34_date = "；華威大學頁面沒有發布日期欄位，只有「Last revised: 22 Nov 2026」，發布日 11 月 23 日取自同事件的 LBC 報導 [[34. University of Warwick]](#ref-34)"
new_ref34_date = "；NIHR Cambridge BRC 頁面日期取 JSON-LD 的 2026 年 11 月 23 日 [[34. NIHR Cambridge BRC]](#ref-34)"
if old_ref34_date in text or new_ref34_date in text:
    replace_exact("ref-34 date source", old_ref34_date, new_ref34_date)
else:
    replace_exact(
        "ref-34 date source recovery",
        "；IETF 127 會議本身在 11 月 14 至 20 日，部分在窗外，取回顧文章發表日 12 月 4 日 [[22. IETF]](#ref-22)",
        "；IETF 127 會議本身在 11 月 14 至 20 日，部分在窗外，取回顧文章發表日 12 月 4 日 [[22. IETF]](#ref-22)" + new_ref34_date,
    )

replace_exact(
    "ref-45 source method",
    "數字均為研究模型估計。",
    "8.6%、15.3% 與 1.71 個百分點為準自然實驗的研究估計；未收錄的每月節省 52 美元與支出增加 102 美元才是模型推估。",
)

replace_exact(
    "ref-45 highlight method",
    "數字為研究模型估計 [[45. MIT News]](#ref-45)。",
    "數字為準自然實驗的研究估計 [[45. MIT News]](#ref-45)。",
)

replace_exact(
    "ref-45 limitation method",
    "MIT 研究的模型估計 [[45. MIT News]](#ref-45) [[56. MIT News]](#ref-56) [[57. MIT News]](#ref-57)",
    "MIT 準自然實驗的研究估計 [[45. MIT News]](#ref-45)、MIT 研究的模擬結果 [[56. MIT News]](#ref-56) [[57. MIT News]](#ref-57)",
)

replace_exact(
    "ref-46 bill status",
    "英國直接立法禁止營利轉售並要求平台監控與執行 [[46. GOV.UK]](#ref-46)",
    "英國政府規劃以立法禁止營利轉售，並要求平台監控與執行 [[46. GOV.UK]](#ref-46)",
)

replace_exact(
    "ref-51 source heading",
    "### 51. YouTube 推出歌聲相似度偵測、把純 AI 曲目排除在訂閱分潤之外",
    "### 51. YouTube 開始推出歌聲相似度偵測，並開始調整訂閱分潤以排除純 AI 曲目",
)

replace_exact(
    "ref-51 source title",
    "- 標題：YouTube 推出歌聲相似度偵測、把純 AI 曲目排除在訂閱分潤之外",
    "- 標題：YouTube 開始推出歌聲相似度偵測，並開始調整訂閱分潤以排除純 AI 曲目",
)

replace_exact(
    "ref-51 highlight rollout",
    "**YouTube 向藝人推出歌聲相似度偵測工具，並把完全由 AI 生成的曲目排除在音樂訂閱分潤之外。**",
    "**YouTube 開始向藝人推出歌聲相似度偵測工具，並開始調整音樂訂閱分潤以排除完全由 AI 生成的曲目。**",
)

replace_exact(
    "ref-51 trend rollout",
    "YouTube 一方面向藝人提供歌聲偵測，一方面把純 AI 曲目排除在音樂訂閱分潤之外 [[51. YouTube Blog]](#ref-51)",
    "YouTube 一方面開始向藝人推出歌聲偵測，一方面開始調整音樂訂閱分潤以排除純 AI 曲目 [[51. YouTube Blog]](#ref-51)",
)

replace_exact(
    "ref-51 reference rollout",
    "YouTube 推出歌聲相似度偵測，並把純 AI 曲目排除在音樂訂閱分潤之外。",
    "YouTube 開始推出歌聲相似度偵測，並開始調整音樂訂閱分潤以排除純 AI 曲目。",
)

replace_exact(
    "report verification description",
    "正式來源逐筆以原頁核對標題、發布日期、來源網站名稱與報告引用的數字；原頁無法取得或日期無法確認者淘汰。",
    "正式來源逐筆以原頁核對標題、發布日期、來源網站名稱與報告引用的數字；Netflix TechBlog 以同站 RSS 的標題、pubDate 與全文核對，其餘原頁無法取得且沒有可驗證一手替代材料、或日期無法確認者淘汰。",
)

path.write_text(text, encoding="utf-8")
PY
