using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using System.Web.UI.WebControls;

namespace Controller
{
    public class Modelclass
    {
        public static string CurrentTab = "0";
        public static string CurrentPage = "0";
        public class PropDisplay
        {
            public System.Web.UI.HtmlControls.HtmlGenericControl lbl { get; set; }
            public RadioButtonList rb { get; set; }
            public string 權限代碼 { get; set; }
        }
    }
    public class 實驗區欄位
    {
        public bool itemchk { get; set; }
        public int 序號 { get; set; }
        public string 原料名稱 { get; set; }
        public string 比例 { get; set; }
        public string 倍數 { get; set; }
        public string 秤重量 { get; set; }
        public string 單位 { get; set; }
        public string 批號 { get; set; }
        public string 內容資料 { get; set; }
        //隱藏欄位,顯示用
        public string 材料資訊 { get; set; }
    }
    //RD測試分析結果紀錄-相關欄位改GLOBAL
    public class ResultData
    {
        public string 溫度RT { get; set; }
        public string 濕度RH { get; set; }
        public string 外觀Appearance { get; set; }
        public string 顏色Color { get; set; }
        public string UncuredClarity { get; set; }
        //public string 黏度TooHigh { get; set; }
        //public string 黏度TooLow { get; set; }
        //public string 黏度Rotor { get; set; }
        //public string 黏度rpm { get; set; }
        //public string 黏度Viscosity { get; set; }
        public string 黏度選項 { get; set; }
        public List<黏度欄位> 黏度Viscosity { get; set; }

        public string 混合比例EH_MixRatio { get; set; }
        public string 混合比例EUHU_MixRatio { get; set; }
        public string 混合比例AB_MixRatio { get; set; }
        public string 混合比例ABC_MixRatio { get; set; }
        //public string 混合黏度Rotor { get; set; }
        //public string 混合黏度rpm { get; set; }
        public string 混合黏度Viscosity { get; set; }
        public string 針入度Penetration { get; set; }
        public string 比重Density { get; set; }
        public string 混合比重MixDensity { get; set; }

        public string 操作時間PotLifehrs { get; set; }
        public string 操作時間PotLife { get; set; }

        public string 結皮時間SkinTime { get; set; }
        public string 表乾時間薄TackFreeTime_Thin { get; set; }
        public string 表乾時間厚TackFreeTime_Thick { get; set; }
        public string 揮發份VOC { get; set; }
        public string 擠出率Extrusion { get; set; }
        public string 離油測試Bleed { get; set; }
        public string 油擴散OilDiffusion { get; set; }
        public string 油擴散Days { get; set; }
        public string 油擴散Time { get; set; }
        public string 滴落溫度DropPoint { get; set; }
        //-----
        public string 儲存性觀察Stability_分離Separation { get; set; }
        public string 儲存性觀察Stability_分離Upperlayer { get; set; }
        public string 儲存性觀察Stability_沉澱Precipitation { get; set; }
        public string 儲存性觀察Stability_泡Bubbles { get; set; }
        public string 儲存性觀察Stability_變色Colorchanged { get; set; }
        public string 儲存性觀察Stability_其他Others { get; set; }
        public string 儲存性觀察Stability_觀察期間 { get; set; }
        public string 儲存性觀察Stability_觀察條件溫度 { get; set; }
        public string 儲存性觀察Stability_觀察條件濕度 { get; set; }
        //-----
        public string 固化行程Cure { get; set; }

        public List<固化行程欄位> 固化行程 { get; set; }

        public string 硬化時間HardenTime { get; set; }
        public string 固化時間CuredTime { get; set; }
        public string UV固化行程UV { get; set; }
        public string UV固化時間UVCureTime { get; set; }
        public string UV固化初始能量InitialEnergy { get; set; }
        public string UV固化最終能量FinalEnergy { get; set; }

