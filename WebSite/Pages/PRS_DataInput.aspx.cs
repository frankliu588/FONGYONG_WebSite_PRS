#define PROD  //LOCAL:LOCAL測試模式，欄位全顯示，PROD:正式環境上版前編譯切換(為了避免忘了修改程式片段，加入此功能L4137)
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
using Newtonsoft.Json.Linq;
using System.Globalization;
using System.Web.UI.HtmlControls;
using Xceed.Document.NET;
using System.EnterpriseServices;
using System.Drawing;
using System.Text.RegularExpressions;
using System.Collections;
using iTextSharp.text;
//using TemplateEngine.Docx;
using ListItem = System.Web.UI.WebControls.ListItem;
using System.Web.Services;

public partial class PRS_DataInput : System.Web.UI.Page
{
    protected static string 頁面名稱 = "新增/修改產品實驗數據資料";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    string REMOTE_DISK = System.Web.Configuration.WebConfigurationManager.AppSettings["REMOTE_DISK"].ToString();
    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        //cp = (CustomPrincipal)Context.User;
        if (!IsPostBack)
        {
            hidCurrentTab.Value = Session["DataInput_CurrentTab"] != null ? Session["DataInput_CurrentTab"].ToString() : "0";
            hidCurrentPage.Value = Session["DataInput_CurrentPage"] != null ? Session["DataInput_CurrentPage"].ToString() : "0";

            //LoadFromSession();
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            init_component();
            LoadData();
        }

