using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using System.Reflection;
using System.Net;
using System.Net.Mail;
using System.Net.Mime;
using System.Web;

//檔案版本
[assembly: AssemblyVersion("1.0.8.10")]
//產品版本
[assembly: AssemblyInformationalVersion("1.0.8.10 5I19")]
/*    
 *    0.0.0.1_4D16 1.各畫面與功能完整，後續只剩修正與調整。
 *    2024.04.19 1.[PRS_DataInput]加入欄位判斷數值JS，其他頁面再加入。 
 *    2024.04.23 1.[PRS_DataInput]測試項目結果​輸入版面由原來4個改為依功能區分PC-METDA七個版面
 *               2.顏色輸入加入[色盤選擇]，直接存取色碼，俾使輸入框底色在選定之後可變更顏色
 *               2.[PRS_DataInput]黏度與混和黏度改為4個輸入相關欄位與下拉
 *    2024.04.24_0.0.0.2 4D24 1.新增英文版面，藉由設定切換不影響程式邏輯，方便未來除錯。
 *               2.將色盤調整在TAG內，頁面縮放不影響版面
 *               3.修正BUG，儲存性觀察Stability，ddl分離Separation改為ddl分離Separation.SelectedItem.Text，避免儲存後，在[實驗步驟]重新整理更新儲存SELECTVALUE是空的，無法保存狀態。
 *               4.調整[GetInputData]，依版面分類，從之前TEST1-4改為7版面，內容欄位調整對應，方便未來除錯與擴充。
 *   2024.04.25 1.修正BUG，儲存性觀察Stability修正昨天改的部分,SelectedValue是可以使用，原因為指定後沒有設定資料，後來還是有問題,加入ref即可，避免錯誤觀察中
 *              2.調整[GetInputData]，依版面分類載入部分，由之前TEST1-4改為7版面對應。
 *              3.同步整合到英文版面
 *              4.新文件[油擴散]改為三個可輸入欄位，頁面加入與流程
 *              5.[百格接著測試]新文件加入[基材]勾選，加入流程與調整。
 *              6.[球壓測試]加入顯示文字物件，預計加入JS判斷顯示，或可變化顏色。
 *              7.[硬度]Shore調換輸入與下拉順序，ex.原 xx Shore A->Shore A xx
 *              8.[混合比例]儲存加入判斷，如果有顯示(依權限控制)才紀錄內容，不然就存空。避免同時判斷清除不同資料造成邏輯複雜。
 *              8.目前DB部分欄位權限可再依新文件調整
 *  2024.04.26  1.DB[RD測試分析項目表]改為新文件權限判斷(61項目)，故程式元件對應需調整與測試。            
 *              2.調整[GetInputData]中文與英文版面同步調整
 *  2024.04.30  1.測試UV類型發生[不可以在 DropDownList 中選取多個項目]錯誤，主要因為下拉新增多個項目，造成載入有重複資料無法有多重選項。
 *                [Load固化行程選項]加入CLEAR即可。昨天並加入ddlclear，主要恢復不選擇狀態避免選擇INDEX=0，但促建為NULL情況。
 *                ps.目前加入TEST頁面，去除REF，看來沒啥問題但須多測試是否有過往問題。或維持用REF不影響後續儲存。
 *              2.[密碼修改]修改輸入判斷，且輸入字串改為變成遮蔽顯示。 
 *              3.下拉加入ClearSelection，避免產生[不可以在 DropDownList 中選取多個項目]錯誤，如果有選擇之後下一次沒清除可能就會有錯誤發生。
 *  2024.05.06  1.客戶管理維護增加[是否刪除]欄位預設N，加入刪除功能，將[是否刪除]改Y，並不顯示。
 *              2.新增[產品資料表]與產品原料表類似，並一起提供搜尋許編輯頁面對應功能。
 *              3.新增[系統參數設定]MENU下拉，將固化行程維護、固化結果維護、基材資料維護、測試條件維護、RD分析測試項目，等移入進去
 *  2024.05.07  1.RD測試分析結果紀錄表、RD製程實驗紀錄表新增[產品編號]欄位，並可儲存與載入現有清單。
 *  2024.05.15  1.[PRS_DataInput_Search]修正[複製]沒有[產品編號]欄位，加入之。
 *              2.[PRS_DataInput]畫面[實驗編號]初始不允許手動修改(因自動產生)。
 *              3.[PRS_DataInput]新增儲存時加入JS判斷，儲存需要選擇[主類別]、[副類別]等必須欄位判斷。
 *              4.[PRS_DataInput]測試項目結果版面P、C、M..等加入ToolTip跳出提示文字。
 *              5.[PRS_DataInput]實驗步驟區畫面，如果非原料類別，[預烘]欄位勾選不顯示。(只有原料預烘勾選才顯示)
 * 2024.05.18_0.0.0.7 4E18
 *              1.[產品原料維護]搜尋與編輯去除排序欄位顯示。
 *              2.[基材資料維護]新增按鈕文字修正。
 *              3.[PRS_DataInput]產品實驗數據資料，產品原料的挑選改[選擇時窗]來選擇帶入，因為原料可能很多下拉選單不符合要求。
 * 2024.05.21_0.0.0.8 4E21
 *              1.PRS_Material_Picker.aspx，修正BUG避免換頁無法顯示內容。
 *              2.getMaterialData.ashx，修正可能BUG，加入避免dt NULL產生的隱藏BUG。
 * 2024.05.22   1.修正[PRS_DataInput] JS OpenWin與onbeforeunload會出現newwindows無定義錯誤，修正以現有windows即可。
 *              2.Main.Master.cs 改天7天過期,設定檔基本單位分(Inproc-10080)也改為7天(24*60*7)。
 *              3.暫時取消login內FormsAuthentication.SetAuthCookie功能。
 * 2024.05.23   1.[MENU]調整h4不在A HREF提示H4無法槽化到HREF中，改STYLE方式。   
 * 2024.05.28   1.[PRS_DataInput]ENG..等加入顏色色階選擇。
 * 2024.08.22   v1.0.0.2
                1.單純將頁籤的「混合」改成 「混練」
                2.修改實驗數據頁面，客戶編號沒用到改[應用目的]，產品編號改查詢頁面。
                3.[客戶管理維護]改[應用目的維護],內容頁面依新TABLE
                4.新增[產品混合]頁籤，版面與原料同，但查詢[產品資料表]
                5.產品資料，增加 "刪除" 按鈕,產品原料，增加 "刪除" 按鈕   
2024.09.04      1.子類別下拉選項有重複將DISTINCT，避免重複
2024.09.05      1. 增加「配方編號」欄位
                2. 膠材類別之第三層「子類別」無法連動
2024.09.22-23   1.修正產品資料刪除又新增，沒顯示問題。
                2.秤重的小數點四捨五入到小數第4位
                3.實驗步驟修改倍數仍維持沒自動計算，修正之。
                4.產品實驗數據資料查詢與維護增加”產品編號”、”配方編號”項目
                5.低溫測試須能輸入 -負值
                6.耐化性、IP測試加入測試結果項目空白欄位，可手動輸入後儲存。
2024.09.26      V1.0.1.0(已提供上版)
                1.加入檢視(簡易)資料視窗，[產品實驗數據資料查詢與維護]點選項次數字，會顯示此實驗全部簡易資料。
                2.修改[冷熱衝擊TS]相關欄位，由以往部分改為分開取資料。
2024.09.27      1.將物件宣告移到Modelclass，避免在兩次宣告不同程式頁面區。等下次修正在一起上版
                2.發現目前CONTROLLER NAMESPACE不同，有些是CONTROLLER有些是PCOCONTROLLER，維持統一修改PCOCONTROLLER為CONTROLLER
2024.09.28      1.調整PRS_DataInput 修正隱藏BUG，如果有新增類別，但子類別如果沒對應到資料，就會出錯問題。預計下一版上版。                
2024.10.01-12   V1.0.2.0
                1.[PRS_DataInput]修正[產品混合]計算沒有正確。
                2.[PRS_DataInput]實驗參數提供上移與下移功能，可新增後移動到所需位置，移動後儲存即可，壁面想插入相關實驗項目。
                3.揮發份(VOC)、擠出率、儲存性觀察畫面欄位調正與新增
                4.把所有的 ”取消” 鍵放在同一邊。
2024.11.11      V1.0.3.0
                1.剪切接著強度，請在剪切測試基材中，增加”Iron”於ST 與Sanded Iron之間
                2.修改[儲存性觀察]可同時輸入，而不用只能單選一個狀態。
2024.12.15-16   V1.0.4.0
                1.修正新增產品原料[產品資料表]沒有寫入N，造成無法撈取到，新增無法撈到資料[問題BUG]。
                2.輸入數值後，按enter也都會顯示[實驗步驟修改]視窗，改為按下ENTER不動作。
                3.應客戶要求，原本儲存檔案到DB欄位內改為將檔案儲存外部遠端硬碟。欄位維持不變，將VBINARY欄位資料改為儲存到對應元端硬碟即可。
                4.因應加入檔案儲存，如果相同檔案檔名儲存時將跳出[檔案名稱重複]提示，避免造成不同項目關聯錯誤問題。
                5.WEBCONFIG加入[REMOTE_DISK]參數，指定遠端磁碟路徑。
2024.12.25   V1.0.5.0
                1.[PRS_DataInput]修改[黏度]改為多筆儲存格式，並增加[日期]與自動幫忙計算[TI值] (Thixotropic Index 不垂流指數-二個黏度(cps 值)的對除)
                2.產品實驗數據資料查詢與維護中，增加一個[產品編號]的搜尋
                3.修正子類別項目選擇addition potting，結果次類別原為S2變成"請選擇”問題
                4.[新增/修改產品實驗數據資料]，與[產品實驗數據資料查詢與維護]，子類別的排序調整成一致
                5.[配方編號]修改為多筆儲存格式，並在查詢頁面顯示多筆，方便產品編號對應多筆[配方編號]關聯。
2024.12.26   V1.0.5.1
                1.修正產品資料維護沒有排序問題。
2025.01.06   V1.0.6.0_5A06
                1.全版面依客戶需求英文化。
                2.Mixing新增兩項[混合機U](Ultrasonic),[混合機RT](Rotary)
                3."基材類型" 更名為"接著測試類型"，增加[剪切接著強度,剝離接著強度,接著測試,百格接著測試,IP 測試]五類對應。
                4.[上傳檔案或圖片]由於元件限制,無法直接變更字樣,透過AI查詢以CSS可變更。
                5.各頁面[Clear]原本沒作用，修正可清除畫面為原來狀態。
2025.01.07   V1.0.6.2_5A07
                1.[產品原料表]增加擴充欄位[主類別][次類別][規格][檔案名稱]。
                2.畫面搜尋新增下拉[主類別][次類別]，當次類別有選擇Others，將提供輸入可新增次類別,之後會在下拉顯示。
                3.加入原料相關檔案上傳，由於新增沒資料無法上傳檔案後對應，故限制須先新增檔案資料，之後才可選擇檔案上傳(維持儲存遠端磁碟，並紀錄檔案名稱)
                4.原料相關檔案上傳為[_RM]，避免資料夾多可以顯示在第一個專門儲存原料相關檔案資料夾。
                5.編輯模式，如果新增或編輯輸入[原料編號]與現有DB中的[原料編號]或[原料名稱]相同時，跳出提示不允許新增。
2025.01.25   V1.0.6.4_5A25
                1.修正[原料維護]修正如果沒有事先指定主類別子類別等，載入因沒判斷到出現錯誤問題BUG。
                2.調整判斷是否有重複[原料編號][原料名稱]出現邏輯，加入排除自己，避免無法儲存。
                3.產品維護: 備註 / 輸入< 符號可正常儲存，但搜尋會出現&lt;，加入DECODE顯示。
                4.修正實驗製程多組編輯無法儲存更新畫面，主要因IDX前端清除，造成無法實驗步驟更新。
                5.[DATAINPUT] 產品名稱下添加配方號碼，[DELETE]新增後方[LINK]按鈕，
                  可直接連結到對應配方案件，方便未來對應查詢。
                  如果不存在則產生新空白頁面供輸入(此時會加入一筆新配方案件到清單內，表示此空白頁面是此配方)，輸入後即可儲存。
                6.[DATAINPUT] 修正搜尋初始日期錯誤，應該為每月一日。
                7.[DATAINPUT] RD test result / Thermal / 多1欄[Remark]與對應輸入流程。
                8.[DATAINPUT] RD Test Results 的最後在[UL]後面加一個[Comment]版面，作為對這個實驗的結論，會以文字敘述。
                9.實驗編號修正為用輸入的”實驗日期 Experiment Date”去給實驗編號作編號，以往是抓填入資料當日日期編號。
                10.新增[SAVENEW]按鈕，可直接修改現有案件後儲存為新案件資料，直接套用畫面相關頁面資料，小修改即可直接套用到新編號案件上，避免儲存到之前資料。
                11.目前待解問題，遠端硬碟上傳檔案對應確認權限與程式流程中.......
2025.02.01   V1.0.6.6_5B01
                1.[遠端硬碟上傳檔案]上次已確認，暫時透過IIS虛擬路徑設定Z，但因NAS權限不足，目前改正式環境D，可正常存取，程式端維持目前(取得環境設定存取)
                2.[glue class information maintenance]修改避免大小寫判斷，使得輸入資料無法查詢出來。
                3.[DATAINPUT]修正Formula No.太長跑邊問題，判斷超過兩個以上加入<BR>
                4.修正相關錯字與補上完整代號名稱。
                5.修改RD Test Results 的Cured 最下面Water Absorption，為多樣式資料輸入。
                6.Cured目前加入多樣式資料輸入，如有其他欄位要增加未來擴充。
                7.[DATAINPUT]調整[搜尋]應用SQL2022[電腦重裝SQL2022]內JSON_VALUE判斷JSON欄位相關判斷(單一層)。多層維持透過fn_GetJsonStr處理
2025.02.20-23  V1.0.6.8_5B23
                1.[PRS_DataInput_Search]加入SESSION暫存欄位資料，搜尋到按鍵後回上一頁，欄位內容保留，方便切換搜尋頁與細項頁。
                2.[DataInput]配方編號，經討論不提供列表與LINK功能，只單純儲存(單項輸入)。
                3.實驗步驟MIX，以往新增後回到原狀態選擇的MIX項目輸入欄位會依造下拉變預設，目前改為選擇MIX下拉輸入之後不管切版面再切回MIX選項與輸入項皆保留著，重新載入與下拉重新選擇才變更。
                4.[DataInput]Physical中 Appearance 增加Clarity勾選，改為Uncured Clarity(Appearance 與Color之間增加Uncured Clarity 的選擇，請同時將Color改為Uncured Color)
                5.Oil Diffusion 的時間Time增加 Day欄位，格式 Time: #### Days ##.# hrs
                6.Pot Life:加入小時欄位 ####.# hrs
                7.Cured 內的硬度Hardness變更為輸入清單列表式。
                8.Cured Dryness: 加上測試的日期與註解欄位。
                9.Mechanical Adhesive test Adhesive: select中x、○、● 增加 “NA”
                10.RD test results 的 Thermal中的TMA改為TMA-Tg (用以區別DMA-Tg)
                11.修正Search [Formula No.]沒顯示問題。
                12.Durability HTHH註解擴大欄位，可輸較詳細資料。
                13.[冷熱衝擊Thermal Shock]的高低溫選擇的時間不固定為1hr，加入改為”時”和”分”，或是”時”可以輸入小數1位數 (如30min 可以寫0.5hr)。
                14.[冷熱衝擊Thermal Shock]在低溫與高溫之間新增加”RT”輸入欄位，Other欄位+-號改為下拉選單，因低溫不一定是-，故開放提供選擇。
                15.Durability中的各項測試，如高溫測試High Temperature Test、低溫測試Low Temperature Test、加嚴濕度測試Severe Humidity test、
                    和耐黃變測試Yellowing test、UV Test、Chemical Resistance Test， Salt water test 內的時間Time: 改為#### days ###.# hrs
                16.IP LEVEL 增加Time: #### days ###.# hrs
                17.[DataInput]Formula.No 加入原料以搜尋方式代入。
                18.[DataInput]Comment 內增加”Quality”可以選擇A、B、C、D、E、F，搜尋畫面也增加Quality顯示。
                19.[搜尋Search]調整，增加搜尋準確度。(透過泛型函式處理，同時處理CROSS APPLY 與 COL綜合語法。)
                    a.實驗日期後增加勾選，勾選後將取消時間範圍限制查詢，欄位將會反灰取消即可反白。
                    b.修改多欄位搜尋方式，如果Like,=將透過字串搜尋方式，如果<>設定，將透過FLOAT來判斷處理。
                    c.多欄位搜尋方式，如果JSON內有多ARRAY，將透過SQL2022 OPENJSON方式CORSS APPLY關聯處理，增加FLOAT精確判斷。
                    d.擴充[主類別]搜尋欄位，舊有只搜尋一個，目前搜尋主副子三個類別皆納入。
                    e.多欄位搜尋方式，先判斷選擇項目是否符合JSON多欄位，之後判斷查詢是LIKE OR ><，目前LIKE維持舊有字串查詢(較快)，
                       <>如果輸入數值判斷，將進一步針對欄位具有數值欄位部分比較。如果<>但輸入字串搜尋，不處理，等使用者切回LIKE即可。
                    f.單項處理加入判斷<>，轉型態FLOAT判斷，但同時增加判斷欄位不能為空。LIKE仍維持原有JSON_VALUE LIKE判斷。
                20.修正搜尋原料名稱查詢錯誤問題，要查詢[實驗步驟]欄位才可。
2025.03.08  V1.0.7.0_5C08
                1.修改查詢時間區間，起始從兩年前開始，並預設勾選(勾選結束日期將會改為今天日期)。並修正BS元件問題，如果查詢之後再點選日期下拉，日期錯亂跑到個位數年份之前。
                2.時間查詢也加入從SESSION讀取判斷，避免讀取錯誤日期。
                3.修正Experimental Data 中的Column Search，對原料編碼，無法正確搜尋到原料。
                4.修改Physical 內的Appearance 的選擇為Liquid、Flowable paste，和Thixotropic paste、Semi-Thixotropic paste、Solid；並取消Clarity 
2025.03.17 V1.0.7.4_5C17
                1.[dataInput]調整Product No.：，文字不開放輸入只透過選擇按鈕代入。
                2.Formula No.後方取消搜尋按鈕，只提供手動輸入。
                3.[Search for Experimental Data]查詢清單去除主、次、子類別，實驗編號等項目。
                4.[Column Search]增加到五項輸入，另外增加[Display Colume]五項選擇性欄位顯示，如果選擇[Display Colume]自動在查詢清單後方增加顯示欄位顯示(多樣式、單項式可自動判斷顯示)。
                5.查詢部分變更查詢判斷，改為五項共同查詢判斷語法。目前單項查詢與原語法相同，多項CROSS APPLY加入判斷變更。
                6.[dataInput][Procedures of Experiment​​]如果材料RM No滑鼠移動到上方，將自動查詢材料檔中的 "Name" 的資訊，可顯示材料是何物質。
2025.03.18       1.修正自動查詢材料檔中的 "Name" 的資訊一些BUG，舊有只會顯示最後一筆，改為[實驗區_ItemDataBound]每一項都可以對應查詢。
2025.04.11       1.依文件修正欄位畫面顯示錯字。
                 2.由於使用者輸入資料可能大小寫不同如Epoxy改成epoxy，會造成無法對應，故變更轉小寫比對-其他子類別與次類別皆準確對應
2025.04.23       1.修正ddl子類別載入出現問題，因為資料有空白沒濾除與判斷，所以會造成後序如果指定SelectedValue出錯，影響後面資料載入。
2025.04.28-05.16 V1.0.8.0_5E16
                 1.修正[20250427 回覆RD軟體測試]相關文件內容。補單位文字與改錯字
                 2.Durability，Severe Humidity test 差分高低溫個別提供欄位顯示。
                    3.Chemical Resistance Test與IP TEST皆新增RESULT欄位，可一同加入到清單列表
                4.增加輸入資料後，Save後的畫面，維持在最後輸入的畫面(當下的頁面)
                5.[匯出]搜尋增加勾選報表匯出，針對勾選單液體部分繪出相對應欄位，最多勾選10筆資料。
                6.[匯出]匯出如果整列為空資料，整隱藏該列。
                7.匯出原本範本有單液與雙液體，但因雙液無法綜合判斷，故目前提供單液匯出(只針對勾選每筆資料填入匯出即可)。
                8.範本[原料與製程]步驟增加到20位，避免未來步驟太多超過。
2025.05.23 V1.0.8.2_5E23
                1.調整匯出將不需要ROW刪除，重新調整ROW對應。
                2.調整沒用到COL，加入隱藏判斷。
                3.[原料與製程]整列空白部分隱藏。
2025.06.15 V1.0.8.4_5F15
                1.Raw Materials Information Maintenance加入查詢暫存，點擊編輯儲存之後回上衣業可自動在原查詢條件。
                2.開放原限制要先純資料才可上傳檔案條件，可暫存清單到列表實際上已將資料存於磁碟，並顯示列表，之後儲存SAVE後資料仍在檔名輸入資料已存入DB不影響實際檔案處理情形。
20250730  -加入沒進版    
                *1.各查詢項目加入SESSION站存，可返回上一頁報查查詢條件狀態。
                2.修正需求
                3.Test Condition Maintenance資料VOC 或是 Extrusion Rate等項目已經沒有下拉對應，調整DB[測試條件選項]內資料
20250817        1.符號如:”±”、 >、<、≦，將來搜尋時顯示亂碼 如:”&It修正
20250825 V1.0.8.8_5H25 
                1.Cured Appearance 下增加一項 Cure fluidity: 可選擇: Flow、Semi-sag、 Non-sag(欄位增加等)
20250918 V1.0.8.10_5I19
                1.修正搜尋FLOAT條件，將Modelclass [黏度欄位FLOAT]..等選擇一個主要搜尋欄位，比免多欄位加入判斷。
                2.FLOAT判斷加入ISNUMERIC()判斷，=0為有非數值，<>0:為數值，壁面CONVERT到FLOAT造成非數字字串轉換。




*/