        public string 固化外觀CuredColor { get; set; }
        public string 固化外觀CuredClarity { get; set; }
        public string 固化外觀AppearanceAppearance { get; set; }
        public string 固化外觀AppearanceDryness { get; set; }
        public string 固化外觀AppearanceDrynessDate { get; set; }
        public string 固化外觀AppearanceDrynessRemark { get; set; }

        public string 固化外觀Appearance_Bubble { get; set; }
        public string 固化外觀Appearance_Crack { get; set; }
        public string 固化外觀CuredFluidity { get; set; }
        //------
        public string 硬度Shore { get; set; }
        public string 硬度Pensil { get; set; }
        public List<硬度欄位> 硬度Hardness { get; set; }
        //------
        public string 折射率RI { get; set; }
        public string 收縮率Shrinakge { get; set; }

        public string 吸水率Testmothod { get; set; }
        public string 吸水率WA { get; set; }
        public List<吸水率欄位> 吸水率 { get; set; }

        //public string 抗張強度Tensile { get; set; }
        //public string 抗張強度_測試溫度Tempeature { get; set; }
        //public string 拉伸率Elongation { get; set; }
        //public string 拉伸率_測試溫度Tempeature { get; set; }
        public List<抗張強度欄位> 抗張強度 { get; set; }

        //public string 抗撕裂強度Tear { get; set; }
        //public string 抗撕裂強度_測試溫度Tempeature { get; set; }

        public List<抗撕裂強度欄位> 抗撕裂強度 { get; set; }

        //public string 抗壓強度Compression { get; set; }
        //public string 抗壓強度_測試溫度Tempeature { get; set; }
        public List<抗壓強度欄位> 抗壓強度 { get; set; }

        //public string 抗彎曲強度Flexture { get; set; }
        //public string 抗彎曲強度_測試溫度Tempeature { get; set; }
        public List<抗彎曲強度欄位> 抗彎曲強度 { get; set; }

        public string 壓縮回彈率Recovery { get; set; }
        public string 壓縮回彈率_施力Load { get; set; }
        public string 壓縮回彈率_測試溫度Tempeature { get; set; }
        public string 壓縮回彈率_測試時間Time { get; set; }
        public string 壓縮回彈率_測試日期 { get; set; }

        public List<剪切接著強度欄位> 剪切接著強度 { get; set; }
        //public string 剪切接著強度Lapshear { get; set; }
        //public string 剪切接著強度_測試溫度Tempeature { get; set; }
        //public string 剪切測試基材 { get; set; }

        //public string 剝離接著強度Peel { get; set; }
        //public string 剝離接著強度Peel_測試溫度Tempeature { get; set; }
        //public string 剝離接著測試基材 { get; set; }
        public List<剝離接著強度欄位> 剝離接著強度 { get; set; }

        //public string 接著測試Adhesive { get; set; }
        //public string 接著測試基材 { get; set; }
        public List<接著測試欄位> 接著測試 { get; set; }
        //public string 百格接著測試100cuts { get; set; }
        //public string 百格接著測試_測試溫度Tempeature { get; set; }
        //public string 百格接著測試基材 { get; set; }
        public List<百格接著測試欄位> 百格接著測試 { get; set; }

        //public string 導熱率TC_測試日期 { get; set; }
        //public string 導熱率TCItem { get; set; }
        //public string 導熱率Probe { get; set; }
        //public string 導熱率K { get; set; }
        //public string 導熱率rho { get; set; }
        //public string 導熱率Temp { get; set; }
        public List<導熱率欄位> 導熱率 { get; set; }
        //-----------
        public string 熱變形溫度HDT_測試日期 { get; set; }
        public string 熱變形溫度HDT { get; set; }

        public string 反應熱DSC_測試日期 { get; set; }
        public string 反應熱DSC { get; set; }
        //public string 反應熱DSC結果 { get; set; }
        public string 玻璃轉化溫度DSCTg { get; set; }
        public string 反應熱熔點Tm { get; set; }
        public string 反應熱結晶點Tc { get; set; }