        //else
        //{
        //    if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
        //    {
        //        if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
        //        {
        //            //GetGridViewData(10, ucPager.PageIndex);
        //        }
        //    }
        //    else
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "DSourceChange", "", true);
        //    }
        //}
        SetCheckBoxListStyle(chkUncured外觀Clarity);
        SetCheckBoxListStyle(chk應用目的);

        //SetCheckBoxListStyle(chk固化外觀Color);
        SetCheckBoxListStyle(chk固化外觀Clarity);
        SetCheckBoxListStyle(chk固化外觀Appearance);
        SetCheckBoxListStyle(chk固化外觀Dryness);
        SetCheckBoxListStyle(chk固化外觀Appearance_Bubble);
        SetCheckBoxListStyle(chk固化外觀Appearance_Crack);
        SetCheckBoxListStyle(chk固化外觀Appearance_Fluidity);

        SetCheckBoxListStyle(chk剪切接著強度_測試基材);
        SetCheckBoxListStyle(chk剝離接著強度_測試基材);
        SetCheckBoxListStyle(chk接著測試_基材);
        SetCheckBoxListStyle(chk百格接著測試_基材);
        SetCheckBoxListStyle(chkIP測試_基材);


        Session["CodeIDX"] = 程式編號;
    }
    #endregion

    #region 設定初始項目
    private void init_component()
    {
        try
        {
            txt實驗編號.Enabled = false;

            Dictionary<string, string> dicCust = 應用目的表Controller.GetAll().ToDictionary(x => x.主鍵.ToString(), y => y.應用目的);
            chk應用目的.DataSource = dicCust;
            chk應用目的.DataValueField = "Key";
            chk應用目的.DataTextField = "Value";
            chk應用目的.DataBind();

            //Dictionary<string, string> dicProddata = 產品資料表Controller.GetAllItems().ToDictionary(x => x.編號, y => y.編號);
            //ddl產品編號.DataSource = dicProddata;
            //ddl產品編號.DataValueField = "Key";
            //ddl產品編號.DataTextField = "Value";
            //ddl產品編號.DataBind();
            //ddl產品編號.Items.Insert(0, new ListItem("請選擇", ""));

            #region RD製程項目
            Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
            ddl主類別.DataSource = dicGlue;
            ddl主類別.DataValueField = "Key";
            ddl主類別.DataTextField = "Value";
            ddl主類別.DataBind();
            ddl主類別.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));

            //Dictionary<string, string> dicProd = 產品原料表Controller.GetAll();
            //ddl原料.DataSource = dicProd;
            //ddl原料.DataValueField = "Key";
            //ddl原料.DataTextField = "Value";
            //ddl原料.DataBind();
            //ddl原料.Items.Insert(0, new ListItem("請選擇", ""));

            txt實驗日期.Text = DateTime.Now.ToString("yyyy/MM/dd");


            #endregion
            #region RD測試結果

            //ddl主類別.Items.Clear();
            //Dictionary<string, string> dic主類別 = 膠材類別維護Controller.GetAll主類別();
            //ddl主類別.DataSource = dic主類別;
            //ddl主類別.DataValueField = "Key";
            //ddl主類別.DataTextField = "Value";
            //ddl主類別.DataBind();
            //ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));

            //Dictionary<string, string> dic實驗編號 = RD製程實驗紀錄表Controller.SelectListBy實驗編號();
            //ddl實驗編號.DataSource = dic實驗編號;
            //ddl實驗編號.DataValueField = "Key";
            //ddl實驗編號.DataTextField = "Value";
            //ddl實驗編號.DataBind();
            //ddl實驗編號.Items.Insert(0, new ListItem("請選擇", ""));

            //var voclist = 測試條件選項Controller.SelectListBy測試項目("VOC");
            //var vocdic = voclist.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            //ddl揮發份VOC.DataSource = vocdic;
            //ddl揮發份VOC.DataValueField = "Key";
            //ddl揮發份VOC.DataTextField = "Value";
            //ddl揮發份VOC.DataBind();
            //ddl揮發份VOC.Items.Insert(0, new ListItem("請選擇", ""));//new

            //var 擠出率list = 測試條件選項Controller.SelectListBy測試項目("擠出率");
            //var 擠出率dic = 擠出率list.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            //ddl擠出率Extrusion.DataSource = 擠出率dic;
            //ddl擠出率Extrusion.DataValueField = "Key";
            //ddl擠出率Extrusion.DataTextField = "Value";
            //ddl擠出率Extrusion.DataBind();
            //ddl擠出率Extrusion.Items.Insert(0, new ListItem("請選擇", ""));//new 

            //var 儲存性list = 測試條件選項Controller.SelectListBy測試項目("儲存性");
            //var 儲存性dic = 儲存性list.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            //ddl儲存性觀察.DataSource = 儲存性dic;
            //ddl儲存性觀察.DataValueField = "Key";
            //ddl儲存性觀察.DataTextField = "Value";
            //ddl儲存性觀察.DataBind();
            //ddl儲存性觀察.Items.Insert(0, new ListItem("請選擇", ""));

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

            //var 固化Colorlst = 固化結果Controller.SelectListBy外觀結果("Color").ToList();
            //var 固化Colordic = 固化Colorlst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
            //chk固化外觀Color.DataSource = 固化Colordic;
            //chk固化外觀Color.DataValueField = "Key";
            //chk固化外觀Color.DataTextField = "Value";
            //chk固化外觀Color.DataBind();

            var 固化Claritylst = 固化結果Controller.SelectListBy外觀結果("Clarity").ToList();
            var 固化Claritydic = 固化Claritylst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
            chk固化外觀Clarity.DataSource = 固化Claritydic;
            chk固化外觀Clarity.DataValueField = "Key";
            chk固化外觀Clarity.DataTextField = "Value";
            chk固化外觀Clarity.DataBind();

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

            var Fluiditylst = 固化結果Controller.SelectListBy外觀結果("Fluidity").ToList();
            var Fluiditydic = Fluiditylst.ToDictionary(x => x.主鍵, x => x.子項目.Trim());
            chk固化外觀Appearance_Fluidity.DataSource = Fluiditydic;
            chk固化外觀Appearance_Fluidity.DataValueField = "Key";
            chk固化外觀Appearance_Fluidity.DataTextField = "Value";
            chk固化外觀Appearance_Fluidity.DataBind();
            //------------
            var 吸水率lst = 測試條件選項Controller.SelectListBy測試項目("Water Absorption").OrderBy(x => x.排序).ToList();
            var 吸水率dic = 吸水率lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            ddl吸水率.DataSource = 吸水率dic;
            ddl吸水率.DataValueField = "Key";
            ddl吸水率.DataTextField = "Value";
            ddl吸水率.DataBind();
            ddl吸水率.Items.Insert(0, new ListItem("Select", ""));
            //------------
            //var 冷熱衝擊lst = 測試條件選項Controller.SelectListBy測試項目("冷熱衝擊").ToList();
            //var 冷熱衝擊dic = 冷熱衝擊lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            //ddl冷熱衝擊TS.DataSource = 冷熱衝擊dic;
            //ddl冷熱衝擊TS.DataValueField = "Key";
            //ddl冷熱衝擊TS.DataTextField = "Value";
            //ddl冷熱衝擊TS.DataBind();ㄊ
            //ddl冷熱衝擊TS.Items.Insert(0, new ListItem("請選擇", ""));
            //------------
            var 耐黃變lst = 測試條件選項Controller.SelectListBy測試項目("Yellowing Test").ToList();
            var 耐黃變dic = 耐黃變lst.ToDictionary(x => x.主鍵, x => x.測試子項目.Trim());
            //耐黃變dic.Add(17, "QUV測試");
            //耐黃變dic.Add(18, "SUNUV測試");
            //耐黃變dic.Add(19, "Yellowing machine");
            ddl耐黃變測試.DataSource = 耐黃變dic;
            ddl耐黃變測試.DataValueField = "Key";
            ddl耐黃變測試.DataTextField = "Value";
            ddl耐黃變測試.DataBind();
            ddl耐黃變測試.Items.Insert(0, new ListItem("Select", ""));
            //------------
            //0:normal,1:cuttype
            var 剪切測試基材lst = 基材選項Controller.SelectListBy類型(0).ToList();
            var 剪切測試基材dic = 剪切測試基材lst.ToDictionary(x => x.主鍵, x => x.材料.Trim());
            chk剪切接著強度_測試基材.DataSource = 剪切測試基材dic;
            chk剪切接著強度_測試基材.DataValueField = "Key";
            chk剪切接著強度_測試基材.DataTextField = "Value";
            chk剪切接著強度_測試基材.DataBind();
            //0:normal,1:cuttype
            var 剝離測試基材lst = 基材選項Controller.SelectListBy類型(1).ToList();
            var 剝離測試基材dic = 剝離測試基材lst.ToDictionary(x => x.主鍵, x => x.材料.Trim());
            chk剝離接著強度_測試基材.DataSource = 剝離測試基材dic;
            chk剝離接著強度_測試基材.DataValueField = "Key";
            chk剝離接著強度_測試基材.DataTextField = "Value";
            chk剝離接著強度_測試基材.DataBind();

            //0:normal,1:cuttype
            var 接著測試基材lst = 基材選項Controller.SelectListBy類型(2).ToList();
            var 接著測試基材dic = 接著測試基材lst.ToDictionary(x => x.主鍵, x => x.材料.Trim());
            chk接著測試_基材.DataSource = 接著測試基材dic;
            chk接著測試_基材.DataValueField = "Key";
            chk接著測試_基材.DataTextField = "Value";
            chk接著測試_基材.DataBind();

            var 百格接著測試基材lst = 基材選項Controller.SelectListBy類型(3).ToList();
            var 百格接著測試基材dic = 百格接著測試基材lst.ToDictionary(x => x.主鍵, x => x.材料.Trim());
            chk百格接著測試_基材.DataSource = 百格接著測試基材dic;
            chk百格接著測試_基材.DataValueField = "Key";
            chk百格接著測試_基材.DataTextField = "Value";
            chk百格接著測試_基材.DataBind();

            var IP測試_基材lst = 基材選項Controller.SelectListBy類型(4).ToList();
            var IP測試_基材dic = IP測試_基材lst.ToDictionary(x => x.主鍵, x => x.材料.Trim());
            chkIP測試_基材.DataSource = IP測試_基材dic;
            chkIP測試_基材.DataValueField = "Key";
            chkIP測試_基材.DataTextField = "Value";
            chkIP測試_基材.DataBind();

            #endregion


            TextBox[] txtlst = {txt黏度_日期 ,txt固化行程_測試日期,txt硬度_測試日期,txt吸水率_測試日期
            ,txt抗張強度_測試日期,txt抗撕裂強度_測試日期,txt抗壓強度_測試日期,txt抗彎曲強度_測試日期
            ,txt剪切接著強度_測試日期 , txt剝離接著強度_測試日期, txt接著測試_測試日期, txt百格接著測試_測試日期
            ,txt球壓測試_測試日期
            ,txt耐衝擊測試IZOD_測試日期,txt絕緣阻抗IR測試日期,txt電弧阻抗D495_測試日期,txt介電常數與逸散因子_測試日期
            ,txt導熱率_測試日期
            //,txt導熱率_測試日期,txt熱變形溫度_測試日期,txt反應熱_測試日期,txt玻璃轉化溫度_測試日期
            ,txt高溫測試_測試日期,txt低溫測試_測試日期,txt加嚴高濕測試_測試日期,txt耐黃變_測試日期,txtUV測試_測試日期
            ,txt耐化性測試_測試日期,txtIP測試_測試日期
            };

            foreach (TextBox txt in txtlst)
            {
                txt.Text = DateTime.Now.ToString("yyyy/MM/dd");
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("LoadData", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[LoadData]錯誤", null);
        }
    }
    private void LoadData()
    {
        try
        {
            //判斷是否複製案件
            if (Request.QueryString["oid"] != null)//edit
            {
                int goid = Convert.ToInt32(Request.QueryString["oid"]);
                if (goid == 0) return;
                RD測試分析結果紀錄表 data = RD測試分析結果紀錄表Controller.Get(goid);
                if (data != null && data.修改時間 == null)
                {
                    ddl主類別.Enabled = true;
                    ddl次類別.Enabled = true;
                    ddl子類別.Enabled = true;
                    txt實驗編號.Enabled = false;
                }
                else
                {
                    ddl主類別.Enabled = false;
                    ddl次類別.Enabled = false;
                    ddl子類別.Enabled = false;
                    txt實驗編號.Enabled = false;
                }
                btnSaveNew.Visible = true;
            }

            LoadRD製程項目();
            LoadRD測試結果();
            //----------
            int oid = Convert.ToInt32(Request.QueryString["oid"]);
            if (oid == 0) return;
            #region Thermal
            Load反應熱DSC(oid);
            Load玻璃轉化溫度TMATg(oid);
            //Load玻璃轉化溫度DSCTg(oid);
            Load玻璃轉化溫度DMA(oid);
            Load測試溫度範圍TGA(oid);
            //Load線性熱膨脹係數CLTE2(oid);
            //Load線性熱膨脹係數CLTE1(oid);
            #endregion
            #region Durability
            Load高溫高濕HTHH(oid);
            Load冷熱衝擊TS(oid);
            Load高溫測試(oid);
            Load低溫測試(oid);

            Load加嚴高濕測試(oid);
            Load耐黃變(oid);
            LoadUV測試(oid);
            Load耐化性測試(oid);
            LoadIP測試(oid);

            //Load耐鹽水測試結果SaltWater(oid);
            Load耐鹽水測試結果SaltWaterResults(oid);
            #endregion
            #region Analysis
            Load遠紅外線分析IR(oid);
            Load液相層析儀HPLC(oid);
            Load液相層析儀GPC(oid);
            #endregion
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("LoadData", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[LoadData]錯誤", null);
        }
    }

    private void LoadRD製程項目()
    {
        //oid確認為測試分析結果ID
        if (Request.QueryString["oid"] != null)//edit
        {
            int oid = Convert.ToInt32(Request.QueryString["oid"]);
            if (oid == 0) return;

            //編輯時，實驗編號與主次類別不允許修改
            //如果沒有實驗編號，就可開啟
            if (!string.IsNullOrWhiteSpace(txt實驗編號.Text))
            {
                txt實驗編號.Enabled = false;
                ddl主類別.Enabled = false;
                ddl次類別.Enabled = false;
            }

            RD測試分析結果紀錄表 分析結果data = RD測試分析結果紀錄表Controller.Get(oid);
            if (分析結果data != null)
            {
                RD製程實驗紀錄表 data = RD製程實驗紀錄表Controller.Get(分析結果data.實驗記錄表主鍵 ?? 0);
                if (data == null) return;
                txt實驗日期.Text = data.日期.HasValue ? data.日期.Value.ToString("yyyy/MM/dd") : "";
                txt溫度.Text = data.溫度;
                txt濕度.Text = data.濕度;

                //ddl主類別.Items.Clear();
                //Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
                //ddl主類別.DataSource = dicGlue;
                //ddl主類別.DataValueField = "Key";
                //ddl主類別.DataTextField = "Value";
                //ddl主類別.DataBind();
                //ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));
                //robbiewu 2025.04.11 由於使用這件資料可能大小寫不同如Epoxy改成epoxy，會造成無法對應，故變更-其他自類別與次類別皆準確對應
                //ddl主類別.SelectedValue = data.主類別;
                foreach (ListItem lm in ddl主類別.Items)
                {
                    if (lm.Text.ToLower() == data.主類別.ToLower())
                    {
                        lm.Selected = true;
                    }
                }

                //次類別需依照主類別載入切換
                ddl次類別.Items.Clear();
                List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(data.主類別).Select(x => x.次類別).ToList();
                if (dicGlueSub != null)
                {
                    ddl次類別.DataSource = dicGlueSub.Distinct();
                    ddl次類別.DataBind();
                }
                ddl次類別.Items.Insert(0, new ListItem("Select", ""));
                ddl次類別.SelectedValue = data.次類別;
                //-----
                ddl子類別.Items.Clear();
                if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue) && !string.IsNullOrWhiteSpace(ddl次類別.SelectedValue))
                {
                    List<string> dicGlueMin = 膠材類別維護Controller.SelectListBy主次類別(ddl主類別.SelectedValue, ddl次類別.SelectedValue).Select(x => x.子類別).ToList();
                    if (dicGlueMin != null)
                    {
                        ddl子類別.DataSource = dicGlueMin.Distinct();
                        ddl子類別.DataBind();
                        ddl子類別.Items.Insert(0, new ListItem("Select", ""));
                    }
                    ddl子類別.SelectedValue = data.子類別;
                }

                txt實驗編號.Text = data.實驗編號;

                Set勾選資料(data.應用目的, chk應用目的, null);
                //ddl客戶編號.SelectedValue = data.客戶編號;
                //載入客戶編號資料(data.客戶編號);
                //List<string> 固化外觀Color = new List<string>();
                //for (int i = 0; i < chk固化外觀Color.Items.Count; i++)
                //{
                //    if (chk固化外觀Color.Items[i].Selected)
                //    {
                //        固化外觀Color.Add(chk固化外觀Color.Items[i].Value);
                //    }
                //}

                txt產品編號.Text = data.產品編號;

                string 實驗步驟 = data.實驗步驟;
                //List<string> dlist = new List<string>();
                List<實驗區欄位> 實驗區list = new List<實驗區欄位>();
                if (!string.IsNullOrWhiteSpace(實驗步驟))
                {
                    List<實驗區欄位> dlist = JsonConvert.DeserializeObject<List<實驗區欄位>>(實驗步驟);

                    實驗區列表.DataSource = dlist;
                    實驗區列表.DataBind();

                    取得實驗區Total(dlist);
                    Check預烘項目(實驗區列表);
                }
            }
        }
    }

    private void LoadRD測試結果()
    {
        #region RD測試結果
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
                    //ddl主類別.SelectedValue = 製程實驗data.主類別;
                    foreach (ListItem lm in ddl主類別.Items)
                    {
                        if (lm.Text.ToLower() == 製程實驗data.主類別.ToLower())
                        {
                            lm.Selected = true;
                        }
                    }

                    ddl次類別.Items.Clear();
                    List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(製程實驗data.主類別).Select(x => x.次類別).ToList();
                    if (dicGlueSub != null)
                    {
                        ddl次類別.DataSource = dicGlueSub.Distinct();
                        ddl次類別.DataBind();
                    }
                    ddl次類別.Items.Insert(0, new ListItem("Select", ""));
                    //ddl次類別.SelectedValue = 製程實驗data.次類別;
                    foreach (ListItem lm in ddl次類別.Items)
                    {
                        if (lm.Text == 製程實驗data.次類別)
                        {
                            lm.Selected = true;
                        }
                    }
                    //-----
                    ddl子類別.Items.Clear();
                    if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue) && !string.IsNullOrWhiteSpace(ddl次類別.SelectedValue))
                    {
                        List<string> dicGlueMin = 膠材類別維護Controller.SelectListBy主次類別(ddl主類別.SelectedValue, ddl次類別.SelectedValue).Where(x => !string.IsNullOrWhiteSpace(x.子類別)).Select(x => x.子類別).ToList();
                        if (dicGlueMin != null && dicGlueMin.Count > 0)
                        {
                            ddl子類別.DataSource = dicGlueMin.Distinct();
                            ddl子類別.DataBind();
                            ddl子類別.Items.Insert(0, new ListItem("Select", ""));
                        }

                        //ddl子類別.SelectedValue = data.子類別;
                        foreach (ListItem lm in ddl子類別.Items)
                        {
                            if (lm.Text == data.子類別)
                            {
                                lm.Selected = true;
                            }
                        }
                    }
                    //----
                    //ddl實驗編號.SelectedItem.Text = 製程實驗data.實驗編號;
                    txt實驗編號.Text = 製程實驗data.實驗編號;
                    txt配方編號.Text = 製程實驗data.配方編號;
                    //string 實驗步驟 = data.實驗步驟;
                }
                //-----------------
                畫面欄位依類別判斷(ddl主類別.SelectedValue, ddl次類別.SelectedValue);
                Load固化行程選項(ddl主類別.SelectedValue);
                txtComment.Text = data.備註;
                rbQuality.SelectedValue = data.等級;
                //----------------
                string 測試分析結果 = data.測試分析結果;
                if (!string.IsNullOrWhiteSpace(測試分析結果))
                {
                    ResultData rd = JsonConvert.DeserializeObject<ResultData>(測試分析結果);

                    SetInputData(rd);
                }
            }
        }
        #endregion
    }

    private void Load固化行程選項(string 主類別)
    {
        if (string.IsNullOrWhiteSpace(主類別)) return;

        ddl固化行程Cure.Items.Clear();
        ddlUV固化行程.Items.Clear();
        //if (主類別 != "UV")
        //{
        var 固化行程lst = 固化行程選項Controller.SelectListBy主類別(主類別).ToList();
        var 固化行程dic = 固化行程lst.ToDictionary(x => x.主鍵, x => x.固化條件.Trim());
        ddl固化行程Cure.DataSource = 固化行程dic;
        ddl固化行程Cure.DataValueField = "Key";
        ddl固化行程Cure.DataTextField = "Value";
        ddl固化行程Cure.DataBind();
        ddl固化行程Cure.Items.Insert(0, new ListItem("Select", ""));
        //}
        //else
        //{
        var 固化行程UVlst = 固化行程選項Controller.SelectListBy主類別("UV").ToList();
        var 固化行程UVdic = 固化行程UVlst.ToDictionary(x => x.主鍵, x => x.固化條件.Trim());
        ddlUV固化行程.DataSource = 固化行程UVdic;
        ddlUV固化行程.DataValueField = "Key";
        ddlUV固化行程.DataTextField = "Value";
        ddlUV固化行程.DataBind();
        ddlUV固化行程.Items.Insert(0, new ListItem("Select", ""));
        //}
    }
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
    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            string 主類別data = ddl主類別.SelectedValue;
            if (hid主類別ChangeYN.Value == "Y")
            {
                ddl次類別.Items.Clear();
                if (!string.IsNullOrWhiteSpace(主類別data))
                {
                    List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(主類別data).Select(x => x.次類別).ToList();
                    if (dicGlueSub != null)
                    {
                        ddl次類別.DataSource = dicGlueSub.Distinct();
                        //ddl主類別.DataValueField = "Key";
                        //ddl主類別.DataTextField = "Value";
                        ddl次類別.DataBind();
                    }

                    Load固化行程選項(主類別data);
                }
                ddl次類別.Items.Insert(0, new ListItem("Select", ""));

                //如果複製後案件ddl主類別會開啟，有變動將資料清空。如果新增本來就是空資料不影響。
                ResultData rd = new ResultData();
                SetInputData(rd);
            }
            else
            {
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                RD測試分析結果紀錄表 分析結果data = RD測試分析結果紀錄表Controller.Get(oid);
                if (分析結果data != null)
                {
                    ddl主類別.SelectedValue = 分析結果data.主類別;
                    hid主類別ChangeYN.Value = "";
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("ddl主類別_SelectedIndexChanged", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[ddl主類別_SelectedIndexChanged]錯誤", null);
        }

    }
    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        try
        {
            string 次類別data = ddl次類別.SelectedValue;
            int oid = Convert.ToInt32(Request.QueryString["oid"]);
            //第一次新增才指定實驗編號，其他編輯就維持，且無法修改。
            if (oid == 0)
            {
                //取得各類別最新一碼實驗編號
                txt實驗編號.Text = RD製程實驗紀錄表Controller.GetNewCustID(txt實驗日期.Text);
                //畫面欄位依類別判斷(ddl主類別.SelectedValue, 次類別data);
            }
            畫面欄位依類別判斷(ddl主類別.SelectedValue, 次類別data);

            ddl子類別.Items.Clear();
            if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue) && !string.IsNullOrWhiteSpace(次類別data))
            {
                List<string> dicGlueMin = 膠材類別維護Controller.SelectListBy主次類別(ddl主類別.SelectedValue, 次類別data).Select(x => x.子類別).ToList();
                if (dicGlueMin != null)
                {
                    ddl子類別.DataSource = dicGlueMin.Distinct();
                    ddl子類別.DataBind();
                    ddl子類別.Items.Insert(0, new ListItem("Select", ""));
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("ddl次類別_SelectedIndexChanged", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[ddl次類別_SelectedIndexChanged]錯誤", null);
        }
    }

    //protected void ddl客戶編號_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    載入客戶編號資料(ddl客戶編號.SelectedValue);
    //}

    //private void 載入客戶編號資料(string 客戶編號)
    //{
    //    if (!string.IsNullOrWhiteSpace(客戶編號))
    //    {
    //        Dictionary<string, string> dicCust = 客戶管理維護Controller.GetAll().ToDictionary(x => x.編號, y => y.名稱);
    //        string outvalue = string.Empty;
    //        if (dicCust.TryGetValue(客戶編號, out outvalue))
    //        {
    //            txt客戶編號.Text = outvalue;
    //        }
    //    }
    //}
    //private void 載入產品編號資料(string 產品編號)
    //{
    //    if (!string.IsNullOrWhiteSpace(產品編號))
    //    {
    //        Dictionary<string, string> dicCust = 產品資料表Controller.GetAll();
    //        string outvalue = string.Empty;
    //        if (dicCust.TryGetValue(產品編號, out outvalue))
    //        {
    //            txt產品編號.Text = outvalue;
    //        }
    //    }
    //}

    //protected void ddl產品編號_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    載入產品編號資料(ddl產品編號.SelectedValue);
    //    //Dictionary<string, string> dicCust = 產品資料表Controller.GetAll();
    //    //string outvalue = string.Empty;
    //    //if (dicCust.TryGetValue(ddl產品編號.SelectedValue, out outvalue))
    //    //{
    //    //    txt產品編號.Text = outvalue;
    //    //}
    //}

    #endregion

    #region 實驗區相關函式

    private List<實驗區欄位> 取得現有實驗區列表畫面資料()
    {
        Repeater[] rep = { 實驗區列表 };
        //CheckBox[] ck = { itemchk };
        string[] colum = { "實驗區_原料名稱", "實驗區_比例", "實驗區_倍數", "實驗區_秤重量", "實驗區_批號", "實驗區_內容資料" };//固定顯示欄位
        Label[] _lbl = new Label[colum.Length];

        List<實驗區欄位> List = new List<實驗區欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < colum.Length; x++)
                {
                    _lbl[x] = (Label)rep[i].Items[j].FindControl(colum[x].ToString());
                }
                CheckBox ck = (CheckBox)rep[i].Items[j].FindControl("itemchk");
                //隱藏欄位
                //HiddenField 違反法條編號 = (HiddenField)rep[i].Items[j].FindControl("違反法條編號");
                //HiddenField 違反法條_其他內容 = (HiddenField)rep[i].Items[j].FindControl("違反法條_其他內容");

                HiddenField hid秤重量單位 = (HiddenField)rep[i].Items[j].FindControl("hid秤重量單位");

                實驗區欄位 p = new 實驗區欄位();
                p.itemchk = ck.Checked;
                p.序號 = j;
                p.原料名稱 = _lbl[0].Text;
                p.比例 = _lbl[1].Text;
                p.倍數 = _lbl[2].Text;
                p.秤重量 = _lbl[3].Text;
                p.單位 = hid秤重量單位.Value;
                p.批號 = _lbl[4].Text;
                p.內容資料 = _lbl[5].Text;

                List.Add(p);
            }
        }
        return List;
    }

    //-------------------

    protected void 實驗區修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        string[] colum = { "實驗區_原料名稱", "實驗區_比例", "實驗區_倍數", "實驗區_秤重量", "實驗區_批號", "實驗區_內容資料" };
        Label[] _lbl = new Label[colum.Length];

        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料().ToList();
        Repeater rep = 實驗區列表;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    string script = string.Format("div實驗區Add('{0}','{1}','{2}','{3}','{4}','{5}','{6}','{7}');"
                        , selindex
                        , data.原料名稱
                        , data.比例
                        , data.倍數
                        , data.秤重量
                        , data.單位
                        , data.批號
                        , data.內容資料
                        );
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", script, true);
                }
                break;
            case "MoveUp":
                int idxUp = int.Parse(selindex);
                if (idxUp != 0)
                {
                    var Updata = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                    qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                    qList.Insert(idxUp - 1, Updata);
                }
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "MoveDown":
                int idxDn = int.Parse(selindex);
                if (idxDn != (qList.Count - 1))
                {
                    var Downdata = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                    qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                    qList.Insert(idxDn + 1, Downdata);
                }
                rep.DataSource = qList;
                rep.DataBind();
                break;
        }
    }

    protected void 原料新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.倍數 = hid_txt實驗區_倍數.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.單位 = hid_txt實驗區_秤重量單位.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = hid_txt實驗區_原料名稱.Value;
            p.比例 = hid_txt實驗區_比例.Value;
            p.倍數 = hid_txt實驗區_倍數.Value;
            p.秤重量 = hid_txt實驗區_秤重量.Value;
            p.單位 = hid_txt實驗區_秤重量單位.Value;
            p.批號 = hid_txt實驗區_批號.Value;
            p.內容資料 = hid_txt實驗區_內容資料.Value;
            var mdata = 產品原料表Controller.SelectListBy編號(hid_txt實驗區_原料名稱.Value).FirstOrDefault();
            if (mdata != null)
            {
                p.材料資訊 = mdata.名稱;
            }
            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();

        取得實驗區Total(qList);
        Check預烘項目(實驗區列表);
    }

    protected void 混合新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            //string[] ary = ["Area手攪拌混合",
            //    "Area混合機D",
            //    "Area混合機H",
            //    "Area混合機PD",
            //    "Area混練機M",
            //    "Area混練機R",
            //    "Area混練機K",
            //    "Area混合機MT" ,
            //    "Area真空攪拌混合",
            //    "Area抽真空"];
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = hid_txt實驗區_原料名稱.Value;
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
        Check預烘項目(實驗區列表);
    }
    protected void 加熱新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else if (qList.Any(x => x.itemchk == true))//如果有任何一個有勾選(預烘)
        {
            var datalst = qList.Where(x => x.itemchk == true).ToList();
            foreach (實驗區欄位 data in datalst)
            {
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "Heat";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
        Check預烘項目(實驗區列表);
    }

    protected void 冷卻新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        //編輯模式
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "Cool";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
        Check預烘項目(實驗區列表);
    }
    protected void 過濾新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        else
        {
            實驗區欄位 p = new 實驗區欄位();
            p.序號 = j++;
            p.原料名稱 = "Filter";
            p.比例 = "";
            p.秤重量 = "";
            p.批號 = "";
            p.內容資料 = hid_txt實驗區_內容資料.Value;

            qList.Add(p);
        }

        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();
        Check預烘項目(實驗區列表);
    }

    protected void 實驗區新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = 實驗區列表.Items.Count;
        List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid_實驗區editidx.Value))
        {
            int index = Int32.Parse(hid_實驗區editidx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.原料名稱 = hid_txt實驗區_原料名稱.Value;
                data.比例 = hid_txt實驗區_比例.Value;
                data.倍數 = hid_txt實驗區_倍數.Value;
                data.秤重量 = hid_txt實驗區_秤重量.Value;
                data.單位 = hid_txt實驗區_秤重量單位.Value;
                data.批號 = hid_txt實驗區_批號.Value;
                data.內容資料 = hid_txt實驗區_內容資料.Value;
            }
        }
        //else
        //{
        //    實驗區欄位 p = new 實驗區欄位();
        //    p.序號 = j++;
        //    p.原料名稱 = "過濾";
        //    p.比例 = "";
        //    p.秤重量 = "";
        //    p.內容資料 = hid_txt實驗區_內容資料.Value;

        //    qList.Add(p);
        //}



        實驗區列表.DataSource = qList;
        實驗區列表.DataBind();

        取得實驗區Total(qList);
        Check預烘項目(實驗區列表);
    }
    protected void 實驗區_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            string[] arylist = { "Mix", "Heat", "Cool", "Filter" };
            Label lbl = (Label)e.Item.FindControl("實驗區_原料名稱");
            if (!arylist.Any(x => lbl.Text.Contains(x)))
            {
                var mdata = 產品原料表Controller.SelectListBy編號(lbl.Text).FirstOrDefault();
                if (mdata != null)
                {
                    lbl.ToolTip = mdata.名稱;
                }
            }
        }
    }
    private void 取得實驗區Total(List<實驗區欄位> dlist)
    {
        List<實驗區欄位> totallist = new List<實驗區欄位>();
        實驗區欄位 total = new 實驗區欄位();
        Double Kgnum = dlist.Where(x => x.單位 == "Kg" && x.秤重量 != "").Sum(x => Convert.ToDouble(x.秤重量));
        Double gnum = dlist.Where(x => x.單位 == "g" && x.秤重量 != "").Sum(x => Convert.ToDouble(x.秤重量));
        Double scalenum = dlist.Where(x => x.比例 != "").Sum(x => Double.Parse(x.比例));

        total.比例 = scalenum.ToString();
        total.秤重量 = (Kgnum * 1000 + gnum).ToString();
        totallist.Add(total);

        //計算總和
        //List<實驗區欄位> totallist = new List<實驗區欄位>();
        //實驗區欄位 total = new 實驗區欄位();
        //int 比例 = 0;
        //int 秤重 = 0;
        //foreach (實驗區欄位 a in dlist)
        //{
        //    if (!string.IsNullOrWhiteSpace(a.比例) && !string.IsNullOrWhiteSpace(a.秤重量))
        //    {
        //        比例 += Convert.ToInt32(a.比例);
        //        秤重 += Convert.ToInt32(a.秤重量);
        //    }
        //}
        //total.比例 = 比例.ToString();
        //total.秤重量 = 秤重.ToString();
        //totallist.Add(total);

        加總列表.DataSource = totallist;
        加總列表.DataBind();
    }
    private void Check預烘項目(Repeater rep)
    {
        string[] arylist = { "Mix", "Heat", "Cool", "Filter" };

        for (int j = 0; j < rep.Items.Count; j++)
        {
            CheckBox ck = (CheckBox)rep.Items[j].FindControl("itemchk");
            Label 實驗區_原料名稱 = (Label)rep.Items[j].FindControl("實驗區_原料名稱");
            var GetExist = arylist.ToList().Where(x => 實驗區_原料名稱.Text.Contains(x)).FirstOrDefault();
            ck.Visible = GetExist != null ? false : true;
        }
    }
    //private bool Check預烘項目(string data)
    //{
    //    string[] arylist = { "混合", "加熱", "冷卻", "冷卻", "過濾" };
    //    var GetExist = arylist.ToList().Where(x => data.Contains(x)).FirstOrDefault();
    //    return  GetExist != null ? false : true;
    //}

    #endregion

    #region 測試項目結果-性質測試區

    //#region 配方編號
    //public class 配方編號欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 配方編號 { get; set; }
    //}
    //private string[] 配方編號colum = { "配方編號_配方編號" };//固定顯示欄位

    //private List<配方編號欄位> 取得現有配方編號列表畫面資料()
    //{
    //    Repeater[] rep = { Repeater配方編號 };

    //    TextBox[] _lbl = new TextBox[配方編號colum.Length];

    //    List<配方編號欄位> List = new List<配方編號欄位>();
    //    for (int i = 0; i < rep.Length; i++)
    //    {
    //        for (int j = 0; j < rep[i].Items.Count; j++)
    //        {
    //            for (int x = 0; x < 配方編號colum.Length; x++)
    //            {
    //                _lbl[x] = (TextBox)rep[i].Items[j].FindControl(配方編號colum[x].ToString());
    //            }
    //            配方編號欄位 p = new 配方編號欄位();
    //            p.序號 = j;
    //            p.配方編號 = _lbl[0].Text;

    //            List.Add(p);
    //        }
    //    }
    //    return List;
    //}
    //protected void 配方編號_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    //{
    //    if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
    //    {
    //        TextBox[] _txt = new TextBox[配方編號colum.Length];
    //        for (int i = 0; i < 配方編號colum.Length; i++)
    //        {
    //            _txt[i] = (TextBox)e.Item.FindControl(配方編號colum[i]);
    //            _txt[i].CssClass = "form-control";
    //            _txt[i].Attributes.Add("readonly", "readonly");
    //        }
    //    }
    //}

    //protected void 配方編號修改刪除(Object sender, CommandEventArgs e)
    //{
    //    string cmd = e.CommandName;
    //    string selindex = e.CommandArgument.ToString();
    //    TextBox[] _txt = new TextBox[配方編號colum.Length];

    //    List<配方編號欄位> qList = 取得現有配方編號列表畫面資料().ToList();
    //    Repeater rep = Repeater配方編號;
    //    switch (cmd)
    //    {
    //        case "del":
    //            qList.RemoveAll(x => x.序號 == int.Parse(selindex));
    //            rep.DataSource = qList;
    //            rep.DataBind();
    //            break;
    //        case "link":
    //            var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
    //            if (data != null)
    //            {
    //                var 紀錄表 = RD測試分析結果紀錄表Controller.SelectBy配方編號(data.配方編號);
    //                if (紀錄表 != null)
    //                {
    //                    Response.Redirect(string.Format("../Pages/PRS_DataInput.aspx?oid={0}", 紀錄表.主鍵));
    //                }
    //                else
    //                {
    //                    Response.Redirect(string.Format("../Pages/PRS_DataInput.aspx?oid=0&forma={0}", data.配方編號));
    //                }
    //            }

    //            break;
    //    }
    //}

    //protected void 配方編號新增後關閉_Trigger(object sender, EventArgs e)
    //{
    //    int j = Repeater配方編號.Items.Count;
    //    List<配方編號欄位> qList = 取得現有配方編號列表畫面資料();
    //    //判斷如果相同，就不另外加入
    //    if (qList.Count == 0 || !qList.Any(x => x.配方編號 == hidtxt配方編號_配方編號.Value))
    //    {
    //        配方編號欄位 p = new 配方編號欄位();
    //        p.序號 = j++;
    //        p.配方編號 = hidtxt配方編號_配方編號.Value;
    //        qList.Add(p);
    //    }
    //    Repeater配方編號.DataSource = qList;
    //    Repeater配方編號.DataBind();
    //}
    //#endregion

    #region 黏度

    private string[] 黏度colum = { "黏度_黏度", "黏度_轉速", "黏度_TI值", "黏度_轉子", "黏度_溫度", "黏度_日期" };//固定顯示欄位

    private List<黏度欄位> 取得現有黏度列表畫面資料()
    {
        Repeater[] rep = { Repeater黏度 };

        TextBox[] _lbl = new TextBox[黏度colum.Length];

        List<黏度欄位> List = new List<黏度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 黏度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(黏度colum[x].ToString());
                }
                黏度欄位 p = new 黏度欄位();
                p.序號 = j;
                p.黏度 = _lbl[0].Text;
                p.轉速 = _lbl[1].Text;
                p.TI值 = _lbl[2].Text;
                p.轉子 = _lbl[3].Text;
                p.溫度 = _lbl[4].Text;
                p.日期 = _lbl[5].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 黏度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[黏度colum.Length];
            for (int i = 0; i < 黏度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(黏度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 黏度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[黏度colum.Length];

        List<黏度欄位> qList = 取得現有黏度列表畫面資料().ToList();
        Repeater rep = Repeater黏度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                qList = 計算TI(qList);
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 黏度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(黏度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.黏度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_黏度")).Text;
                    r.轉速 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_轉速")).Text;
                    r.TI值 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_TI值")).Text;
                    r.轉子 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_轉子")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_溫度")).Text;
                    r.日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("黏度_日期")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 黏度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(黏度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }

                qList = 計算TI(qList);
                Repeater黏度.DataSource = qList;
                Repeater黏度.DataBind();

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
            case "MoveUp":
                int idxUp = int.Parse(selindex);
                if (idxUp != 0)
                {
                    var Updata = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                    qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                    qList.Insert(idxUp - 1, Updata);
                }
                qList = 計算TI(qList);
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "MoveDown":
                int idxDn = int.Parse(selindex);
                if (idxDn != (qList.Count - 1))
                {
                    var Downdata = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                    qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                    qList.Insert(idxDn + 1, Downdata);
                }
                qList = 計算TI(qList);
                rep.DataSource = qList;
                rep.DataBind();
                break;

        }
    }
    protected void 黏度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater黏度.Items.Count;
        List<黏度欄位> qList = 取得現有黏度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid黏度_idx.Value))
        {
            int index = Int32.Parse(hid黏度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.黏度 = hidtxt黏度_黏度.Value;
                data.轉速 = hidtxt黏度_轉速.Value;
                data.TI值 = hidtxt黏度_TI值.Value;
                data.轉子 = hidtxt黏度_轉子.Value;
                data.溫度 = hidtxt黏度_溫度.Value;
                data.日期 = hidtxt黏度_日期.Value;
            }
        }
        else
        {
            黏度欄位 p = new 黏度欄位();
            p.序號 = j++;

            p.黏度 = hidtxt黏度_黏度.Value;
            p.轉速 = hidtxt黏度_轉速.Value;
            p.TI值 = hidtxt黏度_TI值.Value;
            p.轉子 = hidtxt黏度_轉子.Value;
            p.溫度 = hidtxt黏度_溫度.Value;
            p.日期 = hidtxt黏度_日期.Value;

            qList.Add(p);
        }

        qList = 計算TI(qList);
        Repeater黏度.DataSource = qList;
        Repeater黏度.DataBind();

        //計算TI

    }

    private List<黏度欄位> 計算TI(List<黏度欄位> dlist)
    {
        if (dlist.Count % 2 != 0) return dlist;
        for (int i = 0; i < dlist.Count; i += 2)
        {
            string cps1 = dlist[i].黏度;
            string cps2 = dlist[i + 1].黏度;
            double t1 = 0, t2 = 0, ti = 0;
            if (double.TryParse(cps1, out t1) && double.TryParse(cps2, out t2))
            {
                t1 = t1 == 0 ? 1 : t1;
                ti = Math.Round(t2 / t1, 2);
                dlist[i].TI值 = "";
                dlist[i + 1].TI值 = ti.ToString();
            }
        }
        return dlist;
    }
    #endregion

    #region 固化行程
    private string[] 固化行程colum = { "固化行程_方法", "固化行程_溫度", "固化行程_時間", "固化行程_單位", "固化行程_測試日期" };//固定顯示欄位
    private List<固化行程欄位> 取得現有固化行程列表畫面資料()
    {
        Repeater[] rep = { Repeater固化行程 };

        TextBox[] _lbl = new TextBox[固化行程colum.Length];

        List<固化行程欄位> List = new List<固化行程欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 固化行程colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(固化行程colum[x].ToString());
                }
                固化行程欄位 p = new 固化行程欄位();
                p.序號 = j;
                p.方法 = _lbl[0].Text;
                p.溫度 = _lbl[1].Text;
                p.時間 = _lbl[2].Text;
                p.單位 = _lbl[3].Text;
                p.測試日期 = _lbl[4].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 固化行程_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[固化行程colum.Length];
            for (int i = 0; i < 固化行程colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(固化行程colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 固化行程修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[固化行程colum.Length];

        List<固化行程欄位> qList = 取得現有固化行程列表畫面資料().ToList();
        Repeater rep = Repeater固化行程;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 固化行程colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(固化行程colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.方法 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("固化行程_方法")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("固化行程_溫度")).Text;
                    r.時間 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("固化行程_時間")).Text;
                    r.單位 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("固化行程_單位")).Text;
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("固化行程_測試日期")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 固化行程colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(固化行程colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 固化行程新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater固化行程.Items.Count;
        List<固化行程欄位> qList = 取得現有固化行程列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid固化行程_idx.Value))
        {
            int index = Int32.Parse(hid固化行程_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.方法 = hidtxt固化行程_方法.Value;
                data.溫度 = hidtxt固化行程_溫度.Value;
                data.時間 = hidtxt固化行程_時間.Value;
                data.單位 = hidtxt固化行程_單位.Value;
                data.測試日期 = hidtxt固化行程_測試日期.Value;
            }
        }
        else
        {
            固化行程欄位 p = new 固化行程欄位();
            p.序號 = j++;
            p.方法 = hidtxt固化行程_方法.Value;
            p.溫度 = hidtxt固化行程_溫度.Value;
            p.時間 = hidtxt固化行程_時間.Value;
            p.單位 = hidtxt固化行程_單位.Value;
            p.測試日期 = hidtxt固化行程_測試日期.Value;

            qList.Add(p);
        }

        Repeater固化行程.DataSource = qList;
        Repeater固化行程.DataBind();
    }
    #endregion

    #region 硬度
    private string[] 硬度colum = { "硬度_硬度計", "硬度", "硬度_位置", "硬度_溫度", "硬度_測試日期", "硬度_備註" };//固定顯示欄位
    private List<硬度欄位> 取得現有硬度列表畫面資料()
    {
        Repeater[] rep = { Repeater硬度 };

        TextBox[] _lbl = new TextBox[硬度colum.Length];

        List<硬度欄位> List = new List<硬度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 硬度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(硬度colum[x].ToString());
                }
                硬度欄位 p = new 硬度欄位();
                p.序號 = j;
                p.硬度計 = _lbl[0].Text;
                p.硬度 = _lbl[1].Text;
                p.測試位置 = _lbl[2].Text;
                p.測試溫度 = _lbl[3].Text;
                p.測試日期 = _lbl[4].Text;
                p.備註 = _lbl[5].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 硬度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[硬度colum.Length];
            for (int i = 0; i < 硬度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(硬度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 硬度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[硬度colum.Length];

        List<硬度欄位> qList = 取得現有硬度列表畫面資料().ToList();
        Repeater rep = Repeater硬度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 硬度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(硬度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    //r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_測試日期")).Text;
                    //r.拉伸率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_拉伸率")).Text;
                    //r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_強度")).Text;
                    //r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_溫度")).Text;

                    r.硬度計 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_硬度計")).Text;
                    r.硬度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度")).Text;
                    r.測試位置 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_位置")).Text;
                    r.測試溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_溫度")).Text;
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_測試日期")).Text;
                    r.備註 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("硬度_備註")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 硬度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(硬度colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 硬度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater硬度.Items.Count;
        List<硬度欄位> qList = 取得現有硬度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid硬度_idx.Value))
        {
            int index = Int32.Parse(hid硬度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.硬度計 = hidtxt硬度_硬度計.Value;
                data.硬度 = hidtxt硬度.Value;
                data.測試位置 = hidtxt硬度_位置.Value;
                data.測試溫度 = hidtxt硬度_溫度.Value;
                data.測試日期 = hidtxt硬度_測試日期.Value;
                data.備註 = hidtxt硬度_備註.Value;
            }
        }
        else
        {
            硬度欄位 p = new 硬度欄位();
            p.序號 = j++;
            p.硬度計 = hidtxt硬度_硬度計.Value;
            p.硬度 = hidtxt硬度.Value;
            p.測試位置 = hidtxt硬度_位置.Value;
            p.測試溫度 = hidtxt硬度_溫度.Value;
            p.測試日期 = hidtxt硬度_測試日期.Value;
            p.備註 = hidtxt硬度_備註.Value;

            qList.Add(p);
        }

        Repeater硬度.DataSource = qList;
        Repeater硬度.DataBind();
    }
    #endregion
    #region 吸水率
    private string[] 吸水率colum = { "吸水率_方法", "吸水率_溫度", "吸水率_時間", "吸水率_單位", "吸水率_吸水率", "吸水率_測試日期" };//固定顯示欄位
    private List<吸水率欄位> 取得現有吸水率列表畫面資料()
    {
        Repeater[] rep = { Repeater吸水率 };

        TextBox[] _lbl = new TextBox[吸水率colum.Length];

        List<吸水率欄位> List = new List<吸水率欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 吸水率colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(吸水率colum[x].ToString());
                }
                吸水率欄位 p = new 吸水率欄位();
                p.序號 = j;
                p.吸水率Testmothod = _lbl[0].Text;
                p.溫度 = _lbl[1].Text;
                p.時間 = _lbl[2].Text;
                p.單位 = _lbl[3].Text;
                p.吸水率WA = _lbl[4].Text;
                p.測試日期 = _lbl[5].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 吸水率_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[吸水率colum.Length];
            for (int i = 0; i < 吸水率colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(吸水率colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 吸水率修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[吸水率colum.Length];

        List<吸水率欄位> qList = 取得現有吸水率列表畫面資料().ToList();
        Repeater rep = Repeater吸水率;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 吸水率colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(吸水率colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    //r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_測試日期")).Text;
                    //r.拉伸率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_拉伸率")).Text;
                    //r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_強度")).Text;
                    //r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_溫度")).Text;

                    r.吸水率Testmothod = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_方法")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_溫度")).Text;
                    r.時間 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_時間")).Text;
                    r.單位 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_單位")).Text;
                    r.吸水率WA = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_吸水率")).Text;
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("吸水率_測試日期")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 吸水率colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(吸水率colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 吸水率新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater吸水率.Items.Count;
        List<吸水率欄位> qList = 取得現有吸水率列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid吸水率_idx.Value))
        {
            int index = Int32.Parse(hid吸水率_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.吸水率Testmothod = hidtxt吸水率_方法.Value;
                data.溫度 = hidtxt吸水率_溫度.Value;
                data.時間 = hidtxt吸水率_時間.Value;
                data.單位 = hidtxt吸水率_單位.Value;
                data.吸水率WA = hidtxt吸水率.Value;
                data.測試日期 = hidtxt吸水率_測試日期.Value;
            }
        }
        else
        {
            吸水率欄位 p = new 吸水率欄位();
            p.序號 = j++;
            p.吸水率Testmothod = hidtxt吸水率_方法.Value;
            p.溫度 = hidtxt吸水率_溫度.Value;
            p.時間 = hidtxt吸水率_時間.Value;
            p.單位 = hidtxt吸水率_單位.Value;
            p.吸水率WA = hidtxt吸水率.Value;
            p.測試日期 = hidtxt吸水率_測試日期.Value;

            qList.Add(p);
        }

        Repeater吸水率.DataSource = qList;
        Repeater吸水率.DataBind();
    }
    #endregion

    #region Mechenical

    #region 抗張強度

    private string[] 抗張強度colum = { "抗張強度_測試日期", "抗張強度_強度", "抗張強度_拉伸率", "抗張強度_溫度" };//固定顯示欄位
    //private class 抗張強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 拉伸率 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<抗張強度欄位> 取得現有抗張強度列表畫面資料()
    {
        Repeater[] rep = { Repeater抗張強度 };

        TextBox[] _lbl = new TextBox[抗張強度colum.Length];

        List<抗張強度欄位> List = new List<抗張強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 抗張強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(抗張強度colum[x].ToString());
                }
                抗張強度欄位 p = new 抗張強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.強度 = _lbl[1].Text;
                p.拉伸率 = _lbl[2].Text;
                p.溫度 = _lbl[3].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 抗張強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[抗張強度colum.Length];
            for (int i = 0; i < 抗張強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(抗張強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 抗張強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[抗張強度colum.Length];

        List<抗張強度欄位> qList = 取得現有抗張強度列表畫面資料().ToList();
        Repeater rep = Repeater抗張強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 抗張強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗張強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗張強度_測試日期")).Text;
                    r.拉伸率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗張強度_拉伸率")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗張強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗張強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 抗張強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗張強度colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 抗張強度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater抗張強度.Items.Count;
        List<抗張強度欄位> qList = 取得現有抗張強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid抗張強度_idx.Value))
        {
            int index = Int32.Parse(hid抗張強度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt抗張強度_測試日期.Value;
                data.拉伸率 = hidtxt抗張強度_拉伸率.Value;
                data.強度 = hidtxt抗張強度_強度.Value;
                data.溫度 = hidtxt抗張強度_溫度.Value;
            }
        }
        else
        {
            抗張強度欄位 p = new 抗張強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt抗張強度_測試日期.Value;
            p.拉伸率 = hidtxt抗張強度_拉伸率.Value;
            p.強度 = hidtxt抗張強度_強度.Value;
            p.溫度 = hidtxt抗張強度_溫度.Value;

            qList.Add(p);
        }

        Repeater抗張強度.DataSource = qList;
        Repeater抗張強度.DataBind();
    }
    #endregion
    #region 抗撕裂強度

    private string[] 抗撕裂強度colum = { "抗撕裂強度_測試日期", "抗撕裂強度_強度", "抗撕裂強度_溫度" };//固定顯示欄位
    //private class 抗撕裂強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<抗撕裂強度欄位> 取得現有抗撕裂強度列表畫面資料()
    {
        Repeater[] rep = { Repeater抗撕裂強度 };

        TextBox[] _lbl = new TextBox[抗撕裂強度colum.Length];

        List<抗撕裂強度欄位> List = new List<抗撕裂強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 抗撕裂強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(抗撕裂強度colum[x].ToString());
                }
                抗撕裂強度欄位 p = new 抗撕裂強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.強度 = _lbl[1].Text;
                p.溫度 = _lbl[2].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 抗撕裂強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[抗撕裂強度colum.Length];
            for (int i = 0; i < 抗撕裂強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(抗撕裂強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 抗撕裂強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[抗撕裂強度colum.Length];

        List<抗撕裂強度欄位> qList = 取得現有抗撕裂強度列表畫面資料().ToList();
        Repeater rep = Repeater抗撕裂強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 抗撕裂強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗撕裂強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗撕裂強度_測試日期")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗撕裂強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗撕裂強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 抗撕裂強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗撕裂強度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 抗撕裂強度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater抗撕裂強度.Items.Count;
        List<抗撕裂強度欄位> qList = 取得現有抗撕裂強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid抗撕裂強度_idx.Value))
        {
            int index = Int32.Parse(hid抗撕裂強度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt抗撕裂強度_測試日期.Value;
                data.強度 = hidtxt抗撕裂強度_強度.Value;
                data.溫度 = hidtxt抗撕裂強度_溫度.Value;
            }
        }
        else
        {
            抗撕裂強度欄位 p = new 抗撕裂強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt抗撕裂強度_測試日期.Value;
            p.強度 = hidtxt抗撕裂強度_強度.Value;
            p.溫度 = hidtxt抗撕裂強度_溫度.Value;

            qList.Add(p);
        }

        Repeater抗撕裂強度.DataSource = qList;
        Repeater抗撕裂強度.DataBind();
    }
    #endregion
    #region 抗壓強度

    private string[] 抗壓強度colum = { "抗壓強度_測試日期", "抗壓強度_強度", "抗壓強度_溫度" };//固定顯示欄位
    //private class 抗壓強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<抗壓強度欄位> 取得現有抗壓強度列表畫面資料()
    {
        Repeater[] rep = { Repeater抗壓強度 };

        TextBox[] _lbl = new TextBox[抗壓強度colum.Length];

        List<抗壓強度欄位> List = new List<抗壓強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 抗壓強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(抗壓強度colum[x].ToString());
                }
                抗壓強度欄位 p = new 抗壓強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.強度 = _lbl[1].Text;
                p.溫度 = _lbl[2].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 抗壓強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[抗壓強度colum.Length];
            for (int i = 0; i < 抗壓強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(抗壓強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 抗壓強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[抗壓強度colum.Length];

        List<抗壓強度欄位> qList = 取得現有抗壓強度列表畫面資料().ToList();
        Repeater rep = Repeater抗壓強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 抗壓強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗壓強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗壓強度_測試日期")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗壓強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗壓強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 抗壓強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗壓強度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 抗壓強度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater抗壓強度.Items.Count;
        List<抗壓強度欄位> qList = 取得現有抗壓強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid抗壓強度_idx.Value))
        {
            int index = Int32.Parse(hid抗壓強度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt抗壓強度_測試日期.Value;
                data.強度 = hidtxt抗壓強度_強度.Value;
                data.溫度 = hidtxt抗壓強度_溫度.Value;
            }
        }
        else
        {
            抗壓強度欄位 p = new 抗壓強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt抗壓強度_測試日期.Value;
            p.強度 = hidtxt抗壓強度_強度.Value;
            p.溫度 = hidtxt抗壓強度_溫度.Value;

            qList.Add(p);
        }

        Repeater抗壓強度.DataSource = qList;
        Repeater抗壓強度.DataBind();
    }
    #endregion
    #region 抗彎曲強度

    private string[] 抗彎曲強度colum = { "抗彎曲強度_測試日期", "抗彎曲強度_強度", "抗彎曲強度_溫度" };//固定顯示欄位
    //private class 抗彎曲強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<抗彎曲強度欄位> 取得現有抗彎曲強度列表畫面資料()
    {
        Repeater[] rep = { Repeater抗彎曲強度 };

        TextBox[] _lbl = new TextBox[抗彎曲強度colum.Length];

        List<抗彎曲強度欄位> List = new List<抗彎曲強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 抗彎曲強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(抗彎曲強度colum[x].ToString());
                }
                抗彎曲強度欄位 p = new 抗彎曲強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.強度 = _lbl[1].Text;
                p.溫度 = _lbl[2].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 抗彎曲強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[抗彎曲強度colum.Length];
            for (int i = 0; i < 抗彎曲強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(抗彎曲強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 抗彎曲強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[抗彎曲強度colum.Length];

        List<抗彎曲強度欄位> qList = 取得現有抗彎曲強度列表畫面資料().ToList();
        Repeater rep = Repeater抗彎曲強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 抗彎曲強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗彎曲強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗彎曲強度_測試日期")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗彎曲強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("抗彎曲強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 抗彎曲強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(抗彎曲強度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 抗彎曲強度新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater抗彎曲強度.Items.Count;
        List<抗彎曲強度欄位> qList = 取得現有抗彎曲強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid抗彎曲強度_idx.Value))
        {
            int index = Int32.Parse(hid抗彎曲強度_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt抗彎曲強度_測試日期.Value;
                data.強度 = hidtxt抗彎曲強度_強度.Value;
                data.溫度 = hidtxt抗彎曲強度_溫度.Value;
            }
        }
        else
        {
            抗彎曲強度欄位 p = new 抗彎曲強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt抗彎曲強度_測試日期.Value;
            p.強度 = hidtxt抗彎曲強度_強度.Value;
            p.溫度 = hidtxt抗彎曲強度_溫度.Value;

            qList.Add(p);
        }

        Repeater抗彎曲強度.DataSource = qList;
        Repeater抗彎曲強度.DataBind();
    }
    #endregion

    #region 剪切接著強度

    private string[] 剪切接著強度colum = { "剪切接著強度_測試日期", "剪切接著強度_基材", "剪切接著強度_強度", "剪切接著強度_溫度" };//固定顯示欄位
    //private class 剪切接著強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 基材 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<剪切接著強度欄位> 取得現有剪切接著強度列表畫面資料()
    {
        Repeater[] rep = { Repeater剪切接著強度 };

        TextBox[] _lbl = new TextBox[剪切接著強度colum.Length];

        List<剪切接著強度欄位> List = new List<剪切接著強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 剪切接著強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(剪切接著強度colum[x].ToString());
                }
                剪切接著強度欄位 p = new 剪切接著強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.基材 = _lbl[1].Text;
                p.強度 = _lbl[2].Text;
                p.溫度 = _lbl[3].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 剪切接著強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "剪切接著強度_測試日期", "剪切接著強度_基材", "剪切接著強度_強度", "剪切接著強度_溫度" };//固定顯示欄位
            TextBox[] _txt = new TextBox[剪切接著強度colum.Length];
            for (int i = 0; i < 剪切接著強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(剪切接著強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 剪切接著強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "剪切接著強度_測試日期", "剪切接著強度_基材", "剪切接著強度_強度", "剪切接著強度_溫度" };//固定顯示欄位
        TextBox[] _txt = new TextBox[剪切接著強度colum.Length];

        List<剪切接著強度欄位> qList = 取得現有剪切接著強度列表畫面資料().ToList();
        Repeater rep = Repeater剪切接著強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 剪切接著強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(剪切接著強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剪切接著強度_測試日期")).Text;
                    r.基材 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剪切接著強度_基材")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剪切接著強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剪切接著強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 剪切接著強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(剪切接著強度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 剪切接著強度測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater剪切接著強度.Items.Count;
        List<剪切接著強度欄位> qList = 取得現有剪切接著強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid剪切接著強度測試_idx.Value))
        {
            int index = Int32.Parse(hid剪切接著強度測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt剪切接著強度測試_測試日期.Value;
                data.基材 = hidtxt剪切接著強度測試_基材.Value;
                data.強度 = hidtxt剪切接著強度測試_強度.Value;
                data.溫度 = hidtxt剪切接著強度測試_溫度.Value;
            }
        }
        else
        {
            剪切接著強度欄位 p = new 剪切接著強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt剪切接著強度測試_測試日期.Value;
            p.基材 = hidtxt剪切接著強度測試_基材.Value;
            p.強度 = hidtxt剪切接著強度測試_強度.Value;
            p.溫度 = hidtxt剪切接著強度測試_溫度.Value;

            qList.Add(p);
        }

        Repeater剪切接著強度.DataSource = qList;
        Repeater剪切接著強度.DataBind();
    }
    #endregion
    #region 剝離接著強度

    private string[] 剝離接著強度colum = { "剝離接著強度_測試日期", "剝離接著強度_基材", "剝離接著強度_強度", "剝離接著強度_溫度" };//固定顯示欄位
    //private class 剝離接著強度欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 基材 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<剝離接著強度欄位> 取得現有剝離接著強度列表畫面資料()
    {
        Repeater[] rep = { Repeater剝離接著強度 };

        TextBox[] _lbl = new TextBox[剝離接著強度colum.Length];

        List<剝離接著強度欄位> List = new List<剝離接著強度欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 剝離接著強度colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(剝離接著強度colum[x].ToString());
                }
                剝離接著強度欄位 p = new 剝離接著強度欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.基材 = _lbl[1].Text;
                p.強度 = _lbl[2].Text;
                p.溫度 = _lbl[3].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 剝離接著強度_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "剝離接著強度_測試日期", "剝離接著強度_基材", "剝離接著強度_強度", "剝離接著強度_溫度" };//固定顯示欄位
            TextBox[] _txt = new TextBox[剝離接著強度colum.Length];
            for (int i = 0; i < 剝離接著強度colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(剝離接著強度colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 剝離接著強度修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "剝離接著強度_測試日期", "剝離接著強度_基材", "剝離接著強度_強度", "剝離接著強度_溫度" };//固定顯示欄位
        TextBox[] _txt = new TextBox[剝離接著強度colum.Length];

        List<剝離接著強度欄位> qList = 取得現有剝離接著強度列表畫面資料().ToList();
        Repeater rep = Repeater剝離接著強度;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 剝離接著強度colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(剝離接著強度colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剝離接著強度_測試日期")).Text;
                    r.基材 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剝離接著強度_基材")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剝離接著強度_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("剝離接著強度_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 剝離接著強度colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(剝離接著強度colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 剝離接著強度測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater剝離接著強度.Items.Count;
        List<剝離接著強度欄位> qList = 取得現有剝離接著強度列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid剝離接著強度測試_idx.Value))
        {
            int index = Int32.Parse(hid剝離接著強度測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt剝離接著強度測試_測試日期.Value;
                data.基材 = hidtxt剝離接著強度測試_基材.Value;
                data.強度 = hidtxt剝離接著強度測試_強度.Value;
                data.溫度 = hidtxt剝離接著強度測試_溫度.Value;
            }
        }
        else
        {
            剝離接著強度欄位 p = new 剝離接著強度欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt剝離接著強度測試_測試日期.Value;
            p.基材 = hidtxt剝離接著強度測試_基材.Value;
            p.強度 = hidtxt剝離接著強度測試_強度.Value;
            p.溫度 = hidtxt剝離接著強度測試_溫度.Value;

            qList.Add(p);
        }

        Repeater剝離接著強度.DataSource = qList;
        Repeater剝離接著強度.DataBind();
    }
    #endregion

    #region 接著測試

    private string[] 接著測試colum = { "接著測試_測試日期", "接著測試_基材", "接著測試" };//固定顯示欄位
    //private class 接著測試欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 基材 { get; set; }
    //    public string 接著測試 { get; set; }

    //}
    private List<接著測試欄位> 取得現有接著測試列表畫面資料()
    {
        Repeater[] rep = { Repeater接著測試 };

        TextBox[] _lbl = new TextBox[接著測試colum.Length];

        List<接著測試欄位> List = new List<接著測試欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 接著測試colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(接著測試colum[x].ToString());
                }
                接著測試欄位 p = new 接著測試欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.基材 = _lbl[1].Text;
                p.接著測試 = _lbl[2].Text;

                List.Add(p);
            }
        }
        return List;
    }
    protected void 接著測試_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {

            TextBox[] _txt = new TextBox[接著測試colum.Length];
            for (int i = 0; i < 接著測試colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(接著測試colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 接著測試修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();

        TextBox[] _txt = new TextBox[接著測試colum.Length];

        List<接著測試欄位> qList = 取得現有接著測試列表畫面資料().ToList();
        Repeater rep = Repeater接著測試;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 接著測試colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(接著測試colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("接著測試_測試日期")).Text;
                    r.基材 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("接著測試_基材")).Text;
                    r.接著測試 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("接著測試")).Text;

                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 接著測試colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(接著測試colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 接著測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater接著測試.Items.Count;
        List<接著測試欄位> qList = 取得現有接著測試列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid接著測試_idx.Value))
        {
            int index = Int32.Parse(hid接著測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt接著測試_測試日期.Value;
                data.基材 = hidtxt接著測試_基材.Value;
                data.接著測試 = hidtxt接著測試.Value;
            }
        }
        else
        {
            接著測試欄位 p = new 接著測試欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt接著測試_測試日期.Value;
            p.基材 = hidtxt接著測試_基材.Value;
            p.接著測試 = hidtxt接著測試.Value;

            qList.Add(p);
        }

        Repeater接著測試.DataSource = qList;
        Repeater接著測試.DataBind();
    }
    #endregion
    #region 百格接著測試

    private string[] 百格接著測試colum = { "百格接著測試_測試日期", "百格接著測試_基材", "百格接著測試", "百格接著測試_溫度" };//固定顯示欄位
    //private class 百格接著測試欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 基材 { get; set; }
    //    public string 百格接著測試 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<百格接著測試欄位> 取得現有百格接著測試列表畫面資料()
    {
        Repeater[] rep = { Repeater百格接著測試 };

        TextBox[] _lbl = new TextBox[百格接著測試colum.Length];

        List<百格接著測試欄位> List = new List<百格接著測試欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 百格接著測試colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(百格接著測試colum[x].ToString());
                }
                百格接著測試欄位 p = new 百格接著測試欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.基材 = _lbl[1].Text;
                p.百格接著測試 = _lbl[2].Text;
                p.溫度 = _lbl[3].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 百格接著測試_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "百格接著測試_測試日期", "百格接著測試_基材", "百格接著測試_強度", "百格接著測試_溫度" };//固定顯示欄位
            TextBox[] _txt = new TextBox[百格接著測試colum.Length];
            for (int i = 0; i < 百格接著測試colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(百格接著測試colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 百格接著測試修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "百格接著測試_測試日期", "百格接著測試_基材", "百格接著測試_強度", "百格接著測試_溫度" };//固定顯示欄位
        TextBox[] _txt = new TextBox[百格接著測試colum.Length];

        List<百格接著測試欄位> qList = 取得現有百格接著測試列表畫面資料().ToList();
        Repeater rep = Repeater百格接著測試;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 百格接著測試colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(百格接著測試colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("百格接著測試_測試日期")).Text;
                    r.基材 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("百格接著測試_基材")).Text;
                    r.百格接著測試 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("百格接著測試")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("百格接著測試_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 百格接著測試colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(百格接著測試colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 百格接著測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater百格接著測試.Items.Count;
        List<百格接著測試欄位> qList = 取得現有百格接著測試列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid百格接著測試_idx.Value))
        {
            int index = Int32.Parse(hid百格接著測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt百格接著測試_測試日期.Value;
                data.基材 = hidtxt百格接著測試_基材.Value;
                data.百格接著測試 = hidtxt百格接著測試_百格接著.Value;
                data.溫度 = hidtxt百格接著測試_溫度.Value;
            }
        }
        else
        {
            百格接著測試欄位 p = new 百格接著測試欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt百格接著測試_測試日期.Value;
            p.基材 = hidtxt百格接著測試_基材.Value;
            p.百格接著測試 = hidtxt百格接著測試_百格接著.Value;
            p.溫度 = hidtxt百格接著測試_溫度.Value;

            qList.Add(p);
        }

        Repeater百格接著測試.DataSource = qList;
        Repeater百格接著測試.DataBind();
    }
    #endregion
    #region 球壓測試

    private string[] 球壓測試colum = { "球壓測試_測試日期", "球壓測試_強度", "球壓測試_溫度" };//固定顯示欄位
    //private class 球壓測試欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 強度 { get; set; }
    //    public string 溫度 { get; set; }
    //}
    private List<球壓測試欄位> 取得現有球壓測試列表畫面資料()
    {
        Repeater[] rep = { Repeater球壓測試 };

        TextBox[] _lbl = new TextBox[球壓測試colum.Length];

        List<球壓測試欄位> List = new List<球壓測試欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 球壓測試colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(球壓測試colum[x].ToString());
                }
                球壓測試欄位 p = new 球壓測試欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.強度 = _lbl[1].Text;
                p.溫度 = _lbl[2].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 球壓測試_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "球壓測試_測試日期", "球壓測試_基材", "球壓測試_強度", "球壓測試_溫度" };//固定顯示欄位
            TextBox[] _txt = new TextBox[球壓測試colum.Length];
            for (int i = 0; i < 球壓測試colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(球壓測試colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 球壓測試修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "球壓測試_測試日期", "球壓測試_基材", "球壓測試_強度", "球壓測試_溫度" };//固定顯示欄位
        TextBox[] _txt = new TextBox[球壓測試colum.Length];

        List<球壓測試欄位> qList = 取得現有球壓測試列表畫面資料().ToList();
        Repeater rep = Repeater球壓測試;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 球壓測試colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(球壓測試colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("球壓測試_測試日期")).Text;
                    r.強度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("球壓測試_強度")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("球壓測試_溫度")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 球壓測試colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(球壓測試colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 球壓測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater球壓測試.Items.Count;
        List<球壓測試欄位> qList = 取得現有球壓測試列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid球壓測試_idx.Value))
        {
            int index = Int32.Parse(hid球壓測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt球壓測試_測試日期.Value;
                data.強度 = hidtxt球壓測試_強度.Value;
                data.溫度 = hidtxt球壓測試_溫度.Value;
            }
        }
        else
        {
            球壓測試欄位 p = new 球壓測試欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt球壓測試_測試日期.Value;
            p.強度 = hidtxt球壓測試_強度.Value;
            p.溫度 = hidtxt球壓測試_溫度.Value;

            qList.Add(p);
        }

        Repeater球壓測試.DataSource = qList;
        Repeater球壓測試.DataBind();
    }
    #endregion
    #endregion

    #region Electronic
    #region 絕緣阻抗

    private string[] 絕緣阻抗colum = { "絕緣阻抗_絕緣阻抗", "絕緣阻抗_測試阻抗", "絕緣阻抗_阻抗單位", "絕緣阻抗_測試電壓", "絕緣阻抗_測試日期" };//固定顯示欄位
    //private class 絕緣阻抗欄位
    //{
    //    public int 序號 { get; set; }

    //    public string 絕緣阻抗 { get; set; }
    //    public string 測試阻抗 { get; set; }
    //    public string 阻抗單位 { get; set; }
    //    public string 測試電壓 { get; set; }
    //    public string 測試日期 { get; set; }

    //}
    private List<絕緣阻抗欄位> 取得現有絕緣阻抗列表畫面資料()
    {
        Repeater[] rep = { Repeater絕緣阻抗 };

        TextBox[] _lbl = new TextBox[絕緣阻抗colum.Length];

        List<絕緣阻抗欄位> List = new List<絕緣阻抗欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 絕緣阻抗colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(絕緣阻抗colum[x].ToString());
                }
                絕緣阻抗欄位 p = new 絕緣阻抗欄位();
                p.序號 = j;
                p.絕緣阻抗 = _lbl[0].Text;
                p.測試阻抗 = _lbl[1].Text;
                p.阻抗單位 = _lbl[2].Text;
                p.測試電壓 = _lbl[3].Text;
                p.測試日期 = _lbl[4].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 絕緣阻抗_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[絕緣阻抗colum.Length];
            for (int i = 0; i < 絕緣阻抗colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(絕緣阻抗colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 絕緣阻抗修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[絕緣阻抗colum.Length];

        List<絕緣阻抗欄位> qList = 取得現有絕緣阻抗列表畫面資料().ToList();
        Repeater rep = Repeater絕緣阻抗;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 絕緣阻抗colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(絕緣阻抗colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("絕緣阻抗_測試日期")).Text;
                    r.絕緣阻抗 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("絕緣阻抗_絕緣阻抗")).Text;
                    r.測試阻抗 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("絕緣阻抗_測試阻抗")).Text;
                    r.阻抗單位 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("絕緣阻抗_阻抗單位")).Text;
                    r.測試電壓 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("絕緣阻抗_測試電壓")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 絕緣阻抗colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(絕緣阻抗colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 絕緣阻抗新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater絕緣阻抗.Items.Count;
        List<絕緣阻抗欄位> qList = 取得現有絕緣阻抗列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid絕緣阻抗_idx.Value))
        {
            int index = Int32.Parse(hid絕緣阻抗_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt絕緣阻抗_測試日期.Value;
                data.絕緣阻抗 = hidtxt絕緣阻抗_絕緣阻抗.Value;
                data.測試阻抗 = hidtxt絕緣阻抗_測試阻抗.Value;
                data.阻抗單位 = hidtxt絕緣阻抗_阻抗單位.Value;
                data.測試電壓 = hidtxt絕緣阻抗_測試電壓.Value;
            }
        }
        else
        {
            絕緣阻抗欄位 p = new 絕緣阻抗欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt絕緣阻抗_測試日期.Value;
            p.絕緣阻抗 = hidtxt絕緣阻抗_絕緣阻抗.Value;
            p.測試阻抗 = hidtxt絕緣阻抗_測試阻抗.Value;
            p.阻抗單位 = hidtxt絕緣阻抗_阻抗單位.Value;
            p.測試電壓 = hidtxt絕緣阻抗_測試電壓.Value;

            qList.Add(p);
        }

        Repeater絕緣阻抗.DataSource = qList;
        Repeater絕緣阻抗.DataBind();
    }
    #endregion
    #region 介電常數與逸散因子

    private string[] 介電常數與逸散因子colum = { "介電常數與逸散因子_測試日期", "介電常數與逸散因子_測試溫度", "介電常數與逸散因子_測試頻率"
                                               , "介電常數與逸散因子_頻率單位", "介電常數與逸散因子_介電常數", "介電常數與逸散因子_逸散因子"
                                               };
    //private class 介電常數與逸散因子欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 測試溫度 { get; set; }
    //    public string 測試頻率 { get; set; }
    //    public string 頻率單位 { get; set; }
    //    public string 介電常數 { get; set; }
    //    public string 逸散因子 { get; set; }
    //}
    private List<介電常數與逸散因子欄位> 取得現有介電常數與逸散因子列表畫面資料()
    {
        Repeater[] rep = { Repeater介電常數與逸散因子 };

        TextBox[] _lbl = new TextBox[介電常數與逸散因子colum.Length];

        List<介電常數與逸散因子欄位> List = new List<介電常數與逸散因子欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 介電常數與逸散因子colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(介電常數與逸散因子colum[x].ToString());
                }
                介電常數與逸散因子欄位 p = new 介電常數與逸散因子欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.測試溫度 = _lbl[1].Text;
                p.測試頻率 = _lbl[2].Text;
                p.頻率單位 = _lbl[3].Text;
                p.介電常數 = _lbl[4].Text;
                p.逸散因子 = _lbl[5].Text;

                List.Add(p);
            }
        }
        return List;
    }
    protected void 介電常數與逸散因子_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[介電常數與逸散因子colum.Length];
            for (int i = 0; i < 介電常數與逸散因子colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(介電常數與逸散因子colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 介電常數與逸散因子修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[介電常數與逸散因子colum.Length];

        List<介電常數與逸散因子欄位> qList = 取得現有介電常數與逸散因子列表畫面資料().ToList();
        Repeater rep = Repeater介電常數與逸散因子;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 介電常數與逸散因子colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(介電常數與逸散因子colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_測試日期")).Text;
                    r.測試溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_測試溫度")).Text;
                    r.測試頻率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_測試頻率")).Text;
                    r.頻率單位 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_頻率單位")).Text;
                    r.介電常數 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_介電常數")).Text;
                    r.逸散因子 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("介電常數與逸散因子_逸散因子")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 介電常數與逸散因子colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(介電常數與逸散因子colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 介電常數與逸散因子新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater介電常數與逸散因子.Items.Count;
        List<介電常數與逸散因子欄位> qList = 取得現有介電常數與逸散因子列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid介電常數與逸散因子_idx.Value))
        {
            int index = Int32.Parse(hid介電常數與逸散因子_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt介電常數與逸散因子_測試日期.Value;
                data.測試溫度 = hidtxt介電常數與逸散因子_測試溫度.Value;
                data.測試頻率 = hidtxt介電常數與逸散因子_測試頻率.Value;
                data.頻率單位 = hidtxt介電常數與逸散因子_頻率單位.Value;
                data.介電常數 = hidtxt介電常數與逸散因子_介電常數.Value;
                data.逸散因子 = hidtxt介電常數與逸散因子_逸散因子.Value;
            }
        }
        else
        {
            介電常數與逸散因子欄位 p = new 介電常數與逸散因子欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt介電常數與逸散因子_測試日期.Value;
            p.測試溫度 = hidtxt介電常數與逸散因子_測試溫度.Value;
            p.測試頻率 = hidtxt介電常數與逸散因子_測試頻率.Value;
            p.頻率單位 = hidtxt介電常數與逸散因子_頻率單位.Value;
            p.介電常數 = hidtxt介電常數與逸散因子_介電常數.Value;
            p.逸散因子 = hidtxt介電常數與逸散因子_逸散因子.Value;

            qList.Add(p);
        }

        Repeater介電常數與逸散因子.DataSource = qList;
        Repeater介電常數與逸散因子.DataBind();
    }
    #endregion

    #endregion
    #region Thermal
    #region 導熱率

    private string[] 導熱率colum = { "導熱率_測試日期", "導熱率_導熱率", "導熱率_熱阻率", "導熱率_溫度", "導熱率_探針", "導熱率_項目", "導熱率_備註" };//固定顯示欄位
    //private class 導熱率欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }

    //    public string 導熱率 { get; set; }
    //    public string 熱阻率 { get; set; }
    //    public string 溫度 { get; set; }
    //    public string 探針 { get; set; }
    //    public string 項目 { get; set; }
    //}
    private List<導熱率欄位> 取得現有導熱率列表畫面資料()
    {
        Repeater[] rep = { Repeater導熱率 };

        TextBox[] _lbl = new TextBox[導熱率colum.Length];

        List<導熱率欄位> List = new List<導熱率欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 導熱率colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(導熱率colum[x].ToString());
                }
                導熱率欄位 p = new 導熱率欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.導熱率 = _lbl[1].Text;
                p.熱阻率 = _lbl[2].Text;
                p.溫度 = _lbl[3].Text;
                p.探針 = _lbl[4].Text;
                p.項目 = _lbl[5].Text;
                p.備註 = _lbl[6].Text;
                List.Add(p);
            }
        }
        return List;
    }
    protected void 導熱率_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            TextBox[] _txt = new TextBox[導熱率colum.Length];
            for (int i = 0; i < 導熱率colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(導熱率colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }

    protected void 導熱率修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        TextBox[] _txt = new TextBox[導熱率colum.Length];

        List<導熱率欄位> qList = 取得現有導熱率列表畫面資料().ToList();
        Repeater rep = Repeater導熱率;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 導熱率colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(導熱率colum[i]);
                        _txt[i].CssClass = i == 0 ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_測試日期")).Text;
                    r.導熱率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_導熱率")).Text;
                    r.熱阻率 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_熱阻率")).Text;
                    r.溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_溫度")).Text;
                    r.探針 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_探針")).Text;
                    r.項目 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_項目")).Text;
                    r.備註 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("導熱率_備註")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 導熱率colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(導熱率colum[i]);

                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 導熱率新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater導熱率.Items.Count;
        List<導熱率欄位> qList = 取得現有導熱率列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid導熱率_idx.Value))
        {
            int index = Int32.Parse(hid導熱率_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt導熱率_測試日期.Value;
                data.導熱率 = hidtxt導熱率_導熱率.Value;
                data.熱阻率 = hidtxt導熱率_熱阻率.Value;
                data.溫度 = hidtxt導熱率_溫度.Value;
                data.探針 = hidtxt導熱率_探針.Value;
                data.項目 = hidtxt導熱率_項目.Value;
                data.備註 = hidtxt導熱率_備註.Value;
            }
        }
        else
        {
            導熱率欄位 p = new 導熱率欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt導熱率_測試日期.Value;
            p.導熱率 = hidtxt導熱率_導熱率.Value;
            p.熱阻率 = hidtxt導熱率_熱阻率.Value;
            p.溫度 = hidtxt導熱率_溫度.Value;
            p.探針 = hidtxt導熱率_探針.Value;
            p.項目 = hidtxt導熱率_項目.Value;
            p.備註 = hidtxt導熱率_備註.Value;
            qList.Add(p);
        }

        Repeater導熱率.DataSource = qList;
        Repeater導熱率.DataBind();
    }
    #endregion
    #endregion
    #region Durability

    #region 耐化性

    //private class 耐化性欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 測試溶劑 { get; set; }
    //    public string 測試溫度 { get; set; }
    //    public string 測試時間 { get; set; }
    //    public string 測試結果 { get; set; }
    //}
    string[] 耐化性colum = { "耐化性_測試日期", "耐化性_測試溶劑", "耐化性_測試溫度", "耐化性_測試Days", "耐化性_測試時間", "耐化性_測試結果" };//固定顯示欄位
    private List<耐化性欄位> 取得現有耐化性列表畫面資料()
    {
        Repeater[] rep = { Repeater耐化性 };

        TextBox[] _lbl = new TextBox[耐化性colum.Length];

        List<耐化性欄位> List = new List<耐化性欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < 耐化性colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(耐化性colum[x].ToString());
                }
                耐化性欄位 p = new 耐化性欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.測試溶劑 = _lbl[1].Text;
                p.測試溫度 = _lbl[2].Text;
                p.測試Days = _lbl[3].Text;
                p.測試時間 = _lbl[4].Text;
                p.測試結果 = _lbl[5].Text;
                List.Add(p);
            }
        }
        return List;
    }


    protected void 耐化性_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "耐化性_測試日期", "耐化性_測試溶劑", "耐化性_測試溫度", "耐化性_測試時間" };//固定顯示欄位
            TextBox[] _txt = new TextBox[耐化性colum.Length];
            for (int i = 0; i < 耐化性colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(耐化性colum[i]);
                _txt[i].CssClass = "form-control";
                _txt[i].Attributes.Add("readonly", "readonly");
            }
        }
    }
    protected void 耐化性修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "耐化性_測試日期", "耐化性_測試溶劑", "耐化性_測試溫度", "耐化性_測試時間" };//固定顯示欄位
        TextBox[] _txt = new TextBox[耐化性colum.Length];

        List<耐化性欄位> qList = 取得現有耐化性列表畫面資料().ToList();
        Repeater rep = Repeater耐化性;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < 耐化性colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(耐化性colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試日期")).Text;
                    r.測試溶劑 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試溶劑")).Text;
                    r.測試溫度 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試溫度")).Text;
                    r.測試Days = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試Days")).Text;
                    r.測試時間 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試時間")).Text;
                    r.測試結果 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("耐化性_測試結果")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < 耐化性colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(耐化性colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void 耐化性測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = Repeater耐化性.Items.Count;
        List<耐化性欄位> qList = 取得現有耐化性列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hid耐化性測試_idx.Value))
        {
            int index = Int32.Parse(hid耐化性測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxt耐化性測試_測試日期.Value;
                data.測試溶劑 = hidtxt耐化性測試_測試溶劑.Value;
                data.測試溫度 = hidtxt耐化性測試_測試溫度.Value;
                data.測試Days = hidtxt耐化性測試_測試Days.Value;
                data.測試時間 = hidtxt耐化性測試_測試時間.Value;
                data.測試結果 = hidtxt耐化性測試_測試結果.Value;
            }
        }
        else
        {
            耐化性欄位 p = new 耐化性欄位();
            p.序號 = j++;

            p.測試日期 = hidtxt耐化性測試_測試日期.Value;
            p.測試溶劑 = hidtxt耐化性測試_測試溶劑.Value;
            p.測試溫度 = hidtxt耐化性測試_測試溫度.Value;
            p.測試Days = hidtxt耐化性測試_測試Days.Value;
            p.測試時間 = hidtxt耐化性測試_測試時間.Value;
            p.測試結果 = hidtxt耐化性測試_測試結果.Value;

            qList.Add(p);
        }

        Repeater耐化性.DataSource = qList;
        Repeater耐化性.DataBind();
    }
    #endregion
    #region IP

    //private class IP欄位
    //{
    //    public int 序號 { get; set; }
    //    public string 測試日期 { get; set; }
    //    public string 基材 { get; set; }
    //    public string 等級 { get; set; }
    //    public string 測試結果 { get; set; }
    //}
    string[] IP欄位colum = { "IP測試_測試日期", "IP測試_基材", "IP測試_等級", "IP測試_測試結果", "IP測試_測試Days", "IP測試_測試時間" };//固定顯示欄位
    private List<IP欄位> 取得現有IP列表畫面資料()
    {
        Repeater[] rep = { RepeaterIP };

        TextBox[] _lbl = new TextBox[IP欄位colum.Length];

        List<IP欄位> List = new List<IP欄位>();
        for (int i = 0; i < rep.Length; i++)
        {
            for (int j = 0; j < rep[i].Items.Count; j++)
            {
                for (int x = 0; x < IP欄位colum.Length; x++)
                {
                    _lbl[x] = (TextBox)rep[i].Items[j].FindControl(IP欄位colum[x].ToString());
                }
                IP欄位 p = new IP欄位();
                p.序號 = j;
                p.測試日期 = _lbl[0].Text;
                p.基材 = _lbl[1].Text;
                p.等級 = _lbl[2].Text;
                p.測試結果 = _lbl[3].Text;
                p.測試Days = _lbl[4].Text;
                p.測試時間 = _lbl[5].Text;
                List.Add(p);
            }
        }
        return List;
    }


    protected void IP_ItemDataBound(Object Sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == System.Web.UI.WebControls.ListItemType.Item || e.Item.ItemType == System.Web.UI.WebControls.ListItemType.AlternatingItem)
        {
            //string[] colum = { "IP測試_測試日期", "IP測試_基材", "IP測試_等級" };//固定顯示欄位
            TextBox[] _txt = new TextBox[IP欄位colum.Length];
            for (int i = 0; i < IP欄位colum.Length; i++)
            {
                _txt[i] = (TextBox)e.Item.FindControl(IP欄位colum[i]);
                if (_txt[i] != null)
                {
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
            }
        }
    }
    protected void IP修改刪除(Object sender, CommandEventArgs e)
    {
        string cmd = e.CommandName;
        string selindex = e.CommandArgument.ToString();
        //string[] colum = { "IP測試_測試日期", "IP測試_基材", "IP測試_等級" };//固定顯示欄位
        TextBox[] _txt = new TextBox[IP欄位colum.Length];

        List<IP欄位> qList = 取得現有IP列表畫面資料().ToList();
        Repeater rep = RepeaterIP;
        switch (cmd)
        {
            case "del":
                qList.RemoveAll(x => x.序號 == int.Parse(selindex));
                rep.DataSource = qList;
                rep.DataBind();
                break;
            case "edit":
                var data = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (data != null)
                {
                    for (int i = 0; i < IP欄位colum.Length; i++)
                    {
                        _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(IP欄位colum[i]);
                        _txt[i].CssClass = _txt[i].ID.Contains("測試日期") ? "datepicker form-control" : "form-control";
                        _txt[i].Attributes.Remove("readonly");
                    }
                    Button _btne = (Button)rep.Items[int.Parse(selindex)].FindControl("judbtnEdit");
                    _btne.Enabled = true;
                    _btne.Text = "Save";
                    _btne.CommandName = "save";
                }
                break;
            case "save":
                var r = qList.Where(x => x.序號 == int.Parse(selindex)).FirstOrDefault();
                if (r != null)
                {
                    r.測試日期 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_測試日期")).Text;
                    r.基材 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_基材")).Text;
                    r.等級 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_等級")).Text;
                    r.測試結果 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_測試結果")).Text;
                    r.測試Days = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_測試Days")).Text;
                    r.測試時間 = ((TextBox)rep.Items[int.Parse(selindex)].FindControl("IP測試_測試時間")).Text;
                }

                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).Text = "Edit";
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtnedit")).CommandName = "edit";

                for (int i = 0; i < IP欄位colum.Length; i++)
                {
                    _txt[i] = (TextBox)rep.Items[int.Parse(selindex)].FindControl(IP欄位colum[i]);
                    _txt[i].CssClass = "form-control";
                    _txt[i].Attributes.Add("readonly", "readonly");
                }
                ((Button)rep.Items[int.Parse(selindex)].FindControl("judbtndele")).Enabled = true;
                break;
        }
    }
    protected void IP測試新增後關閉_Trigger(object sender, EventArgs e)
    {
        int j = RepeaterIP.Items.Count;
        List<IP欄位> qList = 取得現有IP列表畫面資料();
        if (!string.IsNullOrWhiteSpace(hidIP測試_idx.Value))
        {
            int index = Int32.Parse(hidIP測試_idx.Value);
            var data = qList.Where(x => x.序號 == index).FirstOrDefault();
            if (data != null)
            {
                data.測試日期 = hidtxtIP測試_測試日期.Value;
                data.基材 = hidtxtIP測試_基材.Value;
                data.等級 = hidtxtIP測試_等級.Value;
                data.測試結果 = hidtxtIP測試_測試結果.Value;
                data.測試Days = hidtxtIP測試_測試Days.Value;
                data.測試時間 = hidtxtIP測試_測試時間.Value;
            }
        }
        else
        {
            IP欄位 p = new IP欄位();
            p.序號 = j++;

            p.測試日期 = hidtxtIP測試_測試日期.Value;
            p.基材 = hidtxtIP測試_基材.Value;
            p.等級 = hidtxtIP測試_等級.Value;
            p.測試結果 = hidtxtIP測試_測試結果.Value;
            p.測試Days = hidtxtIP測試_測試Days.Value;
            p.測試時間 = hidtxtIP測試_測試時間.Value;
            qList.Add(p);
        }

        RepeaterIP.DataSource = qList;
        RepeaterIP.DataBind();
    }
    #endregion

    #endregion

    #endregion

    protected void btnSaveData_Click(object sender, EventArgs e)
    {
        int cid = 0;
        try
        {
            cid = 儲存資料();
        }
        catch (Exception ce)
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('" + ce.Message + "');", true);
            Log_Error_Controller.Log_Add("btnSaveData_Click", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[btnSaveData_Click]錯誤", null);
            return;
        }
        finally
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            //ShowdirectPage("資料儲存成功", cid, oid != "0" ? true : false);
            ShowdirectPage("資料儲存成功", cid, true);

            //if (oid != "0")
            //{
            //    LoadData();
            //}
        }
    }

    private int 儲存資料()
    {
        try
        {
            int cid = 0;
            int ID = 0;
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);//oid為測試分析結果主鍵
            if (!string.IsNullOrWhiteSpace(oid))
            {
                //edit流程
                RD測試分析結果紀錄表 分析結果data = RD測試分析結果紀錄表Controller.Get(Convert.ToInt32(oid));//判斷是否存在結果
                if (分析結果data != null)
                {
                    ID = Save實驗記錄(分析結果data.實驗記錄表主鍵 ?? 0);
                }
                else//新增0
                {
                    ID = Save實驗記錄(Convert.ToInt32(oid));
                }

                //目前實驗與分析對應皆會出現，如果沒實驗記錄，則不儲存測試分析結果
                if (ID != 0)
                {
                    cid = Save測試分析結果(ID);
                }
            }
            return cid;
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("Save測試分析結果", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[Save測試分析結果]錯誤", null);
            return 0;
        }
    }
    private int Save實驗記錄(int oid)
    {
        try
        {
            RD製程實驗紀錄表 Data = RD製程實驗紀錄表Controller.Select(oid);
            RD製程實驗紀錄表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new RD製程實驗紀錄表();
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
            主表.主類別 = HttpUtility.HtmlEncode(ddl主類別.SelectedValue);
            主表.次類別 = HttpUtility.HtmlEncode(ddl次類別.SelectedValue);
            主表.子類別 = HttpUtility.HtmlEncode(ddl子類別.SelectedValue);
            主表.實驗編號 = HttpUtility.HtmlEncode(txt實驗編號.Text);
            主表.配方編號 = HttpUtility.HtmlEncode(txt配方編號.Text);
            //List<配方編號欄位> 配方編號List = 取得現有配方編號列表畫面資料();
            //主表.配方編號 = HttpUtility.HtmlEncode(string.Join(",", 配方編號List.Select(x => x.配方編號).ToList()));

            List<實驗區欄位> qList = 取得現有實驗區列表畫面資料();
            主表.實驗步驟 = JsonConvert.SerializeObject(qList);

            List<string> 應用目的 = new List<string>();
            for (int i = 0; i < chk應用目的.Items.Count; i++)
            {
                if (chk應用目的.Items[i].Selected)
                {
                    應用目的.Add(chk應用目的.Items[i].Text);
                }
            }
            主表.應用目的 = string.Join("|", 應用目的);
            主表.產品編號 = txt產品編號.Text;

            主表.備註 = "";
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = RD製程實驗紀錄表Controller.Update(RD製程實驗紀錄表Controller.entity, 主表);
            }
            else
            {
                ID = RD製程實驗紀錄表Controller.Add(主表);
            }
            return ID;
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("Save實驗記錄", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[Save實驗記錄]錯誤", null);
            return 0;
        }
    }
    private int Save測試分析結果(int 實驗ID)
    {
        try
        {
            RD測試分析結果紀錄表 Data = RD測試分析結果紀錄表Controller.SelectBy記錄表主鍵(實驗ID);
            RD測試分析結果紀錄表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new RD測試分析結果紀錄表();
                //合併後將由其他頁填入的[實驗編號]給定。
                //string record_id = 實驗編號;//txt實驗編號.Text;
                主表.實驗記錄表主鍵 = 實驗ID;//!string.IsNullOrWhiteSpace(record_id) ? Convert.ToInt32(record_id) : 0;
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

            主表.主類別 = ddl主類別.SelectedValue;
            主表.次類別 = ddl次類別.SelectedValue;
            主表.子類別 = ddl子類別.SelectedValue;

            string CodeType = 類別對應(ddl主類別.SelectedValue, ddl次類別.SelectedValue);
            主表.產品類別 = CodeType;
            主表.實驗編號 = HttpUtility.HtmlEncode(txt實驗編號.Text);

            //List<配方編號欄位> qList = 取得現有配方編號列表畫面資料();
            //主表.配方編號 = HttpUtility.HtmlEncode(string.Join(",", qList.Select(x => x.配方編號).ToList()));
            主表.配方編號 = HttpUtility.HtmlEncode(txt配方編號.Text);

            ResultData rd = GetInputData();
            主表.測試分析結果 = JsonConvert.SerializeObject(rd);

            //主表.客戶編號 = ddl客戶編號.SelectedValue;
            List<string> 應用目的 = new List<string>();
            for (int i = 0; i < chk應用目的.Items.Count; i++)
            {
                if (chk應用目的.Items[i].Selected)
                {
                    應用目的.Add(chk應用目的.Items[i].Text);
                }
            }
            主表.應用目的 = string.Join("|", 應用目的);
            主表.產品編號 = txt產品編號.Text;

            主表.備註 = HttpUtility.HtmlEncode(txtComment.Text);
            主表.等級 = rbQuality.SelectedValue;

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
            return ID;
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("Save測試分析結果", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[Save測試分析結果]錯誤", null);
            return 0;
        }
    }
    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/PRS_DataInput_Search.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

    private void ShowdirectPage(string msgstr, int cid, bool JustShow = false)
    {
        string directpath = string.Format("location.href='../Pages/PRS_DataInput.aspx?oid={0}';", cid);
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        if (JustShow)//只純顯示
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", string.Format("alert('{0}!!');", msgstr), true);
        }
        else//顯示完跳轉
        {
            Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), directpath)); Response.End();
        }
    }

    protected void cmdCancle_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Pages/PRS_DataInput_Search.aspx");
    }
    //----------------------------
    private void 畫面欄位依類別判斷(string 主類別, string 次類別)
    {
        try
        {
            string CodeType = 類別對應(主類別, 次類別);
            if (!string.IsNullOrWhiteSpace(CodeType))
            {
                Dictionary<int, string> dic = RD測試分析項目表Controller.SelectTypeListBy類別(CodeType);
                List<HtmlGenericControl> hgc = GetAllhgc();
                //因為需對應，數量要一致，不然錯亂會產生元件顯示與主類設定不一致情況
                for (int i = 0; i < hgc.Count; i++)
                {
                    HtmlGenericControl control = hgc[i];//依新文件對應
                    if (control != null)
                    {
                        string component_status = string.Empty;
                        if (!dic.TryGetValue(i + 1, out component_status))
                        {
                            component_status = string.Empty;
                        }
#if LOCAL
                        //for test all OK
                        control.Visible = true;
#else
                        control.Visible = component_status == "1" ? true : false;
#endif

                    }
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("畫面欄位依類別判斷", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[畫面欄位依類別判斷]錯誤", null);
        }
    }

    private string 類別對應(string 主類別, string 子類別)
    {
        string TypeCode = string.Empty;
        switch (主類別.ToUpper())
        {
            case "EPOXY": TypeCode = "E"; break;
            case "SILICONE": TypeCode = 子類別; break;
            case "PU": TypeCode = "PU"; break;
            case "UV": TypeCode = "UV"; break;
            case "OTHER": TypeCode = "O"; break;
            default: break;
        }
        return TypeCode;
    }

    private List<HtmlGenericControl> GetAllhgc()
    {
        HtmlGenericControl[] hgclist =
                { Area溫度RT ,Area濕度RH ,Area外觀Appearance ,Area顏色Color , Area黏度Viscosity
                ,Area混合比例EH ,Area混合比例EU ,Area混合比例AB ,Area混合比例ABC ,Area混合黏度Viscosity

                ,Area針入度Penetration ,Area比重Density ,Area混合比重MixDensity ,Area操作時間PotLife,Area結皮時間SkinTime
                ,Area表乾時間薄TackFreeTimeThin ,Area表乾時間厚TackFreeTimeThick ,Area揮發份VOC ,Area擠出率Extrusion ,Area離油測試Bleed

                ,Area油擴散OilDiffusion ,Area滴落溫度DropPoint ,Area儲存性觀察Stability,Area固化行程Cure ,Area硬化時間HardenTime
                ,Area固化時間CuredTime ,AreaUV固化行程UV ,Area固化外觀Appearance,Area硬度Hardness  ,Area折射率RI

                ,Area收縮率Shrinakge ,Area吸水率WaterAbsorption ,Area抗張強度Tensile  ,Area拉伸率Elongation,Area抗撕裂強度Tear
                ,Area抗壓強度Compression ,Area抗彎曲強度Flexture ,Area壓縮回彈率Recovery ,Area剪切接著強度Lapshear ,Area剝離接著強度Peel

                ,Area接著測試Adhesive ,Area百格接著測試100cuts  ,Area導熱率TCItem ,Area熱變形溫度HDT ,Area反應熱DSC
                ,Area玻璃轉化溫度DSCTg ,Area玻璃轉化溫度TMATg ,Area線性熱膨脹係數CLTE1 ,Area線性熱膨脹係數CLTE2 ,Area耐衝擊測試IZOD

                ,Area球壓測試BPT ,Area介電強度DS ,Area體積阻抗VR,Area玻璃轉化溫度DMA,Area測試溫度範圍TGA
                ,Area表面阻抗SR, Area絕緣阻抗IR ,Area電弧阻抗D495,Area介電常數與逸散因子

                ,AreaUL耐燃測試V ,AreaUL耐燃測試HB,AreaHWI,AreaHAI,AreaHVTR,AreaCTI,Area灼熱絲測試
                ,Area高溫高濕HTHH,Area冷熱衝擊TS ,Area高溫測試,Area低溫測試,Area加嚴高濕測試,Area耐黃變測試Yellowing

                ,AreaUV測試,Area耐化性測試,AreaIP測試,Area耐鹽水測試

                ,Area遠紅外線分析IR ,Area液相層析儀HPLC,Area液相層析儀GPC
        };
        return hgclist.ToList();
    }

    protected void btnSaveNewData_Click(object sender, EventArgs e)
    {
        int ID = 0;
        int cid = 0;
        try
        {
            //編號須更新
            txt實驗編號.Text = RD製程實驗紀錄表Controller.GetNewCustID(txt實驗日期.Text);

            ID = Save實驗記錄(0);
            //目前實驗與分析對應皆會出現，如果沒實驗記錄，則不儲存測試分析結果
            if (ID != 0)
            {
                cid = Save測試分析結果(ID);
            }
        }
        catch (Exception ce)
        {
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('" + ce.Message + "');", true);
            Log_Error_Controller.Log_Add("btnSaveNewData_Click", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "SaveNew[btnSaveNewData_Click]錯誤", null);
            return;
        }
        finally
        {
            //string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            ShowdirectPage("資料儲存成功", cid);
            //Response.Redirect(string.Format("../Pages/PRS_DataInput.aspx?oid=0&forma={0}", data.配方編號));
        }
    }

    #region 圖片上傳與載入流程
    protected void DownloadFile(object id)
    {
        int downId = Convert.ToInt32(id);
        RD測試分析結果紀錄表_附件 listRealscr = RD測試分析結果紀錄表_附件Controller.Select(downId);
        if (listRealscr != null)
        {
            byte[] data = listRealscr.檔案內容.ToArray();
            //Response.AddHeader("Content-Disposition", "attachment; filename=" + listRealscr.檔案名稱);
            //Response.BinaryWrite(listRealscr.檔案內容);
            //Response.Flush();
            //Response.End();
            Response.ClearContent();
            Response.ClearHeaders();
            Response.AddHeader("Content-Disposition", "attachment; filename=" + HttpUtility.UrlEncode(listRealscr.檔案名稱));
            Response.BinaryWrite(data);
            Response.Flush();
            Response.End();
        }
    }

    protected void DownloadFileInServer(object id)
    {
        try
        {
            int downId = Convert.ToInt32(id);
            string 實驗編號 = string.Empty;
            string 檔案名稱 = string.Empty;
            實驗編號 = RD測試分析結果紀錄表_附件Controller.Get實驗編號與檔案名稱(downId, out 檔案名稱);
            if (!string.IsNullOrEmpty(檔案名稱))
            {
                string filename = string.Format("{0}{1}\\{2}", REMOTE_DISK, 實驗編號, 檔案名稱);
                FileInfo fi = new FileInfo(filename);
                if (fi.Exists)
                {
                    byte[] data = System.IO.File.ReadAllBytes(filename);
                    Response.ClearContent();
                    Response.ClearHeaders();
                    Response.AddHeader("Content-Disposition", "attachment; filename=" + HttpUtility.UrlEncode(檔案名稱));
                    Response.BinaryWrite(data);
                    Response.Flush();
                    Response.End();
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("DownloadFileInServer", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增修改產品實驗數據資料[DownloadFileInServer]錯誤", null);
        }

        //RD測試分析結果紀錄表_附件 listRealscr = RD測試分析結果紀錄表_附件Controller.Select(downId);
        //if (listRealscr != null)
        //{
        //    int 分析紀錄表主鍵 = listRealscr.分析紀錄表主鍵 ?? 0;
        //    RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(分析紀錄表主鍵);
        //    if (checkdata != null)
        //    {
        //        string filename = string.Format("Z:\\{0}\\{1}", checkdata.實驗編號, listRealscr.檔案名稱);
        //        FileInfo fi = new FileInfo(filename);
        //        if (fi.Exists)
        //        {
        //            byte[] data = System.IO.File.ReadAllBytes(filename);
        //            Response.ClearContent();
        //            Response.ClearHeaders();
        //            Response.AddHeader("Content-Disposition", "attachment; filename=" + HttpUtility.UrlEncode(listRealscr.檔案名稱));
        //            Response.BinaryWrite(data);
        //            Response.Flush();
        //            Response.End();
        //        }
        //    }
        //}
    }
    protected void DelFileInServer(object id)
    {
        try
        {
            int downId = Convert.ToInt32(id);
            string 實驗編號 = string.Empty;
            string 檔案名稱 = string.Empty;
            實驗編號 = RD測試分析結果紀錄表_附件Controller.Get實驗編號與檔案名稱(downId, out 檔案名稱);

            if (!string.IsNullOrEmpty(檔案名稱))
            {
                string filename = string.Format("{0}{1}\\{2}", REMOTE_DISK, 實驗編號, 檔案名稱);
                FileInfo fi = new FileInfo(filename);
                if (fi.Exists)
                {
                    fi.Delete();
                }
            }
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("DelFileInServer", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增修改產品實驗數據資料[DelFileInServer]錯誤", null);
        }
        //RD測試分析結果紀錄表_附件 listRealscr = RD測試分析結果紀錄表_附件Controller.Select(downId);
        //if (listRealscr != null)
        //{
        //    int 分析紀錄表主鍵 = listRealscr.分析紀錄表主鍵 ?? 0;
        //    RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(分析紀錄表主鍵);
        //    if (checkdata != null)
        //    {
        //        string filename = string.Format("Z:\\{0}\\{1}", checkdata.實驗編號, listRealscr.檔案名稱);
        //        FileInfo fi = new FileInfo(filename);
        //        if (fi.Exists)
        //        {
        //            fi.Delete();
        //        }
        //    }
        //}
    }

    #region Thermal--SetTabPage(0)

    #region 反應熱DSC
    private void Load反應熱DSC(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "反應熱DSC");
        Repeater反應熱DSC.DataSource = 檔案lst;
        Repeater反應熱DSC.DataBind();
    }
    protected void Upload_ItemCommand反應熱DSC(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load反應熱DSC(oid);
                //string script = string.Format("SetTabPage(0);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload反應熱DSC.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload反應熱DSC, 0);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile反應熱DSC_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload反應熱DSC.HasFile)
            {
                if (FileUpload反應熱DSC.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload反應熱DSC)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "反應熱DSC") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "反應熱DSC";
                    file.檔案名稱 = FileUpload反應熱DSC.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload反應熱DSC.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload反應熱DSC.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload反應熱DSC);
                    Load反應熱DSC(oid);

                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload反應熱DSC.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload反應熱DSC, 0);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload反應熱DSC, 0, true, ce.Message);
        }
    }
    #endregion
    //#region 玻璃轉化溫度DSCTg
    //private void Load玻璃轉化溫度DSCTg(int oid)
    //{
    //    var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "玻璃軟化溫度DSCTg");
    //    Repeater玻璃轉化溫度DSCTg.DataSource = 檔案lst;
    //    Repeater玻璃轉化溫度DSCTg.DataBind();
    //}
    //protected void Upload_ItemCommand玻璃轉化溫度DSCTg(Object sender, RepeaterCommandEventArgs e)
    //{
    //    switch (e.CommandName)
    //    {
    //        case "Delete":
    //            int id = Convert.ToInt32(e.CommandArgument);
    //            RD測試分析結果紀錄表_附件Controller.Del(id);
    //            int oid = Convert.ToInt32(Request.QueryString["oid"]);
    //            Load玻璃轉化溫度DSCTg(oid);
    //            string script = string.Format("SetTabPage(0);");
    //            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //            FileUpload玻璃轉化溫度DSCTg.Attributes.Add("autofocus", "");
    //            break;
    //        case "dl":
    //            int dlid = Convert.ToInt32(e.CommandArgument);
    //            DownloadFile(dlid);
    //            break;
    //    }
    //}
    //protected void Uploadfile玻璃轉化溫度DSCTg_Click(object sender, EventArgs e)
    //{
    //    try
    //    {
    //        if (FileUpload玻璃轉化溫度DSCTg.HasFile)
    //        {
    //            if (FileUpload玻璃轉化溫度DSCTg.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

    //            int oid = 0;
    //            bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
    //            if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "玻璃轉化溫度DSCTg") == null)
    //            {
    //                RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
    //                file.分析紀錄表主鍵 = oid;

    //                file.上傳時間 = DateTime.Now;
    //                file.上傳人員 = (string)Session["ID"];
    //                file.對應物件名稱 = "玻璃轉化溫度DSCTg";
    //                file.檔案名稱 = FileUpload玻璃轉化溫度DSCTg.FileName;
    //                file.檔案類型 = Path.GetExtension(FileUpload玻璃轉化溫度DSCTg.FileName).Replace(".", "").ToLower();
    //                file.檔案內容 = FileUpload玻璃轉化溫度DSCTg.FileBytes;
    //                RD測試分析結果紀錄表_附件Controller.Add(file);

    //                Load玻璃轉化溫度DSCTg(oid);
    //                //string script = string.Format("SetTabPage(0);");
    //                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //                //FileUpload玻璃軟化溫度DSCTg.Attributes.Add("autofocus", "");
    //                SetAutofocus_MsgShow(FileUpload玻璃轉化溫度DSCTg, 0);
    //            }
    //        }
    //        else
    //        {
    //            throw new Exception("Please Select File");
    //        }
    //    }
    //    catch (Exception ce)
    //    {
    //        //ShowMsg_DirectPage(ce.Message, "n");
    //        SetAutofocus_MsgShow(FileUpload玻璃轉化溫度DSCTg, 0, true, ce.Message);
    //    }
    //}
    //#endregion

    #region 玻璃轉化溫度TMATg(TMATg)
    private void Load玻璃轉化溫度TMATg(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "玻璃轉化溫度TMATg");
        Repeater玻璃轉化溫度TMATg.DataSource = 檔案lst;
        Repeater玻璃轉化溫度TMATg.DataBind();
    }
    protected void Upload_ItemCommand玻璃轉化溫度TMATg(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load玻璃轉化溫度TMATg(oid);
                string script = string.Format("SetTabPage(0);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload玻璃轉化溫度TMATg.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile玻璃轉化溫度TMATg_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload玻璃轉化溫度TMATg.HasFile)
            {
                if (FileUpload玻璃轉化溫度TMATg.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload玻璃轉化溫度TMATg)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "玻璃轉化溫度TMATg") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "玻璃轉化溫度TMATg";
                    file.檔案名稱 = FileUpload玻璃轉化溫度TMATg.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload玻璃轉化溫度TMATg.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload玻璃轉化溫度TMATg.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload玻璃轉化溫度TMATg);
                    Load玻璃轉化溫度TMATg(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload玻璃轉化溫度TMATg.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload玻璃轉化溫度TMATg, 0);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload玻璃轉化溫度TMATg, 0, true, ce.Message);
        }
    }
    #endregion
    //#region 線性熱膨脹係數CLTE1
    //private void Load線性熱膨脹係數CLTE1(int oid)
    //{
    //    var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "線性熱膨脹係數CLTE1");
    //    Repeater線性熱膨脹係數CLTE1.DataSource = 檔案lst;
    //    Repeater線性熱膨脹係數CLTE1.DataBind();
    //}
    //protected void Upload_ItemCommand線性熱膨脹係數CLTE1(Object sender, RepeaterCommandEventArgs e)
    //{
    //    switch (e.CommandName)
    //    {
    //        case "Delete":
    //            int id = Convert.ToInt32(e.CommandArgument);
    //            RD測試分析結果紀錄表_附件Controller.Del(id);
    //            int oid = Convert.ToInt32(Request.QueryString["oid"]);
    //            Load線性熱膨脹係數CLTE1(oid);
    //            string script = string.Format("SetTabPage(0);");
    //            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //            FileUpload線性熱膨脹係數CLTE1.Attributes.Add("autofocus", "");
    //            break;
    //        case "dl":
    //            int dlid = Convert.ToInt32(e.CommandArgument);
    //            DownloadFile(dlid);
    //            break;
    //    }
    //}
    //protected void Uploadfile線性熱膨脹係數CLTE1_Click(object sender, EventArgs e)
    //{
    //    try
    //    {
    //        if (FileUpload線性熱膨脹係數CLTE1.HasFile)
    //        {
    //            if (FileUpload線性熱膨脹係數CLTE1.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

    //            int oid = 0;
    //            bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
    //            if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "線性熱膨脹係數CLTE1") == null)
    //            {
    //                RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
    //                file.分析紀錄表主鍵 = oid;

    //                file.上傳時間 = DateTime.Now;
    //                file.上傳人員 = (string)Session["ID"];
    //                file.對應物件名稱 = "線性熱膨脹係數CLTE1";
    //                file.檔案名稱 = FileUpload線性熱膨脹係數CLTE1.FileName;
    //                file.檔案類型 = Path.GetExtension(FileUpload線性熱膨脹係數CLTE1.FileName).Replace(".", "").ToLower();
    //                file.檔案內容 = FileUpload線性熱膨脹係數CLTE1.FileBytes;
    //                RD測試分析結果紀錄表_附件Controller.Add(file);

    //                Load線性熱膨脹係數CLTE1(oid);
    //                //string script = string.Format("SetTabPage(0);");
    //                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //                //FileUpload線性熱膨脹係數CLTE1.Attributes.Add("autofocus", "");
    //                SetAutofocus_MsgShow(FileUpload線性熱膨脹係數CLTE1, 0);
    //            }
    //        }
    //        else
    //        {
    //            throw new Exception("Please Select File");
    //        }
    //    }
    //    catch (Exception ce)
    //    {
    //        //ShowMsg_DirectPage(ce.Message, "n");
    //        SetAutofocus_MsgShow(FileUpload線性熱膨脹係數CLTE1, 0, true, ce.Message);
    //    }
    //}
    //#endregion


    //#region 線性熱膨脹係數CLTE2
    //private void Load線性熱膨脹係數CLTE2(int oid)
    //{
    //    var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "線性熱膨脹係數CLTE2");
    //    Repeater線性熱膨脹係數CLTE2.DataSource = 檔案lst;
    //    Repeater線性熱膨脹係數CLTE2.DataBind();
    //}
    //protected void Upload_ItemCommand線性熱膨脹係數CLTE2(Object sender, RepeaterCommandEventArgs e)
    //{
    //    switch (e.CommandName)
    //    {
    //        case "Delete":
    //            int id = Convert.ToInt32(e.CommandArgument);
    //            RD測試分析結果紀錄表_附件Controller.Del(id);
    //            int oid = Convert.ToInt32(Request.QueryString["oid"]);
    //            Load線性熱膨脹係數CLTE2(oid);
    //            string script = string.Format("SetTabPage(0);");
    //            ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //            FileUpload線性熱膨脹係數CLTE2.Attributes.Add("autofocus", "");
    //            break;
    //        case "dl":
    //            int dlid = Convert.ToInt32(e.CommandArgument);
    //            DownloadFile(dlid);
    //            break;
    //    }
    //}
    //protected void Uploadfile線性熱膨脹係數CLTE2_Click(object sender, EventArgs e)
    //{
    //    try
    //    {
    //        if (FileUpload線性熱膨脹係數CLTE2.HasFile)
    //        {
    //            if (FileUpload線性熱膨脹係數CLTE2.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

    //            int oid = 0;
    //            bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
    //            if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "線性熱膨脹係數CLTE2") == null)
    //            {
    //                RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
    //                file.分析紀錄表主鍵 = oid;

    //                file.上傳時間 = DateTime.Now;
    //                file.上傳人員 = (string)Session["ID"];
    //                file.對應物件名稱 = "線性熱膨脹係數CLTE2";
    //                file.檔案名稱 = FileUpload線性熱膨脹係數CLTE2.FileName;
    //                file.檔案類型 = Path.GetExtension(FileUpload線性熱膨脹係數CLTE2.FileName).Replace(".", "").ToLower();
    //                file.檔案內容 = FileUpload線性熱膨脹係數CLTE2.FileBytes;
    //                RD測試分析結果紀錄表_附件Controller.Add(file);

    //                Load線性熱膨脹係數CLTE2(oid);
    //                //string script = string.Format("SetTabPage(0);");
    //                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //                //FileUpload線性熱膨脹係數CLTE2.Attributes.Add("autofocus", "");
    //                SetAutofocus_MsgShow(FileUpload線性熱膨脹係數CLTE2, 0);
    //            }
    //        }
    //        else
    //        {
    //            throw new Exception("Please Select File");
    //        }
    //    }
    //    catch (Exception ce)
    //    {
    //        //ShowMsg_DirectPage(ce.Message, "n");
    //        SetAutofocus_MsgShow(FileUpload線性熱膨脹係數CLTE2, 0, true, ce.Message);
    //    }
    //}
    //#endregion

    #region 玻璃轉化溫度DMA
    private void Load玻璃轉化溫度DMA(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "玻璃轉化溫度DMA");
        Repeater玻璃轉化溫度DMA.DataSource = 檔案lst;
        Repeater玻璃轉化溫度DMA.DataBind();
    }
    protected void Upload_ItemCommand玻璃轉化溫度DMA(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load玻璃轉化溫度DMA(oid);
                string script = string.Format("SetTabPage(0);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload玻璃轉化溫度DMA.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile玻璃轉化溫度DMA_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload玻璃轉化溫度DMA.HasFile)
            {
                if (FileUpload玻璃轉化溫度DMA.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload玻璃轉化溫度DMA)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "玻璃轉化溫度DMA") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "玻璃轉化溫度DMA";
                    file.檔案名稱 = FileUpload玻璃轉化溫度DMA.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload玻璃轉化溫度DMA.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload玻璃轉化溫度DMA.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload玻璃轉化溫度DMA);
                    Load玻璃轉化溫度DMA(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload玻璃轉化溫度DMA.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload玻璃轉化溫度DMA, 0);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload玻璃轉化溫度DMA, 0, true, ce.Message);
        }
    }
    #endregion
    #region 測試溫度範圍TGA
    private void Load測試溫度範圍TGA(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "測試溫度範圍TGA");
        Repeater測試溫度範圍TGA.DataSource = 檔案lst;
        Repeater測試溫度範圍TGA.DataBind();
    }
    protected void Upload_ItemCommand測試溫度範圍TGA(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load測試溫度範圍TGA(oid);
                string script = string.Format("SetTabPage(0);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload測試溫度範圍TGA.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile測試溫度範圍TGA_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload測試溫度範圍TGA.HasFile)
            {
                if (FileUpload測試溫度範圍TGA.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload測試溫度範圍TGA)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");

                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "測試溫度範圍TGA") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "測試溫度範圍TGA";
                    file.檔案名稱 = FileUpload測試溫度範圍TGA.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload測試溫度範圍TGA.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload測試溫度範圍TGA.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload測試溫度範圍TGA);
                    Load測試溫度範圍TGA(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload測試溫度範圍TGA.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload測試溫度範圍TGA, 0);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload測試溫度範圍TGA, 0, true, ce.Message);
        }
    }
    #endregion

    #endregion

    #region Durability-SetTabPage(1)
    #region 高溫高濕HTHH
    private void Load高溫高濕HTHH(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "高溫高濕HTHH");
        Repeater高溫高濕HTHH.DataSource = 檔案lst;
        Repeater高溫高濕HTHH.DataBind();
    }
    protected void Upload_ItemCommand高溫高濕HTHH(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load高溫高濕HTHH(oid);
                //string script = string.Format("SetTabPage(0);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload高溫高濕HTHH.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload高溫高濕HTHH, 1);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile高溫高濕HTHH_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload高溫高濕HTHH.HasFile)
            {
                if (FileUpload高溫高濕HTHH.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload高溫高濕HTHH)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");

                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "高溫高濕HTHH") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "高溫高濕HTHH";
                    file.檔案名稱 = FileUpload高溫高濕HTHH.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload高溫高濕HTHH.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload高溫高濕HTHH.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);

                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload高溫高濕HTHH);

                    //RD測試分析結果紀錄表 checkdata = RD測試分析結果紀錄表Controller.Select(oid);
                    //if (checkdata != null)
                    //{
                    //    string PathName = string.Format("Z:\\{0}\\", checkdata.實驗編號);
                    //    string FullFileName = string.Format("Z:\\{0}\\{1}", checkdata.實驗編號, FileUpload高溫高濕HTHH.FileName);
                    //    if (!Directory.Exists(PathName))
                    //    {
                    //        Directory.CreateDirectory(PathName);
                    //    }
                    //    byte[] data = FileUpload高溫高濕HTHH.FileBytes;
                    //    FileInfo fi = new FileInfo(FullFileName);
                    //    if (!fi.Exists)
                    //    {
                    //        FileStream fs = new FileStream(FullFileName, FileMode.Create);
                    //        fs.Write(data, 0, data.Length);
                    //        fs.Close();
                    //    }
                    //}

                    Load高溫高濕HTHH(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload高溫高濕HTHH.Attributes.Add("autofocus", "");

                    SetAutofocus_MsgShow(FileUpload高溫高濕HTHH, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload高溫高濕HTHH, 1, true, ce.Message);
        }
    }
    #endregion
    #region 冷熱衝擊TS
    private void Load冷熱衝擊TS(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "冷熱衝擊TS");
        Repeater冷熱衝擊TS.DataSource = 檔案lst;
        Repeater冷熱衝擊TS.DataBind();
    }
    protected void Upload_ItemCommand冷熱衝擊TS(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load冷熱衝擊TS(oid);
                //string script = string.Format("SetTabPage(0);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload冷熱衝擊TS.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload冷熱衝擊TS, 1);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile冷熱衝擊TS_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload冷熱衝擊TS.HasFile)
            {
                if (FileUpload冷熱衝擊TS.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload冷熱衝擊TS)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "冷熱衝擊TS") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "冷熱衝擊TS";
                    file.檔案名稱 = FileUpload冷熱衝擊TS.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload冷熱衝擊TS.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload冷熱衝擊TS.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload冷熱衝擊TS);
                    Load冷熱衝擊TS(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload冷熱衝擊TS.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload冷熱衝擊TS, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload冷熱衝擊TS, 1, true, ce.Message);
        }
    }
    #endregion
    #region 高溫測試
    private void Load高溫測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "高溫測試");
        Repeater高溫測試.DataSource = 檔案lst;
        Repeater高溫測試.DataBind();
    }
    protected void Upload_ItemCommand高溫測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load高溫測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload高溫測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile高溫測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload高溫測試.HasFile)
            {
                if (FileUpload高溫測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload高溫測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "高溫測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "高溫測試";
                    file.檔案名稱 = FileUpload高溫測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload高溫測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload高溫測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload高溫測試);
                    Load高溫測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload高溫測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload高溫測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload高溫測試, 1, true, ce.Message);
        }
    }
    #endregion
    #region 低溫測試
    private void Load低溫測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "低溫測試");
        Repeater低溫測試.DataSource = 檔案lst;
        Repeater低溫測試.DataBind();
    }
    protected void Upload_ItemCommand低溫測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load低溫測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload低溫測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile低溫測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload低溫測試.HasFile)
            {
                if (FileUpload低溫測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload低溫測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "低溫測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "低溫測試";
                    file.檔案名稱 = FileUpload低溫測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload低溫測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload低溫測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload低溫測試);
                    Load低溫測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload低溫測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload低溫測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload低溫測試, 1, true, ce.Message);
        }
    }
    #endregion
    #region 加嚴高濕測試
    private void Load加嚴高濕測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "加嚴高濕測試");
        Repeater加嚴高濕測試.DataSource = 檔案lst;
        Repeater加嚴高濕測試.DataBind();
    }
    protected void Upload_ItemCommand加嚴高濕測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load加嚴高濕測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload加嚴高濕測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile加嚴高濕測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload加嚴高濕測試.HasFile)
            {
                if (FileUpload加嚴高濕測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload加嚴高濕測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "加嚴高濕測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "加嚴高濕測試";
                    file.檔案名稱 = FileUpload加嚴高濕測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload加嚴高濕測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload加嚴高濕測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload加嚴高濕測試);
                    Load加嚴高濕測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload加嚴高濕測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload加嚴高濕測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload加嚴高濕測試, 1, true, ce.Message);
        }
    }
    #endregion
    #region 耐黃變
    private void Load耐黃變(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "耐黃變");
        Repeater耐黃變.DataSource = 檔案lst;
        Repeater耐黃變.DataBind();
    }
    protected void Upload_ItemCommand耐黃變(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load耐黃變(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload耐黃變.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile耐黃變_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload耐黃變.HasFile)
            {
                if (FileUpload耐黃變.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload耐黃變)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "耐黃變") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "耐黃變";
                    file.檔案名稱 = FileUpload耐黃變.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload耐黃變.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload耐黃變.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload耐黃變);
                    Load耐黃變(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload耐黃變.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload耐黃變, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload耐黃變, 1, true, ce.Message);
        }
    }
    #endregion
    #region UV測試
    private void LoadUV測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "UV測試");
        RepeaterUV測試.DataSource = 檔案lst;
        RepeaterUV測試.DataBind();
    }
    protected void Upload_ItemCommandUV測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                LoadUV測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUploadUV測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void UploadfileUV測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUploadUV測試.HasFile)
            {
                if (FileUploadUV測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");


                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);

                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUploadUV測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");

                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "UV測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "UV測試";
                    file.檔案名稱 = FileUploadUV測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUploadUV測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUploadUV測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUploadUV測試);
                    LoadUV測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUploadUV測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUploadUV測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUploadUV測試, 1, true, ce.Message);
        }
    }
    #endregion
    #region 耐化性測試
    private void Load耐化性測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "耐化性測試");
        Repeater耐化性測試.DataSource = 檔案lst;
        Repeater耐化性測試.DataBind();
    }
    protected void Upload_ItemCommand耐化性測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load耐化性測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUpload耐化性測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile耐化性測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload耐化性測試.HasFile)
            {
                if (FileUpload耐化性測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload耐化性測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "耐化性測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "耐化性測試";
                    file.檔案名稱 = FileUpload耐化性測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload耐化性測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload耐化性測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload耐化性測試);
                    Load耐化性測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload耐化性測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload耐化性測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload耐化性測試, 1, true, ce.Message);
        }
    }
    #endregion
    #region IP測試
    private void LoadIP測試(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "IP測試");
        RepeaterIP測試.DataSource = 檔案lst;
        RepeaterIP測試.DataBind();
    }
    protected void Upload_ItemCommandIP測試(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                LoadIP測試(oid);
                string script = string.Format("SetTabPage(1);");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                FileUploadIP測試.Attributes.Add("autofocus", "");
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void UploadfileIP測試_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUploadIP測試.HasFile)
            {
                if (FileUploadIP測試.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUploadIP測試)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "IP測試") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "IP測試";
                    file.檔案名稱 = FileUploadIP測試.FileName;
                    file.檔案類型 = Path.GetExtension(FileUploadIP測試.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUploadIP測試.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUploadIP測試);
                    LoadIP測試(oid);
                    //string script = string.Format("SetTabPage(0);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUploadIP測試.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUploadIP測試, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUploadIP測試, 1, true, ce.Message);
        }
    }
    #endregion
    //#region 耐鹽水測試結果SaltWater
    //private void Load耐鹽水測試結果SaltWater(int oid)
    //{
    //    var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "耐鹽水測試結果SaltWater");
    //    Repeater耐鹽水測試結果SaltWater.DataSource = 檔案lst;
    //    Repeater耐鹽水測試結果SaltWater.DataBind();
    //}
    //protected void Upload_ItemCommand耐鹽水測試結果SaltWater(Object sender, RepeaterCommandEventArgs e)
    //{
    //    switch (e.CommandName)
    //    {
    //        case "Delete":
    //            int id = Convert.ToInt32(e.CommandArgument);
    //            RD測試分析結果紀錄表_附件Controller.Del(id);
    //            int oid = Convert.ToInt32(Request.QueryString["oid"]);
    //            Load耐鹽水測試結果SaltWater(oid);
    //            //string script = string.Format("SetTabPage(1);");
    //            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //            //FileUpload耐鹽水測試結果SaltWater.Attributes.Add("autofocus", "");
    //            SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWater, 1);
    //            break;
    //        case "dl":
    //            int dlid = Convert.ToInt32(e.CommandArgument);
    //            DownloadFile(dlid);
    //            break;
    //    }
    //}
    //protected void Uploadfile耐鹽水測試結果SaltWater_Click(object sender, EventArgs e)
    //{
    //    try
    //    {
    //        if (FileUpload耐鹽水測試結果SaltWater.HasFile)
    //        {
    //            if (FileUpload耐鹽水測試結果SaltWater.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

    //            int oid = 0;
    //            bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
    //            if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "耐鹽水測試結果SaltWater") == null)
    //            {
    //                RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
    //                file.分析紀錄表主鍵 = oid;

    //                file.上傳時間 = DateTime.Now;
    //                file.上傳人員 = (string)Session["ID"];
    //                file.對應物件名稱 = "耐鹽水測試結果SaltWater";
    //                file.檔案名稱 = FileUpload耐鹽水測試結果SaltWater.FileName;
    //                file.檔案類型 = Path.GetExtension(FileUpload耐鹽水測試結果SaltWater.FileName).Replace(".", "").ToLower();
    //                file.檔案內容 = FileUpload耐鹽水測試結果SaltWater.FileBytes;
    //                RD測試分析結果紀錄表_附件Controller.Add(file);

    //                Load耐鹽水測試結果SaltWater(oid);
    //                //string script = string.Format("SetTabPage(1);");
    //                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
    //                //FileUpload耐鹽水測試結果SaltWater.Attributes.Add("autofocus", "");
    //                SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWater, 1);
    //            }
    //        }
    //        else
    //        {
    //            throw new Exception("Please Select File");
    //        }
    //    }
    //    catch (Exception ce)
    //    {
    //        //ShowMsg_DirectPage(ce.Message, "n");
    //        SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWater, 1, true, ce.Message);
    //    }
    //}
    //#endregion
    #region 耐鹽水測試結果SaltWaterResults
    private void Load耐鹽水測試結果SaltWaterResults(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "耐鹽水測試結果SaltWaterResults");
        Repeater耐鹽水測試結果SaltWaterResults.DataSource = 檔案lst;
        Repeater耐鹽水測試結果SaltWaterResults.DataBind();
    }
    protected void Upload_ItemCommand耐鹽水測試結果SaltWaterResults(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load耐鹽水測試結果SaltWaterResults(oid);
                //string script = string.Format("SetTabPage(1);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload耐鹽水測試結果SaltWaterResults.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWaterResults, 1);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile耐鹽水測試結果SaltWaterResults_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload耐鹽水測試結果SaltWaterResults.HasFile)
            {
                if (FileUpload耐鹽水測試結果SaltWaterResults.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload耐鹽水測試結果SaltWaterResults)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "耐鹽水測試結果SaltWaterResults") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "耐鹽水測試結果SaltWaterResults";
                    file.檔案名稱 = FileUpload耐鹽水測試結果SaltWaterResults.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload耐鹽水測試結果SaltWaterResults.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload耐鹽水測試結果SaltWaterResults.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload耐鹽水測試結果SaltWaterResults);
                    Load耐鹽水測試結果SaltWaterResults(oid);
                    //string script = string.Format("SetTabPage(1);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload耐鹽水測試結果SaltWaterResults.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWaterResults, 1);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload耐鹽水測試結果SaltWaterResults, 1, true, ce.Message);
        }
    }
    #endregion
    #endregion

    #region Analysis

    #region 遠紅外線分析IR
    private void Load遠紅外線分析IR(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "遠紅外線分析IR");
        Repeater遠紅外線分析IR.DataSource = 檔案lst;
        Repeater遠紅外線分析IR.DataBind();
    }
    protected void Upload_ItemCommand遠紅外線分析IR(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load遠紅外線分析IR(oid);
                //string script = string.Format("SetTabPage(1);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload遠紅外線分析IR.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload遠紅外線分析IR, 2);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile遠紅外線分析IR_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload遠紅外線分析IR.HasFile)
            {
                if (FileUpload遠紅外線分析IR.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload遠紅外線分析IR)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "遠紅外線分析IR") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "遠紅外線分析IR";
                    file.檔案名稱 = FileUpload遠紅外線分析IR.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload遠紅外線分析IR.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload遠紅外線分析IR.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload遠紅外線分析IR);
                    Load遠紅外線分析IR(oid);
                    //string script = string.Format("SetTabPage(1);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload遠紅外線分析IR.Attributes.Add("autofocus", "");

                    SetAutofocus_MsgShow(FileUpload遠紅外線分析IR, 2);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            SetAutofocus_MsgShow(FileUpload遠紅外線分析IR, 2, true, ce.Message);
        }
    }
    #endregion
    #region 液相層析儀HPLC
    private void Load液相層析儀HPLC(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "液相層析儀HPLC");
        Repeater液相層析儀HPLC.DataSource = 檔案lst;
        Repeater液相層析儀HPLC.DataBind();
    }
    protected void Upload_ItemCommand液相層析儀HPLC(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load液相層析儀HPLC(oid);
                //string script = string.Format("SetTabPage(1);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload液相層析儀HPLC.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload液相層析儀HPLC, 2);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                //DownloadFile(dlid);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile液相層析儀HPLC_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload液相層析儀HPLC.HasFile)
            {
                if (FileUpload液相層析儀HPLC.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload液相層析儀HPLC)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "液相層析儀HPLC") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "液相層析儀HPLC";
                    file.檔案名稱 = FileUpload液相層析儀HPLC.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload液相層析儀HPLC.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload液相層析儀HPLC.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload液相層析儀HPLC);
                    Load液相層析儀HPLC(oid);
                    //string script = string.Format("SetTabPage(1);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload液相層析儀HPLC.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload液相層析儀HPLC, 2);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ShowMsg_DirectPage(ce.Message, "n");
            //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('" + ce.Message + "!!');", true);
            //string script = string.Format("SetTabPage(1);");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
            //FileUpload液相層析儀HPLC.Attributes.Add("autofocus", "");

            SetAutofocus_MsgShow(FileUpload液相層析儀HPLC, 2, true, ce.Message);
        }
    }
    #endregion
    #region 液相層析儀GPC
    private void Load液相層析儀GPC(int oid)
    {
        var 檔案lst = RD測試分析結果紀錄表_附件Controller.SelectListBy分析紀錄表主鍵(oid, "液相層析儀GPC");
        Repeater液相層析儀GPC.DataSource = 檔案lst;
        Repeater液相層析儀GPC.DataBind();
    }
    protected void Upload_ItemCommand液相層析儀GPC(Object sender, RepeaterCommandEventArgs e)
    {
        switch (e.CommandName)
        {
            case "Delete":
                int id = Convert.ToInt32(e.CommandArgument);
                DelFileInServer(id);
                RD測試分析結果紀錄表_附件Controller.Del(id);
                int oid = Convert.ToInt32(Request.QueryString["oid"]);
                Load液相層析儀GPC(oid);
                //string script = string.Format("SetTabPage(1);");
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                //FileUpload液相層析儀GPC.Attributes.Add("autofocus", "");
                SetAutofocus_MsgShow(FileUpload液相層析儀GPC, 2);
                break;
            case "dl":
                int dlid = Convert.ToInt32(e.CommandArgument);
                DownloadFileInServer(dlid);
                break;
        }
    }
    protected void Uploadfile液相層析儀GPC_Click(object sender, EventArgs e)
    {
        try
        {
            if (FileUpload液相層析儀GPC.HasFile)
            {
                if (FileUpload液相層析儀GPC.FileName.Length >= 50) throw new Exception("檔案名稱長度最大限制50。");

                int oid = 0;
                bool existoid = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["oid"]), out oid);
                if (RD測試分析結果紀錄表_附件Controller.CheckSameFileNameExist(REMOTE_DISK, oid, FileUpload液相層析儀GPC)) throw new Exception("相同檔名檔案已存在，請更名後再上傳!");
                if (RD測試分析結果紀錄表_附件Controller.SelectBy對應物件名稱(oid, "液相層析儀GPC") == null)
                {
                    RD測試分析結果紀錄表_附件 file = new RD測試分析結果紀錄表_附件();
                    file.分析紀錄表主鍵 = oid;

                    file.上傳時間 = DateTime.Now;
                    file.上傳人員 = (string)Session["ID"];
                    file.對應物件名稱 = "液相層析儀GPC";
                    file.檔案名稱 = FileUpload液相層析儀GPC.FileName;
                    file.檔案類型 = Path.GetExtension(FileUpload液相層析儀GPC.FileName).Replace(".", "").ToLower();
                    //file.檔案內容 = FileUpload液相層析儀GPC.FileBytes;
                    RD測試分析結果紀錄表_附件Controller.Add(file);
                    RD測試分析結果紀錄表_附件Controller.AddFileToServer(REMOTE_DISK, oid, FileUpload液相層析儀GPC);
                    Load液相層析儀GPC(oid);
                    //string script = string.Format("SetTabPage(1);");
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
                    //FileUpload液相層析儀GPC.Attributes.Add("autofocus", "");
                    SetAutofocus_MsgShow(FileUpload液相層析儀GPC, 2);
                }
            }
            else
            {
                throw new Exception("Please Select File");
            }
        }
        catch (Exception ce)
        {
            //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", "alert('" + ce.Message + "!!');", true);
            //string script = string.Format("SetTabPage(1);");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
            //FileUpload液相層析儀GPC.Attributes.Add("autofocus", "");
            SetAutofocus_MsgShow(FileUpload液相層析儀GPC, 2, true, ce.Message);
            //ShowMsg_DirectPage(ce.Message, "n");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", ce.Message, true);
        }
    }
    #endregion

    #endregion


    #endregion

    private void SetAutofocus_MsgShow(FileUpload fup, int SetTabPage, bool MsgShow = false, string Msg = "")
    {
        //message
        if (MsgShow)
        {
            string alert_script = string.Format("alert('{0}!!');", Msg);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", alert_script, true);
        }
        //jump
        //fup.Attributes.Remove("autofocus");
        string script = string.Format("SetTabPage({0});", SetTabPage);
        ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", script, true);
        fup.Attributes.Add("autofocus", "");
    }



    //protected void ddl冷熱衝擊TS_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    Setddl冷熱衝擊TS();
    //}

    //private void Setddl冷熱衝擊TS()
    //{
    //    try
    //    {
    //        string data = ddl冷熱衝擊TS.SelectedItem.Text;
    //        ddl冷熱衝擊TSOption.Visible = true;
    //        ddl冷熱衝擊TSOption.Items.Clear();
    //        txt冷熱衝擊TSOther.Visible = false;
    //        if (!string.IsNullOrWhiteSpace(data))
    //        {
    //            List<string> SubItem = new List<string>();

    //            switch (data)
    //            {
    //                case "Low-High Step":
    //                    SubItem.Add("1 step");
    //                    SubItem.Add("2 step");
    //                    break;
    //                case "Low Temp*1hr":
    //                    SubItem.Add("-50℃");
    //                    SubItem.Add("-40℃");
    //                    SubItem.Add("-30℃");
    //                    SubItem.Add("-20℃");
    //                    break;
    //                case "High Temp*1hr":
    //                    SubItem.Add("80℃");
    //                    SubItem.Add("100℃");
    //                    SubItem.Add("120℃");
    //                    SubItem.Add("130℃");
    //                    SubItem.Add("140℃");
    //                    SubItem.Add("150℃");
    //                    break;
    //                case "Others":
    //                    ddl冷熱衝擊TSOption.Visible = false;
    //                    txt冷熱衝擊TSOther.Visible = true;
    //                    break;
    //            }
    //            if (SubItem != null)
    //            {
    //                ddl冷熱衝擊TSOption.DataSource = SubItem;
    //                //ddl冷熱衝擊TSOption.DataValueField = "Key";
    //                //ddl冷熱衝擊TSOption.DataTextField = "Value";
    //                ddl冷熱衝擊TSOption.DataBind();
    //            }
    //        }
    //        ddl冷熱衝擊TSOption.Items.Insert(0, new ListItem("請選擇", ""));
    //    }
    //    catch (Exception ce)
    //    {
    //        Log_Error_Controller.Log_Add("Setddl冷熱衝擊TS", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[Setddl冷熱衝擊TS]錯誤", null);
    //    }
    //}

    private void SetCheckBoxListStyle(CheckBoxList chklist)
    {
        for (int i = 0; i < chklist.Items.Count; i++)
        {
            chklist.Items[i].Attributes.Add("class", HttpUtility.HtmlEncode("checkbox checkbox-inline"));
        }
    }

    private string 判斷硬度計(string Data, out string HardType)
    {
        string[] hard = { "Shore 00", "Shore A", "Shore D", "B", "H" };
        string RtnData = string.Empty;
        string MatchData = string.Empty;
        for (int i = 0; i < hard.Length; i++)
        {
            if (Data.Contains(hard[i]))
            {
                MatchData = hard[i];
                RtnData = Data.Replace(hard[i], "");
                break;
            }
        }
        HardType = MatchData;
        return RtnData;
    }

    private void SetInputData(ResultData rd)
    {
        try
        {
            #region Physical properties (物化特性)
            txt溫度RT.Text = rd.溫度RT;
            txt濕度RH.Text = rd.濕度RH;
            ddl外觀.SelectedValue = rd.外觀Appearance;

            Set勾選資料(rd.UncuredClarity, chkUncured外觀Clarity);

            txt顏色.Text = rd.顏色Color;
            txt顏色.BackColor = System.Drawing.ColorTranslator.FromHtml(rd.顏色Color);
            //txt黏度High.Text = rd.黏度TooHigh;
            //txt黏度Low.Text = rd.黏度TooLow;
            //ddl黏度Rotor.SelectedValue = rd.黏度Rotor;
            ddl黏度Viscosity.SelectedValue = rd.黏度選項;
            if (rd.黏度選項 == "Viscosity")
            {
                List<黏度欄位> 黏度data = rd.黏度Viscosity;
                if (黏度data != null && 黏度data.Count > 0)
                {
                    Repeater黏度.DataSource = 黏度data;
                    Repeater黏度.DataBind();
                }
            }

            //ddl黏度rpm.SelectedValue = rd.黏度rpm;
            //txt黏度Viscosity.Text = rd.黏度Viscosity;
            //TextBox[] tb黏度 = { txt黏度1, txt黏度2, txt黏度3, txt黏度4 };
            //TextBox[] tb黏度Temp = { txt黏度Temp1, txt黏度Temp2, txt黏度Temp3, txt黏度Temp4 };
            //DropDownList[] ddl黏度rpm = { ddl黏度rpm1, ddl黏度rpm2, ddl黏度rpm3, ddl黏度rpm4 };
            //DropDownList[] ddl黏度Rotor = { ddl黏度Rotor1, ddl黏度Rotor2, ddl黏度Rotor3, ddl黏度Rotor4 };
            //Set黏度相關資料(rd.黏度Viscosity, tb黏度, tb黏度Temp, ddl黏度rpm, ddl黏度Rotor, ddl黏度Viscosity);
            //針對不同條件,清除其他比例

            txt混合比例EH.Text = rd.混合比例EH_MixRatio;
            txt混合比例EU.Text = rd.混合比例EUHU_MixRatio;
            txt混合比例AB.Text = rd.混合比例AB_MixRatio;
            txt混合比例ABC.Text = rd.混合比例ABC_MixRatio;

            //ddl混合黏度Rotor.SelectedValue = rd.混合黏度Rotor;
            //ddlRotorrpm.SelectedValue = rd.混合黏度rpm;
            //txt混合黏度Viscosity.Text = rd.混合黏度Viscosity;
            TextBox[] tb混合黏度 = { txt混合黏度1, txt混合黏度2, txt混合黏度3, txt混合黏度4 };
            TextBox[] tb混合黏度Temp = { txt混合黏度Temp1, txt混合黏度Temp2, txt混合黏度Temp3, txt混合黏度Temp4 };
            DropDownList[] ddl混合黏度rpm = { ddl混合黏度rpm1, ddl混合黏度rpm2, ddl混合黏度rpm3, ddl混合黏度rpm4 };
            DropDownList[] ddl混合黏度Rotor = { ddl混合黏度Rotor1, ddl混合黏度Rotor2, ddl混合黏度Rotor3, ddl混合黏度Rotor4 };
            Set黏度相關資料(rd.混合黏度Viscosity, tb混合黏度, tb混合黏度Temp, ddl混合黏度rpm, ddl混合黏度Rotor);

            txt針入度Penetration.Text = rd.針入度Penetration;
            txt比重Density.Text = rd.比重Density;
            txt混合比重MixDensity.Text = rd.混合比重MixDensity;

            //欄位新增DAYS，處理變更
            //Set數值與單位(rd.操作時間PotLife, txt操作時間PotLife, ref ddl操作時間PotLife);
            //如果舊資料只有hrs,就放到新欄位上
            if (!string.IsNullOrEmpty(rd.操作時間PotLife) && rd.操作時間PotLife.Contains("hr"))
            {
                txt操作時間PotLifehrs.Text = rd.操作時間PotLife.Replace("hr", "").Replace("hrs", "");
            }
            else if (!string.IsNullOrEmpty(rd.操作時間PotLife) && rd.操作時間PotLife.Contains("min"))
            {
                txt操作時間PotLife.Text = rd.操作時間PotLife.Replace("min", "");
            }
            else
            {
                txt操作時間PotLifehrs.Text = rd.操作時間PotLifehrs;
                txt操作時間PotLife.Text = rd.操作時間PotLife;
            }

            Set數值與單位(rd.結皮時間SkinTime, txt結皮時間SkinTime, ref ddl結皮時間SkinTime);
            Set數值與單位(rd.表乾時間薄TackFreeTime_Thin, txt表乾時間薄, ref ddl表乾時間薄);
            Set數值與單位(rd.表乾時間厚TackFreeTime_Thick, txt表乾時間厚, ref ddl表乾時間厚);
            //VOC
            //TextBox[] tb_temp = { txt揮發份VOC_01, txt揮發份VOC_03, txt揮發份VOC_05 };
            //TextBox[] tb_time = { txt揮發份VOC_02, txt揮發份VOC_04, txt揮發份VOC_06 };
            //DropDownList[] ddll = { ddl揮發份VOC_01, ddl揮發份VOC_02, ddl揮發份VOC_03 };
            //Set多溫度與時間單位(rd.揮發份VOC, ddl揮發份VOC, tb_temp, tb_time, ddll);
            string VOC = rd.揮發份VOC;
            TextBox[] Voctb = { txtVoc105C_2hrs, txtVoc150C_3hrs, txtVoc200C_3hrs, txtVoc110C_2hrs, txtVoc700C_24hrs, txtVocOther_C };
            if (!string.IsNullOrWhiteSpace(VOC))
            {
                string[] voclist = VOC.Split(',');
                if (voclist.Length == 6)
                {
                    for (int i = 0; i < 6; i++)
                    {
                        string[] data = voclist[i].Replace("%", "").Split(':');
                        if (data.Length == 2)
                        {
                            if (i == (Voctb.Length - 1))
                            {
                                //111℃*22min:33%
                                string[] otherlist = data[0].Split('*');
                                txtVocOther_Percent.Text = data[1];
                                txtVocOther_C.Text = otherlist[0].Replace("(Others)", "").Replace("℃", "");
                                if (otherlist[1].Contains("min"))
                                {
                                    txtVocOther_Time.Text = otherlist[1].Replace("min", "");
                                    ddlVocOther_TimeUnit.SelectedValue = "min";
                                }
                                else if (otherlist[1].Contains("hr"))
                                {
                                    txtVocOther_Time.Text = otherlist[1].Replace("hr", "");
                                    ddlVocOther_TimeUnit.SelectedValue = "hr";
                                }
                                else if (otherlist[1].Contains("days"))
                                {
                                    txtVocOther_Time.Text = otherlist[1].Replace("days", "");
                                    ddlVocOther_TimeUnit.SelectedValue = "days";
                                }
                            }
                            else
                            {
                                Voctb[i].Text = data[1];
                            }
                        }
                    }
                }
            }

            //SetOther數值與單位(rd.擠出率Extrusion, ddl擠出率Extrusion, txt擠出率_O1, txt擠出率_O2);
            string Extrusion = rd.擠出率Extrusion;
            TextBox[] Exttb = { txtExtrusion_4Kg10sec, txtExtrusion_6Kg60sec, txtExtrusionOther_Kg };
            if (!string.IsNullOrWhiteSpace(Extrusion))
            {
                string[] extlist = Extrusion.Split(',');
                if (extlist.Length == 3)
                {
                    for (int i = 0; i < 3; i++)//4Kg*10sec:12g/sec,(Others)23Kg*11sec:55g/sec
                    {
                        string[] data = extlist[i].Replace("g/sec", "").Split(':');
                        if (i == (Exttb.Length - 1))
                        {
                            string[] otherlist = data[0].Split('*');
                            txtExtrusionOther_Kg.Text = otherlist[0].Replace("(Others)", "").Replace("Kg", "");
                            txtExtrusionOther_Time.Text = otherlist[1].Replace("sec", "");
                            txtExtrusionOther_Record.Text = data[1];
                        }
                        else
                        {
                            Exttb[i].Text = data[1];
                        }
                    }
                }
            }

            txt離油測試.Text = rd.離油測試Bleed;

            TextBox[] tb_OilDiffusion = { txt油擴散OilDiffusion1, txt油擴散OilDiffusion2, txt油擴散OilDiffusion3 };
            TextBox[] tb_OilDays = { txt油擴散Day1, txt油擴散Day2, txt油擴散Day3 };
            TextBox[] tb_OilTime = { txt油擴散Time1, txt油擴散Time2, txt油擴散Time3 };

            //txt油擴散OilDiffusion.Text = rd.油擴散OilDiffusion;
            //txt油擴散Time.Text = rd.油擴散Time;

            Set多數值Text(rd.油擴散OilDiffusion, tb_OilDiffusion);
            Set多數值Text(rd.油擴散Days, tb_OilDays);
            Set多數值Text(rd.油擴散Time, tb_OilTime);

            txt滴落溫度.Text = rd.滴落溫度DropPoint;

            //if (!string.IsNullOrWhiteSpace(rd.儲存性觀察Stability))
            //{
            //    string[] dlist = rd.儲存性觀察Stability.Split(';');
            //    if (dlist.Length == 3)//分離
            //    {
            //        SetDDLByText(ref ddl儲存性觀察, "分離 Separation");
            //        DropDownList[] ddl = { ddl分離Separation, ddlupperlayer, ddl沉澱precipitation };
            //        for (int i = 0; i < ddl.Length; i++)
            //        {
            //            string[] data = dlist[i].Split(':');
            //            if (data.Length == 2)
            //            {
            //                //OLD-會讓下拉選單多相同的ITEM資料
            //                //ddl[i].SelectedItem.Text = string.IsNullOrWhiteSpace(data[1]) ? "" : data[1];
            //                //OK
            //                SetDDLByText(ref ddl[i], string.IsNullOrWhiteSpace(data[1]) ? "" : data[1]);
            //                //OK
            //                //string itemValue = string.IsNullOrWhiteSpace(data[1]) ? "" : data[1];
            //                //var li = ddl[i].Items.FindByText(itemValue);
            //                //if (li != null)
            //                //{
            //                //    li.Selected = true;
            //                //    ddl[i].SelectedValue = itemValue;
            //                //}
            //            }
            //        }
            //    }
            //    else if (dlist.Length == 1)//
            //    {
            //        if (dlist[0].Contains("Others"))
            //        {
            //            SetDDLByText(ref ddl儲存性觀察, "Others");
            //            txt儲存性觀察.Text = dlist[0].Replace("Others:", "");
            //        }
            //        else
            //        {
            //            SetDDLByText(ref ddl儲存性觀察, dlist[0]);
            //        }
            //    }
            //}
            //else
            //{
            //    DropDownList[] ddl = { ddl儲存性觀察, ddl分離Separation, ddlupperlayer, ddl沉澱precipitation };
            //    for (int i = 0; i < ddl.Length; i++)
            //    {
            //        ddl[i].SelectedIndex = 0;
            //    }
            //    txt儲存性觀察.Text = string.Empty;
            //}

            ddl分離Separation.SelectedValue = rd.儲存性觀察Stability_分離Separation;
            ddlupperlayer.SelectedValue = rd.儲存性觀察Stability_分離Upperlayer;
            ddl沉澱precipitation.SelectedValue = rd.儲存性觀察Stability_沉澱Precipitation;
            txt儲存性觀察_Bubbles.Text = rd.儲存性觀察Stability_泡Bubbles;
            txt儲存性觀察_Colorchanged.Text = rd.儲存性觀察Stability_變色Colorchanged;
            txt儲存性觀察_其他Others.Text = rd.儲存性觀察Stability_其他Others;
            txt儲存性_觀察條件溫度.Text = rd.儲存性觀察Stability_觀察條件溫度;
            txt儲存性_觀察條件濕度.Text = rd.儲存性觀察Stability_觀察條件濕度;

            if (!string.IsNullOrWhiteSpace(rd.儲存性觀察Stability_觀察期間))
            {
                string 觀察期間 = rd.儲存性觀察Stability_觀察期間;
                string[] peroid = { "hr", "day", "month", "year" };
                foreach (string p in peroid)
                {
                    if (觀察期間.Contains(p))
                    {
                        ddl觀察期間.SelectedValue = p;
                        txt觀察期間.Text = 觀察期間.Replace(p, "");
                        break;
                    }
                }

            }


            txt折射率RI.Text = rd.折射率RI;

            #endregion

            #region Cured porperties (固化特性)
            TextBox txt固化行程01 = new TextBox();
            TextBox txt固化行程02 = new TextBox();
            TextBox txt固化行程03 = new TextBox();
            TextBox txt固化行程04 = new TextBox();
            TextBox txt固化行程05 = new TextBox();
            TextBox txt固化行程06 = new TextBox();
            DropDownList ddl固化行程01 = new DropDownList();
            DropDownList ddl固化行程02 = new DropDownList();
            DropDownList ddl固化行程03 = new DropDownList();
            ddl固化行程01.Items.Add(new ListItem("min", "min"));
            ddl固化行程01.Items.Add(new ListItem("hr", "hr"));
            ddl固化行程02.Items.Add(new ListItem("min", "min"));
            ddl固化行程02.Items.Add(new ListItem("hr", "hr"));
            ddl固化行程03.Items.Add(new ListItem("min", "min"));
            ddl固化行程03.Items.Add(new ListItem("hr", "hr"));

            DropDownList dl固化行程Cure = new DropDownList();
            dl固化行程Cure.Items.Add(new ListItem("Others", "Others"));
            dl固化行程Cure.Items.Add(new ListItem("", ""));

            TextBox[] tb_固化temp = { txt固化行程01, txt固化行程02, txt固化行程03 };
            TextBox[] tb_固化time = { txt固化行程04, txt固化行程05, txt固化行程06 };
            DropDownList[] ddl_固化unit = { ddl固化行程01, ddl固化行程02, ddl固化行程03 };

            if (!string.IsNullOrWhiteSpace(rd.固化行程Cure) || rd.固化行程Cure == "Select" || rd.固化行程Cure == "請選擇")//舊式
            {
                Set多溫度與時間單位(rd.固化行程Cure, dl固化行程Cure, tb_固化temp, tb_固化time, ddl_固化unit);
                //轉成新式
                List<固化行程欄位> qList = new List<固化行程欄位>();
                if (dl固化行程Cure.SelectedValue == "Others")
                {
                    for (int i = 0; i < ddl_固化unit.Length; i++)
                    {
                        int j = i;
                        固化行程欄位 p = new 固化行程欄位();
                        p.序號 = j;
                        p.方法 = "";
                        p.溫度 = tb_固化temp[i].Text;
                        p.時間 = tb_固化time[i].Text;
                        p.單位 = ddl_固化unit[i].Text;
                        p.測試日期 = "";
                        qList.Add(p);
                    }

                    Repeater固化行程.DataSource = qList;
                    Repeater固化行程.DataBind();
                }
                //剩下就不轉，告知使用這用新的重新輸入
            }
            else
            {
                List<固化行程欄位> 固化行程data = rd.固化行程;
                if (固化行程data != null && 固化行程data.Count > 0)
                {
                    Repeater固化行程.DataSource = 固化行程data;
                    Repeater固化行程.DataBind();
                }
            }


            Set數值與單位(rd.硬化時間HardenTime, txt硬化時間, ref ddl硬化時間);
            Set數值與單位(rd.固化時間CuredTime, txt固化時間, ref ddl固化時間);

            Set下拉資料(rd.UV固化行程UV, ddlUV固化行程, txt固化行程UVOther);

            txtUV固化時間.Text = rd.UV固化時間UVCureTime;
            txtUV固化初始能量.Text = rd.UV固化初始能量InitialEnergy;
            txtUV固化結束能量.Text = rd.UV固化最終能量FinalEnergy;

            //Set勾選資料(rd.固化外觀AppearanceColor, chk固化外觀Color, txt固化外觀ColorOther);
            txt固化外觀Color.Text = rd.固化外觀CuredColor;
            txt固化外觀Color.BackColor = System.Drawing.ColorTranslator.FromHtml(rd.固化外觀CuredColor);

            Set勾選資料(rd.固化外觀CuredClarity, chk固化外觀Clarity, null);
            Set勾選資料(rd.固化外觀AppearanceDryness, chk固化外觀Dryness, txt固化外觀DrynessOther);
            txt固化外觀DrynessDate.Text = rd.固化外觀AppearanceDrynessDate;
            txt固化外觀DrynessRemark.Text = rd.固化外觀AppearanceDrynessRemark;

            Set勾選資料(rd.固化外觀AppearanceAppearance, chk固化外觀Appearance, txt固化外觀AppearanceOther);
            Set勾選資料(rd.固化外觀Appearance_Bubble, chk固化外觀Appearance_Bubble, txt固化外觀Appearance_BubbleOther);
            Set勾選資料(rd.固化外觀Appearance_Crack, chk固化外觀Appearance_Crack, txt固化外觀Appearance_CrackOther);
            Set勾選資料(rd.固化外觀CuredFluidity, chk固化外觀Appearance_Fluidity);
            //舊欄位-轉新欄位對應
            //Set數值與單位(rd.硬度Shore, txt硬度Shore, ref ddl硬度Shore);
            //Set數值與單位(rd.硬度Pensil, txt硬度Pensil, ref ddl硬度Pensil);

            if (!string.IsNullOrWhiteSpace(rd.硬度Shore) || !string.IsNullOrWhiteSpace(rd.硬度Pensil))//舊式
            {
                List<硬度欄位> qList = new List<硬度欄位>();
                int j = Repeater硬度.Items.Count;
                //SetOther數值與單位(rd.吸水率Testmothod, ddl吸水率, txt吸水率_溫度, txt吸水率_時間, ddl吸水率_單位);
                //txt吸水率WA.Text = rd.吸水率WA;
                List<string> oldType = new List<string>();
                if (!string.IsNullOrWhiteSpace(rd.硬度Shore)) { oldType.Add(rd.硬度Shore); }
                if (!string.IsNullOrWhiteSpace(rd.硬度Pensil)) { oldType.Add(rd.硬度Pensil); }
                //轉成新式
                for (int i = 0; i < oldType.Count; i++)
                {
                    硬度欄位 p = new 硬度欄位();
                    p.序號 = j++;
                    string HardType = string.Empty;
                    string HardVal = string.Empty;
                    HardVal = 判斷硬度計(oldType[i], out HardType);
                    p.硬度計 = HardType;
                    p.硬度 = HardVal;
                    p.測試日期 = "";
                    qList.Add(p);
                }
                Repeater硬度.DataSource = qList;
                Repeater硬度.DataBind();
            }
            else//新式
            {
                List<硬度欄位> 硬度data = rd.硬度Hardness;
                if (硬度data != null && 硬度data.Count > 0)
                {
                    Repeater硬度.DataSource = 硬度data;
                    Repeater硬度.DataBind();
                }
            }

            txt收縮率Shrinakge.Text = rd.收縮率Shrinakge;

            if (!string.IsNullOrWhiteSpace(rd.吸水率Testmothod) || rd.吸水率Testmothod == "Select" || rd.吸水率Testmothod == "請選擇")//舊式
            {
                if (rd.吸水率Testmothod != "Select" && rd.吸水率Testmothod != "請選擇")
                {
                    //SetOther數值與單位(rd.吸水率Testmothod, ddl吸水率, txt吸水率_溫度, txt吸水率_時間, ddl吸水率_單位);
                    //txt吸水率WA.Text = rd.吸水率WA;
                    //轉成新式
                    List<吸水率欄位> qList = new List<吸水率欄位>();

                    int j = Repeater吸水率.Items.Count;
                    吸水率欄位 p = new 吸水率欄位();
                    p.序號 = j++;

                    if (rd.吸水率Testmothod == "RT*24hrs")
                    {
                        p.吸水率Testmothod = "RT";
                        p.溫度 = "";
                        p.時間 = "24";
                        p.單位 = "hrs";
                    }
                    else if (rd.吸水率Testmothod == "Boil water *1hr")
                    {
                        p.吸水率Testmothod = "Boil water";
                        p.溫度 = "";
                        p.時間 = "1";
                        p.單位 = "hrs";
                    }
                    else if (rd.吸水率Testmothod == "RT*72hrs")
                    {
                        p.吸水率Testmothod = "RT";
                        p.溫度 = "";
                        p.時間 = "72";
                        p.單位 = "hrs";
                    }
                    else if (rd.吸水率Testmothod == "Others")
                    {
                        p.吸水率Testmothod = hidtxt吸水率_方法.Value;
                        p.溫度 = hidtxt吸水率_溫度.Value;
                        p.時間 = hidtxt吸水率_時間.Value;
                        p.單位 = hidtxt吸水率_單位.Value;
                    }

                    p.吸水率WA = rd.吸水率WA;
                    p.測試日期 = "";

                    qList.Add(p);

                    Repeater吸水率.DataSource = qList;
                    Repeater吸水率.DataBind();
                }
            }
            else//新式
            {
                List<吸水率欄位> 吸水率data = rd.吸水率;
                if (吸水率data != null && 吸水率data.Count > 0)
                {
                    Repeater吸水率.DataSource = 吸水率data;
                    Repeater吸水率.DataBind();
                }
            }


            #endregion

            #region Mechenical properties (機械特性)
            //txt抗張強度Tensile.Text = rd.抗張強度Tensile;
            //txt抗張強度_測試溫度.Text = rd.抗張強度_測試溫度Tempeature;
            //txt拉伸率Elongation.Text = rd.拉伸率Elongation;
            //txt拉伸率_測試溫度.Text = rd.拉伸率_測試溫度Tempeature;
            List<抗張強度欄位> 抗張強度data = rd.抗張強度;
            if (抗張強度data != null && 抗張強度data.Count > 0)
            {
                Repeater抗張強度.DataSource = 抗張強度data;
                Repeater抗張強度.DataBind();
            }

            //txt抗撕裂強度Tear.Text = rd.抗撕裂強度Tear;
            //txt抗撕裂強度_測試溫度.Text = rd.抗撕裂強度_測試溫度Tempeature;
            List<抗撕裂強度欄位> 抗撕裂強度data = rd.抗撕裂強度;
            if (抗撕裂強度data != null && 抗撕裂強度data.Count > 0)
            {
                Repeater抗撕裂強度.DataSource = 抗撕裂強度data;
                Repeater抗撕裂強度.DataBind();
            }

            //txt抗壓強度Compression.Text = rd.抗壓強度Compression;
            //txt抗壓強度_測試溫度.Text = rd.抗壓強度_測試溫度Tempeature;
            List<抗壓強度欄位> 抗壓強度data = rd.抗壓強度;
            if (抗壓強度data != null && 抗壓強度data.Count > 0)
            {
                Repeater抗壓強度.DataSource = 抗壓強度data;
                Repeater抗壓強度.DataBind();
            }

            //txt抗彎曲強度Flexture.Text = rd.抗彎曲強度Flexture;
            //txt抗彎曲強度_測試溫度.Text = rd.抗彎曲強度_測試溫度Tempeature;
            List<抗彎曲強度欄位> 抗彎曲強度data = rd.抗彎曲強度;
            if (抗彎曲強度data != null && 抗彎曲強度data.Count > 0)
            {
                Repeater抗彎曲強度.DataSource = 抗彎曲強度data;
                Repeater抗彎曲強度.DataBind();
            }
            //-----------
            txt壓縮回彈率Recovery.Text = rd.壓縮回彈率Recovery;
            txt施力Load.Text = rd.壓縮回彈率_施力Load;
            txt壓縮回彈率_測試溫度.Text = rd.壓縮回彈率_測試溫度Tempeature;
            txt壓縮回彈率_測試時間.Text = rd.壓縮回彈率_測試時間Time;
            txt壓縮回彈率_測試日期.Text = rd.壓縮回彈率_測試日期;
            //-----------
            //txt剪切接著強度Lapshear.Text = rd.剪切接著強度Lapshear;
            //txt剪切接著強度_測試溫度.Text = rd.剪切接著強度_測試溫度Tempeature;
            //Set勾選資料(rd.剪切測試基材, chk剪切接著強度_測試基材, txt剪切接著強度_測試基材其他);
            List<剪切接著強度欄位> 剪切接著強度data = rd.剪切接著強度;
            if (剪切接著強度data != null && 剪切接著強度data.Count > 0)
            {
                Repeater剪切接著強度.DataSource = 剪切接著強度data;
                Repeater剪切接著強度.DataBind();
            }

            //txt剝離接著強度Peel.Text = rd.剝離接著強度Peel;
            //txt剝離接著強度_測試溫度.Text = rd.剝離接著強度Peel_測試溫度Tempeature;
            //Set勾選資料(rd.剝離接著測試基材, chk剝離接著強度_測試基材, txt剝離接著強度_測試基材其他);
            List<剝離接著強度欄位> 剝離接著強度data = rd.剝離接著強度;
            if (剝離接著強度data != null && 剝離接著強度data.Count > 0)
            {
                Repeater剝離接著強度.DataSource = 剝離接著強度data;
                Repeater剝離接著強度.DataBind();
            }

            //ddl接著測試.SelectedValue = rd.接著測試Adhesive;
            //Set勾選資料(rd.接著測試基材, chk接著測試_基材, txt接著測試_基材其他);
            List<接著測試欄位> 接著測試data = rd.接著測試;
            if (接著測試data != null && 接著測試data.Count > 0)
            {
                Repeater接著測試.DataSource = 接著測試data;
                Repeater接著測試.DataBind();
            }

            //txt百格接著測試.Text = rd.百格接著測試100cuts;
            //txt百格接著測試_測試溫度.Text = rd.百格接著測試_測試溫度Tempeature;
            //Set勾選資料(rd.百格接著測試基材, chk百格接著測試_基材, txt百格接著測試_基材其他);
            List<百格接著測試欄位> 百格接著測試data = rd.百格接著測試;
            if (百格接著測試data != null && 百格接著測試data.Count > 0)
            {
                Repeater百格接著測試.DataSource = 百格接著測試data;
                Repeater百格接著測試.DataBind();
            }

            txt耐衝擊測試IZOD_測試日期.Text = rd.耐衝擊測試IZOD_測試日期;
            txt耐衝擊測試IZOD.Text = rd.耐衝擊測試IZOD;

            //txt球壓測試BPT.Text = rd.球壓測試BPT;
            //txt球壓測試_測試溫度.Text = rd.球壓測試BPT_測試溫度Tempeature;
            List<球壓測試欄位> 球壓測試data = rd.球壓測試;
            if (球壓測試data != null && 球壓測試data.Count > 0)
            {
                Repeater球壓測試.DataSource = 球壓測試data;
                Repeater球壓測試.DataBind();
            }

            #endregion

            #region Electronic properties (電器特性)
            txt介電強度DS.Text = rd.介電強度DS;
            txt介電強度DS_測試日期.Text = rd.介電強度DS_測試日期;
            txt體積阻抗VR.Text = rd.體積阻抗VR;
            txt體積阻抗VR_測試日期.Text = rd.體積阻抗VR_測試日期;
            txt體積阻抗VR次方.Text = rd.體積阻抗VR次方;

            txt表面阻抗SR_測試日期.Text = rd.表面阻抗SR_測試日期;
            txt表面阻抗.Text = rd.表面阻抗SR;
            txt表面阻抗次方.Text = rd.表面阻抗SR次方;

            //txt絕緣阻抗IR測試日期.Text = rd.絕緣阻抗_測試日期;
            //txt絕緣阻抗IR_測試電壓起.Text = rd.絕緣阻抗_測試電壓起;
            //txt絕緣阻抗IR_測試電壓迄.Text = rd.絕緣阻抗_測試電壓迄;
            //txt絕緣阻抗IR_測試阻抗.Text = rd.絕緣阻抗_測試阻抗;
            //ddl絕緣阻抗IR_測試阻抗單位.SelectedValue = rd.絕緣阻抗_測試阻抗單位;
            //txt絕緣阻抗IR.Text = rd.絕緣阻抗_IR;
            List<絕緣阻抗欄位> 絕緣阻抗data = rd.絕緣阻抗;
            if (絕緣阻抗data != null && 絕緣阻抗data.Count > 0)
            {
                Repeater絕緣阻抗.DataSource = 絕緣阻抗data;
                Repeater絕緣阻抗.DataBind();
            }

            txt電弧阻抗D495_測試日期.Text = rd.D495電弧阻抗_測試日期;
            txt電弧阻抗_導電通路時間.Text = rd.D495電弧阻抗_導電通路時間;
            ddl電弧阻抗_等級.SelectedValue = rd.D495電弧阻抗_等級Class;

            List<介電常數與逸散因子欄位> 介電常數與逸散因子data = rd.介電常數與逸散因子;
            if (介電常數與逸散因子data != null && 介電常數與逸散因子data.Count > 0)
            {
                Repeater介電常數與逸散因子.DataSource = 介電常數與逸散因子data;
                Repeater介電常數與逸散因子.DataBind();
            }

            #endregion

            #region  Thermal properties (熱性質)
            //txt導熱率_測試日期.Text = rd.導熱率TC_測試日期;
            //ddl導熱率TC.SelectedValue = rd.導熱率TCItem;
            //ddl導熱率Probe.SelectedValue = rd.導熱率Probe;

            //TextBox[] txt導熱率KAry = { txt導熱率K1, txt導熱率K2, txt導熱率K3, txt導熱率K4, txt導熱率K5 };
            //Set多數值Text(rd.導熱率K, txt導熱率KAry);

            //TextBox[] txt導熱率TempAry = { txt導熱率Temp1, txt導熱率Temp2, txt導熱率Temp3, txt導熱率Temp4, txt導熱率Temp5 };
            //Set多數值Text(rd.導熱率Temp, txt導熱率TempAry);

            //TextBox[] txt導熱率thoAry = { txt導熱率rho1, txt導熱率rho2, txt導熱率rho3, txt導熱率rho4, txt導熱率rho5 };
            //Set多數值Text(rd.導熱率rho, txt導熱率thoAry);
            List<導熱率欄位> 導熱率data = rd.導熱率;
            if (導熱率data != null && 導熱率data.Count > 0)
            {
                Repeater導熱率.DataSource = 導熱率data;
                Repeater導熱率.DataBind();
            }

            txt熱變形溫度_測試日期.Text = rd.熱變形溫度HDT_測試日期;
            txt熱變形溫度HDT.Text = rd.熱變形溫度HDT;
            //----------
            txt反應熱_測試日期.Text = rd.反應熱DSC_測試日期;
            txt反應熱DSC.Text = rd.反應熱DSC;
            //txt反應熱DSC結果.Text = rd.反應熱DSC結果;
            txt玻璃轉化溫度DSCTg.Text = rd.玻璃轉化溫度DSCTg;
            //txt玻璃轉化溫度DSCTg結果.Text = rd.玻璃轉化溫度DSCTg結果;
            txt反應熱熔點Tm.Text = rd.反應熱熔點Tm;
            txt反應熱結晶點Tc.Text = rd.反應熱結晶點Tc;
            //------------
            txt玻璃轉化溫度_測試日期.Text = rd.玻璃轉化溫度TMATg_測試日期;
            txt玻璃轉化溫度TMATg.Text = rd.玻璃轉化溫度TMATg;
            //txt玻璃軟化溫度TMSTg結果.Text = rd.玻璃軟化溫度TMSTg結果;
            txt線性熱膨脹係數CLTE1.Text = rd.線性熱膨脹係數CLTE1;
            //txt線性熱膨脹係數CLTE1結果.Text = rd.線性熱膨脹係數CLTE1結果;
            txt線性熱膨脹係數CLTE2.Text = rd.線性熱膨脹係數CLTE2;
            txt玻璃轉化溫度熔點Tm.Text = rd.玻璃轉化溫度熔點Tm;
            txt玻璃轉化溫度結晶點Tc.Text = rd.玻璃轉化溫度結晶點Tc;
            //txt線性熱膨脹係數CLTE2結果.Text = rd.線性熱膨脹係數CLTE2結果;
            //txtUL耐燃測試V_燃燒秒數1.Text = rd.UL測試_燃燒時間ULTest_BurnningTime;
            //txtUL耐燃測試V_厚度.Text = rd.UL測試_厚度ULTest_Thickness;
            //ddlUL測試_等級.SelectedValue = rd.UL測試_等級ULTest_Level;
            //------------
            txt玻璃轉化溫度DMA測試日期.Text = rd.DMA_測試日期;
            txt玻璃轉化溫度DMA.Text = rd.DMA_玻璃轉化溫度;
            txt玻璃轉化溫度DMA_熔點.Text = rd.DMA_熔點;
            txt玻璃轉化溫度DMA_結晶點.Text = rd.DMA_結晶點;
            txt玻璃轉化溫度DMA_楊氏模量.Text = rd.DMA_楊氏模量;
            ddlDMA楊氏模量單位.SelectedValue = rd.DMA_楊氏模量單位;
            txtDMA測試結果.Text = rd.DMA_測試結果;

            txt測試溫度範圍TGA測試日期.Text = rd.TGA_測試日期;
            txt測試溫度範圍TGA起.Text = rd.TGA_測試溫度起;
            txt測試溫度範圍TGA訖.Text = rd.TGA_測試溫度迄;
            txt測試溫度範圍TGA_升溫速度.Text = rd.TGA_升溫速度;
            txt測試溫度範圍TGA_熱重損失.Text = rd.TGA_熱重損失;
            txtTGA測試結果.Text = rd.TGA_結果;

            #endregion

            #region Durability check (環測性質)
            txt高溫高濕HTHH.Text = rd.高溫高濕HTHH;
            txt高溫高濕HTHH_RH.Text = rd.高溫高濕HTHH_RH;
            txt高溫高濕HTHH結果.Text = rd.高溫高濕HTHH結果;
            txt高溫高濕HTHH_Days.Text = rd.高溫高濕HTHH_測試時間Days;
            txt高溫高濕HTHH_測試時間.Text = rd.高溫高濕HTHH_測試時間Time;
            txt高溫高濕HTHH_測試日期.Text = rd.高溫高濕HTHH_測試日期;
            //ddl冷熱衝擊TS.SelectedValue = rd.冷熱衝擊TS;
            //if (!string.IsNullOrWhiteSpace(rd.冷熱衝擊TS))//每個項目都有:
            //{
            //    string[] dlist = rd.冷熱衝擊TS.Split(':');
            //    if (dlist.Length == 2)
            //    {
            //        if (!string.IsNullOrWhiteSpace(dlist[0]) && dlist[0].Contains("Others"))
            //        {
            //            SetDDLByText(ref ddl冷熱衝擊TS, "Others");
            //            txt冷熱衝擊TSOther.Text = dlist[1];
            //        }
            //        else if (!string.IsNullOrWhiteSpace(dlist[0]))
            //        {
            //            SetDDLByText(ref ddl冷熱衝擊TS, dlist[0]);
            //            Setddl冷熱衝擊TS();
            //            SetDDLByText(ref ddl冷熱衝擊TSOption, dlist[1]);
            //            txt冷熱衝擊TSOther.Text = string.Empty;
            //        }
            //    }
            //}
            //else
            //{
            //    ddl冷熱衝擊TS.SelectedIndex = 0;
            //    ddl冷熱衝擊TSOption.SelectedIndex = 0;
            //    txt冷熱衝擊TSOther.Text = string.Empty;
            //}

            if (!string.IsNullOrWhiteSpace(rd.冷熱衝擊TS_Other))
            {
                //List<string> dtList = Regex.Split(rd.冷熱衝擊TS_Other, "[^0-9.d]", RegexOptions.IgnoreCase).ToList();
                //dtList.RemoveAll(x => x == "");
                //if (dtList.Count == 4)
                //{
                //    txt冷熱衝擊TSOther_LowTemp.Text = dtList[0];
                //    txt冷熱衝擊TSOther_LowTime.Text = dtList[1];
                //    txt冷熱衝擊TSOther_HighTemp.Text = dtList[2];
                //    txt冷熱衝擊TSOther_HighTime.Text = dtList[3];
                //}

                string[] dlist = rd.冷熱衝擊TS_Other.Split('/');
                if (dlist.Length == 2)
                {
                    string[] LowTmp = dlist[0].Split('*');
                    string[] HighTmp = dlist[1].Split('*');
                    if (LowTmp.Length == 2 && HighTmp.Length == 2)
                    {
                        string NegativeTemp = LowTmp[0].Contains("+") ? "+" : "-";
                        string PostiveTemp = HighTmp[0].Contains("+") ? "+" : "-";
                        ddl冷熱衝擊TSOther_TempNegative.SelectedValue = NegativeTemp;
                        txt冷熱衝擊TSOther_LowTemp.Text = LowTmp[0].Replace("℃", "").Replace(NegativeTemp, "").Trim();
                        txt冷熱衝擊TSOther_LowTime.Text = LowTmp[1].Replace("hrs", "").Trim();

                        ddl冷熱衝擊TSOther_TempPostive.SelectedValue = PostiveTemp;
                        txt冷熱衝擊TSOther_HighTemp.Text = HighTmp[0].Replace("℃", "").Replace(PostiveTemp, "").Trim();
                        txt冷熱衝擊TSOther_HighTime.Text = HighTmp[1].Replace("hrs", "").Trim();
                    }
                }
            }

            ddl冷熱衝擊LowHighStep.SelectedValue = rd.冷熱衝擊TS_LowHighStep;

            ddl冷熱衝擊LowTemp1hr.SelectedValue = rd.冷熱衝擊TS_LowTemp1hr;
            txt冷熱衝擊LowTemp_hr.Text = rd.冷熱衝擊TS_LowTemp_hr;
            txt冷熱衝擊LowTemp_min.Text = rd.冷熱衝擊TS_LowTemp_min;

            txt冷熱衝擊RT_min.Text = rd.冷熱衝擊TS_RT_min;

            ddl冷熱衝擊HighTemp1hr.SelectedValue = rd.冷熱衝擊TS_HighTemp1hr;
            txt冷熱衝擊HighTemp_hr.Text = rd.冷熱衝擊TS_HighTemp_hr;
            txt冷熱衝擊HighTemp_min.Text = rd.冷熱衝擊TS_HighTemp_min;

            txt冷熱衝擊TS結果.Text = rd.冷熱衝擊TS結果;
            txt測試循環次數Cycle.Text = rd.冷熱衝擊TS_測試循環次數Cycle;
            txt冷熱衝擊TS_測試日期.Text = rd.冷熱衝擊TS_測試日期;
            //------
            txt高溫測試_測試日期.Text = rd.高溫測試_測試日期;
            txt高溫測試_Temp.Text = rd.高溫測試_Temp;
            txt高溫測試_Days.Text = rd.高溫測試_Days;
            txt高溫測試_Time.Text = rd.高溫測試_Time;
            txt高溫測試_測試結果.Text = rd.高溫測試_測試結果;
            //------
            txt低溫測試_測試日期.Text = rd.低溫測試_測試日期;
            txt低溫測試_Temp.Text = rd.低溫測試_Temp;
            txt低溫測試_Days.Text = rd.低溫測試_Days;
            txt低溫測試_Time.Text = rd.低溫測試_Time;
            txt低溫測試_測試結果.Text = rd.低溫測試_測試結果;
            //------
            txt加嚴高濕測試_測試日期.Text = rd.加嚴高濕測試_測試日期;
            txt加嚴高濕測試_RH.Text = rd.加嚴高濕測試_RH;

            txt加嚴高濕測試_HighTemp.Text = rd.加嚴高濕測試_HighTemp;
            txt加嚴高濕測試HighTemp_Days.Text = rd.加嚴高濕測試HighTemp_Days;
            txt加嚴高濕測試HighTemp_Time.Text = rd.加嚴高濕測試HighTemp_Time;

            txt加嚴高濕測試_LowTemp.Text = rd.加嚴高濕測試_LowTemp;
            txt加嚴高濕測試LowTemp_Days.Text = rd.加嚴高濕測試LowTemp_Days;
            txt加嚴高濕測試LowTemp_Time.Text = rd.加嚴高濕測試LowTemp_Time;

            txt加嚴高濕測試Cycles.Text = rd.加嚴高濕測試Cycles;
            txt加嚴高濕測試_測試結果.Text = rd.加嚴高濕測試_測試結果;
            //------
            Set下拉資料(rd.耐黃變測試Yellowing, ddl耐黃變測試, txt耐黃變測試Other);
            txt耐黃變_測試日期.Text = rd.耐黃變_測試日期;
            txt耐黃變_測試溫度.Text = rd.耐黃變_測試溫度;
            txt耐黃變_Days.Text = rd.耐黃變_Days;
            txt耐黃變_曝曬時間.Text = rd.耐黃變_曝曬時間;
            txt耐黃變_色差級數起.Text = rd.耐黃變_色差級數起;
            txt耐黃變_色差級數迄.Text = rd.耐黃變_色差級數迄;
            txt耐黃變_測試結果.Text = rd.耐黃變_測試結果;
            //------
            txtUV測試_測試日期.Text = rd.UV測試_測試日期;
            ddlUV測試_燈源.SelectedValue = rd.UV測試_UV燈源;
            txtUV測試_測試溫度.Text = rd.UV測試_測試溫度;
            txtUV測試_測試濕度.Text = rd.UV測試_測試濕度;
            txtUV測試_測試能量.Text = rd.UV測試_測試能量;
            //------
            txtUV測試_曝光Days.Text = rd.UV測試_曝光Days;
            txtUV測試_曝光時間.Text = rd.UV測試_曝光時間;
            txtUV測試_不曝光Days.Text = rd.UV測試_不曝光Days;
            txtUV測試_不曝光時間.Text = rd.UV測試_不曝光時間;
            txtUV測試_循環次數.Text = rd.UV測試_循環次數;
            txtUV測試_測試結果.Text = rd.UV測試_測試結果;
            //------
            List<耐化性欄位> 耐化性data = rd.耐化性;
            if (耐化性data != null && 耐化性data.Count > 0)
            {
                Repeater耐化性.DataSource = 耐化性data;
                Repeater耐化性.DataBind();
            }
            txt耐化性測試_測試結果.Text = rd.耐化性_測試結果;
            //----
            List<IP欄位> IPdata = rd.IP;
            if (IPdata != null && IPdata.Count > 0)
            {
                RepeaterIP.DataSource = IPdata;
                RepeaterIP.DataBind();
            }
            txtIP測試_測試結果.Text = rd.IP_測試結果;
            //-----
            txt耐鹽水測試.Text = rd.耐鹽水測試SaltWater;
            //txt耐鹽水測試SaltWater結果.Text = rd.耐鹽水測試SaltWater結果;
            ddl耐鹽水測試.SelectedValue = rd.耐鹽水測試Option;
            txt耐鹽水測試SaltTemp.Text = rd.耐鹽水測試SaltTemp;
            txt耐鹽水測試SaltDays.Text = rd.耐鹽水測試SaltDays;
            txt耐鹽水測試SaltTime.Text = rd.耐鹽水測試SaltTime;
            txt耐鹽水測試Results.Text = rd.耐鹽水測試SaltWaterResults;

            txt耐鹽水測試_測試日期.Text = rd.耐鹽水測試SaltWater_測試日期;
            #endregion

            #region Analysis (分析檢測)
            txt遠紅外線分析.Text = rd.遠紅外線分析IR;
            txt液相層析儀HPLC.Text = rd.液相層析儀HPLC;
            txt液相層析儀GPC.Text = rd.液相層析儀GPC;
            #endregion

            #region UL(UL檢測)

            txtUL耐燃測試V_測試日期.Text = rd.UL耐燃測試V_測試日期;
            txtUL耐燃測試V_測試厚度.Text = rd.UL耐燃測試V_測試厚度;
            txtUL耐燃測試V_燃燒秒數1.Text = rd.UL耐燃測試V_第一次燃燒秒數;
            txtUL耐燃測試V_燃燒秒數2.Text = rd.UL耐燃測試V_第二次燃燒秒數;
            ddlUL耐燃測試V_等級.SelectedValue = rd.UL耐燃測試V_耐燃等級;

            txtUL耐燃測試HB_測試日期.Text = rd.UL耐燃測試HB_測試日期;
            txtUL耐燃測試HB_測試厚度.Text = rd.UL耐燃測試HB_測試厚度;
            txtUL耐燃測試HB_燃燒速率.Text = rd.UL耐燃測試HB_燃燒速率;
            ddlUL耐燃測試HB_等級.SelectedValue = rd.UL耐燃測試HB_HB等級;

            txtHWI_測試日期.Text = rd.HWI_測試日期;
            txtHWI_測試厚度.Text = rd.HWI_測試厚度;
            txtHWI_燃燒秒數.Text = rd.HWI_燃燒秒數;
            ddlHWI_等級.SelectedValue = rd.HWI_等級;

            txtHAI_測試日期.Text = rd.HAI_測試日期;
            txtHAI_測試厚度.Text = rd.HAI_測試厚度;
            txtHAI_測試數量.Text = rd.HAI_測試數量;
            ddlHAI_等級.SelectedValue = rd.HAI_等級;

            txtHVTR_測試日期.Text = rd.HVTR_測試日期;
            txtHVTR_測試厚度.Text = rd.HVTR_測試厚度;
            txtHVTR_測試速率.Text = rd.HVTR_測試速率;
            ddlHVTR_等級.SelectedValue = rd.HVTR_等級;

            txtCTI_測試日期.Text = rd.CTI_測試日期;
            txtCTI_測試厚度.Text = rd.CTI_測試厚度;
            txtCTI_燃燒電壓.Text = rd.CTI_燃燒電壓;
            ddlCTI_等級.SelectedValue = rd.CTI_等級;

            txt灼熱絲測試_測試日期.Text = rd.灼熱絲測試_測試日期;
            txt灼熱絲測試_測試厚度.Text = rd.灼熱絲測試_測試厚度;
            txt灼熱絲測試_GWFI起燃溫度.Text = rd.灼熱絲測試_GWFI起燃溫度;
            txt灼熱絲測試_GWIT起燃溫度.Text = rd.灼熱絲測試_GWIT起燃溫度;
            txt灼熱絲測試_GWT起燃溫度.Text = rd.灼熱絲測試_GWT起燃溫度;

            #endregion

            //txtComment.Text = rd.Comment;
        }
        catch (Exception ce)
        {
            Log_Error_Controller.Log_Add("SetInputData", ce.Message, (ce.InnerException != null ? ce.InnerException.ToString() : "") + "||" + ce.StackTrace, "新增產品測試紀錄[SetInputData]錯誤", null);
        }
    }

    #region 欄位處理函式區

    private void ddlclear(DropDownList ddl)
    {
        if (ddl != null && ddl.Items.Count > 0)
        {
            foreach (ListItem lm in ddl.Items)
            {
                lm.Selected = false;
            }
        }
    }

    private void SetDDLByText(ref DropDownList ddl, string data)
    {
        //style 01
        ddl.ClearSelection();
        var li = ddl.Items.FindByText(data);
        if (li != null)
        {
            li.Selected = true;

            //ddl.SelectedValue = data;

        }
        //style 02
        //foreach (ListItem lm in ddl.Items)
        //{
        //    if (lm.Text == data)
        //    {
        //        lm.Selected = true;
        //        return;
        //    }
        //}
    }
    private void Set多數值Text(string data, TextBox[] tb_temp)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dlist = data.Split(',');
            for (int i = 0; i < dlist.Length; i++)
            {
                tb_temp[i].Text = dlist[i];
            }
        }
        else
        {
            for (int i = 0; i < tb_temp.Length; i++)
            {
                tb_temp[i].Text = string.Empty;
            }
        }
    }

    private string Get多數值Text(TextBox[] tb_temp)
    {
        return string.Join(",", tb_temp.Select(x => x.Text.Trim()).ToList());
    }
    private void Set數值與單位(string data, TextBox tb, ref DropDownList ddl)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dary = data.Split(' ');
            if (dary.Length == 2)
            {
                tb.Text = dary[0];
                if (ddl != null && ddl.Items.Count > 0)
                { ddl.SelectedValue = dary[1]; }
            }
            else if (dary.Length == 3)
            {
                tb.Text = dary[0];
                if (ddl != null && ddl.Items.Count > 0)
                    ddl.SelectedValue = string.Format("{0} {1}", dary[1], dary[2]);
            }
        }
        else
        {
            tb.Text = string.Empty;

            //if (ddl != null && ddl.Items.Count > 0)
            //    ddl.SelectedIndex = 0;//取第一個，避免第一個不是[請選擇]

            ddlclear(ddl);
        }
    }
    private void SetOther數值與單位(string data, DropDownList ddl, TextBox ta, TextBox tb, DropDownList 單位ddl = null)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ref ddl, "Others");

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
            SetDDLByText(ref ddl, data);
        }
        else
        {
            //ddl.SelectedIndex = 0;
            ddlclear(ddl);
            ta.Text = string.Empty;
            tb.Text = string.Empty;
            //if (單位ddl != null && 單位ddl.Items.Count > 0) { 單位ddl.SelectedIndex = 0; }
            ddlclear(單位ddl);
        }
    }
    private void Set多溫度與時間單位(string data, DropDownList ddl, TextBox[] tb_temp, TextBox[] tb_time, DropDownList[] ddl_unit)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ref ddl, "Others");

            string[] dary = data.Replace("(Others)", "").Split('+');//+,and 單位
            for (int i = 0; i < dary.Length; i++)
            {
                string[] ary = dary[i].Trim().Split(new char[] { ' ', '*' });
                if (ary.Length == 4)
                {
                    tb_temp[i].Text = ary[0];
                    tb_time[i].Text = ary[2];
                    if (ddl_unit[i] != null && ddl_unit[i].Items.Count > 0)
                    {
                        ddl_unit[i].SelectedValue = ary[3];
                    }
                    //SetDDLByText(ddl_unit[i], ary[3]);
                }
            }
        }
        else if (!string.IsNullOrWhiteSpace(data))
        {
            SetDDLByText(ref ddl, data);
        }
        else
        {
            //if (ddl != null && ddl.Items.Count > 0)
            //{
            //    ddl.SelectedIndex = 0;
            //}
            ddlclear(ddl);
            for (int i = 0; i < ddl_unit.Length; i++)
            {
                tb_temp[i].Text = string.Empty;
                tb_time[i].Text = string.Empty;
                //if (ddl_unit[i] != null && ddl_unit[i].Items.Count > 0)
                //{
                //    ddl_unit[i].SelectedIndex = 0;
                //}
                ddlclear(ddl_unit[i]);
            }

        }
    }
    private void Set下拉資料(string data, DropDownList ddl, TextBox tb_other)
    {
        if (!string.IsNullOrWhiteSpace(data) && data.Contains("Others"))
        {
            SetDDLByText(ref ddl, "Others");
            tb_other.Text = data.Replace("Others:", "");
        }
        else if (!string.IsNullOrWhiteSpace(data))
        {
            SetDDLByText(ref ddl, data);
            tb_other.Text = string.Empty;
        }
        else
        {
            //if (ddl != null && ddl.Items.Count > 0)
            //{
            //    ddl.SelectedIndex = 0;
            //}
            ddlclear(ddl);
            tb_other.Text = string.Empty;
        }
    }
    private void Set勾選資料(string data, CheckBoxList cbl, TextBox tb_other = null)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dlist = data.Split('|');
            for (int i = 0; i < dlist.Length; i++)
            {
                if (dlist[i].Contains(":") && tb_other != null)//只有Other輸入區會有冒號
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
        else
        {
            for (int i = 0; i < cbl.Items.Count; i++)
            {
                cbl.Items[i].Selected = false;
            }
            if (tb_other != null)
            {
                tb_other.Text = string.Empty;
            }
        }
    }

    private void Set黏度相關資料(string data, TextBox[] tb_cps, TextBox[] tb_temp, DropDownList[] ddlrpm, DropDownList[] ddlrotor, DropDownList ddl = null)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            if (ddl != null)//黏度
            {
                if (data.Contains("Viscosity"))
                {
                    黏度解析綜合字串(data, ref tb_cps, ref tb_temp, ref ddlrpm, ref ddlrotor);
                    ddl.SelectedValue = "Viscosity";
                }
                else if (ddl.SelectedItem != null)
                {
                    ddl.SelectedValue = data;
                    //其他輸入清空
                    黏度清空輸入與下拉(ref tb_cps, ref tb_temp, ref ddlrpm, ref ddlrotor);
                }
            }
            else //混和黏度
            {
                黏度解析綜合字串(data, ref tb_cps, ref tb_temp, ref ddlrpm, ref ddlrotor);
            }
        }
        else
        {
            黏度清空輸入與下拉(ref tb_cps, ref tb_temp, ref ddlrpm, ref ddlrotor);
            //if (ddl != null)
            //{
            //    ddl.SelectedIndex = 0;
            //}
            ddlclear(ddl);
        }
    }

    private void 黏度解析綜合字串(string data, ref TextBox[] tb_cps, ref TextBox[] tb_temp, ref DropDownList[] ddlrpm, ref DropDownList[] ddlrotor)
    {
        if (!string.IsNullOrWhiteSpace(data))
        {
            string[] dlist = data.Split('|');
            for (int i = 0; i < dlist.Length; i++)
            {
                string[] items = dlist[i].Split(',');
                if (items.Length == 4)
                {
                    tb_cps[i].Text = items[0].Replace("cps", "").Replace("Viscosity:", "").Trim();
                    tb_temp[i].Text = items[1].Replace("℃", "").Trim();
                    SetDDLByText(ref ddlrpm[i], items[2].Replace("rpm", "").Trim());
                    SetDDLByText(ref ddlrotor[i], items[3]);
                }
            }
        }
    }
    private void 黏度清空輸入與下拉(ref TextBox[] tb_cps, ref TextBox[] tb_temp, ref DropDownList[] ddlrpm, ref DropDownList[] ddlrotor)
    {
        for (int j = 0; j < ddlrpm.Length; j++)
        {
            //if (ddlrpm[j] != null && ddlrpm[j].Items.Count > 0)
            //{
            //    ddlrpm[j].SelectedIndex = 0;
            //}
            //if (ddlrotor[j] != null && ddlrotor[j].Items.Count > 0)
            //{
            //    ddlrotor[j].SelectedIndex = 0;
            //}
            ddlclear(ddlrpm[j]);
            ddlclear(ddlrotor[j]);
            tb_cps[j].Text = string.Empty;
            tb_temp[j].Text = string.Empty;
        }
    }

    private string 取得勾選資料(CheckBoxList cbl, TextBox tb = null)
    {
        List<string> dlist = new List<string>();
        for (int i = 0; i < cbl.Items.Count; i++)
        {
            if (cbl.Items[i].Selected)
            {
                dlist.Add(cbl.Items[i].Text);
            }
        }
        if (tb != null)
        {
            dlist.Add(string.Format("Other:{0}", tb.Text));
        }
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
        if (ddl.SelectedItem != null && ddl.SelectedValue != "")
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

    private string Get黏度相關資料(TextBox[] tb_cps, TextBox[] tb_temp, DropDownList[] ddlrpm, DropDownList[] ddlrotor, DropDownList ddl = null)
    {
        string rtnData = string.Empty;
        //都抓,等後面非選擇清空

        List<string> mutidata = new List<string>();
        for (int i = 0; i < tb_cps.Length; i++)
        {
            if (!string.IsNullOrWhiteSpace(tb_cps[i].Text) && !string.IsNullOrWhiteSpace(tb_temp[i].Text))
            {
                mutidata.Add(string.Format("{0} cps,{1} ℃,{2} rpm,{3}", tb_cps[i].Text, tb_temp[i].Text, ddlrpm[i].SelectedValue, ddlrotor[i].SelectedValue));
            }
        }
        rtnData = string.Format("{0}", string.Join("|", mutidata));

        if (ddl != null && !ddl.SelectedValue.Contains("Viscosity"))
        {
            rtnData = string.Format("{0}", ddl.SelectedValue);
        }

        return rtnData;
    }
    #endregion

    private ResultData GetInputData()
    {
        ResultData rd = new ResultData();

        #region Physical properties (物化特性)

        rd.溫度RT = HttpUtility.HtmlEncode(txt溫度RT.Text);
        rd.濕度RH = HttpUtility.HtmlEncode(txt濕度RH.Text);
        rd.外觀Appearance = ddl外觀.SelectedValue;

        rd.UncuredClarity = 取得勾選資料(chkUncured外觀Clarity);

        rd.顏色Color = HttpUtility.HtmlEncode(txt顏色.Text);
        //rd.黏度TooHigh = HttpUtility.HtmlEncode(txt黏度High.Text);
        //rd.黏度TooLow = HttpUtility.HtmlEncode(txt黏度Low.Text);
        //rd.黏度Rotor = ddl黏度Rotor.SelectedValue;

        //rd.黏度rpm = ddl黏度rpm.SelectedValue;
        //rd.黏度Viscosity = HttpUtility.HtmlEncode(txt黏度Viscosity.Text);
        //TextBox[] tb黏度 = { txt黏度1, txt黏度2, txt黏度3, txt黏度4 };
        //TextBox[] tb黏度Temp = { txt黏度Temp1, txt黏度Temp2, txt黏度Temp3, txt黏度Temp4 };
        //DropDownList[] ddl黏度rpm = { ddl黏度rpm1, ddl黏度rpm2, ddl黏度rpm3, ddl黏度rpm4 };
        //DropDownList[] ddl黏度Rotor = { ddl黏度Rotor1, ddl黏度Rotor2, ddl黏度Rotor3, ddl黏度Rotor4 };
        //rd.黏度Viscosity = Get黏度相關資料(tb黏度, tb黏度Temp, ddl黏度rpm, ddl黏度Rotor, ddl黏度Viscosity);

        rd.黏度選項 = ddl黏度Viscosity.SelectedValue;
        if (ddl黏度Viscosity.SelectedValue == "Viscosity")
        {
            List<黏度欄位> 黏度試data = 取得現有黏度列表畫面資料();
            rd.黏度Viscosity = 黏度試data;
        }

        //判斷如果沒在畫面表示類別不同,沒權限,填入空白
        rd.混合比例EH_MixRatio = HttpUtility.HtmlEncode(txt混合比例EH.Visible ? txt混合比例EH.Text : "");
        rd.混合比例EUHU_MixRatio = HttpUtility.HtmlEncode(txt混合比例EU.Visible ? txt混合比例EU.Text : "");
        rd.混合比例AB_MixRatio = HttpUtility.HtmlEncode(txt混合比例AB.Visible ? txt混合比例AB.Text : "");
        rd.混合比例ABC_MixRatio = HttpUtility.HtmlEncode(txt混合比例ABC.Visible ? txt混合比例ABC.Text : "");

        //rd.混合黏度Rotor = ddl混合黏度Rotor.SelectedValue;
        //rd.混合黏度rpm = ddlRotorrpm.SelectedValue;
        //rd.混合黏度Viscosity = HttpUtility.HtmlEncode(txt混合黏度Viscosity.Text);
        TextBox[] tb混合黏度 = { txt混合黏度1, txt混合黏度2, txt混合黏度3, txt混合黏度4 };
        TextBox[] tb混合黏度Temp = { txt混合黏度Temp1, txt混合黏度Temp2, txt混合黏度Temp3, txt混合黏度Temp4 };
        DropDownList[] ddl混合黏度rpm = { ddl混合黏度rpm1, ddl混合黏度rpm2, ddl混合黏度rpm3, ddl混合黏度rpm4 };
        DropDownList[] ddl混合黏度Rotor = { ddl混合黏度Rotor1, ddl混合黏度Rotor2, ddl混合黏度Rotor3, ddl混合黏度Rotor4 };
        rd.混合黏度Viscosity = Get黏度相關資料(tb混合黏度, tb混合黏度Temp, ddl混合黏度rpm, ddl混合黏度Rotor);

        rd.針入度Penetration = HttpUtility.HtmlEncode(txt針入度Penetration.Text);

        rd.比重Density = HttpUtility.HtmlEncode(txt比重Density.Text);
        rd.混合比重MixDensity = HttpUtility.HtmlEncode(txt混合比重MixDensity.Text);

        //rd.操作時間PotLife = string.Format("{0} {1}", txt操作時間PotLife.Text, ddl操作時間PotLife.SelectedValue);//1200 min or 2 hr
        rd.操作時間PotLifehrs = HttpUtility.HtmlEncode(txt操作時間PotLifehrs.Text);//1200 min or 2 hr
        rd.操作時間PotLife = HttpUtility.HtmlEncode(txt操作時間PotLife.Text);//1200 min or 2 hr
        rd.結皮時間SkinTime = string.Format("{0} {1}", txt結皮時間SkinTime.Text, ddl結皮時間SkinTime.SelectedValue);
        rd.表乾時間厚TackFreeTime_Thick = string.Format("{0} {1}", txt表乾時間厚.Text, ddl表乾時間厚.SelectedValue);
        rd.表乾時間薄TackFreeTime_Thin = string.Format("{0} {1}", txt表乾時間薄.Text, ddl表乾時間薄.SelectedValue);
        //-----------------------
        //VOC
        //TextBox[] tb_揮發份temp = { txt揮發份VOC_01, txt揮發份VOC_03, txt揮發份VOC_05 };
        //TextBox[] tb_揮發份time = { txt揮發份VOC_02, txt揮發份VOC_04, txt揮發份VOC_06 };
        //DropDownList[] ddl_揮發份unit = { ddl揮發份VOC_01, ddl揮發份VOC_02, ddl揮發份VOC_03 };
        //rd.揮發份VOC = Get多溫度與時間單位(ddl揮發份VOC, tb_揮發份temp, tb_揮發份time, ddl_揮發份unit);
        List<string> VOCItems = new List<string>();
        string Voc105C_2hrs = string.Format("105℃*2hrs:{0}%", HttpUtility.HtmlEncode(txtVoc105C_2hrs.Text));
        string Voc150C_3hrs = string.Format("150℃*3hrs:{0}%", HttpUtility.HtmlEncode(txtVoc150C_3hrs.Text));
        string Voc200C_3hrs = string.Format("200℃*3hrs:{0}%", HttpUtility.HtmlEncode(txtVoc200C_3hrs.Text));
        string Voc110C_2hrs = string.Format("110℃*2hrs:{0}%", HttpUtility.HtmlEncode(txtVoc110C_2hrs.Text));
        string Voc700C_24hrs = string.Format("700℃*24hrs:{0}%", HttpUtility.HtmlEncode(txtVoc700C_24hrs.Text));
        string VocOther = string.Format("(Others){0}℃*{1}{2}:{3}%"
            , HttpUtility.HtmlEncode(txtVocOther_C.Text)
            , HttpUtility.HtmlEncode(txtVocOther_Time.Text)
            , ddlVocOther_TimeUnit.SelectedValue
            , HttpUtility.HtmlEncode(txtVocOther_Percent.Text)
            );
        VOCItems.Add(Voc105C_2hrs);
        VOCItems.Add(Voc150C_3hrs);
        VOCItems.Add(Voc200C_3hrs);
        VOCItems.Add(Voc110C_2hrs);
        VOCItems.Add(Voc700C_24hrs);
        VOCItems.Add(VocOther);
        rd.揮發份VOC = string.Join(",", VOCItems);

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
        //-----------------------
        rd.離油測試Bleed = HttpUtility.HtmlEncode(txt離油測試.Text);

        TextBox[] tb_OilDiffusion = { txt油擴散OilDiffusion1, txt油擴散OilDiffusion2, txt油擴散OilDiffusion3 };
        TextBox[] tb_OilDays = { txt油擴散Day1, txt油擴散Day2, txt油擴散Day3 };
        TextBox[] tb_OilTime = { txt油擴散Time1, txt油擴散Time2, txt油擴散Time3 };
        //txt油擴散OilDiffusion.Text = rd.油擴散OilDiffusion;
        //txt油擴散Time.Text = rd.油擴散Time;
        rd.油擴散OilDiffusion = Get多數值Text(tb_OilDiffusion);
        rd.油擴散Days = Get多數值Text(tb_OilDays);
        rd.油擴散Time = Get多數值Text(tb_OilTime);

        Set多數值Text(rd.油擴散Time, tb_OilTime);

        rd.滴落溫度DropPoint = HttpUtility.HtmlEncode(txt滴落溫度.Text);

        //rd.儲存性觀察Stability
        //if (ddl儲存性觀察.SelectedItem != null && ddl儲存性觀察.SelectedItem.Text == "分離 Separation")
        //{
        //    if (ddl分離Separation.SelectedItem != null && ddlupperlayer.SelectedItem != null && ddl沉澱precipitation.SelectedItem != null
        //        && ddl分離Separation.SelectedItem.Text == "Yes")
        //    {
        //        //rd.儲存性觀察Stability = string.Format("{0}:{1};上層upperlayer:{2};沉澱precipitation:{3}"
        //        //    , HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), HttpUtility.HtmlEncode(ddl分離Separation.SelectedItem.Text)
        //        //    , HttpUtility.HtmlEncode(ddlupperlayer.SelectedItem.Text), HttpUtility.HtmlEncode(ddl沉澱precipitation.SelectedItem.Text));
        //        rd.儲存性觀察Stability = string.Format("{0}:{1};上層upperlayer:{2};沉澱precipitation:{3}"
        //            , HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), HttpUtility.HtmlEncode(ddl分離Separation.SelectedValue)
        //            , HttpUtility.HtmlEncode(ddlupperlayer.SelectedValue), HttpUtility.HtmlEncode(ddl沉澱precipitation.SelectedValue));
        //    }
        //    else
        //    {
        //        rd.儲存性觀察Stability = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl儲存性觀察.SelectedItem.Text), ddl分離Separation.SelectedValue);
        //    }
        //}
        //else
        //{
        //    rd.儲存性觀察Stability = Get下拉與其他欄位字串(ddl儲存性觀察, txt儲存性觀察);
        //}

        rd.儲存性觀察Stability_分離Separation = ddl分離Separation.SelectedValue;
        rd.儲存性觀察Stability_分離Upperlayer = ddlupperlayer.SelectedValue;
        rd.儲存性觀察Stability_沉澱Precipitation = ddl沉澱precipitation.SelectedValue;
        rd.儲存性觀察Stability_泡Bubbles = txt儲存性觀察_Bubbles.Text;
        rd.儲存性觀察Stability_變色Colorchanged = txt儲存性觀察_Colorchanged.Text;
        rd.儲存性觀察Stability_其他Others = txt儲存性觀察_其他Others.Text;
        rd.儲存性觀察Stability_觀察條件溫度 = txt儲存性_觀察條件溫度.Text;
        rd.儲存性觀察Stability_觀察條件濕度 = txt儲存性_觀察條件濕度.Text;

        rd.儲存性觀察Stability_觀察期間 = string.Format("{0}{1}", HttpUtility.HtmlEncode(txt觀察期間.Text), ddl觀察期間.SelectedValue);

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

        rd.折射率RI = HttpUtility.HtmlEncode(txt折射率RI.Text);

        #endregion

        #region Cured porperties (固化特性)

        //TextBox[] tb_固化行程temp = { txt固化行程Other_01, txt固化行程Other_03, txt固化行程Other_05 };
        //TextBox[] tb_固化行程time = { txt固化行程Other_02, txt固化行程Other_04, txt固化行程Other_06 };
        //DropDownList[] ddl_固化行程unit = { ddl固化行程_01, ddl固化行程_02, ddl固化行程_03 };
        //固化行程
        //rd.固化行程Cure = Get多溫度與時間單位(ddl固化行程Cure, tb_固化行程temp, tb_固化行程time, ddl_固化行程unit);

        List<固化行程欄位> 固化行程data = 取得現有固化行程列表畫面資料();
        rd.固化行程 = 固化行程data;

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

        //rd.固化外觀AppearanceColor = 取得勾選資料(chk固化外觀Color, txt固化外觀ColorOther);
        rd.固化外觀CuredColor = txt固化外觀Color.Text;
        rd.固化外觀CuredClarity = 取得勾選資料(chk固化外觀Clarity);
        //chk固化外觀Color.Items[0].Selected = true;
        //chk固化外觀Color.Items[3].Selected = true;
        //chk固化外觀Color.Items[7].Selected = true;
        //chk固化外觀Color.Items[9].Selected = true;
        //txt固化外觀ColorOther.Text = "ColorOther";
        rd.固化外觀AppearanceDryness = 取得勾選資料(chk固化外觀Dryness, txt固化外觀DrynessOther);
        rd.固化外觀AppearanceDrynessDate = HttpUtility.HtmlEncode(txt固化外觀DrynessDate.Text);
        rd.固化外觀AppearanceDrynessRemark = HttpUtility.HtmlEncode(txt固化外觀DrynessRemark.Text);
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
        rd.固化外觀CuredFluidity = 取得勾選資料(chk固化外觀Appearance_Fluidity);

        //rd.擠出率Extrusion = Get單數值單位與時間單位(ddl擠出率Extrusion, txt擠出率_O1, "Kg", txt擠出率_O2, "sec");
        List<string> ExtrusionItems = new List<string>();
        string Ext4Kg10sec = string.Format("4Kg*10sec:{0}g/sec", HttpUtility.HtmlEncode(txtExtrusion_4Kg10sec.Text));
        string Ext6Kg60sec = string.Format("6Kg*60sec:{0}g/sec", HttpUtility.HtmlEncode(txtExtrusion_6Kg60sec.Text));
        string ExtOther = string.Format("(Others){0}Kg*{1}sec:{2}g/sec"
            , HttpUtility.HtmlEncode(txtExtrusionOther_Kg.Text)
            , HttpUtility.HtmlEncode(txtExtrusionOther_Time.Text)
            , HttpUtility.HtmlEncode(txtExtrusionOther_Record.Text)
            );
        ExtrusionItems.Add(Ext4Kg10sec);
        ExtrusionItems.Add(Ext6Kg60sec);
        ExtrusionItems.Add(ExtOther);
        rd.擠出率Extrusion = string.Join(",", ExtrusionItems);

        //rd.硬度Shore = string.Format("{0} {1}", txt硬度Shore.Text, ddl硬度Shore.SelectedValue);
        //rd.硬度Pensil = string.Format("{0} {1}", txt硬度Pensil.Text, ddl硬度Pensil.SelectedValue);
        List<硬度欄位> 硬度data = 取得現有硬度列表畫面資料();
        rd.硬度Hardness = 硬度data;

        rd.收縮率Shrinakge = HttpUtility.HtmlEncode(txt收縮率Shrinakge.Text);

        //if (ddl吸水率.SelectedValue == "12")
        //{
        //    rd.吸水率Testmothod = string.Format("({0}){1} ℃ * {2} {3}", ddl吸水率.SelectedItem.Text, txt吸水率_溫度.Text, txt吸水率_時間.Text, ddl吸水率_單位.SelectedValue);
        //}
        //else
        //{
        //    rd.吸水率Testmothod = ddl吸水率.SelectedItem.Text;
        //}

        //rd.吸水率Testmothod = Get單數值單位與時間單位(ddl吸水率, txt吸水率_溫度, "℃", txt吸水率_時間, ddl吸水率_單位.SelectedValue);
        //rd.吸水率WA = HttpUtility.HtmlEncode(txt吸水率WA.Text);
        List<吸水率欄位> 吸水率data = 取得現有吸水率列表畫面資料();
        rd.吸水率 = 吸水率data;
        #endregion

        #region Mechenical properties (機械特性)
        //rd.抗張強度Tensile = HttpUtility.HtmlEncode(txt抗張強度Tensile.Text);
        //rd.抗張強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗張強度_測試溫度.Text);
        //rd.拉伸率Elongation = HttpUtility.HtmlEncode(txt拉伸率Elongation.Text);
        //rd.拉伸率_測試溫度Tempeature = HttpUtility.HtmlEncode(txt拉伸率_測試溫度.Text);
        List<抗張強度欄位> 抗張強度data = 取得現有抗張強度列表畫面資料();
        rd.抗張強度 = 抗張強度data;

        //rd.抗撕裂強度Tear = HttpUtility.HtmlEncode(txt抗撕裂強度Tear.Text);
        //rd.抗撕裂強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗撕裂強度_測試溫度.Text);
        List<抗撕裂強度欄位> 抗撕裂強度data = 取得現有抗撕裂強度列表畫面資料();
        rd.抗撕裂強度 = 抗撕裂強度data;

        //rd.抗壓強度Compression = HttpUtility.HtmlEncode(txt抗壓強度Compression.Text);
        //rd.抗壓強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗壓強度_測試溫度.Text);
        List<抗壓強度欄位> 抗壓強度data = 取得現有抗壓強度列表畫面資料();
        rd.抗壓強度 = 抗壓強度data;

        //rd.抗彎曲強度Flexture = HttpUtility.HtmlEncode(txt抗彎曲強度Flexture.Text);
        //rd.抗彎曲強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt抗彎曲強度_測試溫度.Text);
        List<抗彎曲強度欄位> 抗彎曲強度data = 取得現有抗彎曲強度列表畫面資料();
        rd.抗彎曲強度 = 抗彎曲強度data;

        rd.壓縮回彈率Recovery = HttpUtility.HtmlEncode(txt壓縮回彈率Recovery.Text);
        rd.壓縮回彈率_施力Load = HttpUtility.HtmlEncode(txt施力Load.Text);
        rd.壓縮回彈率_測試溫度Tempeature = HttpUtility.HtmlEncode(txt壓縮回彈率_測試溫度.Text);
        rd.壓縮回彈率_測試時間Time = HttpUtility.HtmlEncode(txt壓縮回彈率_測試時間.Text);
        rd.壓縮回彈率_測試日期 = HttpUtility.HtmlEncode(txt壓縮回彈率_測試日期.Text);

        //rd.剪切接著強度Lapshear = HttpUtility.HtmlEncode(txt剪切接著強度Lapshear.Text);
        //rd.剪切接著強度_測試溫度Tempeature = HttpUtility.HtmlEncode(txt剪切接著強度_測試溫度.Text);
        //rd.剪切測試基材 = 取得勾選資料(chk剪切接著強度_測試基材, txt剪切接著強度_測試基材其他);
        List<剪切接著強度欄位> 剪切接著強度data = 取得現有剪切接著強度列表畫面資料();
        rd.剪切接著強度 = 剪切接著強度data;

        //rd.剝離接著強度Peel = HttpUtility.HtmlEncode(txt剝離接著強度Peel.Text);
        //rd.剝離接著強度Peel_測試溫度Tempeature = HttpUtility.HtmlEncode(txt剝離接著強度_測試溫度.Text);
        //rd.剝離接著測試基材 = 取得勾選資料(chk剝離接著強度_測試基材, txt剝離接著強度_測試基材其他);
        List<剝離接著強度欄位> 剝離接著強度data = 取得現有剝離接著強度列表畫面資料();
        rd.剝離接著強度 = 剝離接著強度data;

        //rd.接著測試Adhesive = ddl接著測試.SelectedValue;
        //rd.接著測試基材 = 取得勾選資料(chk接著測試_基材, txt接著測試_基材其他);
        List<接著測試欄位> 接著測試data = 取得現有接著測試列表畫面資料();
        rd.接著測試 = 接著測試data;
        //rd.百格接著測試100cuts = HttpUtility.HtmlEncode(txt百格接著測試.Text);
        //rd.百格接著測試_測試溫度Tempeature = HttpUtility.HtmlEncode(txt百格接著測試_測試溫度.Text);
        //rd.百格接著測試基材 = 取得勾選資料(chk百格接著測試_基材, txt百格接著測試_基材其他);
        List<百格接著測試欄位> 百格接著測試data = 取得現有百格接著測試列表畫面資料();
        rd.百格接著測試 = 百格接著測試data;

        rd.耐衝擊測試IZOD_測試日期 = HttpUtility.HtmlEncode(txt耐衝擊測試IZOD_測試日期.Text);
        rd.耐衝擊測試IZOD = HttpUtility.HtmlEncode(txt耐衝擊測試IZOD.Text);

        //rd.球壓測試BPT = HttpUtility.HtmlEncode(txt球壓測試BPT.Text);
        //rd.球壓測試BPT_測試溫度Tempeature = HttpUtility.HtmlEncode(txt球壓測試_測試溫度.Text);
        List<球壓測試欄位> 球壓測試data = 取得現有球壓測試列表畫面資料();
        rd.球壓測試 = 球壓測試data;
        #endregion

        #region Electronic properties (電氣特性)

        rd.介電強度DS = HttpUtility.HtmlEncode(txt介電強度DS.Text);
        rd.介電強度DS_測試日期 = HttpUtility.HtmlEncode(txt介電強度DS_測試日期.Text);
        rd.體積阻抗VR = HttpUtility.HtmlEncode(txt體積阻抗VR.Text);
        rd.體積阻抗VR_測試日期 = HttpUtility.HtmlEncode(txt體積阻抗VR_測試日期.Text);
        rd.體積阻抗VR次方 = HttpUtility.HtmlEncode(txt體積阻抗VR次方.Text);
        //表面阻抗SR
        rd.表面阻抗SR_測試日期 = HttpUtility.HtmlEncode(txt表面阻抗SR_測試日期.Text);
        rd.表面阻抗SR = HttpUtility.HtmlEncode(txt表面阻抗.Text);
        rd.表面阻抗SR次方 = HttpUtility.HtmlEncode(txt表面阻抗次方.Text);

        //rd.絕緣阻抗_測試日期 = HttpUtility.HtmlEncode(txt絕緣阻抗IR測試日期.Text);
        //rd.絕緣阻抗_測試電壓起 = HttpUtility.HtmlEncode(txt絕緣阻抗IR_測試電壓起.Text);
        //rd.絕緣阻抗_測試電壓迄 = HttpUtility.HtmlEncode(txt絕緣阻抗IR_測試電壓迄.Text);
        //rd.絕緣阻抗_測試阻抗 = HttpUtility.HtmlEncode(txt絕緣阻抗IR_測試阻抗.Text);
        //rd.絕緣阻抗_測試阻抗單位 = ddl絕緣阻抗IR_測試阻抗單位.SelectedValue;
        //rd.絕緣阻抗_IR = HttpUtility.HtmlEncode(txt絕緣阻抗IR.Text);
        List<絕緣阻抗欄位> 絕緣阻抗data = 取得現有絕緣阻抗列表畫面資料();
        rd.絕緣阻抗 = 絕緣阻抗data;

        rd.D495電弧阻抗_測試日期 = HttpUtility.HtmlEncode(txt電弧阻抗D495_測試日期.Text);
        rd.D495電弧阻抗_導電通路時間 = HttpUtility.HtmlEncode(txt電弧阻抗_導電通路時間.Text);
        rd.D495電弧阻抗_等級Class = ddl電弧阻抗_等級.SelectedValue;

        List<介電常數與逸散因子欄位> 介電常數與逸散因子data = 取得現有介電常數與逸散因子列表畫面資料();
        rd.介電常數與逸散因子 = 介電常數與逸散因子data;

        #endregion

        #region  Thermal properties (熱性質)
        //rd.導熱率TC_測試日期 = HttpUtility.HtmlEncode(txt導熱率_測試日期.Text);
        //rd.導熱率TCItem = ddl導熱率TC.SelectedValue;
        //rd.導熱率Probe = ddl導熱率Probe.SelectedValue;

        //TextBox[] txt導熱率KAry = { txt導熱率K1, txt導熱率K2, txt導熱率K3, txt導熱率K4, txt導熱率K5 };
        //TextBox[] txt導熱率TempAry = { txt導熱率Temp1, txt導熱率Temp2, txt導熱率Temp3, txt導熱率Temp4, txt導熱率Temp5 };
        //TextBox[] txt導熱率thoAry = { txt導熱率rho1, txt導熱率rho2, txt導熱率rho3, txt導熱率rho4, txt導熱率rho5 };
        //rd.導熱率K = HttpUtility.HtmlEncode(Get多數值Text(txt導熱率KAry));
        //rd.導熱率rho = HttpUtility.HtmlEncode(Get多數值Text(txt導熱率thoAry));
        //rd.導熱率Temp = HttpUtility.HtmlEncode(Get多數值Text(txt導熱率TempAry));
        List<導熱率欄位> 導熱率data = 取得現有導熱率列表畫面資料();
        rd.導熱率 = 導熱率data;

        rd.熱變形溫度HDT_測試日期 = HttpUtility.HtmlEncode(txt熱變形溫度_測試日期.Text);
        rd.熱變形溫度HDT = HttpUtility.HtmlEncode(txt熱變形溫度HDT.Text);

        rd.反應熱DSC_測試日期 = HttpUtility.HtmlEncode(txt反應熱_測試日期.Text);
        rd.反應熱DSC = HttpUtility.HtmlEncode(txt反應熱DSC.Text);
        //rd.反應熱DSC結果 = HttpUtility.HtmlEncode(txt反應熱DSC結果.Text);
        rd.玻璃轉化溫度DSCTg = HttpUtility.HtmlEncode(txt玻璃轉化溫度DSCTg.Text);
        //rd.玻璃轉化溫度DSCTg結果 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DSCTg結果.Text);
        rd.反應熱熔點Tm = HttpUtility.HtmlEncode(txt反應熱熔點Tm.Text);
        rd.反應熱結晶點Tc = HttpUtility.HtmlEncode(txt反應熱結晶點Tc.Text);
        //----------
        rd.玻璃轉化溫度TMATg_測試日期 = HttpUtility.HtmlEncode(txt玻璃轉化溫度_測試日期.Text);
        rd.玻璃轉化溫度TMATg = HttpUtility.HtmlEncode(txt玻璃轉化溫度TMATg.Text);

        rd.線性熱膨脹係數CLTE1 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE1.Text);
        //rd.線性熱膨脹係數CLTE1結果 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE1結果.Text);
        rd.線性熱膨脹係數CLTE2 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE2.Text);
        //rd.線性熱膨脹係數CLTE2結果 = HttpUtility.HtmlEncode(txt線性熱膨脹係數CLTE2結果.Text);
        //rd.玻璃軟化溫度TMSTg結果 = HttpUtility.HtmlEncode(txt玻璃軟化溫度TMSTg結果.Text);
        rd.玻璃轉化溫度熔點Tm = HttpUtility.HtmlEncode(txt玻璃轉化溫度熔點Tm.Text);
        rd.玻璃轉化溫度結晶點Tc = HttpUtility.HtmlEncode(txt玻璃轉化溫度結晶點Tc.Text);
        //----
        //rd.UL測試_燃燒時間ULTest_BurnningTime = HttpUtility.HtmlEncode(txtUL耐燃測試V_燃燒秒數1.Text);
        //rd.UL測試_厚度ULTest_Thickness = HttpUtility.HtmlEncode(txtUL耐燃測試V_厚度.Text);
        //rd.UL測試_等級ULTest_Level = ddlUL測試_等級.SelectedValue;

        rd.DMA_測試日期 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DMA測試日期.Text);
        rd.DMA_玻璃轉化溫度 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DMA.Text);
        rd.DMA_熔點 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DMA_熔點.Text);
        rd.DMA_結晶點 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DMA_結晶點.Text);
        rd.DMA_楊氏模量 = HttpUtility.HtmlEncode(txt玻璃轉化溫度DMA_楊氏模量.Text);
        rd.DMA_楊氏模量單位 = ddlDMA楊氏模量單位.SelectedValue;
        rd.DMA_測試結果 = HttpUtility.HtmlEncode(txtDMA測試結果.Text);

        rd.TGA_測試日期 = HttpUtility.HtmlEncode(txt測試溫度範圍TGA測試日期.Text);
        rd.TGA_測試溫度起 = HttpUtility.HtmlEncode(txt測試溫度範圍TGA起.Text);
        rd.TGA_測試溫度迄 = HttpUtility.HtmlEncode(txt測試溫度範圍TGA訖.Text);
        rd.TGA_升溫速度 = HttpUtility.HtmlEncode(txt測試溫度範圍TGA_升溫速度.Text);
        rd.TGA_熱重損失 = HttpUtility.HtmlEncode(txt測試溫度範圍TGA_熱重損失.Text);
        rd.TGA_結果 = HttpUtility.HtmlEncode(txtTGA測試結果.Text);

        #endregion

        #region Durability check (環測性質)

        rd.高溫高濕HTHH = HttpUtility.HtmlEncode(txt高溫高濕HTHH.Text);
        rd.高溫高濕HTHH_RH = HttpUtility.HtmlEncode(txt高溫高濕HTHH_RH.Text);
        rd.高溫高濕HTHH_測試時間Days = HttpUtility.HtmlEncode(txt高溫高濕HTHH_Days.Text);
        rd.高溫高濕HTHH_測試時間Time = HttpUtility.HtmlEncode(txt高溫高濕HTHH_測試時間.Text);
        rd.高溫高濕HTHH結果 = HttpUtility.HtmlEncode(txt高溫高濕HTHH結果.Text);
        rd.高溫高濕HTHH_測試日期 = HttpUtility.HtmlEncode(txt高溫高濕HTHH_測試日期.Text);
        //if (ddl冷熱衝擊TS.SelectedItem != null && ddl冷熱衝擊TS.SelectedItem.Text == "Others")//25:Others
        //{
        //    rd.冷熱衝擊TS = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl冷熱衝擊TS.SelectedItem.Text), HttpUtility.HtmlEncode(txt冷熱衝擊TSOther.Text));
        //}
        //else if (ddl冷熱衝擊TS.SelectedItem != null)
        //{
        //    rd.冷熱衝擊TS = string.Format("{0}:{1}", HttpUtility.HtmlEncode(ddl冷熱衝擊TS.SelectedItem.Text), ddl冷熱衝擊TSOption.SelectedValue);
        //}
        //rd.冷熱衝擊TS = Get下拉與其他欄位字串(ddl冷熱衝擊TS, txt冷熱衝擊TSOther, ddl冷熱衝擊TSOption);
        //TS加新欄位，不影響舊有對應，之前ex.LowTemp1hr當成(因新欄位增加一個hrs輸入項)
        rd.冷熱衝擊TS_LowHighStep = ddl冷熱衝擊LowHighStep.SelectedValue;
        rd.冷熱衝擊TS_LowTemp1hr = ddl冷熱衝擊LowTemp1hr.SelectedValue;
        rd.冷熱衝擊TS_LowTemp_hr = HttpUtility.HtmlEncode(txt冷熱衝擊LowTemp_hr.Text);
        rd.冷熱衝擊TS_LowTemp_min = HttpUtility.HtmlEncode(txt冷熱衝擊LowTemp_min.Text);

        rd.冷熱衝擊TS_RT_min = HttpUtility.HtmlEncode(txt冷熱衝擊RT_min.Text);

        rd.冷熱衝擊TS_HighTemp1hr = ddl冷熱衝擊HighTemp1hr.SelectedValue;
        rd.冷熱衝擊TS_HighTemp_hr = HttpUtility.HtmlEncode(txt冷熱衝擊HighTemp_hr.Text);
        rd.冷熱衝擊TS_HighTemp_min = HttpUtility.HtmlEncode(txt冷熱衝擊HighTemp_min.Text);


        //
        rd.冷熱衝擊TS_OtherTempNegative = ddl冷熱衝擊TSOther_TempNegative.SelectedValue;
        rd.冷熱衝擊TS_OtherTempLowTemp = HttpUtility.HtmlEncode(txt冷熱衝擊TSOther_LowTemp.Text);
        rd.冷熱衝擊TS_OtherTempLowTime = HttpUtility.HtmlEncode(txt冷熱衝擊TSOther_LowTime.Text);
        rd.冷熱衝擊TS_OtherTempPostive = ddl冷熱衝擊TSOther_TempPostive.SelectedValue;
        rd.冷熱衝擊TS_OtherTempHighTemp = HttpUtility.HtmlEncode(txt冷熱衝擊TSOther_HighTemp.Text);
        rd.冷熱衝擊TS_OtherTempHighTime = HttpUtility.HtmlEncode(txt冷熱衝擊TSOther_HighTime.Text);

        rd.冷熱衝擊TS_Other = string.Format("{0}{1}℃* {2}hrs / {3}{4}℃* {5} hrs"
            , ddl冷熱衝擊TSOther_TempNegative.SelectedValue
            , txt冷熱衝擊TSOther_LowTemp.Text.Trim()
            , txt冷熱衝擊TSOther_LowTime.Text.Trim()
            , ddl冷熱衝擊TSOther_TempPostive.SelectedValue
            , txt冷熱衝擊TSOther_HighTemp.Text.Trim()
            , txt冷熱衝擊TSOther_HighTime.Text.Trim()
            );

        rd.冷熱衝擊TS結果 = HttpUtility.HtmlEncode(txt冷熱衝擊TS結果.Text);

        rd.冷熱衝擊TS_測試循環次數Cycle = HttpUtility.HtmlEncode(txt測試循環次數Cycle.Text);
        rd.冷熱衝擊TS_測試日期 = HttpUtility.HtmlEncode(txt冷熱衝擊TS_測試日期.Text);
        //------
        rd.高溫測試_測試日期 = HttpUtility.HtmlEncode(txt高溫測試_測試日期.Text);
        rd.高溫測試_Temp = HttpUtility.HtmlEncode(txt高溫測試_Temp.Text);
        rd.高溫測試_Days = HttpUtility.HtmlEncode(txt高溫測試_Days.Text);
        rd.高溫測試_Time = HttpUtility.HtmlEncode(txt高溫測試_Time.Text);
        rd.高溫測試_測試結果 = HttpUtility.HtmlEncode(txt高溫測試_測試結果.Text);
        //-----
        rd.低溫測試_測試日期 = HttpUtility.HtmlEncode(txt低溫測試_測試日期.Text);
        rd.低溫測試_Temp = HttpUtility.HtmlEncode(txt低溫測試_Temp.Text);
        rd.低溫測試_Days = HttpUtility.HtmlEncode(txt低溫測試_Days.Text);
        rd.低溫測試_Time = HttpUtility.HtmlEncode(txt低溫測試_Time.Text);
        rd.低溫測試_測試結果 = HttpUtility.HtmlEncode(txt低溫測試_測試結果.Text);
        //-----
        rd.加嚴高濕測試_測試日期 = HttpUtility.HtmlEncode(txt加嚴高濕測試_測試日期.Text);
        rd.加嚴高濕測試_RH = HttpUtility.HtmlEncode(txt加嚴高濕測試_RH.Text);
        rd.加嚴高濕測試_HighTemp = HttpUtility.HtmlEncode(txt加嚴高濕測試_HighTemp.Text);
        rd.加嚴高濕測試HighTemp_Days = HttpUtility.HtmlEncode(txt加嚴高濕測試HighTemp_Days.Text);
        rd.加嚴高濕測試HighTemp_Time = HttpUtility.HtmlEncode(txt加嚴高濕測試HighTemp_Time.Text);

        rd.加嚴高濕測試_LowTemp = HttpUtility.HtmlEncode(txt加嚴高濕測試_LowTemp.Text);
        rd.加嚴高濕測試LowTemp_Days = HttpUtility.HtmlEncode(txt加嚴高濕測試LowTemp_Days.Text);
        rd.加嚴高濕測試LowTemp_Time = HttpUtility.HtmlEncode(txt加嚴高濕測試LowTemp_Time.Text);

        rd.加嚴高濕測試Cycles = HttpUtility.HtmlEncode(txt加嚴高濕測試Cycles.Text);
        rd.加嚴高濕測試_測試結果 = HttpUtility.HtmlEncode(txt加嚴高濕測試_測試結果.Text);
        //-----
        rd.耐黃變測試Yellowing = Get下拉與其他欄位字串(ddl耐黃變測試, txt耐黃變測試Other);
        rd.耐黃變_測試日期 = HttpUtility.HtmlEncode(txt耐黃變_測試日期.Text);
        rd.耐黃變_測試溫度 = HttpUtility.HtmlEncode(txt耐黃變_測試溫度.Text);
        rd.耐黃變_Days = HttpUtility.HtmlEncode(txt耐黃變_Days.Text);
        rd.耐黃變_曝曬時間 = HttpUtility.HtmlEncode(txt耐黃變_曝曬時間.Text);
        rd.耐黃變_色差級數起 = HttpUtility.HtmlEncode(txt耐黃變_色差級數起.Text);
        rd.耐黃變_色差級數迄 = HttpUtility.HtmlEncode(txt耐黃變_色差級數迄.Text);
        rd.耐黃變_測試結果 = HttpUtility.HtmlEncode(txt耐黃變_測試結果.Text);
        //-----
        rd.UV測試_測試日期 = HttpUtility.HtmlEncode(txtUV測試_測試日期.Text);
        rd.UV測試_UV燈源 = ddlUV測試_燈源.SelectedValue;
        rd.UV測試_測試溫度 = HttpUtility.HtmlEncode(txtUV測試_測試溫度.Text);
        rd.UV測試_測試濕度 = HttpUtility.HtmlEncode(txtUV測試_測試濕度.Text);
        rd.UV測試_測試能量 = HttpUtility.HtmlEncode(txtUV測試_測試能量.Text);

        rd.UV測試_曝光Days = HttpUtility.HtmlEncode(txtUV測試_曝光Days.Text);
        rd.UV測試_曝光時間 = HttpUtility.HtmlEncode(txtUV測試_曝光時間.Text);
        rd.UV測試_不曝光Days = HttpUtility.HtmlEncode(txtUV測試_不曝光Days.Text);
        rd.UV測試_不曝光時間 = HttpUtility.HtmlEncode(txtUV測試_不曝光時間.Text);
        rd.UV測試_循環次數 = HttpUtility.HtmlEncode(txtUV測試_循環次數.Text);
        rd.UV測試_測試結果 = HttpUtility.HtmlEncode(txtUV測試_測試結果.Text);
        //-----
        List<耐化性欄位> 耐化性data = 取得現有耐化性列表畫面資料();
        rd.耐化性 = 耐化性data;
        rd.耐化性_測試結果 = HttpUtility.HtmlEncode(txt耐化性測試_測試結果.Text);
        //-----
        List<IP欄位> IPdata = 取得現有IP列表畫面資料();
        rd.IP = IPdata;
        rd.IP_測試結果 = HttpUtility.HtmlEncode(txtIP測試_測試結果.Text);
        //-----
        rd.耐鹽水測試SaltWater = HttpUtility.HtmlEncode(txt耐鹽水測試.Text);
        //rd.耐鹽水測試SaltWater結果 = HttpUtility.HtmlEncode(txt耐鹽水測試SaltWater結果.Text);
        rd.耐鹽水測試Option = ddl耐鹽水測試.SelectedValue;
        rd.耐鹽水測試SaltTemp = HttpUtility.HtmlEncode(txt耐鹽水測試SaltTemp.Text);
        rd.耐鹽水測試SaltDays = HttpUtility.HtmlEncode(txt耐鹽水測試SaltDays.Text);
        rd.耐鹽水測試SaltTime = HttpUtility.HtmlEncode(txt耐鹽水測試SaltTime.Text);
        rd.耐鹽水測試SaltWaterResults = HttpUtility.HtmlEncode(txt耐鹽水測試Results.Text);
        rd.耐鹽水測試SaltWater_測試日期 = HttpUtility.HtmlEncode(txt耐鹽水測試_測試日期.Text);
        #endregion

        #region Analysis (分析檢測)
        rd.遠紅外線分析IR = HttpUtility.HtmlEncode(txt遠紅外線分析.Text);
        rd.液相層析儀HPLC = HttpUtility.HtmlEncode(txt液相層析儀HPLC.Text);
        rd.液相層析儀GPC = HttpUtility.HtmlEncode(txt液相層析儀GPC.Text);
        #endregion

        #region UL(UL檢測)
        rd.UL耐燃測試V_測試日期 = HttpUtility.HtmlEncode(txtUL耐燃測試V_測試日期.Text);
        rd.UL耐燃測試V_測試厚度 = HttpUtility.HtmlEncode(txtUL耐燃測試V_測試厚度.Text);
        rd.UL耐燃測試V_第一次燃燒秒數 = HttpUtility.HtmlEncode(txtUL耐燃測試V_燃燒秒數1.Text);
        rd.UL耐燃測試V_第二次燃燒秒數 = HttpUtility.HtmlEncode(txtUL耐燃測試V_燃燒秒數2.Text);
        rd.UL耐燃測試V_耐燃等級 = ddlUL耐燃測試V_等級.SelectedValue;

        rd.UL耐燃測試HB_測試日期 = HttpUtility.HtmlEncode(txtUL耐燃測試HB_測試日期.Text);
        rd.UL耐燃測試HB_測試厚度 = HttpUtility.HtmlEncode(txtUL耐燃測試HB_測試厚度.Text);
        rd.UL耐燃測試HB_燃燒速率 = HttpUtility.HtmlEncode(txtUL耐燃測試HB_燃燒速率.Text);
        rd.UL耐燃測試HB_HB等級 = ddlUL耐燃測試HB_等級.SelectedValue;

        rd.HWI_測試日期 = HttpUtility.HtmlEncode(txtHWI_測試日期.Text);
        rd.HWI_測試厚度 = HttpUtility.HtmlEncode(txtHWI_測試厚度.Text);
        rd.HWI_燃燒秒數 = HttpUtility.HtmlEncode(txtHWI_燃燒秒數.Text);
        rd.HWI_等級 = ddlHWI_等級.SelectedValue;

        rd.HAI_測試日期 = HttpUtility.HtmlEncode(txtHAI_測試日期.Text);
        rd.HAI_測試厚度 = HttpUtility.HtmlEncode(txtHAI_測試厚度.Text);
        rd.HAI_測試數量 = HttpUtility.HtmlEncode(txtHAI_測試數量.Text);
        rd.HAI_等級 = ddlHAI_等級.SelectedValue;

        rd.HVTR_測試日期 = HttpUtility.HtmlEncode(txtHVTR_測試日期.Text);
        rd.HVTR_測試厚度 = HttpUtility.HtmlEncode(txtHVTR_測試厚度.Text);
        rd.HVTR_測試速率 = HttpUtility.HtmlEncode(txtHVTR_測試速率.Text);
        rd.HVTR_等級 = ddlHVTR_等級.SelectedValue;

        rd.CTI_測試日期 = HttpUtility.HtmlEncode(txtCTI_測試日期.Text);
        rd.CTI_測試厚度 = HttpUtility.HtmlEncode(txtCTI_測試厚度.Text);
        rd.CTI_燃燒電壓 = HttpUtility.HtmlEncode(txtCTI_燃燒電壓.Text);
        rd.CTI_等級 = ddlCTI_等級.SelectedValue;

        rd.灼熱絲測試_測試日期 = HttpUtility.HtmlEncode(txt灼熱絲測試_測試日期.Text);
        rd.灼熱絲測試_測試厚度 = HttpUtility.HtmlEncode(txt灼熱絲測試_測試厚度.Text);
        rd.灼熱絲測試_GWFI起燃溫度 = HttpUtility.HtmlEncode(txt灼熱絲測試_GWFI起燃溫度.Text);
        rd.灼熱絲測試_GWIT起燃溫度 = HttpUtility.HtmlEncode(txt灼熱絲測試_GWIT起燃溫度.Text);
        rd.灼熱絲測試_GWT起燃溫度 = HttpUtility.HtmlEncode(txt灼熱絲測試_GWT起燃溫度.Text);

        #endregion

        //rd.Comment = HttpUtility.HtmlEncode(txtComment.Text);

        return rd;
    }

    //private class ResultData
    //{
    //    public string 溫度RT { get; set; }
    //    public string 濕度RH { get; set; }
    //    public string 外觀Appearance { get; set; }
    //    public string 顏色Color { get; set; }
    //    //public string 黏度TooHigh { get; set; }
    //    //public string 黏度TooLow { get; set; }
    //    //public string 黏度Rotor { get; set; }
    //    //public string 黏度rpm { get; set; }
    //    public string 黏度Viscosity { get; set; }
    //    public string 混合比例EH_MixRatio { get; set; }
    //    public string 混合比例EUHU_MixRatio { get; set; }
    //    public string 混合比例AB_MixRatio { get; set; }
    //    public string 混合比例ABC_MixRatio { get; set; }
    //    //public string 混合黏度Rotor { get; set; }
    //    //public string 混合黏度rpm { get; set; }
    //    public string 混合黏度Viscosity { get; set; }
    //    public string 針入度Penetration { get; set; }
    //    public string 比重Density { get; set; }
    //    public string 混合比重MixDensity { get; set; }
    //    public string 操作時間PotLife { get; set; }
    //    public string 結皮時間SkinTime { get; set; }
    //    public string 表乾時間薄TackFreeTime_Thin { get; set; }
    //    public string 表乾時間厚TackFreeTime_Thick { get; set; }
    //    public string 揮發份VOC { get; set; }
    //    public string 擠出率Extrusion { get; set; }
    //    public string 離油測試Bleed { get; set; }
    //    public string 油擴散OilDiffusion { get; set; }
    //    public string 油擴散Time { get; set; }
    //    public string 滴落溫度DropPoint { get; set; }
    //    public string 儲存性觀察Stability { get; set; }
    //    public string 固化行程Cure { get; set; }
    //    public string 硬化時間HardenTime { get; set; }
    //    public string 固化時間CuredTime { get; set; }
    //    public string UV固化行程UV { get; set; }
    //    public string UV固化時間UVCureTime { get; set; }
    //    public string UV固化初始能量InitialEnergy { get; set; }
    //    public string UV固化最終能量FinalEnergy { get; set; }
    //    public string 固化外觀AppearanceColor { get; set; }
    //    public string 固化外觀AppearanceAppearance { get; set; }
    //    public string 固化外觀AppearanceDryness { get; set; }

    //    public string 固化外觀Appearance_Bubble { get; set; }
    //    public string 固化外觀Appearance_Crack { get; set; }
    //    public string 硬度Shore { get; set; }
    //    public string 硬度Pensil { get; set; }
    //    public string 折射率RI { get; set; }
    //    public string 收縮率Shrinakge { get; set; }
    //    public string 吸水率Testmothod { get; set; }
    //    public string 吸水率WA { get; set; }
    //    //public string 抗張強度Tensile { get; set; }
    //    //public string 抗張強度_測試溫度Tempeature { get; set; }
    //    //public string 拉伸率Elongation { get; set; }
    //    //public string 拉伸率_測試溫度Tempeature { get; set; }
    //    public List<抗張強度欄位> 抗張強度 { get; set; }

    //    //public string 抗撕裂強度Tear { get; set; }
    //    //public string 抗撕裂強度_測試溫度Tempeature { get; set; }

    //    public List<抗撕裂強度欄位> 抗撕裂強度 { get; set; }

    //    //public string 抗壓強度Compression { get; set; }
    //    //public string 抗壓強度_測試溫度Tempeature { get; set; }
    //    public List<抗壓強度欄位> 抗壓強度 { get; set; }

    //    //public string 抗彎曲強度Flexture { get; set; }
    //    //public string 抗彎曲強度_測試溫度Tempeature { get; set; }
    //    public List<抗彎曲強度欄位> 抗彎曲強度 { get; set; }

    //    public string 壓縮回彈率Recovery { get; set; }
    //    public string 壓縮回彈率_施力Load { get; set; }
    //    public string 壓縮回彈率_測試溫度Tempeature { get; set; }
    //    public string 壓縮回彈率_測試時間Time { get; set; }

    //    public List<剪切接著強度欄位> 剪切接著強度 { get; set; }
    //    //public string 剪切接著強度Lapshear { get; set; }
    //    //public string 剪切接著強度_測試溫度Tempeature { get; set; }
    //    //public string 剪切測試基材 { get; set; }

    //    //public string 剝離接著強度Peel { get; set; }
    //    //public string 剝離接著強度Peel_測試溫度Tempeature { get; set; }
    //    //public string 剝離接著測試基材 { get; set; }
    //    public List<剝離接著強度欄位> 剝離接著強度 { get; set; }

    //    //public string 接著測試Adhesive { get; set; }
    //    //public string 接著測試基材 { get; set; }
    //    public List<接著測試欄位> 接著測試 { get; set; }
    //    //public string 百格接著測試100cuts { get; set; }
    //    //public string 百格接著測試_測試溫度Tempeature { get; set; }
    //    //public string 百格接著測試基材 { get; set; }
    //    public List<百格接著測試欄位> 百格接著測試 { get; set; }

    //    //public string 導熱率TC_測試日期 { get; set; }
    //    //public string 導熱率TCItem { get; set; }
    //    //public string 導熱率Probe { get; set; }
    //    //public string 導熱率K { get; set; }
    //    //public string 導熱率rho { get; set; }
    //    //public string 導熱率Temp { get; set; }
    //    public List<導熱率欄位> 導熱率 { get; set; }
    //    //-----------
    //    public string 熱變形溫度HDT_測試日期 { get; set; }
    //    public string 熱變形溫度HDT { get; set; }

    //    public string 反應熱DSC_測試日期 { get; set; }
    //    public string 反應熱DSC { get; set; }
    //    //public string 反應熱DSC結果 { get; set; }
    //    public string 玻璃轉化溫度DSCTg { get; set; }
    //    public string 反應熱熔點Tm { get; set; }
    //    public string 反應熱結晶點Tc { get; set; }

    //    //public string 玻璃轉化溫度DSCTg結果 { get; set; }
    //    //---
    //    public string 玻璃轉化溫度TMATg_測試日期 { get; set; }
    //    public string 玻璃轉化溫度TMATg { get; set; }
    //    //public string 玻璃軟化溫度TMATg結果 { get; set; }
    //    public string 線性熱膨脹係數CLTE1 { get; set; }
    //    //public string 線性熱膨脹係數CLTE1結果 { get; set; }
    //    public string 線性熱膨脹係數CLTE2 { get; set; }
    //    //public string 線性熱膨脹係數CLTE2結果 { get; set; }
    //    public string 玻璃轉化溫度熔點Tm { get; set; }
    //    public string 玻璃轉化溫度結晶點Tc { get; set; }
    //    //----
    //    public string 耐衝擊測試IZOD_測試日期 { get; set; }
    //    public string 耐衝擊測試IZOD { get; set; }
    //    //public string 球壓測試BPT { get; set; }
    //    //public string 球壓測試BPT_測試溫度Tempeature { get; set; }
    //    public List<球壓測試欄位> 球壓測試 { get; set; }
    //    //-------------------------------
    //    public string 介電強度DS { get; set; }
    //    public string 介電強度DS_測試日期 { get; set; }
    //    public string 體積阻抗VR { get; set; }
    //    public string 體積阻抗VR_測試日期 { get; set; }
    //    public string 體積阻抗VR次方 { get; set; }
    //    public string 表面阻抗SR_測試日期 { get; set; }
    //    public string 表面阻抗SR { get; set; }
    //    public string 表面阻抗SR次方 { get; set; }
    //    //-------------------------------
    //    public string DMA_測試日期 { get; set; }
    //    public string DMA_玻璃轉化溫度 { get; set; }
    //    public string DMA_熔點 { get; set; }
    //    public string DMA_結晶點 { get; set; }
    //    public string DMA_楊氏模量 { get; set; }
    //    public string DMA_楊氏模量單位 { get; set; }
    //    public string DMA_測試結果 { get; set; }
    //    //-------------------------------
    //    public string TGA_測試日期 { get; set; }
    //    public string TGA_測試溫度起 { get; set; }
    //    public string TGA_測試溫度迄 { get; set; }
    //    public string TGA_升溫速度 { get; set; }
    //    public string TGA_熱重損失 { get; set; }
    //    public string TGA_結果 { get; set; }
    //    //-------------------------------
    //    //public string 絕緣阻抗_測試日期 { get; set; }
    //    //public string 絕緣阻抗_測試電壓起 { get; set; }
    //    //public string 絕緣阻抗_測試電壓迄 { get; set; }
    //    //public string 絕緣阻抗_測試阻抗 { get; set; }
    //    //public string 絕緣阻抗_測試阻抗單位 { get; set; }
    //    //public string 絕緣阻抗_IR { get; set; }
    //    public List<絕緣阻抗欄位> 絕緣阻抗 { get; set; }
    //    //-------------------------------
    //    public string D495電弧阻抗_測試日期 { get; set; }
    //    public string D495電弧阻抗_導電通路時間 { get; set; }
    //    public string D495電弧阻抗_等級Class { get; set; }

    //    public List<介電常數與逸散因子欄位> 介電常數與逸散因子 { get; set; }
    //    //-------------------------------
    //    //public string UL測試_燃燒時間ULTest_BurnningTime { get; set; }
    //    //public string UL測試_厚度ULTest_Thickness { get; set; }
    //    //public string UL測試_等級ULTest_Level { get; set; }

    //    public string UL耐燃測試V_測試日期 { get; set; }
    //    public string UL耐燃測試V_測試厚度 { get; set; }
    //    public string UL耐燃測試V_第一次燃燒秒數 { get; set; }
    //    public string UL耐燃測試V_第二次燃燒秒數 { get; set; }
    //    public string UL耐燃測試V_耐燃等級 { get; set; }
    //    //-------------------------------
    //    public string UL耐燃測試HB_測試日期 { get; set; }
    //    public string UL耐燃測試HB_測試厚度 { get; set; }
    //    public string UL耐燃測試HB_燃燒速率 { get; set; }
    //    public string UL耐燃測試HB_HB等級 { get; set; }
    //    //-------------------------------
    //    public string HWI_測試日期 { get; set; }
    //    public string HWI_測試厚度 { get; set; }
    //    public string HWI_燃燒秒數 { get; set; }
    //    public string HWI_等級 { get; set; }
    //    //-------------------------------
    //    public string HAI_測試日期 { get; set; }
    //    public string HAI_測試厚度 { get; set; }
    //    public string HAI_測試數量 { get; set; }
    //    public string HAI_等級 { get; set; }
    //    //-------------------------------
    //    public string HVTR_測試日期 { get; set; }
    //    public string HVTR_測試厚度 { get; set; }
    //    public string HVTR_測試速率 { get; set; }
    //    public string HVTR_等級 { get; set; }
    //    //-------------------------------
    //    public string CTI_測試日期 { get; set; }
    //    public string CTI_測試厚度 { get; set; }
    //    public string CTI_燃燒電壓 { get; set; }
    //    public string CTI_等級 { get; set; }
    //    //-------------------------------
    //    public string 灼熱絲測試_測試日期 { get; set; }
    //    public string 灼熱絲測試_測試厚度 { get; set; }
    //    public string 灼熱絲測試_GWFI起燃溫度 { get; set; }
    //    public string 灼熱絲測試_GWIT起燃溫度 { get; set; }
    //    public string 灼熱絲測試_GWT起燃溫度 { get; set; }
    //    //-------------------------------

    //    public string 高溫高濕HTHH { get; set; }//溫度
    //    public string 高溫高濕HTHH_RH { get; set; }
    //    public string 高溫高濕HTHH結果 { get; set; }
    //    public string 高溫高濕HTHH_測試時間Time { get; set; }
    //    public string 高溫高濕HTHH_測試日期 { get; set; }
    //    //------
    //    public string 冷熱衝擊TS { get; set; }
    //    public string 冷熱衝擊TS結果 { get; set; }
    //    public string 冷熱衝擊TS_測試循環次數Cycle { get; set; }
    //    public string 冷熱衝擊TS_測試日期 { get; set; }

    //    public string 冷熱衝擊TS_LowHighStep { get; set; }
    //    public string 冷熱衝擊TS_LowTemp1hr { get; set; }
    //    public string 冷熱衝擊TS_HighTemp1hr { get; set; }
    //    public string 冷熱衝擊TS_Other { get; set; }
    //    //-------------------------------
    //    public string 高溫測試_測試日期 { get; set; }
    //    public string 高溫測試_Temp { get; set; }
    //    public string 高溫測試_Time { get; set; }
    //    public string 高溫測試_測試結果 { get; set; }
    //    //-------------------------------
    //    public string 低溫測試_測試日期 { get; set; }
    //    public string 低溫測試_Temp { get; set; }
    //    public string 低溫測試_Time { get; set; }
    //    public string 低溫測試_測試結果 { get; set; }
    //    //-------------------------------
    //    public string 加嚴高濕測試_測試日期 { get; set; }
    //    public string 加嚴高濕測試_HighTemp { get; set; }
    //    public string 加嚴高濕測試_LowTemp { get; set; }
    //    public string 加嚴高濕測試_RH { get; set; }
    //    public string 加嚴高濕測試_Time { get; set; }
    //    public string 加嚴高濕測試_測試結果 { get; set; }
    //    //-------------------------------
    //    public string 耐黃變測試Yellowing { get; set; }
    //    public string 耐黃變_測試日期 { get; set; }
    //    public string 耐黃變_測試溫度 { get; set; }
    //    public string 耐黃變_曝曬時間 { get; set; }
    //    public string 耐黃變_色差級數起 { get; set; }
    //    public string 耐黃變_色差級數迄 { get; set; }
    //    public string 耐黃變_測試結果 { get; set; }
    //    //-------------------------------
    //    public string UV測試_測試日期 { get; set; }
    //    public string UV測試_UV燈源 { get; set; }
    //    public string UV測試_測試溫度 { get; set; }
    //    public string UV測試_測試濕度 { get; set; }
    //    public string UV測試_測試能量 { get; set; }
    //    public string UV測試_曝光時間 { get; set; }
    //    public string UV測試_不曝光時間 { get; set; }
    //    public string UV測試_循環次數 { get; set; }
    //    public string UV測試_測試結果 { get; set; }
    //    //-------------------------------
    //    public List<耐化性欄位> 耐化性 { get; set; }
    //    public string 耐化性_測試結果 { get; set; }
    //    //-------------------------------
    //    public List<IP欄位> IP { get; set; }
    //    public string IP_測試結果 { get; set; }
    //    //-------------------------------

    //    public string 耐鹽水測試SaltWater { get; set; }
    //    //public string 耐鹽水測試SaltWater結果 { get; set; }
    //    public string 耐鹽水測試Option { get; set; }
    //    public string 耐鹽水測試SaltTemp { get; set; }
    //    public string 耐鹽水測試SaltTime { get; set; }
    //    public string 耐鹽水測試SaltWaterResults { get; set; }
    //    public string 耐鹽水測試SaltWater_測試日期 { get; set; }
    //    //--------------
    //    public string 遠紅外線分析IR { get; set; }

    //    public string 液相層析儀HPLC { get; set; }

    //    public string 液相層析儀GPC { get; set; }


    //}
    private string CheckSession(object data)
    {
        string out_data = "0";
        if (data != null && !string.IsNullOrWhiteSpace(data.ToString()))
        {
            out_data = data.ToString();
        }
        return out_data;
    }
    private void SaveDataToSession()
    {
        Context.Session.Add("DataInput_CurrentTab", HttpUtility.HtmlEncode(hidCurrentTab.Value));
        Context.Session.Add("DataInput_CurrentPage", HttpUtility.HtmlEncode(hidCurrentPage.Value));
    }
    private void LoadFromSession()
    {
        hidCurrentTab.Value = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_CurrentTab"]));
        hidCurrentPage.Value = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_CurrentPage"]));

    }
    protected void SetTab_Trigger(object sender, EventArgs e)
    {
        SaveDataToSession();
    }
    protected void SetPage_Trigger(object sender, EventArgs e)
    {
        SaveDataToSession();
    }

    [WebMethod]
    public static void SetSessionData(string Tab, string Page)
    {
        HttpContext.Current.Session.Add("DataInput_CurrentTab", HttpUtility.HtmlEncode(Tab));
        HttpContext.Current.Session.Add("DataInput_CurrentPage", HttpUtility.HtmlEncode(Page));

        //return HttpContext.Current.Session["DataInput_CurrentTab"] != null ? HttpContext.Current.Session["DataInput_CurrentTab"].ToString() : "0";
    }
}