namespace Controller
{
    public class Sqlclass
    {
        //private static string ConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        //private static string orcl_ConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["orcl_conn"].ToString();
        //private static string orcl_ConnectionString2 = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["orcl_conn2"].ToString();
        /*
         *  ex.1.0.0.1 C014
         *  第 1 組	：流水編號，大功能性新增或異動變更，如架構調整等
            第2, 3組	：流水編號，小功能性新增或異動變更，如畫面新增欄位、位置、查詢SQL調整等小幅度增修，從第3組開始，採用10進制累加方式增加
            第 4 組	：流水編號，若同一個功能上版或測試後，再次進行修改調整，產出版本需累加。
            
         *  版本日期	：共4個字元
            第1個字元：西元年尾碼
            第2個字元：月份，以A~L 12個英文字母(ABCDEFGHIJKL)，依序代表12個月份
            第3, 4個字元：日期
        */
        private static string 取得版本日期()
        {
            DateTime dd = DateTime.Today;
            string str1 = dd.Year.ToString().Substring(3);
            string[] month = { "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L" };
            string str2 = month[dd.Month - 1];
            string str3 = dd.Day.ToString("D2");
            return string.Format("{0}{1}{2}", str1, str2, str3);
        }
        public static string 取得程式版本()
        {
            //return string.Format("程式版本：{0}", Assembly.GetExecutingAssembly().GetName().Version.ToString());
            var verinfo = (AssemblyInformationalVersionAttribute)Assembly.GetExecutingAssembly()
                          .GetCustomAttributes(typeof(AssemblyInformationalVersionAttribute), false).FirstOrDefault();

            if (verinfo != null)
            {
                return string.Format("Version：{0}", verinfo.InformationalVersion);
            }
            else
            {
                return string.Format("Version：{0}", Assembly.GetExecutingAssembly().GetName().Version.ToString());
            }
        }
    }
}