        //public string 玻璃轉化溫度DSCTg結果 { get; set; }
        //---
        public string 玻璃轉化溫度TMATg_測試日期 { get; set; }
        public string 玻璃轉化溫度TMATg { get; set; }
        //public string 玻璃軟化溫度TMATg結果 { get; set; }
        public string 線性熱膨脹係數CLTE1 { get; set; }
        //public string 線性熱膨脹係數CLTE1結果 { get; set; }
        public string 線性熱膨脹係數CLTE2 { get; set; }
        //public string 線性熱膨脹係數CLTE2結果 { get; set; }
        public string 玻璃轉化溫度熔點Tm { get; set; }
        public string 玻璃轉化溫度結晶點Tc { get; set; }
        //----
        public string 耐衝擊測試IZOD_測試日期 { get; set; }
        public string 耐衝擊測試IZOD { get; set; }
        //public string 球壓測試BPT { get; set; }
        //public string 球壓測試BPT_測試溫度Tempeature { get; set; }
        public List<球壓測試欄位> 球壓測試 { get; set; }
        //-------------------------------
        public string 介電強度DS { get; set; }
        public string 介電強度DS_測試日期 { get; set; }
        public string 體積阻抗VR { get; set; }
        public string 體積阻抗VR_測試日期 { get; set; }
        public string 體積阻抗VR次方 { get; set; }
        public string 表面阻抗SR_測試日期 { get; set; }
        public string 表面阻抗SR { get; set; }
        public string 表面阻抗SR次方 { get; set; }
        //-------------------------------
        public string DMA_測試日期 { get; set; }
        public string DMA_玻璃轉化溫度 { get; set; }
        public string DMA_熔點 { get; set; }
        public string DMA_結晶點 { get; set; }
        public string DMA_楊氏模量 { get; set; }
        public string DMA_楊氏模量單位 { get; set; }
        public string DMA_測試結果 { get; set; }
        //-------------------------------
        public string TGA_測試日期 { get; set; }
        public string TGA_測試溫度起 { get; set; }
        public string TGA_測試溫度迄 { get; set; }
        public string TGA_升溫速度 { get; set; }
        public string TGA_熱重損失 { get; set; }
        public string TGA_結果 { get; set; }
        //-------------------------------
        //public string 絕緣阻抗_測試日期 { get; set; }
        //public string 絕緣阻抗_測試電壓起 { get; set; }
        //public string 絕緣阻抗_測試電壓迄 { get; set; }
        //public string 絕緣阻抗_測試阻抗 { get; set; }
        //public string 絕緣阻抗_測試阻抗單位 { get; set; }
        //public string 絕緣阻抗_IR { get; set; }
        public List<絕緣阻抗欄位> 絕緣阻抗 { get; set; }
        //-------------------------------
        public string D495電弧阻抗_測試日期 { get; set; }
        public string D495電弧阻抗_導電通路時間 { get; set; }
        public string D495電弧阻抗_等級Class { get; set; }

        public List<介電常數與逸散因子欄位> 介電常數與逸散因子 { get; set; }
        //-------------------------------
        //public string UL測試_燃燒時間ULTest_BurnningTime { get; set; }
        //public string UL測試_厚度ULTest_Thickness { get; set; }
        //public string UL測試_等級ULTest_Level { get; set; }

