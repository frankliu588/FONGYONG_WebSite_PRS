using System;
using System.Collections.Generic;
//using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PCOController;
using System.Data;
using System.Text;
using System.Data.SqlClient;
using System.IO;
using NPOI.HSSF.UserModel;
using NPOI.SS.UserModel;
using NPOI.SS.Util;
using NPOI.HSSF.Util;
using NPOI.HPSF;
using NPOI.POIFS.FileSystem;
using PRSDataFactory;
using System.Linq;
using Controller;
using Microsoft.Ajax.Utilities;
using NPOI.SS.Formula.Functions;
using System.Security.Cryptography;
using System.Net;
using System.Xml.Linq;
using Newtonsoft.Json;
using Org.BouncyCastle.Asn1.Pkcs;
using Newtonsoft.Json.Linq;
using System.Globalization;
using System.Web.UI.HtmlControls;


//目前此頁沒使用，已經整併到data_input內

public partial class PRS_RDTestAnalysisResult_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "RD測試/分析結果編輯";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    private string glMainType = "";
    //string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        //cp = (CustomPrincipal)Context.User;
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            init_component();
            LoadData();
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
                    //GetGridViewData(10, ucPager.PageIndex);
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "DSourceChange", "", true);
            }
        }

        SetCheckBoxListStyle(chk固化外觀Color);
        SetCheckBoxListStyle(chk固化外觀Appearance);
        SetCheckBoxListStyle(chk固化外觀Dryness);
        SetCheckBoxListStyle(chk固化外觀Appearance_Bubble);
        SetCheckBoxListStyle(chk固化外觀Appearance_Crack);

        Session["CodeIDX"] = 程式編號;
    }
    #endregion

    #region 設定初始項目
    private void init_component()
    {
        ddl主類別.Items.Clear();
        Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));

        Dictionary<string, string> dic實驗編號 = RD製程實驗紀錄表Controller.SelectListBy實驗編號();
        ddl實驗編號.DataSource = dic實驗編號;
        ddl實驗編號.DataValueField = "Key";
        ddl實驗編號.DataTextField = "Value";
        ddl實驗編號.DataBind();
        ddl實驗編號.Items.Insert(0, new ListItem("請選擇", ""));

        var voclist = 測試條件選項Controller.SelectListBy測試項目("VOC");
        var vocdic = voclist.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl揮發份VOC.DataSource = vocdic;
        ddl揮發份VOC.DataValueField = "Key";
        ddl揮發份VOC.DataTextField = "Value";
        ddl揮發份VOC.DataBind();

        var 擠出率list = 測試條件選項Controller.SelectListBy測試項目("擠出率");
        var 擠出率dic = 擠出率list.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl擠出率Extrusion.DataSource = 擠出率dic;
        ddl擠出率Extrusion.DataValueField = "Key";
        ddl擠出率Extrusion.DataTextField = "Value";
        ddl擠出率Extrusion.DataBind();

        var 儲存性list = 測試條件選項Controller.SelectListBy測試項目("儲存性");
        var 儲存性dic = 儲存性list.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl儲存性觀察.DataSource = 儲存性dic;
        ddl儲存性觀察.DataValueField = "Key";
        ddl儲存性觀察.DataTextField = "Value";
        ddl儲存性觀察.DataBind();
        ddl儲存性觀察.Items.Insert(0, new ListItem("請選擇", ""));

        //var 主類別 = ddl主類別.SelectedValue;
        //glMainType = ddl主類別.SelectedValue;
        //if (!string.IsNullOrWhiteSpace(主類別))
        //{
        //    var 固化行程lst = 固化行程選項Controller.SelectListBy主類別(主類別).ToList();
        //    var 固化行程dic = 固化行程lst.ToDictionary(x => x.主鍵, x => x.固化條件.Trim());
        //    ddl固化行程Cure.DataSource = 固化行程dic;
        //    ddl固化行程Cure.DataValueField = "Key";
        //    ddl固化行程Cure.DataTextField = "Value";
        //    ddl固化行程Cure.DataBind();
        //    ddl固化行程Cure.Items.Insert(0, new ListItem("請選擇", ""));
        //}


        var 固化Colorlst = 固化結果Controller.SelectListBy外觀結果("Color").ToList();
        var 固化Colordic = 固化Colorlst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
        chk固化外觀Color.DataSource = 固化Colordic;
        chk固化外觀Color.DataValueField = "Key";
        chk固化外觀Color.DataTextField = "Value";
        chk固化外觀Color.DataBind();
        //ddl固化外觀Color.Items.Insert(0, new ListItem("請選擇", ""));

        var 固化Appearancelst = 固化結果Controller.SelectListBy外觀結果("Appearance").ToList();
        var 固化Appearancedic = 固化Appearancelst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
        chk固化外觀Appearance.DataSource = 固化Appearancedic;
        chk固化外觀Appearance.DataValueField = "Key";
        chk固化外觀Appearance.DataTextField = "Value";
        chk固化外觀Appearance.DataBind();
        //ddl固化外觀Appearance.Items.Insert(0, new ListItem("請選擇", ""));

        var 固化Drynesslst = 固化結果Controller.SelectListBy外觀結果("Dryness").ToList();
        var 固化Drynessdic = 固化Drynesslst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
        chk固化外觀Dryness.DataSource = 固化Drynessdic;
        chk固化外觀Dryness.DataValueField = "Key";
        chk固化外觀Dryness.DataTextField = "Value";
        chk固化外觀Dryness.DataBind();
        //ddl固化外觀Dryness.Items.Insert(0, new ListItem("請選擇", ""));

        var Bubbleslst = 固化結果Controller.SelectListBy外觀結果("Bubbles").ToList();
        var Bubblesdic = Bubbleslst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
        chk固化外觀Appearance_Bubble.DataSource = Bubblesdic;
        chk固化外觀Appearance_Bubble.DataValueField = "Key";
        chk固化外觀Appearance_Bubble.DataTextField = "Value";
        chk固化外觀Appearance_Bubble.DataBind();

        var Crackslst = 固化結果Controller.SelectListBy外觀結果("Cracks").ToList();
        var Cracksdic = Crackslst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
        chk固化外觀Appearance_Crack.DataSource = Cracksdic;
        chk固化外觀Appearance_Crack.DataValueField = "Key";
        chk固化外觀Appearance_Crack.DataTextField = "Value";
        chk固化外觀Appearance_Crack.DataBind();

        //------------
        var 吸水率lst = 測試條件選項Controller.SelectListBy測試項目("吸水率").ToList();
        var 吸水率dic = 吸水率lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl吸水率.DataSource = 吸水率dic;
        ddl吸水率.DataValueField = "Key";
        ddl吸水率.DataTextField = "Value";
        ddl吸水率.DataBind();
        ddl吸水率.Items.Insert(0, new ListItem("請選擇", ""));
        //------------
        var 冷熱衝擊lst = 測試條件選項Controller.SelectListBy測試項目("冷熱衝擊").ToList();
        var 冷熱衝擊dic = 冷熱衝擊lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl冷熱衝擊TS.DataSource = 冷熱衝擊dic;
        ddl冷熱衝擊TS.DataValueField = "Key";
        ddl冷熱衝擊TS.DataTextField = "Value";
        ddl冷熱衝擊TS.DataBind();
        ddl冷熱衝擊TS.Items.Insert(0, new ListItem("請選擇", ""));
        //------------
        var 耐黃變lst = 測試條件選項Controller.SelectListBy測試項目("耐黃變").ToList();
        var 耐黃變dic = 耐黃變lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
        ddl耐黃變測試.DataSource = 耐黃變dic;
        ddl耐黃變測試.DataValueField = "Key";
        ddl耐黃變測試.DataTextField = "Value";
        ddl耐黃變測試.DataBind();
        ddl耐黃變測試.Items.Insert(0, new ListItem("請選擇", ""));
    }
    //依DB權限設定畫面欄位顯示
    private void 畫面欄位依類別判斷(string 主類別, string 次類別)
    {
        string CodeType = 類別對應(主類別, 次類別);
        if (!string.IsNullOrWhiteSpace(CodeType))
        {
            Dictionary<int, string> dic = RD測試分析項目表Controller.SelectTypeListBy類別(CodeType);
            List<HtmlGenericControl> hgc = GetAllhgc();

            for (int i = 0; i < hgc.Count; i++)
            {
                HtmlGenericControl control = hgc[i];
                string component_status = string.Empty;
                if (!dic.TryGetValue(i + 1, out component_status))
                {
                    component_status = string.Empty;
                }
                //for test all OK
                //control.Visible = true;
                control.Visible = component_status == "1" ? true : false;
            }
        }
    }

    private string 類別對應(string 主類別, string 子類別)
    {
        string TypeCode = string.Empty;
        switch (主類別)
        {
            case "Epoxy": TypeCode = "E"; break;
            case "Silicone": TypeCode = 子類別; break;
            case "PU": TypeCode = "PU"; break;
            case "UV": TypeCode = "UV"; break;
            case "Other": TypeCode = "O"; break;
            default: break;
        }
        return TypeCode;
    }

    private List<HtmlGenericControl> GetAllhgc()
    {
        HtmlGenericControl[] hgclist =
                { Area溫度RT ,Area濕度RH ,Area外觀Appearance ,Area顏色Color ,Area黏度TooHigh ,Area黏度TooLow ,Area黏度Rotor ,Area黏度rpm ,Area黏度Viscosity ,Area混合比例EH
                ,Area混合比例EU ,Area混合比例AB ,Area混合比例ABC ,Area混合黏度Rotor ,Area混合黏度rpm ,Area混合黏度Viscosity ,Area針入度Penetration ,Area比重Density ,Area混合比重MixDensity ,Area操作時間PotLife
                ,Area結皮時間SkinTime ,Area表乾時間薄TackFreeTimeThin ,Area表乾時間厚TackFreeTimeThick ,Area揮發份VOC ,Area擠出率Extrusion ,Area離油測試Bleed ,Area油擴散OilDiffusion ,Area油擴散Time ,Area滴落溫度DropPoint ,Area儲存性觀察Stability
                ,Area固化行程Cure ,Area硬化時間HardenTime ,Area固化時間CuredTime ,AreaUV固化行程UV ,AreaUV固化時間UVCureTime ,Area固化初始能量InitialEnergy ,Area固化結束能量FinalEnergy ,Area固化外觀Color ,Area固化外觀Appearance ,Area固化外觀Dryness
                ,Area硬度HardnessShore ,Area硬度HardnessPensil ,Area折射率RI ,Area收縮率Shrinakge ,Area吸水率Testmethod ,Area吸水率WaterAbsorption ,Area抗張強度Tensile ,Area抗張強度測試溫度Tempeature ,Area拉伸率Elongation ,Area拉伸率測試溫度Tempeature

                ,Area抗撕裂強度Tear ,Area抗撕裂強度測試溫度Tempeature ,Area抗壓強度Compression ,Area抗壓強度測試溫度Tempeature ,Area抗彎曲強度Flexture ,Area抗彎曲強度測試溫度Tempeature ,Area壓縮回彈率Recovery ,Area壓縮回彈率施力Load ,Area壓縮回彈率測試溫度Tempeature ,Area壓縮回彈率測試時間Time
                ,Area剪切接著強度Lapshear ,Area剪切接著強度測試溫度Tempeature ,Area剝離接著強度Peel ,Area剝離接著強度測試溫度Tempeature ,Area接著測試Adhesive ,Area百格接著測試100cuts ,Area百格接著測試測試溫度Tempeature ,Area導熱率TCItem ,Area導熱率Probe ,Area導熱率K
                ,Area導熱率rho ,Area導熱率Temp ,Area熱變形溫度HDT ,Area反應熱DSC ,Area玻璃軟化溫度DSCTg ,Area玻璃軟化溫度TMSTg ,Area線性熱膨脹係數CLTE1 ,Area線性熱膨脹係數CLTE2 ,Area耐衝擊測試IZOD ,Area球壓測試BPT
                ,Area球壓測試測試溫度Tempeature ,Area介電強度DS ,Area體積阻抗VR ,AreaUL測試燃燒時間ULTestBurnningTime ,AreaUL測試厚度ULTestThickness ,AreaUL測試等級ULTestLevel ,Area高溫高濕HTHH ,Area高溫高濕測試時間Time ,Area冷熱衝擊TS ,Area測試循環次數Cycle
                ,Area耐黃變測試Yellowing ,Area耐鹽水測試 ,Area耐鹽水測試選項 ,Area耐鹽水測試溫度SaltTemp ,Area耐鹽水測試時間SaltTime ,Area耐鹽水測試結果SaltWaterResults ,Area遠紅外線分析IR ,Area液相層析儀HPLC ,Area液相層析儀GPC
        };
        return hgclist.ToList();
    }

    private void Load固化行程選項(string 主類別)
    {
        if (string.IsNullOrWhiteSpace(主類別)) return;
        if (主類別 != "UV")
        {
            var 固化行程lst = 固化行程選項Controller.SelectListBy主類別(主類別).ToList();
            var 固化行程dic = 固化行程lst.ToDictionary(x => x.主鍵, x => x.固化條件.Trim());
            ddl固化行程Cure.DataSource = 固化行程dic;
            ddl固化行程Cure.DataValueField = "Key";
            ddl固化行程Cure.DataTextField = "Value";
            ddl固化行程Cure.DataBind();
            ddl固化行程Cure.Items.Insert(0, new ListItem("請選擇", ""));
        }
        else
        {
            var 固化行程UVlst = 固化行程選項Controller.SelectListBy主類別("UV").ToList();
            var 固化行程UVdic = 固化行程UVlst.ToDictionary(x => x.主鍵, x => x.固化條件.Trim());
            ddlUV固化行程.DataSource = 固化行程UVdic;
            ddlUV固化行程.DataValueField = "Key";
            ddlUV固化行程.DataTextField = "Value";
            ddlUV固化行程.DataBind();
            ddlUV固化行程.Items.Insert(0, new ListItem("請選擇", ""));
        }
    }
    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            int oid = Convert.ToInt32(Request.QueryString["oid"]);
            if (oid == 0) return;

            RD測試分析結果紀錄表 data = RD測試分析結果紀錄表Controller.Get(oid);
            if (data != null)
            {
                var 製程實驗data = RD製程實驗紀錄表Controller.Get(data.實驗記錄表主鍵 ?? 0);
                if (製程實驗data != null)
                {
                    txt實驗日期.Text = data.日期.HasValue ? data.日期.Value.ToString("yyyy/MM/dd") : "";
                    txt溫度.Text = data.溫度;
                    txt濕度.Text = data.濕度;
                    ddl主類別.SelectedValue = 製程實驗data.主類別;
                    List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(製程實驗data.主類別).Select(x => x.次類別).ToList();
                    if (dicGlueSub != null)
                    {
                        ddl次類別.DataSource = dicGlueSub;
                        ddl次類別.DataBind();
                    }
                    ddl次類別.Items.Insert(0, new ListItem("請選擇", ""));
                    ddl次類別.SelectedValue = 製程實驗data.次類別;

                    ddl實驗編號.SelectedItem.Text = 製程實驗data.實驗編號;

                    //string 實驗步驟 = data.實驗步驟;
                }
                //-----------------
                畫面欄位依類別判斷(ddl主類別.SelectedValue, ddl次類別.SelectedValue);
                Load固化行程選項(ddl主類別.SelectedValue);
                //----------------
                string 測試分析結果 = data.測試分析結果;
                if (!string.IsNullOrWhiteSpace(測試分析結果))
                {
                    ResultData rd = JsonConvert.DeserializeObject<ResultData>(測試分析結果);

                    SetInputData(rd);
                }
            }
        }
    }

    //private void SetDefault()
    //{
    //    #region TEST1
    //    txt溫度RT.Text = "18.5";
    //    txt濕度RH.Text = "23";
    //    ddl外觀.SelectedValue = "Paste";
    //    txt顏色.Text = "yellow";
    //    txt黏度High.Text = "86";
    //    txt黏度Low.Text = "49";
    //    ddl黏度Rotor.SelectedValue = "S62";

    //    ddl黏度rpm.SelectedValue = "12";
    //    txt黏度Viscosity.Text = "1268";

    //    txt混合比例EH.Text = "100:15";
    //    txt混合比例EU.Text = "1:1";
    //    txt混合比例AB.Text = "10:1";
    //    txt混合比例ABC.Text = "8:2:1";

    //    ddl混合黏度Rotor.SelectedValue = "S63";
    //    ddlRotorrpm.SelectedValue = "6";
    //    txt混合黏度Viscosity.Text = "900";

    //    txt針入度Penetration.Text = "89.2";
    //    txt比重Density.Text = "99";
    //    txt混合比重MixDensity.Text = "69";

    //    txt操作時間PotLife.Text = "1200";
    //    ddl操作時間PotLife.SelectedValue = "min";

    //    txt結皮時間SkinTime.Text = "3";
    //    ddl結皮時間SkinTime.SelectedValue = "hr";

    //    txt表乾時間薄.Text = "80";
    //    ddl表乾時間薄.SelectedValue = "min";

    //    txt表乾時間厚.Text = "1";
    //    ddl表乾時間厚.SelectedValue = "hr";

    //    ddl揮發份VOC.SelectedValue = "6";

    //    txt揮發份VOC_01.Text = "60";
    //    txt揮發份VOC_02.Text = "1";
    //    ddl揮發份VOC_01.SelectedValue = "hr";

    //    txt揮發份VOC_03.Text = "50";
    //    txt揮發份VOC_04.Text = "30";
    //    ddl揮發份VOC_02.SelectedValue = "min";

    //    txt揮發份VOC_05.Text = "30";
    //    txt揮發份VOC_06.Text = "1";
    //    ddl揮發份VOC_03.SelectedValue = "hr";

    //    //ddl擠出率Extrusion.SelectedItem.Text = "Others";
    //    txt擠出率_O1.Text = "1";
    //    txt擠出率_O2.Text = "20";

    //    txt離油測試.Text = "100";
    //    txt油擴散OilDiffusion.Text = "56.2";
    //    txt油擴散Time.Text = "2";
    //    txt滴落溫度.Text = "66";

    //    txt硬度Shore.Text = "1";
    //    ddl硬度Shore.SelectedValue = "Shore A";
    //    txt硬度Pensil.Text = "3";
    //    ddl硬度Pensil.SelectedValue = "H";

    //    txt折射率RI.Text = "1";
    //    txt收縮率Shrinakge.Text = "12.3";

    //    ddl吸水率.SelectedValue = "12";
    //    txt吸水率_01.Text = "50";
    //    txt吸水率_02.Text = "1";
    //    ddl吸水率_01.SelectedValue = "hrs";

    //    txt吸水率WA.Text = "67";
    //    #endregion

    //    #region TEST2
    //    ddl儲存性觀察.SelectedItem.Text = "分離 Separation";
    //    ddl分離Separation.SelectedValue = "Yes";
    //    ddlupperlayer.SelectedValue = "non-clear";
    //    ddl沉澱precipitation.SelectedValue = "soft";

    //    ddl固化行程Cure.SelectedValue = "5";
    //    txt固化行程Other_01.Text = "60";
    //    txt固化行程Other_02.Text = "1";
    //    ddl固化行程_01.SelectedValue = "hr";

    //    txt固化行程Other_03.Text = "50";
    //    txt固化行程Other_04.Text = "30";
    //    ddl固化行程_02.SelectedValue = "min";

    //    txt固化行程Other_05.Text = "30";
    //    txt固化行程Other_06.Text = "1";
    //    ddl固化行程_03.SelectedValue = "hr";

    //    txt硬化時間.Text = "300";
    //    ddl硬化時間.SelectedValue = "min";

    //    txt固化時間.Text = "3";
    //    ddl固化時間.SelectedValue = "hr";

    //    ddlUV固化行程.SelectedItem.Text = "Others";
    //    txt固化行程UVOther.Text = "UVUVUV";
    //    txtUV固化時間.Text = "20";

    //    txtUV固化初始能量.Text = "300";
    //    txtUV固化結束能量.Text = "500";

    //    chk固化外觀Color.Items[0].Selected = true;
    //    chk固化外觀Color.Items[3].Selected = true;
    //    chk固化外觀Color.Items[7].Selected = true;
    //    chk固化外觀Color.Items[9].Selected = true;
    //    txt固化外觀ColorOther.Text = "ColorOther";

    //    chk固化外觀Dryness.Items[0].Selected = true;
    //    chk固化外觀Dryness.Items[3].Selected = true;
    //    chk固化外觀Dryness.Items[7].Selected = true;
    //    chk固化外觀Dryness.Items[8].Selected = true;
    //    txt固化外觀DrynessOther.Text = "DrynessOther";

    //    chk固化外觀Appearance.Items[0].Selected = true;
    //    chk固化外觀Appearance.Items[3].Selected = true;
    //    chk固化外觀Appearance.Items[6].Selected = true;
    //    chk固化外觀Appearance.Items[7].Selected = true;
    //    chk固化外觀Appearance.Items[10].Selected = true;
    //    txt固化外觀AppearanceOther.Text = "AppearanceOther";

    //    chk固化外觀Appearance_Bubble.Items[0].Selected = true;
    //    chk固化外觀Appearance_Bubble.Items[3].Selected = true;
    //    chk固化外觀Appearance_Bubble.Items[7].Selected = true;
    //    chk固化外觀Appearance_Bubble.Items[9].Selected = true;
    //    txt固化外觀Appearance_BubbleOther.Text = "BubbleOther";

    //    chk固化外觀Appearance_Crack.Items[0].Selected = true;
    //    chk固化外觀Appearance_Crack.Items[3].Selected = true;
    //    chk固化外觀Appearance_Crack.Items[7].Selected = true;
    //    chk固化外觀Appearance_Crack.Items[9].Selected = true;
    //    txt固化外觀Appearance_CrackOther.Text = "CrackOther";
    //    #endregion

    //    #region TEST3
    //    txt抗張強度Tensile.Text = "2000";
    //    txt抗張強度_測試溫度.Text = "80";
    //    txt拉伸率Elongation.Text = "38";
    //    txt拉伸率_測試溫度.Text = "60";

    //    txt抗撕裂強度Tear.Text = "300";
    //    txt抗撕裂強度_測試溫度.Text = "80";
    //    txt抗壓強度Compression.Text = "400";
    //    txt抗壓強度_測試溫度.Text = "60";

    //    txt抗彎曲強度Flexture.Text = "500";
    //    txt抗彎曲強度_測試溫度.Text = "70";

    //    txt壓縮回彈率Recovery.Text = "120";
    //    txt施力Load.Text = "60";
    //    txt壓縮回彈率_測試溫度.Text = "70";
    //    txt壓縮回彈率_測試時間.Text = "1";

    //    ddl導熱率TC.SelectedValue = "B part";
    //    ddl導熱率Probe.SelectedValue = "SH-1";

    //    txt導熱率K.Text = "30";
    //    txt導熱率rho.Text = "100";

    //    txt導熱率Temp.Text = "22.3";
    //    txt熱變形溫度HDT.Text = "52.4";

    //    txt反應熱DSC.Text = "33.6";
    //    txt玻璃軟化溫度DSCTg.Text = "123.5";
    //    txt玻璃軟化溫度TMSTg.Text = "113.5";

    //    txt線性熱膨脹係數CLTE1.Text = "46.5";
    //    txt線性熱膨脹係數CLTE2.Text = "56.4";

    //    txt耐衝擊測試IZOD.Text = "400";

    //    txt球壓測試BPT.Text = "30";
    //    txt球壓測試_測試溫度.Text = "88";

    //    txt介電強度DS.Text = "130";
    //    txt體積阻抗VR.Text = "256";

    //    txtUL測試_燃燒時間.Text = "110";
    //    txtUL測試_厚度.Text = "9";
    //    ddlUL測試_等級.SelectedValue = "V2";

    //    txt高溫高濕HTHH.Text = "50";
    //    txt高溫高濕_測試時間.Text = "40";

    //    ddl冷熱衝擊TS.SelectedValue = "22";

    //    Setddl冷熱衝擊TS();
    //    ddl冷熱衝擊TSOption.SelectedValue = "2 step";
    //    txt測試循環次數Cycle.Text = "2";

    //    ddl耐黃變測試.SelectedItem.Text = "Others";
    //    txt耐黃變測試Other.Text = "耐黃變測試Other";

    //    txt耐鹽水測試.Text = "40";
    //    ddl耐鹽水測試.SelectedValue = "Dip";
    //    txt耐鹽水測試SaltTemp.Text = "35";
    //    txt耐鹽水測試SaltTime.Text = "2";
    //    txt耐鹽水測試Results.Text = "測試Results測試Results";

    //    txt遠紅外線分析.Text = "20";
    //    txt液相層析儀HPLC.Text = "30";
    //    txt液相層析儀GPC.Text = "20";
    //    #endregion

    //    txt剪切接著強度Lapshear.Text = "180";
    //    txt剪切接著強度_測試溫度.Text = "85";

    //    txt剝離接著強度Peel.Text = "90";
    //    txt剝離接著強度_測試溫度.Text = "78";

    //    ddl接著測試.SelectedValue = "○";

    //    txt百格接著測試.Text = "12";
    //    txt百格接著測試_測試溫度.Text = "88";
    //}

    #endregion

    #region 取得PostBack控制項
    private Control getPostBackControl()
    {
        Control control = null;
        //first we will check the "__EVENTTARGET" because if post back made by       the controls
        //which used "_doPostBack" function also available in Request.Form collection.
        string ctrlname = Page.Request.Params["__EVENTTARGET"];
        if (ctrlname != null && ctrlname != String.Empty)
        {
            control = Page.FindControl(ctrlname);
        }
        // if __EVENTTARGET is null, the control is a button type and we need to
        // iterate over the form collection to find it
        else
        {
            string ctrlStr = String.Empty;
            Control c = null;
            foreach (string ctl in Page.Request.Form)
            {
                //handle ImageButton they having an additional "quasi-property" in their Id which identifies
                //mouse x and y coordinates
                if (ctl.EndsWith(".x") || ctl.EndsWith(".y"))
                {
                    ctrlStr = ctl.Substring(0, ctl.Length - 2);
                    c = Page.FindControl(ctrlStr);
                }
                else
                {
                    c = Page.FindControl(ctl);
                }
                if (c is System.Web.UI.WebControls.Button ||
                         c is System.Web.UI.WebControls.ImageButton)
                {
                    control = c;
                    break;
                }
            }
        }
        if (control != null)
            return control;
        else
            return null;
    }

    //private void 判斷混合比例(string 主類別, string 次類別)
    //{
    //    Area混合比例EH.Visible = false;
    //    Area混合比例EU.Visible = false;
    //    Area混合比例AB.Visible = false;
    //    Area混合比例ABC.Visible = false;
    //    switch (主類別)
    //    {
    //        case "Epoxy": Area混合比例EH.Visible = true; break;
    //        case "Silicone":
    //            if (次類別 == "S2")
    //            {
    //                Area混合比例AB.Visible = true;
    //                Area混合比例ABC.Visible = true;
    //            }
    //            break;
    //        case "PU": Area混合比例EU.Visible = true; break;
    //        case "UV": break;
    //        case "Other": Area混合比例EH.Visible = true; ; break;
    //        default: break;
    //    }
    //}

    protected void ddl實驗編號_SelectedIndexChanged(object sender, EventArgs e)
    {
        //主次都更新
        string 實驗主鍵 = ddl實驗編號.SelectedValue;

        //ddl次類別.Items.Clear();
        if (!string.IsNullOrWhiteSpace(實驗主鍵))
        {
            RD製程實驗紀錄表 data = RD製程實驗紀錄表Controller.Get(Convert.ToInt32(實驗主鍵));

            ddl主類別.SelectedValue = data.主類別;

            List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(data.主類別).Select(x => x.次類別).ToList();
            if (dicGlueSub != null)
            {
                ddl次類別.DataSource = dicGlueSub;
                //ddl主類別.DataValueField = "Key";
                //ddl主類別.DataTextField = "Value";
                ddl次類別.DataBind();
            }
            ddl次類別.SelectedValue = data.次類別;

            畫面欄位依類別判斷(data.主類別, data.次類別);
            Load固化行程選項(data.主類別);
        }
        //ddl次類別.Items.Insert(0, new ListItem("請選擇", ""));
    }
    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 主類別data = ddl主類別.SelectedValue;
        ddl次類別.Items.Clear();
        if (!string.IsNullOrWhiteSpace(主類別data))
        {
            List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(主類別data).Select(x => x.次類別).ToList();
            if (dicGlueSub != null)
            {
                ddl次類別.DataSource = dicGlueSub;
                //ddl主類別.DataValueField = "Key";
                //ddl主類別.DataTextField = "Value";
                ddl次類別.DataBind();
            }
        }
        ddl次類別.Items.Insert(0, new ListItem("請選擇", ""));
    }
    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 次類別data = ddl次類別.SelectedValue;
        int oid = Convert.ToInt32(Request.QueryString["oid"]);
        //第一次新增才指定實驗編號，其他編輯就維持，且無法修改。
        if (oid == 0)
        {
            //取得各類別最新一碼實驗編號
            ddl實驗編號.SelectedValue = RD製程實驗紀錄表Controller.GetNewCustID(次類別data);
        }
    }

    protected void ddl冷熱衝擊TS_SelectedIndexChanged(object sender, EventArgs e)
    {
        Setddl冷熱衝擊TS();
    }

    private void Setddl冷熱衝擊TS()
    {
        string data = ddl冷熱衝擊TS.SelectedItem.Text;
        ddl冷熱衝擊TSOption.Visible = true;
        ddl冷熱衝擊TSOption.Items.Clear();
        txt冷熱衝擊TSOther.Visible = false;
        if (!string.IsNullOrWhiteSpace(data))
        {
            List<string> SubItem = new List<string>();

            switch (data)
            {
                case "Low-High Step":
                    SubItem.Add("1 step");
                    SubItem.Add("2 step");
                    break;
                case "Low Temp*1hr":
                    SubItem.Add("-50℃");
                    SubItem.Add("-40℃");
                    SubItem.Add("-30℃");
                    SubItem.Add("-20℃");
                    break;
                case "High Temp*1hr":
                    SubItem.Add("80℃");
                    SubItem.Add("100℃");
                    SubItem.Add("120℃");
                    SubItem.Add("130℃");
                    SubItem.Add("140℃");
                    SubItem.Add("150℃");
                    break;
                case "Others":
                    ddl冷熱衝擊TSOption.Visible = false;
                    txt冷熱衝擊TSOther.Visible = true;
                    break;
            }
            if (SubItem != null)
            {
                ddl冷熱衝擊TSOption.DataSource = SubItem;
                //ddl冷熱衝擊TSOption.DataValueField = "Key";
                //ddl冷熱衝擊TSOption.DataTextField = "Value";
                ddl冷熱衝擊TSOption.DataBind();
            }
        }
        //ddl冷熱衝擊TSOption.Items.Insert(0, new ListItem("請選擇", ""));
    }

    #endregion

    protected void Uploadfile_Click(object sender, EventArgs e)
    {
    }


    //protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    //{
    //    if (e.Row.RowType == DataControlRowType.DataRow)
    //    {
    //        if (!string.IsNullOrEmpty(e.Row.Cells[6].Text))//主鍵
    //        {
    //            Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

    //            編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_BaseMaterial_Edit.aspx?oid={0}'", e.Row.Cells[6].Text);


    //            HiddenField hf類型 = (HiddenField)e.Row.FindControl("hf類型");
    //            Label lbl = (Label)e.Row.FindControl("lbl類型");

    //            lbl.Text = hf類型.Value == "0" ? "基本材料" : "剪切測試基材";
    //        }


    //    }
    //}

    //protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
    //{
    //    if (e.Values["主鍵"] != null)
    //    {
    //        string ID = e.Values["主鍵"].ToString();
    //        if (!string.IsNullOrEmpty(ID))
    //        {
    //            //基材選項Controller.Del(Convert.ToInt32(ID));
    //            //GetGridViewData(PageSize, ucPager.PageIndex);
    //        }
    //    }
    //}

    //#region 取得頁數和綁定grid
    //protected void PagerChanged(object sender, EventArgs e)
    //{
    //    //PageSize = ucPager.PageSize;
    //    //GetGridViewData(PageSize, ucPager.PageIndex);
    //}
    //#endregion


    //protected void btnNewAdd_Click(object sender, EventArgs e)
    //{
    //    Response.Redirect("../Pages/PRS_BaseMaterial_Edit.aspx?oid=0");
    //}

    //#region 取得資料(GvgetData)
    //public void GetGridViewData(int pSize, int pIndex)
    //{
    //    //DataSet ds = 取得搜尋資料(pSize, pIndex);
    //    //var TotalCustDlist = 基材選項Controller.GetAll();

    //    //if (!string.IsNullOrWhiteSpace(ddl基材.SelectedValue))
    //    //{
    //    //    int 基材 = Convert.ToInt32(ddl基材.SelectedValue);
    //    //    TotalCustDlist = TotalCustDlist.Where(x => x.類型 == 基材);
    //    //}

    //    //if (!string.IsNullOrWhiteSpace(ddl材料.SelectedValue))
    //    //{
    //    //    string 材料 = ddl材料.SelectedValue;
    //    //    TotalCustDlist = TotalCustDlist.Where(x => x.材料.Contains(材料));
    //    //}

    //    ////CustDlist = CustDlist.Skip(ucPager.PageIndex * ucPager.PageSize).Take(ucPager.PageSize);
    //    //var CustDlist = TotalCustDlist.Skip(pIndex * pSize).Take(pSize);

    //    //GridView2.DataSource = CustDlist;
    //    //GridView2.DataBind();
    //    ////----------------------
    //    //int TotalColumns = TotalCustDlist.Count();
    //    //this.hidgvPageIndex.Value = Convert.ToString(pIndex);
    //    //docNo.Value = TotalColumns.ToString();
    //    //hidVirtualItemCount.Value = TotalColumns.ToString();

    //    //lit查詢總數.Text = TotalColumns.ToString();
    //    //ucPager.ItemTotal = TotalColumns;
    //    //ucPager.PageIndex = pIndex;
    //    //ucPager.LoadPager();
    //    //ucPager.Visible = true;

    //}
    //#endregion

    protected void btnSaveData_Click(object sender, EventArgs e)
    {
        try
        {
            儲存資料();
            //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert('資料儲存成功!')", "", true);
        }
        catch (Exception ce)
        {
            ShowMsg_DirectPage(ce.Message);
        }
        finally
        {
            ShowMsg_DirectPage("資料儲存成功!", "n");
        }
    }

    private void 儲存資料()
    {
        int ID = 0;
        string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
        if (!string.IsNullOrWhiteSpace(oid))
        {
            ID = Save測試分析結果(Convert.ToInt32(oid));
        }
    }
    private int Save測試分析結果(int oid)
    {
        try
        {
            RD測試分析結果紀錄表 Data = RD測試分析結果紀錄表Controller.Select(oid);
            RD測試分析結果紀錄表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new RD測試分析結果紀錄表();
                string record_id = ddl實驗編號.SelectedValue;
                主表.實驗記錄表主鍵 = !string.IsNullOrWhiteSpace(record_id) ? Convert.ToInt32(record_id) : 0;
                主表.建立時間 = DateTime.Now;
                主表.建立人員 = (string)Session["ID"].ToString();
            }

            DateTime 實驗日期 = new DateTime();
            if (DateTime.TryParse(txt實驗日期.Text, out 實驗日期))
            {
                主表.日期 = 實驗日期;
            }

            主表.溫度 = HttpUtility.HtmlEncode(txt溫度.Text);
            主表.濕度 = HttpUtility.HtmlEncode(txt濕度.Text);
            //主表.主類別 = HttpUtility.HtmlEncode(ddl主類別.SelectedValue);
            //主表.次類別 = HttpUtility.HtmlEncode(ddl次類別.SelectedValue);
            string CodeType = 類別對應(ddl主類別.SelectedValue, ddl次類別.SelectedValue);
            主表.產品類別 = CodeType;
            主表.實驗編號 = HttpUtility.HtmlEncode(ddl實驗編號.SelectedItem.Text);

            ResultData rd = GetInputData();
            主表.測試分析結果 = JsonConvert.SerializeObject(rd);

            主表.備註 = "";
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = RD測試分析結果紀錄表Controller.Update(RD測試分析結果紀錄表Controller.entity, 主表);
            }
            else
            {
                ID = RD測試分析結果紀錄表Controller.Add(主表);
            }
            return 0;
        }
        catch (Exception ce)
        {
            throw ce;
        }
    }
    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/PRS_RDTestAnalysisResult.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

    protected void cmdCancle_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Pages/PRS_RDTestAnalysisResult.aspx");
    }

    //protected void cmdTest_Click(object sender, EventArgs e)
    //{
    //    string test = mytest("987123.456", "{0:##.#}");
    //    string a = string.Empty;
    //}
    //public string mytest(string m_value, string format)
    //{
    //    double value = Convert.ToDouble(m_value);
    //    return string.Format(CultureInfo.InvariantCulture, format, value);
    //}


    private void SetCheckBoxListStyle(CheckBoxList chklist)
    {
        for (int i = 0; i < chklist.Items.Count; i++)
        {
            chklist.Items[i].Attributes.Add("class", HttpUtility.HtmlEncode("checkbox checkbox-inline"));
        }
    }

    private void SetInputData(ResultData rd)
    {
        #region TEST1
        txt溫度RT.Text = rd.溫度RT;
        txt濕度RH.Text = rd.濕度RH;
        ddl外觀.SelectedValue = rd.外觀Appearance;
        txt顏色.Text = rd.顏色Color;
        txt黏度High.Text = rd.黏度TooHigh;
        txt黏度Low.Text = rd.黏度TooLow;
        ddl黏度Rotor.SelectedValue = rd.黏度Rotor;

        ddl黏度rpm.SelectedValue = rd.黏度rpm;
        txt黏度Viscosity.Text = rd.黏度Viscosity;

        txt混合比例EH.Text = rd.混合比例EH_MixRatio;
        txt混合比例EU.Text = rd.混合比例EUHU_MixRatio;
        txt混合比例AB.Text = rd.混合比例AB_MixRatio;
        txt混合比例ABC.Text = rd.混合比例ABC_MixRatio;

        ddl混合黏度Rotor.SelectedValue = rd.混合黏度Rotor;
        ddlRotorrpm.SelectedValue = rd.混合黏度rpm;
        txt混合黏度Viscosity.Text = rd.混合黏度Viscosity;

        txt針入度Penetration.Text = rd.針入度Penetration;
        txt比重Density.Text = rd.比重Density;
        txt混合比重MixDensity.Text = rd.混合比重MixDensity;

        Set數值與單位(rd.操作時間PotLife, txt操作時間PotLife, ddl操作時間PotLife);
        Set數值與單位(rd.結皮時間SkinTime, txt結皮時間SkinTime, ddl結皮時間SkinTime);
        Set數值與單位(rd.表乾時間薄TackFreeTime_Thin, txt表乾時間薄, ddl表乾時間薄);
        Set數值與單位(rd.表乾時間厚TackFreeTime_Thick, txt表乾時間厚, ddl表乾時間厚);

        TextBox[] tb_temp = { txt揮發份VOC_01, txt揮發份VOC_03, txt揮發份VOC_05 };
        TextBox[] tb_time = { txt揮發份VOC_02, txt揮發份VOC_04, txt揮發份VOC_06 };
        DropDownList[] ddll = { ddl揮發份VOC_01, ddl揮發份VOC_02, ddl揮發份VOC_03 };
        Set多溫度與時間單位(rd.揮發份VOC, ddl揮發份VOC, tb_temp, tb_time, ddll);
        //Set揮發份VOC(rd.揮發份VOC, ddl揮發份VOC);

        SetOther數值與單位(rd.擠出率Extrusion, ddl擠出率Extrusion, txt擠出率_O1, txt擠出率_O2);

        txt離油測試.Text = rd.離油測試Bleed;
        txt油擴散OilDiffusion.Text = rd.油擴散OilDiffusion;
        txt油擴散Time.Text = rd.油擴散Time;
        txt滴落溫度.Text = rd.滴落溫度DropPoint;

        Set數值與單位(rd.硬度Shore, txt硬度Shore, ddl硬度Shore);
        Set數值與單位(rd.硬度Pensil, txt硬度Pensil, ddl硬度Pensil);

        txt折射率RI.Text = rd.折射率RI;
        txt收縮率Shrinakge.Text = rd.收縮率Shrinakge;

        SetOther數值與單位(rd.吸水率Testmothod, ddl吸水率, txt吸水率_溫度, txt吸水率_時間, ddl吸水率_單位);
        txt吸水率WA.Text = rd.吸水率WA;
        #endregion

        #region TEST2
        if (!string.IsNullOrWhiteSpace(rd.儲存性觀察Stability))
        {
            string[] dlist = rd.儲存性觀察Stability.Split(';');
            if (dlist.Length == 3)//分離
            {
                SetDDLByText(ddl儲存性觀察, "分離 Separation");
                DropDownList[] ddl = { ddl分離Separation, ddlupperlayer, ddl沉澱precipitation };
                for (int i = 0; i < dlist.Length; i++)
                {
                    string[] data = dlist[i].Split(':');
                    if (data.Length == 2)
                    {
                        ddl[i].SelectedItem.Text = string.IsNullOrWhiteSpace(data[1]) ? "" : data[1];
                    }
                }
            }
            else if (dlist.Length == 1)//
            {
                if (dlist[0].Contains("Others"))
                {
                    SetDDLByText(ddl儲存性觀察, "Others");
                    txt儲存性觀察.Text = dlist[0].Replace("Others:", "");
                }
                else
                {
                    SetDDLByText(ddl儲存性觀察, dlist[0]);
                }
            }
        }

        TextBox[] tb_固化temp = { txt固化行程Other_01, txt固化行程Other_03, txt固化行程Other_05 };
        TextBox[] tb_固化time = { txt固化行程Other_02, txt固化行程Other_04, txt固化行程Other_06 };
        DropDownList[] ddl_固化unit = { ddl固化行程_01, ddl固化行程_02, ddl固化行程_03 };
        Set多溫度與時間單位(rd.固化行程Cure, ddl固化行程Cure, tb_固化temp, tb_固化time, ddl_固化unit);

        Set數值與單位(rd.硬化時間HardenTime, txt硬化時間, ddl硬化時間);
        Set數值與單位(rd.固化時間CuredTime, txt固化時間, ddl固化時間);

        Set下拉資料(rd.UV固化行程UV, ddlUV固化行程, txt固化行程UVOther);

        txtUV固化時間.Text = rd.UV固化時間UVCureTime;
        txtUV固化初始能量.Text = rd.UV固化初始能量InitialEnergy;
        txtUV固化結束能量.Text = rd.UV固化最終能量FinalEnergy;

        Set勾選資料(rd.固化外觀AppearanceColor, chk固化外觀Color, txt固化外觀ColorOther);
        Set勾選資料(rd.固化外觀AppearanceDryness, chk固化外觀Dryness, txt固化外觀DrynessOther);
        Set勾選資料(rd.固化外觀AppearanceAppearance, chk固化外觀Appearance, txt固化外觀AppearanceOther);
        Set勾選資料(rd.固化外觀Appearance_Bubble, chk固化外觀Appearance_Bubble, txt固化外觀Appearance_BubbleOther);
        Set勾選資料(rd.固化外觀Appearance_Crack, chk固化外觀Appearance_Crack, txt固化外觀Appearance_CrackOther);

        #endregion

        #region TEST3
        txt抗張強度Tensile.Text = rd.抗張強度Tensile;
        txt抗張強度_測試溫度.Text = rd.抗張強度_測試溫度Tempeature;
        txt拉伸率Elongation.Text = rd.拉伸率Elongation;
        txt拉伸率_測試溫度.Text = rd.拉伸率_測試溫度Tempeature;

        txt抗撕裂強度Tear.Text = rd.抗撕裂強度Tear;
        txt抗撕裂強度_測試溫度.Text = rd.抗撕裂強度_測試溫度Tempeature;
        txt抗壓強度Compression.Text = rd.抗壓強度Compression;
        txt抗壓強度_測試溫度.Text = rd.抗壓強度_測試溫度Tempeature;

        txt抗彎曲強度Flexture.Text = rd.抗彎曲強度Flexture;
        txt抗彎曲強度_測試溫度.Text = rd.抗彎曲強度_測試溫度Tempeature;

        txt壓縮回彈率Recovery.Text = rd.壓縮回彈率Recovery;
        txt施力Load.Text = rd.施力Load;
        txt壓縮回彈率_測試溫度.Text = rd.壓縮回彈率_測試溫度Tempeature;
        txt壓縮回彈率_測試時間.Text = rd.壓縮回彈率_測試時間Time;

        ddl導熱率TC.SelectedValue = rd.導熱率TCItem;
        ddl導熱率Probe.SelectedValue = rd.導熱率Probe;

        txt導熱率K.Text = rd.導熱率K;
        txt導熱率rho.Text = rd.導熱率rho;

        txt導熱率Temp.Text = rd.導熱率Temp;
        txt熱變形溫度HDT.Text = rd.熱變形溫度HDT;

        txt反應熱DSC.Text = rd.反應熱DSC;
        txt玻璃軟化溫度DSCTg.Text = rd.玻璃軟化溫度DSCTg;
        txt玻璃軟化溫度TMSTg.Text = rd.玻璃軟化溫度TMSTg;
        txt線性熱膨脹係數CLTE1.Text = rd.線性熱膨脹係數CLTE1;
        txt線性熱膨脹係數CLTE2.Text = rd.線性熱膨脹係數CLTE2;
        txt耐衝擊測試IZOD.Text = rd.耐衝擊測試IZOD;

        txt球壓測試BPT.Text = rd.球壓測試BPT;
        txt球壓測試_測試溫度.Text = rd.球壓測試BPT_測試溫度Tempeature;
        txt介電強度DS.Text = rd.介電強度DS;
        txt體積阻抗VR.Text = rd.體積阻抗VR;
        txtUL測試_燃燒時間.Text = rd.UL測試_燃燒時間ULTest_BurnningTime;
        txtUL測試_厚度.Text = rd.UL測試_厚度ULTest_Thickness;
        ddlUL測試_等級.SelectedValue = rd.UL測試_等級ULTest_Level;
        txt高溫高濕HTHH.Text = rd.高溫高濕HTHH;
        txt高溫高濕_測試時間.Text = rd.高溫高濕HTHH_測試時間Time;
        //ddl冷熱衝擊TS.SelectedValue = rd.冷熱衝擊TS;
        if (!string.IsNullOrWhiteSpace(rd.冷熱衝擊TS))//每個項目都有:
        {
            string[] dlist = rd.冷熱衝擊TS.Split(':');
            if (dlist.Length == 2)
            {
                if (!string.IsNullOrWhiteSpace(dlist[0]) && dlist[0].Contains("Others"))
                {
                    SetDDLByText(ddl冷熱衝擊TS, "Others");
                    txt冷熱衝擊TSOther.Text = dlist[1];
                }
                else if (!string.IsNullOrWhiteSpace(dlist[0]))
                {
                    SetDDLByText(ddl冷熱衝擊TS, dlist[0]);
                    Setddl冷熱衝擊TS();
                    SetDDLByText(ddl冷熱衝擊TSOption, dlist[1]);
                    txt冷熱衝擊TSOther.Text = string.Empty;
                }
            }
        }
        txt測試循環次數Cycle.Text = rd.冷熱衝擊TS_測試循環次數Cycle;

        Set下拉資料(rd.耐黃變測試Yellowing, ddl耐黃變測試, txt耐黃變測試Other);

        txt耐鹽水測試.Text = rd.耐鹽水測試SaltWater;
        ddl耐鹽水測試.SelectedValue = rd.耐鹽水測試Option;
        txt耐鹽水測試SaltTemp.Text = rd.耐鹽水測試SaltTemp;
        txt耐鹽水測試SaltTime.Text = rd.耐鹽水測試SaltTime;
        txt耐鹽水測試Results.Text = rd.耐鹽水測試SaltWaterResults;

        txt遠紅外線分析.Text = rd.遠紅外線分析IR;
        txt液相層析儀HPLC.Text = rd.液相層析儀HPLC;
        txt液相層析儀GPC.Text = rd.液相層析儀GPC;
        #endregion

        #region TEST4
        txt剪切接著強度Lapshear.Text = rd.剪切接著強度Lapshear;
        txt剪切接著強度_測試溫度.Text = rd.剪切接著強度_測試溫度Tempeature;

        txt剝離接著強度Peel.Text = rd.剝離接著強度Peel;
        txt剝離接著強度_測試溫度.Text = rd.剝離接著強度Peel_測試溫度Tempeature;

        ddl接著測試.SelectedValue = rd.接著測試Adhesive;

        txt百格接著測試.Text = rd.百格接著測試100cuts;
        txt百格接著測試_測試溫度.Text = rd.百格接著測試_測試溫度Tempeature;
        #endregion
    }

    #region 欄位處理函式區
    private void SetDDLByText(DropDownList ddl, string data)
    {
        //style 01
        var li = ddl.Items.FindByText(data);
        if (li != null)
        {
            li.Selected = true;
        }
        //style 02
        //foreach (ListItem lm in ddl.Items)
        //{
        //    if (lm.Text == data)
        //    {
        //        lm.Selected = true;
        //    }
        //}
    }
    private void Set數值與單位(string data, TextBox tb, DropDownList ddl)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dary = data.Split(' ');
            if (dary.Length == 2)
            {
                tb.Text = dary[0];
                ddl.SelectedValue = dary[1];
            }
            else if (dary.Length == 3)
            {
                tb.Text = dary[0];
                ddl.SelectedValue = string.Format("{0} {1}", dary[1], dary[2]);
            }
        }
    }
    private void SetOther數值與單位(string data, DropDownList ddl, TextBox ta, TextBox tb, DropDownList 單位ddl = null)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ddl, "Others");

            TextBox[] tbox = { ta, tb };
            string[] dary = data.Replace("(Others)", "").Split('*');//有單位
            for (int i = 0; i < dary.Length; i++)
            {
                string[] ary = dary[i].Trim().Split(' ');
                if (ary.Length == 2)
                {
                    tbox[i].Text = ary[0];

                    if (單位ddl != null && i == (dary.Length - 1))
                    {
                        單位ddl.SelectedValue = ary[1];
                    }
                }
            }
        }
        else if (!string.IsNullOrWhiteSpace(data))
        {
            SetDDLByText(ddl, data);
        }
    }
    private void Set多溫度與時間單位(string data, DropDownList ddl, TextBox[] tb_temp, TextBox[] tb_time, DropDownList[] ddl_unit)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ddl, "Others");
            string[] dary = data.Replace("(Others)", "").Split('+');//+,and 單位
            for (int i = 0; i < dary.Length; i++)
            {
                string[] ary = dary[i].Trim().Split(new char[] { ' ', '*' });
                if (ary.Length == 4)
                {
                    tb_temp[i].Text = ary[0];
                    tb_time[i].Text = ary[2];
                    ddl_unit[i].SelectedValue = ary[3];
                }
            }
        }
        else if (!string.IsNullOrWhiteSpace(data))
        {
            SetDDLByText(ddl, data);
        }
    }
    private void Set下拉資料(string data, DropDownList ddl, TextBox tb_other)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ddl, "Others");
            tb_other.Text = data.Replace("Others:", "");
        }
        else if (!string.IsNullOrWhiteSpace(data))
        {
            SetDDLByText(ddl, data);
            tb_other.Text = string.Empty;
        }
    }
    private void Set勾選資料(string data, CheckBoxList cbl, TextBox tb_other)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dlist = data.Split('|');
            for (int i = 0; i < dlist.Length; i++)
            {
                if (dlist[i].Contains(":"))//只有Other輸入區會有冒號
                {
                    tb_other.Text = dlist[i].Replace("Other:", "");
                }
                else//Other會勾選-目前存文字，方便未來搜尋，如果要改存值改為FindByValue
                {
                    var li = cbl.Items.FindByText(dlist[i]);
                    if (li != null)
                    {
                        li.Selected = true;
                    }
                }
            }
        }
    }
    private string 取得勾選資料(CheckBoxList cbl, TextBox tb)
    {
        List<string> dlist = new List<string>();
        for (int i = 0; i < cbl.Items.Count; i++)
        {
            if (cbl.Items[i].Selected)
            {
                dlist.Add(cbl.Items[i].Text);
            }
        }
        dlist.Add(string.Format("Other:{0}", tb.Text));
        return string.Join("|", dlist);
    }

    private string Get下拉與其他欄位字串(DropDownList ddl, TextBox tb_other, DropDownList ddl_unit = null)
    {
        string rtnData = string.Empty;
        if (ddl.SelectedItem != null)
        {
            if (ddl.SelectedItem.Text == "Others")
            {
                rtnData = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl.SelectedItem.Text), HttpUtility.HtmlEncode(tb_other.Text));
            }
            else
            {
                if (ddl_unit == null)
                {
                    rtnData = string.IsNullOrWhiteSpace(ddl.SelectedItem.Text) ? "" : HttpUtility.HtmlEncode(ddl.SelectedItem.Text);
                }
                else
                {
                    rtnData = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl.SelectedItem.Text), ddl_unit.SelectedValue);
                }
            }
        }
        return rtnData;
    }
    private string Get多溫度與時間單位(DropDownList ddl, TextBox[] tb_temp, TextBox[] tb_time, DropDownList[] ddl_unit)
    {
        string rtnData = string.Empty;
        if (ddl.SelectedItem != null)
        {
            if (ddl.SelectedItem.Text == "Others")
            {
                List<string> mutidata = new List<string>();
                for (int i = 0; i < tb_temp.Length; i++)
                {
                    mutidata.Add(string.Format("{0} ℃*{1} {2}", tb_temp[i].Text, tb_time[i].Text, ddl_unit[i].SelectedValue));
                }
                rtnData = string.Format("({0}){1}", HttpUtility.HtmlEncode(ddl.SelectedItem.Text), string.Join("+", mutidata));
            }
            else
            {
                rtnData = string.IsNullOrWhiteSpace(ddl.SelectedItem.Text) ? "" : HttpUtility.HtmlEncode(ddl.SelectedItem.Text);
            }
        }
        return rtnData;
    }

    private string Get單數值單位與時間單位(DropDownList ddl, TextBox tb_temp, string temp_unit, TextBox tb_time, string time_unit)
    {
        string rtnData = string.Empty;
        if (ddl.SelectedItem != null)
        {
            if (ddl.SelectedItem.Text == "Others")
            {
                rtnData = string.Format("({0}){1} {2} * {3} {4}", ddl.SelectedItem.Text, tb_temp.Text, temp_unit, tb_time.Text, time_unit);
            }
            else
            {
                rtnData = string.IsNullOrWhiteSpace(ddl.SelectedItem.Text) ? "" : HttpUtility.HtmlEncode(ddl.SelectedItem.Text);
            }
        }
        return rtnData;
    }
    #endregion

    private ResultData GetInputData()
    {
        ResultData rd = new ResultData();

        #region TEST1
        rd.溫度RT = HttpUtility.HtmlEncode(txt溫度RT.Text);
        rd.濕度RH = HttpUtility.HtmlEncode(txt濕度RH.Text);
        rd.外觀Appearance = ddl外觀.SelectedValue;

        rd.顏色Color = HttpUtility.HtmlEncode(txt顏色.Text);
        rd.黏度TooHigh = HttpUtility.HtmlEncode(txt黏度High.Text);
        rd.黏度TooLow = HttpUtility.HtmlEncode(txt黏度Low.Text);
        rd.黏度Rotor = ddl黏度Rotor.SelectedValue;

        rd.黏度rpm = ddl黏度rpm.SelectedValue;
        rd.黏度Viscosity = HttpUtility.HtmlEncode(txt黏度Viscosity.Text);

        rd.混合比例EH_MixRatio = HttpUtility.HtmlEncode(txt混合比例EH.Text);
        rd.混合比例EUHU_MixRatio = HttpUtility.HtmlEncode(txt混合比例EU.Text);
        rd.混合比例AB_MixRatio = HttpUtility.HtmlEncode(txt混合比例AB.Text);
        rd.混合比例ABC_MixRatio = HttpUtility.HtmlEncode(txt混合比例ABC.Text);

        rd.混合黏度Rotor = ddl混合黏度Rotor.SelectedValue;
        rd.混合黏度rpm = ddlRotorrpm.SelectedValue;
        rd.混合黏度Viscosity = HttpUtility.HtmlEncode(txt混合黏度Viscosity.Text);

        rd.針入度Penetration = HttpUtility.HtmlEncode(txt針入度Penetration.Text);
        rd.比重Density = HttpUtility.HtmlEncode(txt比重Density.Text);
        rd.混合比重MixDensity = HttpUtility.HtmlEncode(txt混合比重MixDensity.Text);

        rd.操作時間PotLife = string.Format("{0} {1}", txt操作時間PotLife.Text, ddl操作時間PotLife.SelectedValue);//1200 min or 2 hr
        rd.結皮時間SkinTime = string.Format("{0} {1}", txt結皮時間SkinTime.Text, ddl結皮時間SkinTime.SelectedValue);
        rd.表乾時間厚TackFreeTime_Thick = string.Format("{0} {1}", txt表乾時間厚.Text, ddl表乾時間厚.SelectedValue);
        rd.表乾時間薄TackFreeTime_Thin = string.Format("{0} {1}", txt表乾時間薄.Text, ddl表乾時間薄.SelectedValue);

        //VOC
        TextBox[] tb_揮發份temp = { txt揮發份VOC_01, txt揮發份VOC_03, txt揮發份VOC_05 };
        TextBox[] tb_揮發份time = { txt揮發份VOC_02, txt揮發份VOC_04, txt揮發份VOC_06 };
        DropDownList[] ddl_揮發份unit = { ddl揮發份VOC_01, ddl揮發份VOC_02, ddl揮發份VOC_03 };
        rd.揮發份VOC = Get多溫度與時間單位(ddl固化行程Cure, tb_揮發份temp, tb_揮發份time, ddl_揮發份unit);
        //if (ddl揮發份VOC.SelectedValue == "6")//others
        //{
        //    List<string> mutidata = new List<string>();
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt揮發份VOC_01.Text, txt揮發份VOC_02.Text, ddl揮發份VOC_01.SelectedValue));
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt揮發份VOC_03.Text, txt揮發份VOC_04.Text, ddl揮發份VOC_02.SelectedValue));
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt揮發份VOC_05.Text, txt揮發份VOC_06.Text, ddl揮發份VOC_03.SelectedValue));
        //    rd.揮發份VOC = string.Format("({0}){1}", ddl揮發份VOC.SelectedItem.Text, string.Join("+", mutidata));
        //}
        //else
        //{
        //    rd.揮發份VOC = ddl揮發份VOC.SelectedItem.Text;
        //}

        rd.擠出率Extrusion = Get單數值單位與時間單位(ddl擠出率Extrusion, txt擠出率_O1, "Kg", txt擠出率_O2, "sec");
        //if (ddl擠出率Extrusion.SelectedValue == "9")//others
        //{
        //    rd.擠出率Extrusion = string.Format("({0}){1} Kg * {2} sec", ddl擠出率Extrusion.SelectedItem.Text, txt擠出率_O1.Text, txt擠出率_O2.Text);
        //}
        //else
        //{
        //    rd.擠出率Extrusion = ddl擠出率Extrusion.SelectedItem.Text;
        //}

        rd.離油測試Bleed = HttpUtility.HtmlEncode(txt離油測試.Text);
        rd.油擴散OilDiffusion = HttpUtility.HtmlEncode(txt油擴散OilDiffusion.Text);
        rd.油擴散Time = HttpUtility.HtmlEncode(txt油擴散Time.Text);
        rd.滴落溫度DropPoint = HttpUtility.HtmlEncode(txt滴落溫度.Text);

        rd.硬度Shore = string.Format("{0} {1}", txt硬度Shore.Text, ddl硬度Shore.SelectedValue);
        rd.硬度Pensil = string.Format("{0} {1}", txt硬度Pensil.Text, ddl硬度Pensil.SelectedValue);

        rd.折射率RI = HttpUtility.HtmlEncode(txt折射率RI.Text);
        rd.收縮率Shrinakge = HttpUtility.HtmlEncode(txt收縮率Shrinakge.Text);

        rd.吸水率Testmothod = Get單數值單位與時間單位(ddl吸水率, txt吸水率_溫度, "℃", txt吸水率_時間, ddl吸水率_單位.SelectedValue);
        //if (ddl吸水率.SelectedValue == "12")
        //{
        //    rd.吸水率Testmothod = string.Format("({0}){1} ℃ * {2} {3}", ddl吸水率.SelectedItem.Text, txt吸水率_溫度.Text, txt吸水率_時間.Text, ddl吸水率_單位.SelectedValue);
        //}
        //else
        //{
        //    rd.吸水率Testmothod = ddl吸水率.SelectedItem.Text;
        //}
        rd.吸水率WA = HttpUtility.HtmlEncode(txt吸水率WA.Text);

        #endregion

        #region TEST2
        //rd.儲存性觀察Stability
        if (ddl儲存性觀察.SelectedItem != null && ddl儲存性觀察.SelectedItem.Text == "分離 Separation")
        {
            if (ddl分離Separation.SelectedValue == "Yes")
            {
                rd.儲存性觀察Stability = string.Format("{0}:{1};分離Separation:{2};沉澱precipitation:{3}"
                    , HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), ddl分離Separation.SelectedValue
                    , ddlupperlayer.SelectedValue, ddl沉澱precipitation.SelectedValue);
            }
            else
            {
                rd.儲存性觀察Stability = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), ddl分離Separation.SelectedValue);
            }
        }
        else
        {
            rd.儲存性觀察Stability = Get下拉與其他欄位字串(ddl儲存性觀察, txt儲存性觀察);
        }
        //else if (ddl儲存性觀察.SelectedItem != null && ddl儲存性觀察.SelectedItem.Text == "Others")
        //{
        //    rd.儲存性觀察Stability = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), HttpUtility.HtmlEncode(txt儲存性觀察.Text));
        //}
        //else if (ddl儲存性觀察.SelectedItem != null)
        //{
        //    rd.儲存性觀察Stability = string.IsNullOrWhiteSpace(ddl儲存性觀察.SelectedItem.Text) ? "" : HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text);
        //}

        //ddl儲存性觀察.SelectedItem.Text = "分離 Separation";
        //ddl分離Separation.SelectedValue = "Yes";
        //ddlupperlayer.SelectedValue = "non-clear";
        //ddl沉澱precipitation.SelectedValue = "soft";

        TextBox[] tb_固化行程temp = { txt固化行程Other_01, txt固化行程Other_03, txt固化行程Other_05 };
        TextBox[] tb_固化行程time = { txt固化行程Other_02, txt固化行程Other_04, txt固化行程Other_06 };
        DropDownList[] ddl_固化行程unit = { ddl固化行程_01, ddl固化行程_02, ddl固化行程_03 };
        //固化行程
        rd.固化行程Cure = Get多溫度與時間單位(ddl固化行程Cure, tb_固化行程temp, tb_固化行程time, ddl_固化行程unit);

        //if (ddl固化行程Cure.SelectedValue == "5")//others
        //{
        //    List<string> mutidata = new List<string>();
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt固化行程Other_01.Text, txt固化行程Other_02.Text, ddl固化行程_01.SelectedValue));
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt固化行程Other_03.Text, txt固化行程Other_04.Text, ddl固化行程_02.SelectedValue));
        //    mutidata.Add(string.Format("{0} ℃*{1} {2}", txt固化行程Other_05.Text, txt固化行程Other_06.Text, ddl固化行程_03.SelectedValue));
        //    rd.固化行程Cure = string.Format("({0}){1}", HttpUtility.HtmlEncode(ddl固化行程Cure.SelectedItem.Text), string.Join("+", mutidata));
        //}
        //else if (ddl固化行程Cure.SelectedItem != null)
        //{
        //    rd.固化行程Cure = string.IsNullOrWhiteSpace(ddl固化行程Cure.SelectedItem.Text) ? "" : HttpUtility.HtmlEncode(ddl固化行程Cure.SelectedItem.Text);
        //}

        //ddl固化行程Cure.SelectedValue = "5";
        //txt固化行程Other_01.Text = "60";
        //txt固化行程Other_02.Text = "1";
        //ddl固化行程_01.SelectedValue = "hr";

        //txt固化行程Other_03.Text = "50";
        //txt固化行程Other_04.Text = "30";
        //ddl固化行程_02.SelectedValue = "min";

        //txt固化行程Other_05.Text = "30";
        //txt固化行程Other_06.Text = "1";
        //ddl固化行程_03.SelectedValue = "hr";

        rd.硬化時間HardenTime = string.Format("{0} {1}", HttpUtility.HtmlEncode(txt硬化時間.Text), ddl硬化時間.SelectedValue);

        //txt硬化時間.Text = "300";
        //ddl硬化時間.SelectedValue = "min";
        rd.固化時間CuredTime = string.Format("{0} {1}", HttpUtility.HtmlEncode(txt固化時間.Text), ddl固化時間.SelectedValue);
        //txt固化時間.Text = "3";
        //ddl固化時間.SelectedValue = "hr";
        //-----------------------------
        rd.UV固化行程UV = Get下拉與其他欄位字串(ddlUV固化行程, txt固化行程UVOther);

        rd.UV固化時間UVCureTime = HttpUtility.HtmlEncode(txtUV固化時間.Text);
        rd.UV固化初始能量InitialEnergy = HttpUtility.HtmlEncode(txtUV固化初始能量.Text);
        rd.UV固化最終能量FinalEnergy = HttpUtility.HtmlEncode(txtUV固化結束能量.Text);

        //List<string> 固化外觀Color = new List<string>();
        //for (int i = 0; i < chk固化外觀Color.Items.Count; i++)
        //{
        //    if (chk固化外觀Color.Items[i].Selected)
        //    {
        //        固化外觀Color.Add(chk固化外觀Color.Items[i].Value);
        //    }
        //}
        //固化外觀Color.Add(string.Format("Other:{0}", txt固化外觀ColorOther.Text));

        rd.固化外觀AppearanceColor = 取得勾選資料(chk固化外觀Color, txt固化外觀ColorOther);

        //chk固化外觀Color.Items[0].Selected = true;
        //chk固化外觀Color.Items[3].Selected = true;
        //chk固化外觀Color.Items[7].Selected = true;
        //chk固化外觀Color.Items[9].Selected = true;
        //txt固化外觀ColorOther.Text = "ColorOther";
        rd.固化外觀AppearanceDryness = 取得勾選資料(chk固化外觀Dryness, txt固化外觀DrynessOther);
        //chk固化外觀Dryness.Items[0].Selected = true;
        //chk固化外觀Dryness.Items[3].Selected = true;
        //chk固化外觀Dryness.Items[7].Selected = true;
        //chk固化外觀Dryness.Items[8].Selected = true;
        //txt固化外觀DrynessOther.Text = "DrynessOther";
        rd.固化外觀AppearanceAppearance = 取得勾選資料(chk固化外觀Appearance, txt固化外觀AppearanceOther);
        //chk固化外觀Appearance.Items[0].Selected = true;
        //chk固化外觀Appearance.Items[3].Selected = true;
        //chk固化外觀Appearance.Items[6].Selected = true;
        //chk固化外觀Appearance.Items[7].Selected = true;
        //chk固化外觀Appearance.Items[10].Selected = true;
        //txt固化外觀AppearanceOther.Text = "AppearanceOther";
        rd.固化外觀Appearance_Bubble = 取得勾選資料(chk固化外觀Appearance_Bubble, txt固化外觀Appearance_BubbleOther);
        //chk固化外觀Appearance_Bubble.Items[0].Selected = true;
        //chk固化外觀Appearance_Bubble.Items[3].Selected = true;
        //chk固化外觀Appearance_Bubble.Items[7].Selected = true;
        //chk固化外觀Appearance_Bubble.Items[9].Selected = true;
        //txt固化外觀Appearance_BubbleOther.Text = "BubbleOther";
        rd.固化外觀Appearance_Crack = 取得勾選資料(chk固化外觀Appearance_Crack, txt固化外觀Appearance_CrackOther);
        //chk固化外觀Appearance_Crack.Items[0].Selected = true;
        //chk固化外觀Appearance_Crack.Items[3].Selected = true;
        //chk固化外觀Appearance_Crack.Items[7].Selected = true;
        //chk固化外觀Appearance_Crack.Items[9].Selected = true;
        //txt固化外觀Appearance_CrackOther.Text = "CrackOther";
        #endregion

        #region TEST3
        rd.抗張強度Tensile = HttpUtility.HtmlEncode(txt抗張強度Tensile.Text);
        rd.抗張強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗張強度_測試溫度.Text);
        rd.拉伸率Elongation = HttpUtility.HtmlEncode(txt拉伸率Elongation.Text);
        rd.拉伸率_測試溫度Tempeature = HttpUtility.HtmlEncode(txt拉伸率_測試溫度.Text);

        rd.抗撕裂強度Tear = HttpUtility.HtmlEncode(txt抗撕裂強度Tear.Text);
        rd.抗撕裂強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗撕裂強度_測試溫度.Text);
        rd.抗壓強度Compression = HttpUtility.HtmlEncode(txt抗壓強度Compression.Text);
        rd.抗壓強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗壓強度_測試溫度.Text);

        rd.抗彎曲強度Flexture = HttpUtility.HtmlEncode(txt抗彎曲強度Flexture.Text);
        rd.抗彎曲強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗彎曲強度_測試溫度.Text);

        rd.壓縮回彈率Recovery = HttpUtility.HtmlEncode(txt壓縮回彈率Recovery.Text);
        rd.施力Load = HttpUtility.HtmlEncode(txt施力Load.Text);
        rd.壓縮回彈率_測試溫度Tempeature = HttpUtility.HtmlEncode(txt壓縮回彈率_測試溫度.Text);
        rd.壓縮回彈率_測試時間Time = HttpUtility.HtmlEncode(txt壓縮回彈率_測試時間.Text);

        rd.導熱率TCItem = ddl導熱率TC.SelectedValue;
        rd.導熱率Probe = ddl導熱率Probe.SelectedValue;

        rd.導熱率K = HttpUtility.HtmlEncode(txt導熱率K.Text);
        rd.導熱率rho = HttpUtility.HtmlEncode(txt導熱率rho.Text);

        rd.導熱率Temp = HttpUtility.HtmlEncode(txt導熱率Temp.Text);
        rd.熱變形溫度HDT = HttpUtility.HtmlEncode(txt熱變形溫度HDT.Text);

        rd.反應熱DSC = HttpUtility.HtmlEncode(txt反應熱DSC.Text);
        rd.玻璃軟化溫度DSCTg = HttpUtility.HtmlEncode(txt玻璃軟化溫度DSCTg.Text);
        rd.玻璃軟化溫度TMSTg = HttpUtility.HtmlEncode(txt玻璃軟化溫度TMSTg.Text);

        rd.線性熱膨脹係數CLTE1 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE1.Text);
        rd.線性熱膨脹係數CLTE2 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE2.Text);

        rd.耐衝擊測試IZOD = HttpUtility.HtmlEncode(txt耐衝擊測試IZOD.Text);

        rd.球壓測試BPT = HttpUtility.HtmlEncode(txt球壓測試BPT.Text);
        rd.球壓測試BPT_測試溫度Tempeature = HttpUtility.HtmlEncode(txt球壓測試_測試溫度.Text);

        rd.介電強度DS = HttpUtility.HtmlEncode(txt介電強度DS.Text);
        rd.體積阻抗VR = HttpUtility.HtmlEncode(txt體積阻抗VR.Text);

        rd.UL測試_燃燒時間ULTest_BurnningTime = HttpUtility.HtmlEncode(txtUL測試_燃燒時間.Text);
        rd.UL測試_厚度ULTest_Thickness = HttpUtility.HtmlEncode(txtUL測試_厚度.Text);
        rd.UL測試_等級ULTest_Level = ddlUL測試_等級.SelectedValue;

        rd.高溫高濕HTHH = HttpUtility.HtmlEncode(txt高溫高濕HTHH.Text);
        rd.高溫高濕HTHH_測試時間Time = HttpUtility.HtmlEncode(txt高溫高濕_測試時間.Text);

        //if (ddl冷熱衝擊TS.SelectedItem != null && ddl冷熱衝擊TS.SelectedItem.Text == "Others")//25:Others
        //{
        //    rd.冷熱衝擊TS = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl冷熱衝擊TS.SelectedItem.Text), HttpUtility.HtmlEncode(txt冷熱衝擊TSOther.Text));
        //}
        //else if (ddl冷熱衝擊TS.SelectedItem != null)
        //{
        //    rd.冷熱衝擊TS = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl冷熱衝擊TS.SelectedItem.Text), ddl冷熱衝擊TSOption.SelectedValue);
        //}

        rd.冷熱衝擊TS = Get下拉與其他欄位字串(ddl冷熱衝擊TS, txt冷熱衝擊TSOther, ddl冷熱衝擊TSOption);

        rd.冷熱衝擊TS_測試循環次數Cycle = HttpUtility.HtmlEncode(txt測試循環次數Cycle.Text);

        rd.耐黃變測試Yellowing = Get下拉與其他欄位字串(ddl耐黃變測試, txt耐黃變測試Other);


        rd.耐鹽水測試SaltWater = HttpUtility.HtmlEncode(txt耐鹽水測試.Text);
        rd.耐鹽水測試Option = ddl耐鹽水測試.SelectedValue;
        rd.耐鹽水測試SaltTemp = HttpUtility.HtmlEncode(txt耐鹽水測試SaltTemp.Text);
        rd.耐鹽水測試SaltTime = HttpUtility.HtmlEncode(txt耐鹽水測試SaltTime.Text);
        rd.耐鹽水測試SaltWaterResults = HttpUtility.HtmlEncode(txt耐鹽水測試Results.Text);

        rd.遠紅外線分析IR = HttpUtility.HtmlEncode(txt遠紅外線分析.Text);
        rd.液相層析儀HPLC = HttpUtility.HtmlEncode(txt液相層析儀HPLC.Text);
        rd.液相層析儀GPC = HttpUtility.HtmlEncode(txt液相層析儀GPC.Text);

        #endregion

        #region TEST4
        rd.剪切接著強度Lapshear = HttpUtility.HtmlEncode(txt剪切接著強度Lapshear.Text);
        rd.剪切接著強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt剪切接著強度_測試溫度.Text);

        rd.剝離接著強度Peel = HttpUtility.HtmlEncode(txt剝離接著強度Peel.Text);
        rd.剝離接著強度Peel_測試溫度Tempeature = HttpUtility.HtmlEncode(txt剝離接著強度_測試溫度.Text);

        rd.接著測試Adhesive = ddl接著測試.SelectedValue;

        rd.百格接著測試100cuts = HttpUtility.HtmlEncode(txt百格接著測試.Text);
        rd.百格接著測試_測試溫度Tempeature = HttpUtility.HtmlEncode(txt百格接著測試_測試溫度.Text);
        #endregion

        return rd;
    }

    private class ResultData
    {
        public string 溫度RT { get; set; }
        public string 濕度RH { get; set; }
        public string 外觀Appearance { get; set; }
        public string 顏色Color { get; set; }
        public string 黏度TooHigh { get; set; }
        public string 黏度TooLow { get; set; }
        public string 黏度Rotor { get; set; }
        public string 黏度rpm { get; set; }
        public string 黏度Viscosity { get; set; }
        public string 混合比例EH_MixRatio { get; set; }
        public string 混合比例EUHU_MixRatio { get; set; }
        public string 混合比例AB_MixRatio { get; set; }
        public string 混合比例ABC_MixRatio { get; set; }
        public string 混合黏度Rotor { get; set; }
        public string 混合黏度rpm { get; set; }
        public string 混合黏度Viscosity { get; set; }
        public string 針入度Penetration { get; set; }
        public string 比重Density { get; set; }
        public string 混合比重MixDensity { get; set; }
        public string 操作時間PotLife { get; set; }
        public string 結皮時間SkinTime { get; set; }
        public string 表乾時間薄TackFreeTime_Thin { get; set; }
        public string 表乾時間厚TackFreeTime_Thick { get; set; }
        public string 揮發份VOC { get; set; }
        public string 擠出率Extrusion { get; set; }
        public string 離油測試Bleed { get; set; }
        public string 油擴散OilDiffusion { get; set; }
        public string 油擴散Time { get; set; }
        public string 滴落溫度DropPoint { get; set; }
        public string 儲存性觀察Stability { get; set; }
        public string 固化行程Cure { get; set; }
        public string 硬化時間HardenTime { get; set; }
        public string 固化時間CuredTime { get; set; }
        public string UV固化行程UV { get; set; }
        public string UV固化時間UVCureTime { get; set; }
        public string UV固化初始能量InitialEnergy { get; set; }
        public string UV固化最終能量FinalEnergy { get; set; }
        public string 固化外觀AppearanceColor { get; set; }
        public string 固化外觀AppearanceAppearance { get; set; }
        public string 固化外觀AppearanceDryness { get; set; }

        public string 固化外觀Appearance_Bubble { get; set; }
        public string 固化外觀Appearance_Crack { get; set; }
        public string 硬度Shore { get; set; }
        public string 硬度Pensil { get; set; }
        public string 折射率RI { get; set; }
        public string 收縮率Shrinakge { get; set; }
        public string 吸水率Testmothod { get; set; }
        public string 吸水率WA { get; set; }
        public string 抗張強度Tensile { get; set; }
        public string 抗張強度_測試溫度Tempeature { get; set; }
        public string 拉伸率Elongation { get; set; }
        public string 拉伸率_測試溫度Tempeature { get; set; }
        public string 抗撕裂強度Tear { get; set; }
        public string 抗撕裂強度_測試溫度Tempeature { get; set; }
        public string 抗壓強度Compression { get; set; }
        public string 抗壓強度_測試溫度Tempeature { get; set; }
        public string 抗彎曲強度Flexture { get; set; }
        public string 抗彎曲強度_測試溫度Tempeature { get; set; }
        public string 壓縮回彈率Recovery { get; set; }
        public string 施力Load { get; set; }
        public string 壓縮回彈率_測試溫度Tempeature { get; set; }
        public string 壓縮回彈率_測試時間Time { get; set; }
        public string 剪切接著強度Lapshear { get; set; }
        public string 剪切接著強度_測試溫度Tempeature { get; set; }
        public string 剝離接著強度Peel { get; set; }
        public string 剝離接著強度Peel_測試溫度Tempeature { get; set; }
        public string 接著測試Adhesive { get; set; }
        public string 百格接著測試100cuts { get; set; }
        public string 百格接著測試_測試溫度Tempeature { get; set; }
        public string 導熱率TCItem { get; set; }
        public string 導熱率Probe { get; set; }
        public string 導熱率K { get; set; }
        public string 導熱率rho { get; set; }
        public string 導熱率Temp { get; set; }
        public string 熱變形溫度HDT { get; set; }
        public string 反應熱DSC { get; set; }
        public string 玻璃軟化溫度DSCTg { get; set; }
        public string 玻璃軟化溫度TMSTg { get; set; }
        public string 線性熱膨脹係數CLTE1 { get; set; }
        public string 線性熱膨脹係數CLTE2 { get; set; }
        public string 耐衝擊測試IZOD { get; set; }
        public string 球壓測試BPT { get; set; }
        public string 球壓測試BPT_測試溫度Tempeature { get; set; }
        public string 介電強度DS { get; set; }
        public string 體積阻抗VR { get; set; }
        public string UL測試_燃燒時間ULTest_BurnningTime { get; set; }
        public string UL測試_厚度ULTest_Thickness { get; set; }
        public string UL測試_等級ULTest_Level { get; set; }
        public string 高溫高濕HTHH { get; set; }
        public string 高溫高濕HTHH_測試時間Time { get; set; }
        public string 冷熱衝擊TS { get; set; }
        public string 冷熱衝擊TS_測試循環次數Cycle { get; set; }
        //public string 冷熱衝擊TS_Other { get; set; }
        public string 耐黃變測試Yellowing { get; set; }
        public string 耐鹽水測試SaltWater { get; set; }
        public string 耐鹽水測試Option { get; set; }
        public string 耐鹽水測試SaltTemp { get; set; }
        public string 耐鹽水測試SaltTime { get; set; }
        public string 耐鹽水測試SaltWaterResults { get; set; }
        public string 遠紅外線分析IR { get; set; }
        public string 液相層析儀HPLC { get; set; }
        public string 液相層析儀GPC { get; set; }


    }

}