        public string UL耐燃測試V_測試日期 { get; set; }
        public string UL耐燃測試V_測試厚度 { get; set; }
        public string UL耐燃測試V_第一次燃燒秒數 { get; set; }
        public string UL耐燃測試V_第二次燃燒秒數 { get; set; }
        public string UL耐燃測試V_耐燃等級 { get; set; }
        //-------------------------------
        public string UL耐燃測試HB_測試日期 { get; set; }
        public string UL耐燃測試HB_測試厚度 { get; set; }
        public string UL耐燃測試HB_燃燒速率 { get; set; }
        public string UL耐燃測試HB_HB等級 { get; set; }
        //-------------------------------
        public string HWI_測試日期 { get; set; }
        public string HWI_測試厚度 { get; set; }
        public string HWI_燃燒秒數 { get; set; }
        public string HWI_等級 { get; set; }
        //-------------------------------
        public string HAI_測試日期 { get; set; }
        public string HAI_測試厚度 { get; set; }
        public string HAI_測試數量 { get; set; }
        public string HAI_等級 { get; set; }
        //-------------------------------
        public string HVTR_測試日期 { get; set; }
        public string HVTR_測試厚度 { get; set; }
        public string HVTR_測試速率 { get; set; }
        public string HVTR_等級 { get; set; }
        //-------------------------------
        public string CTI_測試日期 { get; set; }
        public string CTI_測試厚度 { get; set; }
        public string CTI_燃燒電壓 { get; set; }
        public string CTI_等級 { get; set; }
        //-------------------------------
        public string 灼熱絲測試_測試日期 { get; set; }
        public string 灼熱絲測試_測試厚度 { get; set; }
        public string 灼熱絲測試_GWFI起燃溫度 { get; set; }
        public string 灼熱絲測試_GWIT起燃溫度 { get; set; }
        public string 灼熱絲測試_GWT起燃溫度 { get; set; }
        //-------------------------------

        public string 高溫高濕HTHH { get; set; }//溫度
        public string 高溫高濕HTHH_RH { get; set; }
        public string 高溫高濕HTHH結果 { get; set; }
        public string 高溫高濕HTHH_測試時間Days { get; set; }
        public string 高溫高濕HTHH_測試時間Time { get; set; }
        public string 高溫高濕HTHH_測試日期 { get; set; }
        //------
        public string 冷熱衝擊TS { get; set; }
        public string 冷熱衝擊TS結果 { get; set; }
        public string 冷熱衝擊TS_測試循環次數Cycle { get; set; }
        public string 冷熱衝擊TS_測試日期 { get; set; }

        public string 冷熱衝擊TS_LowHighStep { get; set; }

        //原LowTemp加入時間不固定為1hr，改為”時”和”分”,原來變數改存溫度
        public string 冷熱衝擊TS_LowTemp1hr { get; set; }
        public string 冷熱衝擊TS_LowTemp_hr { get; set; }
        public string 冷熱衝擊TS_LowTemp_min { get; set; }

        public string 冷熱衝擊TS_RT_min { get; set; }

        public string 冷熱衝擊TS_HighTemp1hr { get; set; }
        public string 冷熱衝擊TS_HighTemp_hr { get; set; }
        public string 冷熱衝擊TS_HighTemp_min { get; set; }

        //Others增加符號類別儲存，因低溫不一定會是零下的溫度,舊的[冷熱衝擊TS_Other]保留，新增不同對應，舊轉新需撰寫對應方法
        public string 冷熱衝擊TS_Other { get; set; }

        public string 冷熱衝擊TS_OtherTempNegative { get; set; }//低溫符號儲存
        public string 冷熱衝擊TS_OtherTempLowTemp { get; set; }
        public string 冷熱衝擊TS_OtherTempLowTime { get; set; }

        public string 冷熱衝擊TS_OtherTempPostive { get; set; }//高溫符號儲存
        public string 冷熱衝擊TS_OtherTempHighTemp { get; set; }
        public string 冷熱衝擊TS_OtherTempHighTime { get; set; }
        //-------------------------------
        public string 高溫測試_測試日期 { get; set; }
        public string 高溫測試_Temp { get; set; }
        public string 高溫測試_Days { get; set; }
        public string 高溫測試_Time { get; set; }//###.# hrs
        public string 高溫測試_測試結果 { get; set; }
        //-------------------------------
        public string 低溫測試_測試日期 { get; set; }
        public string 低溫測試_Temp { get; set; }
        public string 低溫測試_Days { get; set; }
        public string 低溫測試_Time { get; set; }//###.# hrs
        public string 低溫測試_測試結果 { get; set; }
        //-------------------------------
        public string 加嚴高濕測試_測試日期 { get; set; }
        public string 加嚴高濕測試_RH { get; set; }
        public string 加嚴高濕測試_HighTemp { get; set; }
        public string 加嚴高濕測試HighTemp_Days { get; set; }
        public string 加嚴高濕測試HighTemp_Time { get; set; }//###.# hrs

        public string 加嚴高濕測試_LowTemp { get; set; }
        public string 加嚴高濕測試LowTemp_Days { get; set; }
        public string 加嚴高濕測試LowTemp_Time { get; set; }//###.# hrs

        public string 加嚴高濕測試Cycles { get; set; }
        public string 加嚴高濕測試_測試結果 { get; set; }
        //-------------------------------
        public string 耐黃變測試Yellowing { get; set; }
        public string 耐黃變_測試日期 { get; set; }
        public string 耐黃變_測試溫度 { get; set; }
        public string 耐黃變_Days { get; set; }
        public string 耐黃變_曝曬時間 { get; set; }//###.# hrs
        public string 耐黃變_色差級數起 { get; set; }
        public string 耐黃變_色差級數迄 { get; set; }
        public string 耐黃變_測試結果 { get; set; }
        //-------------------------------
        public string UV測試_測試日期 { get; set; }
        public string UV測試_UV燈源 { get; set; }
        public string UV測試_測試溫度 { get; set; }
        public string UV測試_測試濕度 { get; set; }
        public string UV測試_測試能量 { get; set; }
        public string UV測試_曝光Days { get; set; }
        public string UV測試_曝光時間 { get; set; }//###.# hrs
        public string UV測試_不曝光Days { get; set; }
        public string UV測試_不曝光時間 { get; set; }//###.# hrs
        public string UV測試_循環次數 { get; set; }
        public string UV測試_測試結果 { get; set; }
        //-------------------------------
        public List<耐化性欄位> 耐化性 { get; set; }
        public string 耐化性_測試結果 { get; set; }
        //-------------------------------
        public List<IP欄位> IP { get; set; }
        public string IP_測試結果 { get; set; }
        //-------------------------------

        public string 耐鹽水測試SaltWater { get; set; }
        //public string 耐鹽水測試SaltWater結果 { get; set; }
        public string 耐鹽水測試Option { get; set; }
        public string 耐鹽水測試SaltTemp { get; set; }
        public string 耐鹽水測試SaltDays { get; set; }
        public string 耐鹽水測試SaltTime { get; set; }
        public string 耐鹽水測試SaltWaterResults { get; set; }
        public string 耐鹽水測試SaltWater_測試日期 { get; set; }
        //--------------
        public string 遠紅外線分析IR { get; set; }

        public string 液相層析儀HPLC { get; set; }

        public string 液相層析儀GPC { get; set; }

        //暫時沒用到，保留
        public string Comment { get; set; }
    }

    public class 黏度欄位
    {
        public int 序號 { get; set; }
        public string 黏度 { get; set; }
        public string 轉速 { get; set; }
        public string TI值 { get; set; }
        public string 轉子 { get; set; }
        public string 溫度 { get; set; }
        public string 日期 { get; set; }
    }

    public class 固化行程欄位
    {
        public int 序號 { get; set; }
        public string 方法 { get; set; }
        public string 溫度 { get; set; }
        public string 時間 { get; set; }
        public string 單位 { get; set; }
        //public string 固化行程 { get; set; }
        public string 測試日期 { get; set; }
    }

    public class 硬度欄位
    {
        public int 序號 { get; set; }
        public string 硬度計 { get; set; }
        public string 硬度 { get; set; }
        public string 測試位置 { get; set; }
        public string 測試溫度 { get; set; }
        public string 測試日期 { get; set; }
        public string 備註 { get; set; }
    }
    public class 吸水率欄位
    {
        public int 序號 { get; set; }
        public string 吸水率Testmothod { get; set; }
        public string 溫度 { get; set; }
        public string 時間 { get; set; }
        public string 單位 { get; set; }
        public string 吸水率WA { get; set; }
        public string 測試日期 { get; set; }
    }

    public class 抗張強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 強度 { get; set; }
        public string 拉伸率 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 抗撕裂強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 抗壓強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 抗彎曲強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 剪切接著強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 基材 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 剝離接著強度欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 基材 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 接著測試欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 基材 { get; set; }
        public string 接著測試 { get; set; }

    }
    public class 百格接著測試欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 基材 { get; set; }
        public string 百格接著測試 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 導熱率欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }

        public string 導熱率 { get; set; }
        public string 熱阻率 { get; set; }
        public string 溫度 { get; set; }
        public string 探針 { get; set; }
        public string 項目 { get; set; }

        public string 備註 { get; set; }
    }
    public class 球壓測試欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 強度 { get; set; }
        public string 溫度 { get; set; }
    }
    public class 絕緣阻抗欄位
    {
        public int 序號 { get; set; }

        public string 絕緣阻抗 { get; set; }
        public string 測試阻抗 { get; set; }
        public string 阻抗單位 { get; set; }
        public string 測試電壓 { get; set; }
        public string 測試日期 { get; set; }

    }

    public class 介電常數與逸散因子欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 測試溫度 { get; set; }
        public string 測試頻率 { get; set; }
        public string 頻率單位 { get; set; }
        public string 介電常數 { get; set; }
        public string 逸散因子 { get; set; }
    }
    public class 耐化性欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 測試溶劑 { get; set; }
        public string 測試溫度 { get; set; }
        public string 測試Days { get; set; }
        public string 測試時間 { get; set; }
        public string 測試結果 { get; set; }
    }
    public class IP欄位
    {
        public int 序號 { get; set; }
        public string 測試日期 { get; set; }
        public string 基材 { get; set; }
        public string 等級 { get; set; }
        public string 測試結果 { get; set; }
        public string 測試Days { get; set; }
        public string 測試時間 { get; set; }

    }
    //------------------------------------
    //對應數字欄位-只在搜尋判斷大於小於不同欄位選項使用

    public class 黏度欄位FLOAT
    {
        public string 黏度 { get; set; }
        //public string 轉速 { get; set; }
        //public string TI值 { get; set; }
        //public string 溫度 { get; set; }
    }

    public class 固化行程欄位FLOAT
    {
        //public string 方法 { get; set; }
        public string 溫度 { get; set; }
        public string 時間 { get; set; }
    }

    public class 硬度欄位FLOAT
    {
        public string 硬度 { get; set; }
        //public string 測試溫度 { get; set; }
    }
    public class 吸水率欄位FLOAT
    {
        //public string 溫度 { get; set; }
        //public string 時間 { get; set; }
        public string 吸水率WA { get; set; }
    }

    public class 抗張強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 拉伸率 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 抗撕裂強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 抗壓強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 抗彎曲強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 剪切接著強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 剝離接著強度欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 接著測試欄位FLOAT
    {

    }
    public class 百格接著測試欄位FLOAT
    {
        public string 百格接著測試 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 導熱率欄位FLOAT
    {
        public string 導熱率 { get; set; }
        //public string 熱阻率 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 球壓測試欄位FLOAT
    {
        public string 強度 { get; set; }
        //public string 溫度 { get; set; }
    }
    public class 絕緣阻抗欄位FLOAT
    {
        public string 絕緣阻抗 { get; set; }
        //public string 測試阻抗 { get; set; }
    }

    public class 介電常數與逸散因子欄位FLOAT
    {
        //public string 測試溫度 { get; set; }
        //public string 測試頻率 { get; set; }
        public string 介電常數 { get; set; }
        //public string 逸散因子 { get; set; }
    }
    public class 耐化性欄位FLOAT
    {
        public string 測試溫度 { get; set; }
        //public string 測試Days { get; set; }
        //public string 測試時間 { get; set; }
    }
    public class IP欄位FLOAT
    {
        public string 等級 { get; set; }
        //public string 測試Days { get; set; }
        //public string 測試時間 { get; set; }
    }

}
