using Controller;
using iTextSharp.text;
using iTextSharp.text.pdf;
using Microsoft.Ajax.Utilities;
using Newtonsoft.Json;
using NPOI.HPSF;
using NPOI.HSSF.UserModel;
using NPOI.HSSF.Util;
using NPOI.OpenXmlFormats.Dml.Diagram;
using NPOI.OpenXmlFormats.Spreadsheet;
using NPOI.POIFS.FileSystem;
using NPOI.SS.Formula.Functions;
using NPOI.SS.UserModel;
using NPOI.SS.UserModel.Charts;
using NPOI.SS.Util;
using NPOI.XSSF.UserModel;
using Org.BouncyCastle.Asn1.Cms;
using Org.BouncyCastle.Asn1.Pkcs;
using Org.BouncyCastle.Crypto.Tls;
using Org.BouncyCastle.Ocsp;
using PCOController;
using PRSDataFactory;
using System;
using System.Activities.Expressions;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Net;
using System.Reflection;
using System.Reflection.Emit;
using System.Runtime.Remoting.Contexts;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
//using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using TemplateEngine.Docx;
using Xceed.Document.NET;
using Label = System.Web.UI.WebControls.Label;
using ListItem = System.Web.UI.WebControls.ListItem;


public partial class PRS_DataInput_Search : System.Web.UI.Page
{
    protected static string 頁面名稱 = "產品實驗數據資料查詢與維護";
    private static string 程式編號 = "2";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    //string sLANG = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["LANG"].ToString();
    private string sLANG = ConfigurationManager.AppSettings["LANG"];

    private static Dictionary<string, string> C2E = new Dictionary<string, string>();
    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        int keepData = 0;
        bool existk = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["k"]), out keepData);
        //cp = (CustomPrincipal)Context.User;
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadSelectData();
            LoadFromSession();

            //DateTime 第一天 = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
            DateTime 兩年前 = new DateTime(DateTime.Now.AddYears(-2).Year, DateTime.Now.Month, DateTime.Now.Day);
            DateTime 今天 = new DateTime(DateTime.Now.Year, DateTime.Now.Month, DateTime.Now.Day);
            //txtdate_star.Text = 第一天.ToString("yyyy/MM/dd");
            //txtdate_end.Text = 最後天.ToString("yyyy/MM/dd");
            //SESSION取得資料判斷是否大於2000年，如果沒有重新取現在時間少兩年，避免取得日期變成個位數誤差。
            if (HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentStartDate"])) == "")
            {
                txtdate_star.Text = 兩年前.ToString("yyyy/MM/dd");
            }
            else//有日期,判斷是否符合>2000年
            {
                DateTime SessionDate = new DateTime();

                if (DateTime.TryParse(CheckSession(Context.Session["DataInput_ExperimentStartDate"]), out SessionDate))//判斷SESSION日期是否符合2000以後
                {
                    txtdate_star.Text = SessionDate <= 兩年前 ? 兩年前.ToString("yyyy/MM/dd") : SessionDate.ToString("yyyy/MM/dd");
                }
                else
                {
                    txtdate_star.Text = 兩年前.ToString("yyyy/MM/dd");
                }
            }

            if (HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentEndDate"])) == "")
            {
                txtdate_end.Text = 今天.ToString("yyyy/MM/dd");
            }
            else//有日期,判斷是否符合>2000年
            {
                DateTime SessionDate = new DateTime();

                if (DateTime.TryParse(CheckSession(Context.Session["DataInput_ExperimentEndDate"]), out SessionDate))//判斷SESSION日期是否符合2000以後
                {
                    txtdate_end.Text = (SessionDate >= 今天 || SessionDate <= 兩年前) ? 今天.ToString("yyyy/MM/dd") : SessionDate.ToString("yyyy/MM/dd");
                }
                else
                {
                    txtdate_end.Text = 今天.ToString("yyyy/MM/dd");
                }
            }

            //txtdate_star.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentStartDate"]) == "" ? 兩年前第一天.ToString("yyyy/MM/dd") : CheckSession(Context.Session["DataInput_ExperimentStartDate"]));
            //txtdate_end.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentEndDate"]) == "" ? 最後天.ToString("yyyy/MM/dd") : CheckSession(Context.Session["DataInput_ExperimentEndDate"]));
            if (existk) { GetGridViewData(10, ucPager.PageIndex); }
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
                    ucPager.PageIndex = 0;
                    GetGridViewData(10, ucPager.PageIndex);
                }
                else if (SubmitSender.ID.IndexOf("btn產製報告") >= 0)
                {
                    btnReport_Click();
                }

            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "DSourceChange", "", true);
            }
        }

        Session["CodeIDX"] = 程式編號;
    }
    #endregion

    #region 設定初始項目
    private void LoadSelectData()
    {
        C2E = C_to_E();

        Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new ListItem("Select", ""));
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
    #endregion
    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        主類別Change(ddl主類別.SelectedValue);
    }
    private void 主類別Change(string 主類別)
    {
        string 主類別data = 主類別;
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
        }
        ddl次類別.Items.Insert(0, new ListItem("Select", ""));
    }

    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        //ddl子類別.Items.Clear();
        //if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue) && !string.IsNullOrWhiteSpace(ddl次類別.SelectedValue))
        //{
        //    List<string> dicGlueMin = 膠材類別維護Controller.SelectListBy主次類別(ddl主類別.SelectedValue, ddl次類別.SelectedValue).Select(x => x.子類別).ToList();
        //    if (dicGlueMin != null)
        //    {
        //        ddl子類別.DataSource = dicGlueMin.Distinct();
        //        ddl子類別.DataBind();
        //        ddl子類別.Items.Insert(0, new ListItem("Select", ""));
        //    }
        //}
        次類別Change();
    }

    private void 次類別Change()
    {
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
        }
    }

    protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            var dataItem = e.Row.DataItem as DataRowView;
            if (dataItem != null)
            {
                var KeyId = dataItem["主鍵"].ToString();

                if (!string.IsNullOrEmpty(KeyId))//測試分析結果主鍵
                {
                    Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");
                    if (sLANG == "0")
                    {
                        編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_DataInput_ENG.aspx?oid={0}'", HttpUtility.HtmlEncode(KeyId));
                    }
                    else
                    {
                        編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_DataInput.aspx?oid={0}'", HttpUtility.HtmlEncode(KeyId));
                    }

                    Button 複製案件按鈕 = (Button)e.Row.FindControl("複製案件");
                }
                //-------------
                if (!string.IsNullOrEmpty(KeyId))
                {
                    string RtnStr1 = string.Empty;
                    string RtnStr2 = string.Empty;
                    string RtnStr3 = string.Empty;
                    string RtnStr4 = string.Empty;
                    string RtnStr5 = string.Empty;
                    C2E.TryGetValue(Display1.SelectedValue, out RtnStr1);
                    C2E.TryGetValue(Display2.SelectedValue, out RtnStr2);
                    C2E.TryGetValue(Display3.SelectedValue, out RtnStr3);
                    C2E.TryGetValue(Display4.SelectedValue, out RtnStr4);
                    C2E.TryGetValue(Display5.SelectedValue, out RtnStr5);

                    GridView2.HeaderRow.Cells[8].Text = RtnStr1;
                    GridView2.HeaderRow.Cells[9].Text = RtnStr2;
                    GridView2.HeaderRow.Cells[10].Text = RtnStr3;
                    GridView2.HeaderRow.Cells[11].Text = RtnStr4;
                    GridView2.HeaderRow.Cells[12].Text = RtnStr5;


                    string[] Lary = { "lblL1", "lblL2", "lblL3", "lblL4", "lblL5" };
                    foreach (string a in Lary)
                    {
                        Label lbl1 = (Label)e.Row.FindControl(a);
                        if (lbl1 != null && lbl1.Text == "[]") { lbl1.Text = string.Empty; }
                    }
                    //string test = e.Row.Cells[7].Text;
                }
                //-------------------
                HiddenField 配方編號 = (HiddenField)e.Row.FindControl("hf配方編號");
                if (!string.IsNullOrEmpty(配方編號.Value))//配方編號
                {
                    Label lbl = (Label)e.Row.FindControl("lbl配方編號");
                    if (配方編號.Value.Contains(","))
                    {
                        List<string> ndlist = new List<string>();
                        string[] dlist = 配方編號.Value.Split(',');
                        for (int i = 0; i < dlist.Length; i++)
                        {
                            ndlist.Add((i + 1) % 2 == 0 ? dlist[i] + "<br/>" : dlist[i]);
                        }
                        lbl.Text = string.Join(",", ndlist.ToArray());
                    }
                    else
                    {
                        lbl.Text = HttpUtility.HtmlEncode(配方編號.Value);
                    }
                }


            }

        }
    }

    protected void GridView2_OnRowCommand(object sender, GridViewCommandEventArgs e)
    {
        try
        {
            if (e.CommandName == "CopyData" && !string.IsNullOrWhiteSpace(e.CommandArgument.ToString()))
            {
                int 實驗主鍵 = Convert.ToInt32(e.CommandArgument);
                RD製程實驗紀錄表 newExpdata = new RD製程實驗紀錄表();
                RD製程實驗紀錄表 Expdata = RD製程實驗紀錄表Controller.Get(實驗主鍵);
                if (Expdata != null)
                {
                    //newExpdata.日期 = Expdata.日期;
                    newExpdata.日期 = DateTime.Now;//複製日期改為當下日期,避免還是舊日期
                    newExpdata.溫度 = Expdata.溫度;
                    newExpdata.濕度 = Expdata.濕度;
                    newExpdata.主類別 = Expdata.主類別;
                    newExpdata.次類別 = Expdata.次類別;
                    newExpdata.子類別 = Expdata.子類別;
                    newExpdata.實驗編號 = RD製程實驗紀錄表Controller.GetNewCustID();
                    newExpdata.配方編號 = Expdata.配方編號;
                    newExpdata.實驗步驟 = Expdata.實驗步驟;
                    newExpdata.建立人員 = Expdata.建立人員;
                    newExpdata.建立時間 = DateTime.Now;
                    newExpdata.修改人員 = null;//Expdata.修改人員;//設定NULL，如果複製之後變更主類別可依此跳出提示
                    newExpdata.修改時間 = null;//DateTime.Now;
                    newExpdata.應用目的 = Expdata.應用目的;
                    newExpdata.產品編號 = Expdata.產品編號;
                    newExpdata.備註 = 實驗主鍵.ToString();

                    int 實驗ID = RD製程實驗紀錄表Controller.Add(newExpdata);

                    RD測試分析結果紀錄表 newData = new RD測試分析結果紀錄表();
                    RD測試分析結果紀錄表 olddata = RD測試分析結果紀錄表Controller.SelectBy記錄表主鍵(Expdata.主鍵);
                    if (olddata != null)
                    {
                        newData.實驗記錄表主鍵 = 實驗ID;
                        //newData.日期 = olddata.日期;
                        newData.日期 = DateTime.Now;//複製日期改為當下日期,避免還是舊日期
                        newData.溫度 = olddata.溫度;
                        newData.濕度 = olddata.濕度;
                        newData.主類別 = olddata.主類別;
                        newData.次類別 = olddata.次類別;
                        newData.子類別 = olddata.子類別;
                        newData.產品類別 = olddata.產品類別;
                        newData.實驗編號 = newExpdata.實驗編號;
                        newData.配方編號 = olddata.配方編號;
                        newData.測試分析結果 = olddata.測試分析結果;
                        newData.建立人員 = olddata.建立人員;
                        newData.建立時間 = DateTime.Now;
                        newData.修改人員 = null;//olddata.修改人員;
                        newData.修改時間 = null;//DateTime.Now;
                        newData.應用目的 = olddata.應用目的;
                        newData.產品編號 = olddata.產品編號;
                        newData.備註 = 實驗主鍵.ToString();
                        int 紀錄表ID = RD測試分析結果紀錄表Controller.Add(newData);
                        string script = string.Format("alert('Copy Finish!，NEW Experiment No:[ {0} ]')", newExpdata.實驗編號);
                        ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", script, true);
                    }

                    GetGridViewData(PageSize, ucPager.PageIndex);
                }
            }
        }
        catch (Exception ex)
        {
            ShowMsg_DirectPage(ex.Message, "n");
        }

    }
    protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        if (e.Values.Contains("實驗記錄表主鍵"))
        {
            try
            {
                string Key_id = e.Values["實驗記錄表主鍵"].ToString();
                if (!string.IsNullOrWhiteSpace(Key_id))
                {
                    int 實驗主鍵 = Convert.ToInt32(Key_id);
                    RD製程實驗紀錄表Controller.DelRD製程實驗紀錄表(實驗主鍵);
                    RD測試分析結果紀錄表Controller.DelBy實驗記錄表主鍵(實驗主鍵);

                    string script = string.Format("alert('Delete Finish!')");
                    ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", script, true);

                    GetGridViewData(PageSize, ucPager.PageIndex);
                }
            }
            catch (Exception ce)
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", string.Format("alert('{0}!!');", ce.Message), true);
            }
        }
    }
    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/Menu.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }
    #region 取得頁數和綁定grid
    protected void PagerChanged(object sender, EventArgs e)
    {
        PageSize = ucPager.PageSize;
        GetGridViewData(PageSize, ucPager.PageIndex);
    }
    #endregion


    protected void btnNewAdd_Click(object sender, EventArgs e)
    {
        //Response.Redirect("../Pages/PRS_RDTestAnalysisResult_Edit.aspx?oid=0");
    }
    private string CheckSession(object data)
    {
        string out_data = string.Empty;
        if (data != null && !string.IsNullOrWhiteSpace(data.ToString()))
        {
            out_data = data.ToString();
        }
        return out_data;
    }
    private void LoadFromSession()
    {
        ddl主類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_主類別"]));
        主類別Change(ddl主類別.SelectedValue);

        ddl次類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_次類別"]));
        次類別Change();

        ddl子類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_子類別"]));

        txtdate_star.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentStartDate"]));
        txtdate_end.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_ExperimentEndDate"]));
        txt實驗編號.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_實驗編號"]));
        txt配方編號.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_配方編號"]));
        txt產品編號.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_產品編號"]));

        txt全文檢索.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_全文檢索"]));
        txt檔名搜尋.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_檔名搜尋"]));

        ddl欄位內容1.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_欄位內容"]));
        ddlValRange1.SelectedValue = HttpUtility.HtmlDecode(CheckSession(Context.Session["DataInput_ValRange"]));
        txt欄位內容資料1.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_欄位內容資料"]));

        chkNotInTime.Checked = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_時間限制"])) == "1" ? true : false;

        //drop_sort_item.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["MarketCheckList_排序方式"]));
        //rdo_sort.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["MarketCheckList_排序順序"]));
    }
    private void SaveDataToSession()
    {
        Context.Session.Add("DataInput_主類別", HttpUtility.HtmlEncode(ddl主類別.SelectedValue));
        Context.Session.Add("DataInput_次類別", HttpUtility.HtmlEncode(ddl次類別.SelectedValue));
        Context.Session.Add("DataInput_子類別", HttpUtility.HtmlEncode(ddl子類別.SelectedValue));

        Context.Session.Add("DataInput_ExperimentStartDate", HttpUtility.HtmlEncode(txtdate_star.Text));
        Context.Session.Add("DataInput_ExperimentEndDate", HttpUtility.HtmlEncode(txtdate_end.Text));
        Context.Session.Add("DataInput_實驗編號", HttpUtility.HtmlEncode(txt實驗編號.Text));
        Context.Session.Add("DataInput_配方編號", HttpUtility.HtmlEncode(txt配方編號.Text));
        Context.Session.Add("DataInput_產品編號", HttpUtility.HtmlEncode(txt產品編號.Text));

        Context.Session.Add("DataInput_全文檢索", HttpUtility.HtmlEncode(txt全文檢索.Text));
        Context.Session.Add("DataInput_檔名搜尋", HttpUtility.HtmlEncode(txt檔名搜尋.Text));

        Context.Session.Add("DataInput_欄位內容", HttpUtility.HtmlEncode(ddl欄位內容1.SelectedValue));
        Context.Session.Add("DataInput_ValRange", HttpUtility.HtmlEncode(ddlValRange1.SelectedValue));
        Context.Session.Add("DataInput_欄位內容資料", HttpUtility.HtmlEncode(txt欄位內容資料1.Text));

        Context.Session.Add("DataInput_時間限制", chkNotInTime.Checked ? "1" : "0");
        //Context.Session.Add("DataInput_排序順序", HttpUtility.HtmlEncode(rdo_sort.SelectedValue));
        //Context.Session.Add("DataInput_search_flag", search_flag);
        Context.Session.Add("DataInput_起始頁", ucPager.PageIndex);
        Context.Session.Add("DataInput_PageCnt", ucPager.PageCnt);
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        DataSet ds = 取得搜尋資料(pSize, pIndex);
        SaveDataToSession();
        GridView2.DataSource = ds;
        GridView2.DataBind();
        //----------------------
        if (ds != null)
        {
            int TotalColumns = 0;
            if (!string.IsNullOrWhiteSpace(this.hidVirtualItemCount.Value))
            {
                TotalColumns = Convert.ToInt32(this.hidVirtualItemCount.Value);
            }

            this.hidgvPageIndex.Value = Convert.ToString(pIndex);

            docNo.Value = TotalColumns.ToString();
            hidVirtualItemCount.Value = TotalColumns.ToString();

            lit查詢總數.Text = TotalColumns.ToString();
            ucPager.ItemTotal = TotalColumns;
            ucPager.PageIndex = pIndex;
            ucPager.LoadPager();
            ucPager.Visible = true;
        }
        else
        {
            lit查詢總數.Text = "0";
        }
        //div查詢成功.Style.Add("display","inline");
    }



    private DataSet 取得搜尋資料(int pSize, int pIndex)
    {
        string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        SqlConnection sqlConn = new SqlConnection(sConnectionString);
        SqlCommand sqlCommCount = new SqlCommand();
        SqlCommand sqlComm = new SqlCommand();

        Dictionary<string, string> d = GetDic();

        try
        {
            #region 排序資訊
            string SortType = "DESC";
            string SortColumn = "建立時間";
            #endregion
            string JSONPrefix = string.Empty;
            string sqlCount = string.Format(@" 
                                    SELECT COUNT(主鍵) AS 總數 
                                    FROM 
                                    (
                                     SELECT distinct f.*
                                     ,ltrim({0}(測試分析結果, '$.""{1}""')) L1
                                    ,ltrim({2}(測試分析結果, '$.""{3}""')) L2
                                    ,ltrim({4}(測試分析結果, '$.""{5}""')) L3
                                    ,ltrim({6}(測試分析結果, '$.""{7}""')) L4
                                    ,ltrim({8}(測試分析結果, '$.""{9}""')) L5
                                     FROM 檢視_RD測試分析結果紀錄表 f
                                    @CROSSAPPLYDB
                                    @COL_CASE
                                    ) q
                                      WHERE 1=1 "
                                , d.TryGetValue(Display1.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display1.SelectedValue
                                , d.TryGetValue(Display2.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display2.SelectedValue
                                , d.TryGetValue(Display3.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display3.SelectedValue
                                , d.TryGetValue(Display4.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display4.SelectedValue
                                , d.TryGetValue(Display5.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display5.SelectedValue
                        );
            string sql = string.Format(@"
                    SELECT ROW_NUMBER() OVER (ORDER BY {0} {1}) AS ROWNO, * 
                    FROM
                    (
                        SELECT distinct f.*
                            ,ltrim({2}(測試分析結果, '$.""{3}""')) L1
                        ,ltrim({4}(測試分析結果, '$.""{5}""')) L2
                        ,ltrim({6}(測試分析結果, '$.""{7}""')) L3
                        ,ltrim({8}(測試分析結果, '$.""{9}""')) L4
                        ,ltrim({10}(測試分析結果, '$.""{11}""')) L5
                        FROM 檢視_RD測試分析結果紀錄表 f
                        @CROSSAPPLYDB
                        @COL_CASE
                    ) q
                    WHERE 1=1 ", SortColumn, SortType
                    , d.TryGetValue(Display1.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display1.SelectedValue
                    , d.TryGetValue(Display2.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display2.SelectedValue
                    , d.TryGetValue(Display3.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display3.SelectedValue
                    , d.TryGetValue(Display4.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display4.SelectedValue
                    , d.TryGetValue(Display5.SelectedValue, out JSONPrefix) ? "JSON_QUERY" : "JSON_VALUE", Display5.SelectedValue
                    );

            string sqlCondition = string.Empty;
            System.Text.StringBuilder sb = new System.Text.StringBuilder();
            #region ddl主類別
            if (ddl主類別.SelectedItem.Value != "")
            {
                //string sql_data = string.Format(" AND 主類別 = '{0}'", ddl主類別.SelectedItem.Value);
                //sqlCondition += sql_data;

                sb.AppendLine(" and 主類別 = @主類別 ");
                sqlComm.Parameters.Add("@主類別", SqlDbType.NVarChar).Value = ddl主類別.SelectedItem.Value;
                sqlCommCount.Parameters.Add("@主類別", SqlDbType.NVarChar).Value = ddl主類別.SelectedItem.Value;
            }
            #endregion
            #region ddl次類別
            if (ddl次類別.SelectedItem != null && ddl次類別.SelectedItem.Value != "")
            {
                //string sql_data = string.Format(" AND 狀態 = '{0}'", ddl主類別.SelectedItem.Value);
                //sqlCondition += sql_data;
                sb.AppendLine(" and 次類別 = @次類別 ");
                sqlComm.Parameters.Add("@次類別", SqlDbType.NVarChar).Value = ddl次類別.SelectedItem.Value;
                sqlCommCount.Parameters.Add("@次類別", SqlDbType.NVarChar).Value = ddl次類別.SelectedItem.Value;
            }
            #endregion
            #region 子類別
            if (ddl子類別.SelectedItem != null && ddl子類別.SelectedItem.Value != "")
            {
                //string sql_data = string.Format(" AND 狀態 = '{0}'", ddl主類別.SelectedItem.Value);
                //sqlCondition += sql_data;
                sb.AppendLine(" and 子類別 = @子類別 ");
                sqlComm.Parameters.Add("@子類別", SqlDbType.NVarChar).Value = ddl子類別.SelectedItem.Value;
                sqlCommCount.Parameters.Add("@子類別", SqlDbType.NVarChar).Value = ddl子類別.SelectedItem.Value;
            }
            #endregion
            #region 實驗日期
            if (!chkNotInTime.Checked)
            {
                DateTime SearchDate = new DateTime();
                DateTime 兩年前 = new DateTime(DateTime.Now.AddYears(-2).Year, DateTime.Now.Month, DateTime.Now.Day);
                if (DateTime.TryParse(txtdate_star.Text, out SearchDate) && SearchDate >= 兩年前)
                {
                    txtdate_star.Text = SearchDate.ToString("yyyy/MM/dd");
                }
                else
                {
                    txtdate_star.Text = 兩年前.ToString("yyyy/MM/dd");
                }
                DateTime SearchEndDate = new DateTime();
                DateTime 今天 = new DateTime(DateTime.Now.Year, DateTime.Now.Month, DateTime.Now.Day);
                if (DateTime.TryParse(txtdate_end.Text, out SearchEndDate) && (SearchEndDate <= 今天 && SearchEndDate >= 兩年前))
                {
                    txtdate_end.Text = SearchEndDate.ToString("yyyy/MM/dd");
                }
                else
                {
                    txtdate_end.Text = 今天.ToString("yyyy/MM/dd");
                }

                if (!string.IsNullOrWhiteSpace(txtdate_star.Text))
                {
                    sb.AppendLine(" and 實驗日期_字串 >= @實驗日期_起 ");
                    sqlComm.Parameters.Add("@實驗日期_起", SqlDbType.NVarChar).Value = txtdate_star.Text;
                    sqlCommCount.Parameters.Add("@實驗日期_起", SqlDbType.NVarChar).Value = txtdate_star.Text;
                }
                if (!string.IsNullOrWhiteSpace(txtdate_end.Text))
                {
                    sb.AppendLine(" and 實驗日期_字串 <= @實驗日期_迄 ");
                    sqlComm.Parameters.Add("@實驗日期_迄", SqlDbType.NVarChar).Value = txtdate_end.Text;
                    sqlCommCount.Parameters.Add("@實驗日期_迄", SqlDbType.NVarChar).Value = txtdate_end.Text;
                }
            }
            #endregion
            #region 實驗編號
            if (!string.IsNullOrWhiteSpace(txt實驗編號.Text))
            {
                sb.AppendLine(" and 實驗編號 like '%' + @實驗編號 + '%' ");
                sqlComm.Parameters.Add("@實驗編號", SqlDbType.NVarChar).Value = txt實驗編號.Text;
                sqlCommCount.Parameters.Add("@實驗編號", SqlDbType.NVarChar).Value = txt實驗編號.Text;
            }
            #endregion
            #region 配方編號
            if (!string.IsNullOrWhiteSpace(txt配方編號.Text))
            {
                sb.AppendLine(" and 配方編號 like '%' + @配方編號 + '%' ");
                sqlComm.Parameters.Add("@配方編號", SqlDbType.NVarChar).Value = txt配方編號.Text;
                sqlCommCount.Parameters.Add("@配方編號", SqlDbType.NVarChar).Value = txt配方編號.Text;
            }
            #endregion
            #region 產品編號
            if (!string.IsNullOrWhiteSpace(txt產品編號.Text))
            {
                sb.AppendLine(" and 產品編號 like '%' + @產品編號 + '%' ");
                sqlComm.Parameters.Add("@產品編號", SqlDbType.NVarChar).Value = txt產品編號.Text;
                sqlCommCount.Parameters.Add("@產品編號", SqlDbType.NVarChar).Value = txt產品編號.Text;
            }
            #endregion
            #region 全文檢索
            if (!string.IsNullOrWhiteSpace(txt全文檢索.Text))
            {
                sb.AppendLine(" and ( 測試分析結果 like '%' + @全文檢索 + '%' or 實驗步驟 like '%' + @全文檢索 + '%' ) ");
                sqlComm.Parameters.Add("@全文檢索", SqlDbType.NVarChar).Value = txt全文檢索.Text;
                sqlCommCount.Parameters.Add("@全文檢索", SqlDbType.NVarChar).Value = txt全文檢索.Text;
            }
            #endregion
            #region 檔名搜尋
            if (!string.IsNullOrWhiteSpace(txt檔名搜尋.Text))
            {
                sb.AppendLine(" and 附件檔名 like '%' + @檔名搜尋 + '%' ");
                sqlComm.Parameters.Add("@檔名搜尋", SqlDbType.NVarChar).Value = txt檔名搜尋.Text;
                sqlCommCount.Parameters.Add("@檔名搜尋", SqlDbType.NVarChar).Value = txt檔名搜尋.Text;
            }
            #endregion
            #region 欄位內容搜尋
            //JSONFLOAT mjf = new JSONFLOAT();
            //if (ddl欄位內容1.SelectedItem != null && ddl欄位內容1.SelectedItem.Value != "" && !string.IsNullOrWhiteSpace(txt欄位內容資料1.Text))
            //{
            //    //string DescData = string.Format("\"{0}\":\"{1}\"", ddl欄位內容.SelectedItem.Value, txt欄位內容資料.Text);//準確搜尋
            //    string DescData = string.Format("\"{0}\":\"{1}", ddl欄位內容1.SelectedItem.Value, txt欄位內容資料1.Text);//欄位:值 like 搜尋
            //    if (ddl欄位內容1.SelectedIndex <= 4)
            //    {
            //        if (ddl欄位內容1.SelectedValue == "主類別" || ddl欄位內容1.SelectedValue == "實驗編號")//現有畫面已有的欄位
            //        {
            //            if (ddl欄位內容1.SelectedValue == "主類別")
            //            {
            //                sb.AppendLine(string.Format(" and ( {0} like '%' + @實驗步驟 + '%' ", ddl欄位內容1.SelectedValue));
            //                sb.AppendLine(string.Format(" or 次類別 like '%' + @實驗步驟 + '%' "));
            //                sb.AppendLine(string.Format(" or 子類別 like '%' + @實驗步驟 + '%' )"));
            //            }
            //            else if (ddl欄位內容1.SelectedValue == "實驗編號")
            //            {
            //                sb.AppendLine(string.Format(" and {0} like '%' + @實驗步驟 + '%' ", ddl欄位內容1.SelectedValue));
            //            }

            //            sqlComm.Parameters.Add("@實驗步驟", SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(txt欄位內容資料1.Text);
            //            sqlCommCount.Parameters.Add("@實驗步驟", SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(txt欄位內容資料1.Text);
            //        }
            //        else
            //        {
            //            sb.AppendLine(" and 實驗步驟 like '%' + @實驗步驟 + '%' ");
            //            sqlComm.Parameters.Add("@實驗步驟", SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(txt欄位內容資料1.Text);
            //            sqlCommCount.Parameters.Add("@實驗步驟", SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(txt欄位內容資料1.Text);
            //        }
            //    }
            //    else
            //    {

            //        string getval = string.Empty;
            //        if (d.TryGetValue(ddl欄位內容1.SelectedValue, out getval))
            //        {
            //            mjf = 欄位內多JSON陣列對應搜尋(ddl欄位內容1.SelectedValue, txt欄位內容資料1.Text, ddlValRange1.SelectedValue, getval, ref sb);
            //        }
            //        else
            //        {
            //            多欄位對應搜尋(ddl欄位內容1.SelectedValue, txt欄位內容資料1.Text, ddlValRange1.SelectedValue, ref sb, ref sqlComm, ref sqlCommCount);
            //        }
            //        //sb.AppendLine(" and 測試分析結果 like '%' + @測試分析結果 + '%' ");
            //        //sqlComm.Parameters.Add("@測試分析結果", SqlDbType.NVarChar).Value = DescData;
            //        //sqlCommCount.Parameters.Add("@測試分析結果", SqlDbType.NVarChar).Value = DescData;
            //    }
            //}

            List<JSONFLOAT> mjflst = new List<JSONFLOAT>();
            DropDownList[] ddllst = { ddl欄位內容1, ddl欄位內容2, ddl欄位內容3, ddl欄位內容4, ddl欄位內容5 };
            DropDownList[] ddlrangelst = { ddlValRange1, ddlValRange2, ddlValRange3, ddlValRange4, ddlValRange5 };
            TextBox[] txtlst = { txt欄位內容資料1, txt欄位內容資料2, txt欄位內容資料3, txt欄位內容資料4, txt欄位內容資料5 };
            string[] dbplist = { "c1", "c2", "c3", "c4", "c5" };
            for (int i = 0; i < 5; i++)
            {
                if (txtlst[i].Text != "")
                {
                    JSONFLOAT mja = new JSONFLOAT();
                    mja = GetColContentSql(ddllst[i], ddlrangelst[i], txtlst[i].Text, dbplist[i], ref sb, ref sqlComm, ref sqlCommCount);
                    mjflst.Add(mja);
                }
            }

            #endregion
            //JSONFLOAT mjf = new JSONFLOAT();
            //mjf = mjflst[0];
            //sqlCount = sqlCount.Replace("@CROSSAPPLYDB", mjf.欄位APPLY).Replace("@COL_CASE", mjf.欄位WHERE);
            //sql = sql.Replace("@CROSSAPPLYDB", mjf.欄位APPLY).Replace("@COL_CASE", mjf.欄位WHERE);

            sqlCount = sqlCount.Replace("@CROSSAPPLYDB", string.Join("\n", mjflst.Select(x => x.欄位APPLY))).Replace("@COL_CASE", string.Join("\n", mjflst.Select(x => x.欄位WHERE)));
            sql = sql.Replace("@CROSSAPPLYDB", string.Join("\n", mjflst.Select(x => x.欄位APPLY))).Replace("@COL_CASE", string.Join("\n", mjflst.Select(x => x.欄位WHERE)));

            this.hidVirtualItemCount.Value = "0";

            sqlCondition = sb.ToString();
            sqlCommCount.CommandText = string.Format("{0}{1}", sqlCount, sqlCondition);
            sqlCommCount.Connection = sqlConn;
            sqlCommCount.CommandTimeout = 1200;
            SqlDataAdapter daCount = new SqlDataAdapter(sqlCommCount);
            using (DataTable dtCount = new DataTable())
            {
                daCount.Fill(dtCount);
                this.hidVirtualItemCount.Value = dtCount.Rows[0]["總數"].ToString();
                sqlCommCount.Connection.Close();
            }

            string strQuery = string.Format(@"
                                        SELECT * FROM (
                                        {0}{1}
                                        ) a WHERE ROWNO > @Startno AND  ROWNO < @Endno
                                        ", sql, sqlCondition);

            using (SqlConnection conn = new SqlConnection(sConnectionString))
            {
                int StartIndex = pIndex * pSize;
                int EndIndex = ((pIndex + 1) * pSize) + 1;
                sqlComm.Parameters.Add("@Startno", SqlDbType.Int).Value = StartIndex;
                sqlComm.Parameters.Add("@Endno", SqlDbType.Int).Value = EndIndex;

                sqlComm.CommandText = strQuery;
                sqlComm.Connection = conn;
                sqlComm.CommandTimeout = 1200;

                SqlDataAdapter da = new SqlDataAdapter(sqlComm);
                DataSet ds = new DataSet();
                da.Fill(ds);
                da.Dispose();
                conn.Close();
                return ds;
            }
        }
        catch (Exception ex)
        {
            //LogHelper.ErrorLog(ex.Source, ex.Message);
            return null;
        }
    }


    private JSONFLOAT GetColContentSql(DropDownList ddl, DropDownList ddlRange, string searchData, string dbpredix, ref StringBuilder sb, ref SqlCommand sqlComm, ref SqlCommand sqlCommCount)
    {
        JSONFLOAT mjf = new JSONFLOAT();
        Dictionary<string, string> d = GetDic();
        if (ddl.SelectedItem != null && ddl.SelectedItem.Value != "" && !string.IsNullOrWhiteSpace(searchData))
        {
            //string DescData = string.Format("\"{0}\":\"{1}\"", ddl欄位內容.SelectedItem.Value, txt欄位內容資料.Text);//準確搜尋
            string DescData = string.Format("\"{0}\":\"{1}", ddl.SelectedItem.Value, searchData);//欄位:值 like 搜尋
            if (ddl.SelectedIndex <= 4)
            {
                if (ddl.SelectedValue == "主類別" || ddl.SelectedValue == "實驗編號")//現有畫面已有的欄位
                {
                    if (ddl.SelectedValue == "主類別")
                    {
                        sb.AppendLine(string.Format(" and ( {0} like '%' + @實驗步驟{1} + '%' ", ddl.SelectedValue, dbpredix));
                        sb.AppendLine(string.Format(" or 次類別 like '%' + @實驗步驟{0} + '%' ", dbpredix));
                        sb.AppendLine(string.Format(" or 子類別 like '%' + @實驗步驟{0} + '%' )", dbpredix));
                    }
                    else if (ddl.SelectedValue == "實驗編號")
                    {
                        sb.AppendLine(string.Format(" and ({0} like '%' + @實驗步驟{1} + '%' ) ", ddl.SelectedValue, dbpredix));
                    }

                    sqlComm.Parameters.Add(string.Format("@實驗步驟{0}", dbpredix), SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(searchData);
                    sqlCommCount.Parameters.Add(string.Format("@實驗步驟{0}", dbpredix), SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(searchData);
                }
                else
                {
                    sb.AppendLine(string.Format(" and 實驗步驟 like '%' + @實驗步驟{0} + '%' ", dbpredix));
                    sqlComm.Parameters.Add(string.Format("@實驗步驟{0}", dbpredix), SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(searchData);
                    sqlCommCount.Parameters.Add(string.Format("@實驗步驟{0}", dbpredix), SqlDbType.NVarChar).Value = HttpUtility.HtmlEncode(searchData);
                }
            }
            else
            {
                string getval = string.Empty;
                if (d.TryGetValue(ddl.SelectedValue, out getval))
                {
                    mjf = 欄位內多JSON陣列對應搜尋(ddl.SelectedValue, searchData, ddlRange.SelectedValue, getval, dbpredix, ref sb);
                }
                else
                {
                    多欄位對應搜尋(ddl.SelectedValue, searchData, ddlRange.SelectedValue, ref sb, ref sqlComm, ref sqlCommCount);
                }
            }
        }
        return mjf;
    }


    //具有JSON項目的欄位與後面欄位，方便SQL取得對應字串
    private Dictionary<string, string> GetDic()
    {
        //string[] jsoncol = { "抗張強度", "抗撕裂強度", "抗壓強度", "抗彎曲強度", "壓縮回彈率Recovery"
        //                    , "剪切接著強度", "剝離接著強度", "接著測試","百格接著測試","導熱率","熱變形溫度HDT_測試日期"
        //            ,"球壓測試","介電強度DS","絕緣阻抗","D495電弧阻抗_測試日期","介電常數與逸散因子","UL耐燃測試V_測試日期"
        //            };

        //第一欄位為ddl欄位內容對應，後續如果搜尋JSON判斷><或整串判斷再針對不同CLASS來未來處理初始字串
        Dictionary<string, string> d = new Dictionary<string, string>();
        d.Add("黏度Viscosity", "混合比例EH_MixRatio");
        d.Add("固化行程", "硬化時間HardenTime");
        d.Add("硬度Hardness", "折射率RI");

        d.Add("吸水率", "抗張強度");
        d.Add("抗張強度", "抗撕裂強度");//找[抗張強度]，設定[抗張強度]到[抗撕裂強度]資料,內容取搜尋
        d.Add("抗撕裂強度", "抗壓強度");
        d.Add("抗壓強度", "抗彎曲強度");
        d.Add("抗彎曲強度", "壓縮回彈率Recovery");

        d.Add("剪切接著強度", "剝離接著強度");
        d.Add("剝離接著強度", "接著測試");
        d.Add("接著測試", "百格接著測試");
        d.Add("百格接著測試", "導熱率");
        d.Add("導熱率", "熱變形溫度HDT_測試日期");

        d.Add("球壓測試", "介電強度DS");
        d.Add("絕緣阻抗", "D495電弧阻抗_測試日期");
        d.Add("介電常數與逸散因子", "UL耐燃測試V_測試日期");
        d.Add("耐化性", "耐化性_測試結果");
        d.Add("IP", "IP_測試結果");


        return d;
    }


    private string 多欄位對應搜尋(string 欄位內容, string 輸入資料, string logic_type, ref StringBuilder sb, ref SqlCommand sql, ref SqlCommand sqlcount)
    {
        string sbdata = string.Empty;
        List<string> mixradioary = new List<string>();
        switch (欄位內容)//副欄位欄位一起搜尋
        {
            case "混合比例MixRatio":
                mixradioary = new List<string> { "混合比例EH_MixRatio", "混合比例EUHU_MixRatio", "混合比例AB_MixRatio", "混合比例ABC_MixRatio" };
                break;
            //case "硬度Hardness":
            //    mixradioary = new List<string> { "硬度Shore", "硬度Pensil" };
            //    break;
            //case "吸水率WA":
            //    mixradioary = new List<string> { "吸水率Testmothod", "吸水率WA" };
            //    break;
            case "壓縮回彈率":
                mixradioary = new List<string> { "壓縮回彈率Recovery", "壓縮回彈率_施力Load", "壓縮回彈率_測試溫度Tempeature", "壓縮回彈率_測試時間Time" };
                break;
            case "DMA":
                mixradioary = new List<string> { "DMA_測試日期", "DMA_玻璃轉化溫度", "DMA_熔點", "DMA_結晶點", "DMA_楊氏模量", "DMA_楊氏模量單位", "DMA_測試結果" };
                break;
            case "TGA":
                mixradioary = new List<string> { "TGA_測試日期", "TGA_測試溫度起", "TGA_測試溫度迄", "TGA_升溫速度", "TGA_熱重損失", "TGA_結果" };
                break;
            case "D495電弧阻抗":
                mixradioary = new List<string> { "D495電弧阻抗_測試日期", "D495電弧阻抗_導電通路時間", "D495電弧阻抗_等級Class" };
                break;
            case "UL耐燃測試V":
                mixradioary = new List<string> { "UL耐燃測試V_測試日期", "UL耐燃測試V_測試厚度", "UL耐燃測試V_第一次燃燒秒數", "UL耐燃測試V_第二次燃燒秒數", "UL耐燃測試V_耐燃等級" };
                break;
            case "UL耐燃測試HB":
                mixradioary = new List<string> { "UL耐燃測試HB_測試日期", "UL耐燃測試HB_測試厚度", "UL耐燃測試HB_燃燒速率", "UL耐燃測試HB_HB等級" };
                break;
            case "HWI":
                mixradioary = new List<string> { "HWI_測試日期", "HWI_測試厚度", "HWI_燃燒秒數", "HWI_等級" };
                break;
            case "HAI":
                mixradioary = new List<string> { "HAI_測試日期", "HAI_測試厚度", "HAI_測試數量", "HAI_等級" };
                break;
            case "HVTR":
                mixradioary = new List<string> { "HVTR_測試日期", "HVTR_測試厚度", "HVTR_測試速率", "HVTR_等級" };
                break;
            case "CTI":
                mixradioary = new List<string> { "CTI_測試日期", "CTI_測試厚度", "CTI_燃燒電壓", "CTI_等級" };
                break;
            case "灼熱絲測試":
                mixradioary = new List<string> { "灼熱絲測試_測試日期", "灼熱絲測試_測試厚度", "灼熱絲測試_GWFI起燃溫度", "灼熱絲測試_GWIT起燃溫度", "灼熱絲測試_GWT起燃溫度" };
                break;
            case "高溫高濕":
                mixradioary = new List<string> { "高溫高濕HTHH", "高溫高濕HTHH_RH", "高溫高濕HTHH結果", "高溫高濕HTHH_測試時間Time", "高溫高濕HTHH_測試日期" };
                break;
            case "冷熱衝擊":
                mixradioary = new List<string> { "冷熱衝擊TS", "冷熱衝擊TS結果", "冷熱衝擊TS_測試循環次數Cycle", "冷熱衝擊TS_測試日期" };
                break;
            case "高溫測試":
                mixradioary = new List<string> { "高溫測試_測試日期", "高溫測試_Temp", "高溫測試_Time", "高溫測試_測試結果" };
                break;
            case "低溫測試":
                mixradioary = new List<string> { "低溫測試_測試日期", "低溫測試_Temp", "低溫測試_Time", "低溫測試_測試結果" };
                break;
            case "加嚴高濕測試":
                mixradioary = new List<string> { "加嚴高濕測試_測試日期", "加嚴高濕測試_HighTemp", "加嚴高濕測試_LowTemp", "加嚴高濕測試_RH", "加嚴高濕測試_Time", "加嚴高濕測試_測試結果" };
                break;
            case "耐黃變測試Yellowing":
                mixradioary = new List<string> { "耐黃變測試Yellowing", "耐黃變_測試日期", "耐黃變_測試溫度", "耐黃變_曝曬時間", "耐黃變_色差級數起", "耐黃變_色差級數迄", "耐黃變_測試結果" };
                break;
            case "UV測試":
                mixradioary = new List<string> { "UV測試_測試日期", "UV測試_UV燈源", "UV測試_測試溫度", "UV測試_測試濕度", "UV測試_測試能量", "UV測試_曝光時間", "UV測試_不曝光時間", "UV測試_循環次數", "UV測試_測試結果" };
                break;
            case "耐鹽水測試":
                mixradioary = new List<string> { "耐鹽水測試SaltWater", "耐鹽水測試Option", "耐鹽水測試SaltTemp", "耐鹽水測試SaltTime", "耐鹽水測試SaltWaterResults", "耐鹽水測試SaltWater_測試日期" };
                break;
            default:
                mixradioary = new List<string> { 欄位內容 };
                break;
        }

        sb.AppendLine(GetItemSql(mixradioary, 輸入資料, logic_type));


        return "";
    }

    //處理JSON最外層，單一項
    private string GetItemSql(List<string> items, string SearchVal, string logic_type)
    {
        string sbdata = string.Empty;
        List<string> sqlpatch = new List<string>();
        //多相關欄位項目查詢-SQL測試過空白改為FLOAT也可以轉，如果欄位為空也可以轉只是變空白-可能CONVERT將空白變成0,所以允許
        //數值比較就不會出錯,所以除了LIKE用字串有加入'',其他<>-部分，直接用數值計算轉(需加入不取空白條件)
        foreach (string sradio in items)
        {
            string SqlNotEmpty = string.Format("ltrim(JSON_VALUE(測試分析結果, '$.\"{0}\"')) !='' ", sradio);
            if (logic_type == "Like")
            {
                sqlpatch.Add(string.Format(" ltrim(JSON_VALUE(測試分析結果, '$.\"{0}\"')) {1} '%{2}%' and {3} ", sradio, logic_type, SearchVal, SqlNotEmpty));
            }
            else
            {
                sqlpatch.Add(string.Format(" CONVERT(FLOAT,ltrim(JSON_VALUE(測試分析結果, '$.\"{0}\"'))) {1} {2} and {3} ", sradio, logic_type, SearchVal, SqlNotEmpty));
            }
            //string Desc = string.Format("\"{0}\":\"%{1}", sradio, SearchVal);//欄位:值 like 搜尋
        }
        sbdata = string.Format(" and ({0}) ", string.Join(" or ", sqlpatch));

        //OLD TYPE
        //List<string> sqlpatch = new List<string>();
        //foreach (string sradio in items)
        //{
        //    string Desc = string.Format("\"{0}\":\"%{1}", sradio, SearchVal);//欄位:值 like 搜尋 
        //    sqlpatch.Add(string.Format(" 測試分析結果 like '%{0}%' ", Desc));
        //}
        //sbdata = string.Format(" and ({0}) ", string.Join(" or ", sqlpatch));

        return sbdata;
    }
    public class JSONFLOAT
    {
        public string 欄位APPLY { get; set; }
        public string 欄位WHERE { get; set; }
    }

    private JSONFLOAT 欄位內多JSON陣列對應搜尋(string 欄位內容, string 輸入資料, string logic_type, string 欄位下個內容, string dbpredix, ref StringBuilder sb)
    {
        JSONFLOAT jf = new JSONFLOAT();
        string content = string.Empty;
        if (logic_type.ToUpper() == "LIKE" || logic_type.ToUpper() == "=")//字串可透過快速處理
        {
            string sbdata = string.Empty;
            string DescData = string.Format("%\"{0}\":%{1}%", 欄位內容, 輸入資料);//欄位:值 like 搜尋
            sb.AppendLine(string.Format(" and dbo.fn_GetJsonStr(主鍵,'{0}','{1}') like '{2}' ", 欄位內容, 欄位下個內容, DescData));
        }
        else
        {
            //判斷輸入資料為string or float，string 可用 like =,float 只能用大小於
            //選LIKE或=，皆列出全部欄位處理,FLOAT只列出數值來對應
            float f = 0;
            bool Checkfloat = float.TryParse(輸入資料, out f);
            if (Checkfloat)
            {
                switch (欄位內容)//取得輸入欄位對應的多項CLASS欄位
                {
                    case "黏度Viscosity":
                        黏度欄位FLOAT objCol01 = new 黏度欄位FLOAT();
                        jf = GetColStr(objCol01, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "固化行程":
                        固化行程欄位FLOAT objCol02 = new 固化行程欄位FLOAT();
                        jf = GetColStr(objCol02, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "硬度Hardness":
                        硬度欄位FLOAT objCol03 = new 硬度欄位FLOAT();
                        jf = GetColStr(objCol03, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "吸水率":
                        吸水率欄位FLOAT objCol04 = new 吸水率欄位FLOAT();
                        jf = GetColStr(objCol04, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "抗張強度":
                        抗張強度欄位FLOAT objCol05 = new 抗張強度欄位FLOAT();
                        jf = GetColStr(objCol05, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "抗撕裂強度":
                        抗撕裂強度欄位FLOAT objCol06 = new 抗撕裂強度欄位FLOAT();
                        jf = GetColStr(objCol06, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "抗壓強度":
                        抗壓強度欄位FLOAT objCol07 = new 抗壓強度欄位FLOAT();
                        jf = GetColStr(objCol07, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "抗彎曲強度":
                        抗彎曲強度欄位FLOAT objCol08 = new 抗彎曲強度欄位FLOAT();
                        jf = GetColStr(objCol08, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "剪切接著強度":
                        剪切接著強度欄位FLOAT objCol09 = new 剪切接著強度欄位FLOAT();
                        jf = GetColStr(objCol09, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "剝離接著強度":
                        剝離接著強度欄位FLOAT objCol10 = new 剝離接著強度欄位FLOAT();
                        jf = GetColStr(objCol10, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "接著測試":
                        jf = new JSONFLOAT();
                        break;
                    case "百格接著測試":
                        百格接著測試欄位FLOAT objCol11 = new 百格接著測試欄位FLOAT();
                        jf = GetColStr(objCol11, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "導熱率":
                        導熱率欄位FLOAT objCol12 = new 導熱率欄位FLOAT();
                        jf = GetColStr(objCol12, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "球壓測試":
                        球壓測試欄位FLOAT objCol13 = new 球壓測試欄位FLOAT();
                        jf = GetColStr(objCol13, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "絕緣阻抗":
                        絕緣阻抗欄位FLOAT objCol14 = new 絕緣阻抗欄位FLOAT();
                        jf = GetColStr(objCol14, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "介電常數與逸散因子":
                        介電常數與逸散因子欄位FLOAT objCol15 = new 介電常數與逸散因子欄位FLOAT();
                        jf = GetColStr(objCol15, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "耐化性":
                        耐化性欄位FLOAT objCol16 = new 耐化性欄位FLOAT();
                        jf = GetColStr(objCol16, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;
                    case "IP":
                        IP欄位FLOAT objCol17 = new IP欄位FLOAT();
                        jf = GetColStr(objCol17, 欄位內容, 輸入資料, logic_type, dbpredix);
                        break;

                }

            }
            //如果 < >，輸入非數值，不處理
        }



        //ResultData rd = new ResultData();
        //System.Reflection.PropertyInfo[] pl = rd.GetType().GetProperties();
        //var alist = pl.Where(x => x.Name == 欄位內容).FirstOrDefault();
        //List<string> JsonColLst = new List<string>();
        //if (alist == null) { return ""; }
        //硬度欄位 t = new 硬度欄位();
        ////string GetData = List01.GetStr(rd.硬度Hardness);
        //System.Reflection.PropertyInfo[] data_pinfo = t.GetType().GetProperties();
        //foreach (PropertyInfo d in data_pinfo.Where(x => x.PropertyType.Name == "String"))
        //{
        //    //content += string.Format("<tr>");
        //    //content += string.Format("<td>{0}</td>", d.Name);
        //    //content += string.Format("<td>{0}</td>", (string)d.GetValue(mydata));
        //    //content += string.Format("</tr>");
        //    JsonColLst.Add(string.Format("{0} NVARCHAR(100) '$.\"{0}\"'", d.Name));

        //}
        //string dd = string.Join(",", JsonColLst);


        return jf;
    }

    #endregion

    public JSONFLOAT GetColStr<T>(T ObjectType, string SearchCol, string SearchData, string logic_type, string dbprdix = "c1")
    {
        JSONFLOAT jf_T = new JSONFLOAT();
        List<string> JsonColLst = new List<string>();
        List<string> WhereColLst = new List<string>();
        string content = string.Empty;
        string content1 = string.Empty;
        content += string.Format("CROSS APPLY  OPENJSON(測試分析結果, '$.\"{0}\"') WITH (  ", SearchCol);
        if (dbprdix == "c1")
        {
            content1 += string.Format(" Where  1=1 ");
        }
        T mydata = ObjectType;
        System.Reflection.PropertyInfo[] data_pinfo = mydata.GetType().GetProperties();
        foreach (PropertyInfo d in data_pinfo.Where(x => x.PropertyType.Name == "String"))
        {
            JsonColLst.Add(string.Format("{0} NVARCHAR(100) '$.\"{0}\"'", d.Name));
            WhereColLst.Add(string.Format(" ISNUMERIC({0}.{1}) <> 0 and Convert(FLOAT,{0}.{1}) {2} {3} ", dbprdix, d.Name, logic_type, SearchData));
        }
        content += string.Join(",", JsonColLst);
        content += string.Format(") {0}", dbprdix);

        content1 += string.Format(" AND ({0}) ", string.Join("or", WhereColLst));

        jf_T.欄位APPLY = content;
        jf_T.欄位WHERE = content1;
        return jf_T;
    }


    public Dictionary<string, string> C_to_E()
    {
        Dictionary<string, string> d = new Dictionary<string, string>();
        d.Add("外觀Appearance", "Appearance");
        d.Add("黏度Viscosity", "Viscosity");
        d.Add("混合比例EH_MixRatio", "MixRatio");
        d.Add("混合黏度Viscosity", "MixViscosity");
        d.Add("針入度Penetration", "Penetration");
        d.Add("比重Density", "Density");
        d.Add("混合比重MixDensity", "MixDensity");
        d.Add("操作時間PotLife", "PotLife");
        d.Add("結皮時間SkinTime", "SkinTime");
        d.Add("表乾時間薄TackFreeTime_Thin", "TackFreeTimeThin");
        d.Add("表乾時間厚TackFreeTime_Thick", "TackFreeTimeThick");
        d.Add("揮發份VOC", "VOC");
        d.Add("擠出率Extrusion", "Extrusion");
        d.Add("離油測試Bleed", "Bleed");
        d.Add("油擴散OilDiffusion", "OilDiffusion");
        d.Add("滴落溫度DropPoint", "DropPoint");
        d.Add("固化行程", "Cure");
        d.Add("硬化時間HardenTime", "HardenTime");
        d.Add("固化時間CuredTime", "CuredTime");
        d.Add("固化外觀AppearanceColor", "CuredColor");
        d.Add("固化外觀AppearanceAppearance", "CuredAppearance");
        d.Add("固化外觀AppearanceDryness", "CuredDryness");
        d.Add("硬度Hardness", "Hardness");
        d.Add("折射率RI", "RI");
        d.Add("收縮率Shrinakge", "Shrinakge");
        d.Add("吸水率", "WA");
        d.Add("抗張強度", "Tensile");
        d.Add("抗撕裂強度", "Tear");
        d.Add("抗壓強度", "Compression");
        d.Add("抗彎曲強度", "Flexture");
        d.Add("壓縮回彈率", "Recovery");
        d.Add("剪切接著強度", "Lap shear");
        d.Add("剝離接著強度", "Peel");
        d.Add("接著測試", "Adhesive");
        d.Add("百格接著測試", "100cuts");
        d.Add("導熱率", "ThermalConductivity");
        d.Add("熱變形溫度HDT", "HDT");
        d.Add("反應熱DSC", "DSC");
        d.Add("玻璃轉化溫度DSCTg", "DSCTg");
        d.Add("玻璃轉化溫度TMATg", "TMATg");
        d.Add("線性熱膨脹係數CLTE1", "CLTE1");
        d.Add("線性熱膨脹係數CLTE2", "CLTE2");
        d.Add("耐衝擊測試IZOD", "IZOD");
        d.Add("球壓測試", "BPT");
        d.Add("介電強度DS", "D.S.");
        d.Add("體積阻抗VR", "V.R.");
        d.Add("DMA_測試結果", "DMA");
        d.Add("TGA_結果", "TGA");
        d.Add("表面阻抗SR", "SR");
        d.Add("絕緣阻抗", "InsulationResistance");
        d.Add("D495電弧阻抗", "D495");
        d.Add("介電常數與逸散因子", "DC&DF");
        d.Add("UL耐燃測試V", "UL-V");
        d.Add("UL耐燃測試HB", "UL-HB");
        d.Add("HWI_測試厚度", "HWI");
        d.Add("HAI_測試厚度", "HAI");
        d.Add("HVTR_測試厚度", "HVTR");
        d.Add("CTI_測試厚度", "CTI");
        d.Add("灼熱絲測試_測試厚度", "GWBT");
        d.Add("高溫高濕HTHH結果", "HTHH");
        d.Add("冷熱衝擊TS結果", "T.S.");
        d.Add("高溫測試_測試結果", "HighTemp.");
        d.Add("低溫測試_測試結果", "LowTemp.");
        d.Add("加嚴高濕測試_測試結果", "SevereHumidity");
        d.Add("耐黃變測試Yellowing", "Yellowing");
        d.Add("UV測試_測試結果", "UVTest");
        d.Add("耐化性", "ChemicalResistance");
        d.Add("IP", "IP");
        d.Add("耐鹽水測試SaltWaterResults", "SaltWater");
        d.Add("遠紅外線分析IR", "IR");
        d.Add("液相層析儀HPLC", "HPLC");
        d.Add("液相層析儀GPC", "GPC");

        return d;
    }

    private void MapXls2ColRow(ISheet sheet1, string XlsPosition, string data, ICellStyle celtype)
    {
        string pos = string.Empty;//E3
        if (XlsPosition.Length > 1)
        {
            byte[] ary = System.Text.Encoding.ASCII.GetBytes(XlsPosition.Substring(0, 1));
            int asciicode = Convert.ToInt32(ary[0]) - 64 - 1;//E
            int rownum = Convert.ToInt32(XlsPosition.Substring(1)) - 1;//3

            //IRow row0 = sheet1.GetRow(2); //row.Height = 17 * 20;
            //SetCellProp(row0, 4, 日期, cswp);//E3

            IRow row0 = sheet1.GetRow(rownum); //row.Height = 17 * 20;
            SetCellProp(row0, asciicode, data, celtype);//E4
        }

        //return pos;
    }

    private void btnReport_Click()
    {
        if (hidExportXLSId.Value == null || string.IsNullOrEmpty(hidExportXLSId.Value))
        {
            return;
        }

        List<RD測試分析結果紀錄表> reslist = new List<RD測試分析結果紀錄表>();
        List<ResultData> rdlist = new List<ResultData>();
        List<List<實驗區欄位>> expdayalist = new List<List<實驗區欄位>>();

        string[] list = hidExportXLSId.Value.Split(',');
        foreach (string a in list)
        {
            int oid = Convert.ToInt32(a);
            RD測試分析結果紀錄表 s分析結果data = RD測試分析結果紀錄表Controller.Get(oid);
            ResultData srd = null;
            if (s分析結果data != null)
            {
                srd = JsonConvert.DeserializeObject<ResultData>(s分析結果data.測試分析結果);
                reslist.Add(s分析結果data);
                rdlist.Add(srd);
            }

            RD製程實驗紀錄表 data = RD製程實驗紀錄表Controller.Get(s分析結果data.實驗記錄表主鍵 ?? 0);
            List<實驗區欄位> sdlist = new List<實驗區欄位>();
            if (data != null)
            {
                sdlist = JsonConvert.DeserializeObject<List<實驗區欄位>>(data.實驗步驟);
                expdayalist.Add(sdlist);
            }

            string 日期 = s分析結果data.日期.Value.ToString("yyyy/MM/dd");

        }

        string filepath = Server.MapPath(string.Format("export/TEMP_Report.xls"));
        FileStream file = new FileStream(filepath, FileMode.Open, FileAccess.Read);

        HSSFWorkbook hssfworkbook = new HSSFWorkbook(file);
        ISheet sheet1 = hssfworkbook.GetSheetAt(0);

        HSSFPalette palette = hssfworkbook.GetCustomPalette();




        IDataFormat format = hssfworkbook.CreateDataFormat();
        IFont font = hssfworkbook.CreateFont();
        font.FontHeightInPoints = 12;
        font.FontName = "新細明體";
        font.Color = new XSSFColor(System.Drawing.Color.FromArgb(65, 124, 153)).Indexed;



        ICellStyle cswp = hssfworkbook.CreateCellStyle(); //可換行(文字)
        cswp.DataFormat = format.GetFormat("@");
        cswp.Alignment = HorizontalAlignment.CENTER;
        cswp.VerticalAlignment = NPOI.SS.UserModel.VerticalAlignment.CENTER;
        cswp.WrapText = true; //儲存格換行
        cswp.BorderBottom = NPOI.SS.UserModel.BorderStyle.THIN;
        cswp.BorderLeft = NPOI.SS.UserModel.BorderStyle.THIN;
        cswp.BorderRight = NPOI.SS.UserModel.BorderStyle.THIN;
        cswp.BorderTop = NPOI.SS.UserModel.BorderStyle.THIN;
        cswp.SetFont(font);

        ICellStyle cs = hssfworkbook.CreateCellStyle(); //可換行(文字)
        cs.DataFormat = format.GetFormat("@");
        cs.Alignment = HorizontalAlignment.CENTER;
        cs.VerticalAlignment = NPOI.SS.UserModel.VerticalAlignment.CENTER;
        cs.BorderBottom = NPOI.SS.UserModel.BorderStyle.THIN;
        cs.BorderLeft = NPOI.SS.UserModel.BorderStyle.THIN;
        cs.BorderRight = NPOI.SS.UserModel.BorderStyle.THIN;
        cs.BorderTop = NPOI.SS.UserModel.BorderStyle.THIN;
        cs.SetFont(font);

        //ICellStyle cs = hssfworkbook.CreateCellStyle(); //(文字)
        //cs.Alignment = HorizontalAlignment.LEFT;
        //cs.VerticalAlignment = NPOI.SS.UserModel.VerticalAlignment.CENTER;
        //cs.SetFont(font);

        //ICellStyle csint = hssfworkbook.CreateCellStyle(); //( number)
        //csint.Alignment = HorizontalAlignment.RIGHT;
        //csint.SetFont(font);
        try
        {
            ASCIIEncoding ascii = new ASCIIEncoding();
            string colidx = "D";
            //Byte[] bytes = ascii.GetBytes(original);
            byte[] ary = System.Text.Encoding.ASCII.GetBytes(colidx.Substring(0, 1));
            int asciicode = Convert.ToInt32(ary[0]);//E

            //IRow row0 = sheet1.GetRow(0); //row.Height = 17 * 20;
            //row0.ZeroHeight = true;

            //HideColumn(sheet1, 1);
            //HideRow(sheet1, 1);
            //List<string> dd = new List<string>();

            for (int idx = 0; idx < rdlist.Count; idx++, asciicode += 2)
            {
                //string aaaa = Char.ConvertFromUtf32(asciicode);
                //dd.Add(aaaa);
                RD測試分析結果紀錄表 分析結果data = reslist[idx];
                List<實驗區欄位> dlist = expdayalist[idx];
                ResultData rd = rdlist[idx];

                //var test = rdlist.ToList().Where(x => x.UncuredClarity == "").Count();
                //if (test == rdlist.Count)
                //{
                //    sheet1.SetColumnHidden(32, true);
                //}

                RD_Process(分析結果data, dlist, sheet1, cswp, asciicode);
                Physical_Process(rd, hssfworkbook, sheet1, cswp, asciicode);
                Cure_Process(rd, hssfworkbook, sheet1, cswp, asciicode);

                Mechanical_Process(rd, sheet1, cswp, asciicode);
                Electronic_Process(rd, sheet1, cswp, asciicode);
                Thermal_Process(rd, sheet1, cswp, asciicode);

                Durability_Process(rd, sheet1, cswp, asciicode);
                UL_Process(rd, sheet1, cswp, asciicode);
                Comment_Process(分析結果data, sheet1, cswp, asciicode);
            }

            //剩下col隱藏
            int startcol = rdlist.Count * 2 + 3;
            for (int j = startcol; j < 23; j++)
            {
                sheet1.SetColumnHidden(j, true);
            }

            List<string> CellData = new List<string>();
            //判斷[原料與製程]
            for (int j = 4; j < 25; j++)
            {
                CellData.Clear();
                int colstart = 3;
                IRow row0 = sheet1.GetRow(j); //row.Height = 17 * 20;
                List<ICell> aa = row0.Cells;
                if (aa.Count > 0)
                {
                    for (int idx = 0; idx < rdlist.Count; idx++, colstart += 1)
                    {
                        CellData.Add(aa[colstart].StringCellValue.ToString().Trim());
                    }
                    var NotEmptyCount = CellData.Where(x => !string.IsNullOrEmpty(x)).Count();
                    if (NotEmptyCount == 0)
                    {
                        HideRow(sheet1, j);
                    }
                }
            }

            CellData.Clear();
            //List<string> dd = new List<string>();
            //判斷XLS內，如果全部0，ROW隱藏
            for (int j = 26; j < 176; j++)
            {
                CellData.Clear();
                int colstart = 3;
                IRow row0 = sheet1.GetRow(j); //row.Height = 17 * 20;
                List<ICell> aa = row0.Cells;
                if (aa.Count > 0)
                {
                    //if (j == 90)
                    //{
                    //    string a = string.Empty;
                    //}

                    for (int idx = 0; idx < rdlist.Count; idx++, colstart += 2)
                    {
                        //string aaaa = Char.ConvertFromUtf32(asciicode);
                        //dd.Add(aa.Count().ToString());
                        CellData.Add(aa[colstart].StringCellValue.ToString().Trim());
                    }
                    //type1:透過distinct整ROW相同將濾除，風險是如果相同資料也會濾除
                    //var NotEmptyCount = CellData.Where(x => !string.IsNullOrEmpty(x)).Distinct().Count();
                    //if (NotEmptyCount < 2)
                    //{
                    //    HideRow(sheet1, j);
                    //}

                    var NotEmptyCount = CellData.Where(x => !string.IsNullOrEmpty(x)).Count();
                    if (NotEmptyCount == 0)
                    {
                        HideRow(sheet1, j);
                    }
                }
            }

            //System.Drawing.Bitmap img = GeneraCode128("#669966");
            //addImageToXlsItem(hssfworkbook, sheet1, img, 4, 30);

            //MapXls2ColRow(sheet1, "Y1", string.Join(",", dd), cswp);

            MemoryStream ms = new MemoryStream();
            hssfworkbook.Write(ms);
            string filenames = DateTime.Now.ToString("yyyyMMddHHmmss");
            Response.AddHeader("Content-Disposition", "attachment; filename=" + filenames + ".xls");
            Response.BinaryWrite(ms.ToArray());
            hssfworkbook = null;
            ms.Close();
            ms.Dispose();
            //-------------------------------
        }
        catch (Exception ex)
        {
            Log_Error_Controller.Log_Add("btnReport_Click", ex.Message, (ex.InnerException != null ? ex.InnerException.ToString() : "") + "||" + ex.StackTrace, "報表匯出[btnReport_Click]錯誤", null);
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert(" + ex.ToString() + "\r\n" + "報表產生錯誤" + ")", true);
            Response.Write("<b>Error Message----  </b>" + ex.ToString() + "<hr />");
            Response.Write("<b>Error Message----  </b> 報表產生錯誤  <hr />");
        }
        finally
        {
        }
    }
    public void HideCol(ISheet _sheet, int Colnum, bool isHide = true)
    {
        ICellStyle Cel0 = _sheet.GetColumnStyle(Colnum); //row.Height = 17 * 20;
        Cel0.IsHidden = true;
        //if (isHide)
        //{
        //    row0.ZeroHeight = isHide;
        //}

    }

    public void HideRow(ISheet _sheet, int rownum, bool isHide = true)
    {
        IRow row0 = _sheet.GetRow(rownum); //row.Height = 17 * 20;
        if (isHide)
        {
            row0.ZeroHeight = isHide;
        }
        //else//如果不想隱藏
        //{
        //    row0.Height = 17 * 20;
        //    row0.ZeroHeight = isHide;
        //}
    }
    private void RD_Process(RD測試分析結果紀錄表 分析結果data, List<實驗區欄位> dlist, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);
        MapXls2ColRow(sheet1, stPosition + "1", 分析結果data.日期.Value.ToString("yyyy/MM/dd"), cswp);
        MapXls2ColRow(sheet1, stPosition + "2", 分析結果data.產品編號, cswp);
        MapXls2ColRow(sheet1, stPosition + "3", 分析結果data.配方編號, cswp);

        int rdStartRow = 5;
        for (int i = 0; i < dlist.Count; i++)
        {
            string dldata = string.Empty;
            if (dlist[i].比例 != "")
            {
                MapXls2ColRow(sheet1, string.Format("{0}{1}", stPosition, rdStartRow + i), dlist[i].原料名稱, cswp);
                MapXls2ColRow(sheet1, string.Format("{0}{1}", stSumPosition, rdStartRow + i), dlist[i].比例, cswp);
            }
            else
            {
                dldata = string.Format("{0}", dlist[i].內容資料);
                MapXls2ColRow(sheet1, string.Format("{0}{1}", stPosition, rdStartRow + i), dldata, cswp);
            }
        }

        //sum radio
        Double radionum = dlist.Where(x => x.比例 != "").Sum(x => Convert.ToDouble(x.比例));
        MapXls2ColRow(sheet1, stSumPosition + "26", radionum.ToString(), cswp);

    }

    private bool IsValidHexColor(string hexCode)
    {
        // Matches # followed by 6 hex characters (0-9, a-f, A-F)
        return Regex.IsMatch(hexCode, "^#[0-9a-fA-F]{6}$");
    }
    private void Physical_Process(ResultData rd, HSSFWorkbook hssfworkbook, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        //string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);

        int idx = 27;
        MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), rd.溫度RT, cswp);
        MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), rd.濕度RH, cswp);
        MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), rd.外觀Appearance, cswp);
        MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), rd.UncuredClarity, cswp);

        ICellStyle cs = hssfworkbook.CreateCellStyle(); //可換行(文字)
        cs.CloneStyleFrom(cswp);
        cs.Alignment = HorizontalAlignment.LEFT;
        MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), rd.顏色Color, cs);

        if (!string.IsNullOrEmpty(rd.顏色Color) && rd.顏色Color.Length == 7 && IsValidHexColor(rd.顏色Color))
        {
            string hexString = rd.顏色Color;
            byte r = byte.Parse(hexString.Substring(1, 2), NumberStyles.HexNumber);
            byte g = byte.Parse(hexString.Substring(3, 2), NumberStyles.HexNumber);
            byte b = byte.Parse(hexString.Substring(5, 2), NumberStyles.HexNumber);

            System.Drawing.Bitmap img = GenColorImg(rd.顏色Color);
            int imgstart = stAsciiCode - 64;
            addImageToXlsItem(hssfworkbook, sheet1, img, imgstart, 30);
        }

        if (rd.黏度Viscosity != null)
        {
            List<黏度欄位> vv = rd.黏度Viscosity;
            List<string> vlist = new List<string>();
            foreach (黏度欄位 v in vv)
            {
                vlist.Add(string.Format("{0}cps/{1}rpm/{2}/{3}oC", v.黏度, v.轉速, v.轉子, v.溫度));
            }

            //E34
            MapXls2ColRow(sheet1, stPosition + (idx++).ToString(), string.Join("\n", vlist), cswp);
        }

        MapXls2ColRow(sheet1, stPosition + "33", rd.混合比例EH_MixRatio, cswp);
        MapXls2ColRow(sheet1, stPosition + "34", rd.混合比例EUHU_MixRatio, cswp);
        MapXls2ColRow(sheet1, stPosition + "35", rd.混合比例AB_MixRatio, cswp);
        MapXls2ColRow(sheet1, stPosition + "36", rd.混合比例ABC_MixRatio, cswp);

        MapXls2ColRow(sheet1, stPosition + "37", rd.混合黏度Viscosity.Replace("Viscosity:", ""), cswp);
        MapXls2ColRow(sheet1, stPosition + "38", rd.針入度Penetration, cswp);
        //------
        MapXls2ColRow(sheet1, stPosition + "39", rd.比重Density, cswp);
        MapXls2ColRow(sheet1, stPosition + "40", rd.混合比重MixDensity, cswp);
        MapXls2ColRow(sheet1, stPosition + "42", string.Format("{0}{1}", rd.操作時間PotLifehrs.ihrs(), rd.操作時間PotLife.imin()), cswp);

        MapXls2ColRow(sheet1, stPosition + "42", string.Format("{0}", rd.結皮時間SkinTime.imin()), cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "43", string.Format("{0}", rd.表乾時間薄TackFreeTime_Thin.imin()), cswp);
        MapXls2ColRow(sheet1, stPosition + "44", string.Format("{0}", rd.表乾時間厚TackFreeTime_Thick.imin()), cswp);
        //--------------------
        string VOC = rd.揮發份VOC;
        string txtVoc105C_2hrs = string.Empty;
        string txtVoc150C_3hrs = string.Empty;
        string txtVoc200C_3hrs = string.Empty;
        string txtVoc110C_2hrs = string.Empty;
        string txtVoc700C_24hrs = string.Empty;
        string txtVocOther_C = string.Empty;

        string txtVocOther_Percent = string.Empty;
        string txtVocOther_Time = string.Empty;

        string[] Voctb = { txtVoc105C_2hrs, txtVoc150C_3hrs, txtVoc200C_3hrs, txtVoc110C_2hrs, txtVoc700C_24hrs, txtVocOther_C };
        if (VOC != null && !string.IsNullOrWhiteSpace(VOC))
        {
            string[] voclist = VOC.Split(',');
            if (voclist.Length == 6)
            {
                for (int i = 0; i < 6; i++)
                {
                    string[] dataVoc = voclist[i].Replace("%", "").Split(':');
                    if (dataVoc.Length == 2)
                    {
                        if (i == (Voctb.Length - 1))
                        {
                            //111℃*22min:33%
                            string[] otherlist = dataVoc[0].Split('*');
                            txtVocOther_Percent = dataVoc[1];
                            txtVocOther_C = otherlist[0].Replace("(Others)", "").Replace("℃", "");
                            if (otherlist[1].Contains("min"))
                            {
                                txtVocOther_Time = otherlist[1].Replace("min", "");
                            }
                            else if (otherlist[1].Contains("hr"))
                            {
                                txtVocOther_Time = otherlist[1].Replace("hr", "");
                            }
                            else if (otherlist[1].Contains("days"))
                            {
                                txtVocOther_Time = otherlist[1].Replace("days", "");
                            }
                        }
                        else
                        {
                            Voctb[i] = dataVoc[1];
                        }
                    }
                }
            }
        }

        MapXls2ColRow(sheet1, stPosition + "45", txtVoc105C_2hrs, cswp);
        MapXls2ColRow(sheet1, stPosition + "46", txtVoc150C_3hrs, cswp);
        MapXls2ColRow(sheet1, stPosition + "47", txtVoc200C_3hrs, cswp);
        MapXls2ColRow(sheet1, stPosition + "48", txtVoc110C_2hrs, cswp);
        MapXls2ColRow(sheet1, stPosition + "49", txtVoc700C_24hrs, cswp);
        MapXls2ColRow(sheet1, stPosition + "50", string.Format("{0}{1}{2}", txtVocOther_C.itemp(), txtVocOther_Time.idays(), txtVocOther_Percent.iequal()), cswp);//150℃*3days = 1.59
        //--------------------
        string Extrusion = rd.擠出率Extrusion;
        string txtExtrusion_4Kg10sec = string.Empty;

        string txtExtrusion_6Kg60sec = string.Empty;
        string txtExtrusionOther_Kg = string.Empty;
        string txtExtrusionOther_Time = string.Empty;
        string txtExtrusionOther_Record = string.Empty;

        string[] Exttb = { txtExtrusion_4Kg10sec, txtExtrusion_6Kg60sec, txtExtrusionOther_Kg };
        if (!string.IsNullOrWhiteSpace(Extrusion))
        {
            string[] extlist = Extrusion.Split(',');
            if (extlist.Length == 3)
            {
                for (int i = 0; i < 3; i++)//4Kg*10sec:12g/sec,(Others)23Kg*11sec:55g/sec
                {
                    string[] dataext = extlist[i].Replace("g/sec", "").Split(':');
                    if (i == (Exttb.Length - 1))
                    {
                        string[] otherlist = dataext[0].Split('*');
                        txtExtrusionOther_Kg = otherlist[0].Replace("(Others)", "");
                        txtExtrusionOther_Time = otherlist[1];
                        txtExtrusionOther_Record = dataext[1];
                    }
                    else
                    {
                        Exttb[i] = dataext[1];
                    }
                }
            }
        }

        MapXls2ColRow(sheet1, stPosition + "51", txtExtrusion_4Kg10sec, cswp);
        MapXls2ColRow(sheet1, stPosition + "52", txtExtrusion_6Kg60sec, cswp);
        string kgtime = string.Format("{0}*{1}", txtExtrusionOther_Kg, txtExtrusionOther_Time);
        kgtime = kgtime == "Kg*sec" ? string.Empty : kgtime;
        MapXls2ColRow(sheet1, stPosition + "53", kgtime, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "54", rd.離油測試Bleed, cswp);
        //--------------------
        if (rd.油擴散OilDiffusion != null && rd.油擴散Days != null && rd.油擴散Time != null)
        {
            string[] 油擴散OilDiffusion = rd.油擴散OilDiffusion.Split(',');
            string[] 油擴散Days = rd.油擴散Days.Split(',');
            string[] 油擴散Time = rd.油擴散Time.Split(',');

            if (油擴散OilDiffusion.Length == 油擴散Days.Length && 油擴散Days.Length == 油擴散Time.Length && 油擴散OilDiffusion[0].Length > 0)
            {
                MapXls2ColRow(sheet1, stPosition + "55", string.Format("{0} mm / {1} day {2} hrs", 油擴散OilDiffusion[0], 油擴散Days[0], 油擴散Time[0]), cswp);//4.2mm / 2day 5hrs
                MapXls2ColRow(sheet1, stPosition + "56", string.Format("{0} mm / {1} day {2} hrs", 油擴散OilDiffusion[1], 油擴散Days[1], 油擴散Time[1]), cswp);//4.2mm / 2day 5hrs
                MapXls2ColRow(sheet1, stPosition + "57", string.Format("{0} mm / {1} day {2} hrs", 油擴散OilDiffusion[2], 油擴散Days[2], 油擴散Time[2]), cswp);//4.2mm / 2day 5hrs
            }
            MapXls2ColRow(sheet1, stPosition + "58", rd.滴落溫度DropPoint, cswp);
        }
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "59", string.Format("{0}{1}", rd.儲存性觀察Stability_觀察條件溫度.itemp(), rd.儲存性觀察Stability_觀察條件濕度.iRH()), cswp);
        MapXls2ColRow(sheet1, stPosition + "60", string.Format("{0}", rd.儲存性觀察Stability_觀察期間), cswp);
        MapXls2ColRow(sheet1, stPosition + "61", string.Format("{0}", rd.儲存性觀察Stability_分離Separation), cswp);
        MapXls2ColRow(sheet1, stPosition + "62", string.Format("{0}", rd.儲存性觀察Stability_分離Upperlayer), cswp);
        MapXls2ColRow(sheet1, stPosition + "63", string.Format("{0}", rd.儲存性觀察Stability_沉澱Precipitation), cswp);

        MapXls2ColRow(sheet1, stPosition + "64", string.Format("{0}", rd.儲存性觀察Stability_泡Bubbles), cswp);
        MapXls2ColRow(sheet1, stPosition + "65", string.Format("{0}", rd.儲存性觀察Stability_變色Colorchanged), cswp);
        MapXls2ColRow(sheet1, stPosition + "66", string.Format("{0}", rd.儲存性觀察Stability_其他Others), cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "67", string.Format("{0}", rd.折射率RI), cswp);
    }
    private void Cure_Process(ResultData rd, HSSFWorkbook hssfworkbook, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);

        if (rd.固化行程 != null)
        {
            List<固化行程欄位> 固化行程lst = rd.固化行程;
            List<string> Curelist = new List<string>();
            for (int i = 0; i < 固化行程lst.Count; i++)
            {
                Curelist.Add(string.Format("{0}℃ * {1}{2}", 固化行程lst[i].溫度, 固化行程lst[i].時間, 固化行程lst[i].單位));
            }
            MapXls2ColRow(sheet1, stPosition + "68", string.Join("\n", Curelist), cswp);
        }
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "69", rd.硬化時間HardenTime.imin(), cswp);
        MapXls2ColRow(sheet1, stPosition + "70", rd.固化時間CuredTime.imin(), cswp);

        MapXls2ColRow(sheet1, stPosition + "71", rd.UV固化行程UV.iselect(), cswp);
        MapXls2ColRow(sheet1, stPosition + "72", rd.UV固化時間UVCureTime, cswp);
        MapXls2ColRow(sheet1, stPosition + "73", rd.UV固化初始能量InitialEnergy, cswp);
        MapXls2ColRow(sheet1, stPosition + "74", rd.UV固化最終能量FinalEnergy, cswp);
        //----------
        //MapXls2ColRow(sheet1, stPosition + "75", rd.固化外觀CuredColor, cswp);

        ICellStyle cs = hssfworkbook.CreateCellStyle(); //可換行(文字)
        cs.CloneStyleFrom(cswp);
        cs.Alignment = HorizontalAlignment.LEFT;
        MapXls2ColRow(sheet1, stPosition + "75", rd.固化外觀CuredColor, cs);

        if (!string.IsNullOrEmpty(rd.固化外觀CuredColor) && rd.固化外觀CuredColor.Length == 7 && IsValidHexColor(rd.顏色Color))
        {
            string hexString = rd.固化外觀CuredColor;
            byte r = byte.Parse(hexString.Substring(1, 2), NumberStyles.HexNumber);
            byte g = byte.Parse(hexString.Substring(3, 2), NumberStyles.HexNumber);
            byte b = byte.Parse(hexString.Substring(5, 2), NumberStyles.HexNumber);

            System.Drawing.Bitmap img = GenColorImg(rd.固化外觀CuredColor);
            int imgstart = stAsciiCode - 64;
            addImageToXlsItem(hssfworkbook, sheet1, img, imgstart, 74);
        }
        //----------
        MapXls2ColRow(sheet1, stPosition + "76", rd.固化外觀CuredClarity, cswp);

        MapXls2ColRow(sheet1, stPosition + "77", rd.固化外觀AppearanceDryness.iother(), cswp);
        MapXls2ColRow(sheet1, stPosition + "78", rd.固化外觀AppearanceDrynessDate, cswp);
        MapXls2ColRow(sheet1, stPosition + "79", rd.固化外觀AppearanceDrynessRemark, cswp);
        MapXls2ColRow(sheet1, stPosition + "80", rd.固化外觀AppearanceAppearance.iother(), cswp);
        //--------------------
        if (rd.硬度Hardness != null)
        {
            List<硬度欄位> 硬度lst = rd.硬度Hardness;
            List<string> Hardlist = new List<string>();
            for (int i = 0; i < 硬度lst.Count; i++)
            {
                Hardlist.Add(string.Format("{0}/{1}/{2}℃", 硬度lst[i].硬度計, 硬度lst[i].硬度, 硬度lst[i].測試溫度));
            }
            if (Hardlist.Count >= 2)
            {
                MapXls2ColRow(sheet1, stPosition + "81", Hardlist[0], cswp);
                MapXls2ColRow(sheet1, stPosition + "82", Hardlist[1], cswp);
            }
            else if (Hardlist.Count == 1)//0,1
            {
                MapXls2ColRow(sheet1, stPosition + "81", Hardlist[0], cswp);
            }
        }
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "83", rd.收縮率Shrinakge, cswp);
        //--------------------
        if (rd.吸水率 != null)
        {
            List<吸水率欄位> 吸水率lst = rd.吸水率;
            List<string> Walist = new List<string>();
            for (int i = 0; i < 吸水率lst.Count; i++)
            {
                Walist.Add(string.Format("{0}% / {1}*{2}{3}", 吸水率lst[i].吸水率WA, 吸水率lst[i].吸水率Testmothod, 吸水率lst[i].時間, 吸水率lst[i].單位));//4.2% / Boil water*1hr  
            }
            MapXls2ColRow(sheet1, stPosition + "84", string.Join("\n", Walist), cswp);
        }
    }

    private void Mechanical_Process(ResultData rd, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);
        //------Mechanical--------------
        if (rd.抗張強度 != null)
        {
            List<抗張強度欄位> 抗張強度lst = rd.抗張強度;
            List<string> Tenslist = new List<string>();
            for (int i = 0; i < 抗張強度lst.Count; i++)
            {
                Tenslist.Add(string.Format("{0}psi / {1}% / {2}℃ ", 抗張強度lst[i].強度, 抗張強度lst[i].拉伸率, 抗張強度lst[i].溫度));//1400psi / 100% / 25℃  
            }
            MapXls2ColRow(sheet1, stPosition + "85", string.Join("\n", Tenslist), cswp);
        }
        //--------------------
        if (rd.抗撕裂強度 != null)
        {
            List<抗撕裂強度欄位> 抗撕裂強度lst = rd.抗撕裂強度;
            List<string> Tearlist = new List<string>();
            for (int i = 0; i < 抗撕裂強度lst.Count; i++)
            {
                Tearlist.Add(string.Format("{0} ppi / {1}℃ ", 抗撕裂強度lst[i].強度, 抗撕裂強度lst[i].溫度));//750 ppi / 25℃       
            }
            MapXls2ColRow(sheet1, stPosition + "86", string.Join("\n", Tearlist), cswp);
        }
        //--------------------
        if (rd.抗壓強度 != null)
        {
            List<抗壓強度欄位> 抗壓強度lst = rd.抗壓強度;
            List<string> Complist = new List<string>();
            for (int i = 0; i < 抗壓強度lst.Count; i++)
            {
                Complist.Add(string.Format("{0} ppi / {1}℃ ", 抗壓強度lst[i].強度, 抗壓強度lst[i].溫度));//750 ppi / 25℃       
            }
            MapXls2ColRow(sheet1, stPosition + "87", string.Join("\n", Complist), cswp);
        }
        //--------------------
        if (rd.抗彎曲強度 != null)
        {
            List<抗彎曲強度欄位> 抗彎曲強度lst = rd.抗彎曲強度;
            List<string> Flexlist = new List<string>();
            for (int i = 0; i < 抗彎曲強度lst.Count; i++)
            {
                Flexlist.Add(string.Format("{0} ppi / {1}℃ ", 抗彎曲強度lst[i].強度, 抗彎曲強度lst[i].溫度));//750 ppi / 25℃       
            }
            MapXls2ColRow(sheet1, stPosition + "88", string.Join("\n", Flexlist), cswp);
        }
        //--------------------
        //壓縮回彈率
        List<string> 壓縮回彈率 = new List<string>();
        壓縮回彈率.Add(string.Format("{0}", rd.壓縮回彈率Recovery.ipercent().Trim()));
        壓縮回彈率.Add(string.Format("{0}", rd.壓縮回彈率_施力Load.iKg().Trim()));
        壓縮回彈率.Add(string.Format("{0}", rd.壓縮回彈率_測試溫度Tempeature.itemp().Trim()));
        壓縮回彈率.Add(string.Format("{0}", rd.壓縮回彈率_測試時間Time.ihrs().Trim()));
        壓縮回彈率 = 壓縮回彈率.Distinct().ToList();

        MapXls2ColRow(sheet1, stPosition + "89", string.Format("{0}", string.Join("/", 壓縮回彈率)), cswp);
        //--------------------
        if (rd.剪切接著強度 != null)
        {
            List<剪切接著強度欄位> 剪切接著強度lst = rd.剪切接著強度;
            List<string> Laplist = new List<string>();
            for (int i = 0; i < 剪切接著強度lst.Count; i++)
            {
                Laplist.Add(string.Format("{0} = {1} psi / {2}℃ ", 剪切接著強度lst[i].基材, 剪切接著強度lst[i].強度, 剪切接著強度lst[i].溫度));//Al = 800 psi / 25℃     
            }
            MapXls2ColRow(sheet1, stPosition + "90", string.Join("\n", Laplist), cswp);
        }

        //--------------------
        if (rd.剝離接著強度 != null)
        {
            List<剝離接著強度欄位> 剝離接著強度lst = rd.剝離接著強度;
            List<string> Peellist = new List<string>();
            for (int i = 0; i < 剝離接著強度lst.Count; i++)
            {
                Peellist.Add(string.Format("{0} = {1} psi / {2}℃ ", 剝離接著強度lst[i].基材, 剝離接著強度lst[i].強度, 剝離接著強度lst[i].溫度));//Al = 800 psi / 25℃     
            }
            MapXls2ColRow(sheet1, stPosition + "91", string.Join("\n", Peellist), cswp);
        }

        //--------------------
        if (rd.接著測試 != null)
        {
            List<接著測試欄位> 接著測試lst = rd.接著測試;
            List<string> Adhesivelist = new List<string>();
            for (int i = 0; i < 接著測試lst.Count; i++)
            {
                Adhesivelist.Add(string.Format("{0} = {1}", 接著測試lst[i].基材, 接著測試lst[i].接著測試));//Al = 800 psi / 25℃     
            }
            MapXls2ColRow(sheet1, stPosition + "92", string.Join("\n", Adhesivelist), cswp);
        }

        //--------------------
        if (rd.百格接著測試 != null)
        {
            List<百格接著測試欄位> 百格接著測試lst = rd.百格接著測試;
            List<string> Cuts100list = new List<string>();
            for (int i = 0; i < 百格接著測試lst.Count; i++)
            {
                Cuts100list.Add(string.Format("{0} = {1} % / {2}℃ ", 百格接著測試lst[i].基材, 百格接著測試lst[i].百格接著測試, 百格接著測試lst[i].溫度));//Cu= 3 % / 25℃    
            }
            MapXls2ColRow(sheet1, stPosition + "93", string.Join("\n", Cuts100list), cswp);
        }

        //--------------------
        MapXls2ColRow(sheet1, stPosition + "94", rd.耐衝擊測試IZOD, cswp);
        //--------------------
        if (rd.球壓測試 != null)
        {
            List<球壓測試欄位> 球壓測試lst = rd.球壓測試;
            List<string> Balllist = new List<string>();
            for (int i = 0; i < 球壓測試lst.Count; i++)
            {
                Balllist.Add(string.Format("{0} mm / {1}℃ ", 球壓測試lst[i].強度, 球壓測試lst[i].溫度));//2mm /  100℃   
            }
            MapXls2ColRow(sheet1, stPosition + "95", string.Join("\n", Balllist), cswp);
        }

    }

    private void Electronic_Process(ResultData rd, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);
        //----Electronic----------------
        MapXls2ColRow(sheet1, stPosition + "96", rd.介電強度DS, cswp);
        string 體積阻抗VR次方 = rd.體積阻抗VR次方 != "" ? string.Format(" * 10^{0}", rd.體積阻抗VR次方) : "";
        MapXls2ColRow(sheet1, stPosition + "97", string.Format("{0}{1}", rd.體積阻抗VR, 體積阻抗VR次方), cswp);
        string 表面阻抗SR次方 = rd.表面阻抗SR次方 != "" ? string.Format(" * 10^{0}", rd.表面阻抗SR次方) : "";
        MapXls2ColRow(sheet1, stPosition + "98", string.Format("{0}{1}", rd.表面阻抗SR, 表面阻抗SR次方), cswp);
        //--------------------
        if (rd.絕緣阻抗 != null)
        {
            List<絕緣阻抗欄位> 絕緣阻抗lst = rd.絕緣阻抗;
            List<string> Insulationlist = new List<string>();
            for (int i = 0; i < 絕緣阻抗lst.Count; i++)
            {
                Insulationlist.Add(string.Format("{0} sec/ {1} {2} / {3}V ", 絕緣阻抗lst[i].絕緣阻抗, 絕緣阻抗lst[i].測試阻抗, 絕緣阻抗lst[i].阻抗單位, 絕緣阻抗lst[i].測試電壓));//10sec/500Ω / 500~1000V  
            }
            MapXls2ColRow(sheet1, stPosition + "99", string.Join("\n", Insulationlist), cswp);
        }

        //--------------------
        string D495電弧阻抗_導電通路時間 = rd.D495電弧阻抗_導電通路時間 != "" ? string.Format("{0} sec", rd.D495電弧阻抗_導電通路時間) : "";
        string D495電弧阻抗_等級Class = rd.D495電弧阻抗_等級Class != "" ? string.Format(" / Level {0}", rd.D495電弧阻抗_等級Class) : "";
        MapXls2ColRow(sheet1, stPosition + "100", string.Format("{0}{1}", D495電弧阻抗_導電通路時間, D495電弧阻抗_等級Class), cswp);//60 sec / Level 3
                                                                                                                    //--------------------
        if (rd.介電常數與逸散因子 != null)
        {
            List<介電常數與逸散因子欄位> 介電常數與逸散因子lst = rd.介電常數與逸散因子;
            List<string> Dcdflist = new List<string>();
            for (int i = 0; i < 介電常數與逸散因子lst.Count; i++)
            {
                Dcdflist.Add(string.Format("{0} / {1} / {2}{3} ", 介電常數與逸散因子lst[i].介電常數, 介電常數與逸散因子lst[i].逸散因子, 介電常數與逸散因子lst[i].測試頻率, 介電常數與逸散因子lst[i].頻率單位));//0.03 / 0.0002 /1MH 
            }
            MapXls2ColRow(sheet1, stPosition + "101", string.Join("\n", Dcdflist), cswp);
        }
        //--------------------
    }

    private void Thermal_Process(ResultData rd, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);
        if (rd.導熱率 != null)
        {
            List<導熱率欄位> 導熱率lst = rd.導熱率;
            List<string> Tclist = new List<string>();
            for (int i = 0; i < 導熱率lst.Count; i++)
            {
                Tclist.Add(string.Format("{0} / {1} / {2}℃ / {3} ", 導熱率lst[i].導熱率, 導熱率lst[i].熱阻率, 導熱率lst[i].溫度, 導熱率lst[i].探針));//0.5 / 120.3 /  25.5℃ / TR-1
            }
            MapXls2ColRow(sheet1, stPosition + "102", string.Join("\n", Tclist), cswp);
        }

        //--------------------
        MapXls2ColRow(sheet1, stPosition + "103", rd.熱變形溫度HDT, cswp);

        MapXls2ColRow(sheet1, stPosition + "104", rd.反應熱DSC, cswp);
        MapXls2ColRow(sheet1, stPosition + "105", rd.玻璃轉化溫度DSCTg, cswp);
        MapXls2ColRow(sheet1, stPosition + "106", rd.反應熱熔點Tm, cswp);
        MapXls2ColRow(sheet1, stPosition + "107", rd.反應熱結晶點Tc, cswp);

        MapXls2ColRow(sheet1, stPosition + "108", rd.玻璃轉化溫度TMATg, cswp);
        MapXls2ColRow(sheet1, stPosition + "109", rd.線性熱膨脹係數CLTE1, cswp);
        MapXls2ColRow(sheet1, stPosition + "110", rd.線性熱膨脹係數CLTE2, cswp);
        MapXls2ColRow(sheet1, stPosition + "111", rd.玻璃轉化溫度熔點Tm, cswp);
        MapXls2ColRow(sheet1, stPosition + "112", rd.玻璃轉化溫度結晶點Tc, cswp);

        MapXls2ColRow(sheet1, stPosition + "113", rd.DMA_玻璃轉化溫度, cswp);
        MapXls2ColRow(sheet1, stPosition + "114", rd.DMA_熔點, cswp);
        MapXls2ColRow(sheet1, stPosition + "115", rd.DMA_結晶點, cswp);
        MapXls2ColRow(sheet1, stPosition + "116", string.Format("{0} {1}", rd.DMA_楊氏模量, rd.DMA_楊氏模量單位), cswp);

        string TGA_測試溫度迄 = rd.TGA_測試溫度迄 != "" ? string.Format(" ~ {0}", rd.TGA_測試溫度迄) : "";
        MapXls2ColRow(sheet1, stPosition + "117", string.Format("{0}{1}", rd.TGA_測試溫度起, TGA_測試溫度迄), cswp);
        MapXls2ColRow(sheet1, stPosition + "118", rd.TGA_升溫速度, cswp);
        MapXls2ColRow(sheet1, stPosition + "119", rd.TGA_熱重損失, cswp);
        MapXls2ColRow(sheet1, stPosition + "120", rd.TGA_結果, cswp);
    }

    private void Durability_Process(ResultData rd, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);

        //-----Durability---------------
        string 高溫高濕HTHH_測試時間Days = rd.高溫高濕HTHH_測試時間Days != "" ? string.Format(" * {0} days", rd.高溫高濕HTHH_測試時間Days) : "";
        MapXls2ColRow(sheet1, stPosition + "121", string.Format("{0}{1}{2}{3}", rd.高溫高濕HTHH.itemp(), rd.高溫高濕HTHH_RH.iRH(), 高溫高濕HTHH_測試時間Days, rd.高溫高濕HTHH_測試時間Time.ihrs()), cswp);//85℃85RH*42days
        MapXls2ColRow(sheet1, stPosition + "122", rd.高溫高濕HTHH結果, cswp);
        //------
        List<string> TSlist = new List<string>();
        string 冷熱衝擊TS_LowTemp1hr = rd.冷熱衝擊TS_LowTemp1hr != "" ? string.Format(" * {0} ℃*", rd.冷熱衝擊TS_LowTemp1hr) : "";
        string 冷熱衝擊TS_RT_min = rd.冷熱衝擊TS_RT_min != "" ? string.Format(" + RT* {0} min + ", rd.冷熱衝擊TS_RT_min) : "";
        string 冷熱衝擊TS_HighTemp_hr = rd.冷熱衝擊TS_HighTemp_hr != "" ? string.Format("* {0} hrs ", rd.冷熱衝擊TS_HighTemp_hr) : "";
        string 冷熱衝擊TS_測試循環次數Cycle = rd.冷熱衝擊TS_測試循環次數Cycle != "" ? string.Format("* {0}cycles ", rd.冷熱衝擊TS_測試循環次數Cycle) : "";

        TSlist.Add(string.Format("{0}{1}{2}{3}{4}{5}{6}{7}"
            , 冷熱衝擊TS_LowTemp1hr
            , rd.冷熱衝擊TS_LowTemp_hr.ihrs()
            , rd.冷熱衝擊TS_LowTemp_min.imin()
            , 冷熱衝擊TS_RT_min
            , rd.冷熱衝擊TS_HighTemp1hr.itemp()
            , 冷熱衝擊TS_HighTemp_hr
            , rd.冷熱衝擊TS_HighTemp_min.imin()
            , 冷熱衝擊TS_測試循環次數Cycle
            ));
        //MapXls2ColRow(sheet1,  stPosition+"123", string.Format(" {0}50℃*30min + RT*30min + 130℃*30min *100cycles"
        //    , rd.冷熱衝擊TS_OtherTempNegative
        //    , rd.冷熱衝擊TS_OtherTempLowTemp
        //    , rd.高溫高濕HTHH_測試時間Days
        //    , rd.高溫高濕HTHH_測試時間Time), cswp);// -50℃*30min + RT*30min + 130℃*30min *100cycles

        if (!string.IsNullOrEmpty(rd.冷熱衝擊TS_OtherTempLowTemp))
        {
            TSlist.Add(rd.冷熱衝擊TS_Other);
        }

        MapXls2ColRow(sheet1, stPosition + "123", string.Join("\n", TSlist), cswp);
        MapXls2ColRow(sheet1, stPosition + "124", rd.冷熱衝擊TS結果, cswp);
        //------
        //150℃ * 10days
        MapXls2ColRow(sheet1, stPosition + "125", string.Format("{0}{1}{2}", rd.高溫測試_Temp.itemp(), rd.高溫測試_Days.idays(" * "), rd.高溫測試_Time.ihrs()), cswp);
        MapXls2ColRow(sheet1, stPosition + "126", string.Format("{0}", rd.高溫測試_測試結果), cswp);
        MapXls2ColRow(sheet1, stPosition + "127", string.Format("{0}{1}{2}", rd.低溫測試_Temp.itemp(), rd.低溫測試_Days.idays(" * "), rd.低溫測試_Time.ihrs()), cswp);
        MapXls2ColRow(sheet1, stPosition + "128", string.Format("{0}", rd.低溫測試_測試結果), cswp);

        string 加嚴高濕 = string.Format("{0}{1}{2}{3}{4}{5}{6}{7}"
                         , rd.加嚴高濕測試_RH.iRH()
                         , rd.加嚴高濕測試_HighTemp.itemp("/")
                         , rd.加嚴高濕測試HighTemp_Days.idays(" * ")
                         , rd.加嚴高濕測試HighTemp_Time.ihrs()
                         , rd.加嚴高濕測試_LowTemp.itemp(" + ")
                         , rd.加嚴高濕測試LowTemp_Days.idays(" * ")
                         , rd.加嚴高濕測試LowTemp_Time.ihrs()
                         , rd.加嚴高濕測試Cycles.icycles(" * ")
                         );

        MapXls2ColRow(sheet1, stPosition + "129", 加嚴高濕, cswp);
        MapXls2ColRow(sheet1, stPosition + "130", rd.加嚴高濕測試_測試結果, cswp);
        //------
        MapXls2ColRow(sheet1, stPosition + "131", rd.耐黃變測試Yellowing.iselect(), cswp);
        MapXls2ColRow(sheet1, stPosition + "132", rd.耐黃變_測試溫度, cswp);
        MapXls2ColRow(sheet1, stPosition + "133", rd.耐黃變_Days.idays(), cswp);

        string 耐黃變_色差級數迄 = rd.耐黃變_色差級數迄 != "" ? string.Format(" ~ {0}", rd.耐黃變_色差級數迄) : "";
        MapXls2ColRow(sheet1, stPosition + "134", string.Format("{0}{1}", rd.耐黃變_色差級數起, 耐黃變_色差級數迄), cswp);
        MapXls2ColRow(sheet1, stPosition + "135", rd.耐黃變_測試結果, cswp);
        //------
        MapXls2ColRow(sheet1, stPosition + "136", rd.UV測試_UV燈源, cswp);
        MapXls2ColRow(sheet1, stPosition + "137", rd.UV測試_測試溫度, cswp);
        MapXls2ColRow(sheet1, stPosition + "138", rd.UV測試_測試濕度, cswp);
        MapXls2ColRow(sheet1, stPosition + "139", rd.UV測試_測試能量, cswp);
        MapXls2ColRow(sheet1, stPosition + "140", string.Format("{0}{1}", rd.UV測試_曝光Days.idays(), rd.UV測試_曝光時間.ihrs()), cswp);
        MapXls2ColRow(sheet1, stPosition + "141", string.Format("{0}{1}", rd.UV測試_不曝光Days.idays(), rd.UV測試_不曝光時間.ihrs()), cswp);
        MapXls2ColRow(sheet1, stPosition + "142", rd.UV測試_循環次數, cswp);
        MapXls2ColRow(sheet1, stPosition + "143", rd.UV測試_測試結果, cswp);

        //--------------------
        if (rd.耐化性 != null)
        {
            List<耐化性欄位> 耐化性lst = rd.耐化性;
            List<string> CRlist = new List<string>();
            for (int i = 0; i < 耐化性lst.Count; i++)
            {
                CRlist.Add(string.Format("{0} / {1}℃ * {2} days {3} hrs _ {4}", 耐化性lst[i].測試溶劑, 耐化性lst[i].測試溫度, 耐化性lst[i].測試Days, 耐化性lst[i].測試時間, 耐化性lst[i].測試結果));//IPA / 25℃ *7days
            }
            MapXls2ColRow(sheet1, stPosition + "144", string.Join("\n", CRlist), cswp);

            MapXls2ColRow(sheet1, stPosition + "145", rd.耐化性_測試結果, cswp);
        }
        //--------------------
        if (rd.IP != null)
        {
            List<IP欄位> IPlst = rd.IP;
            List<string> IPDlist = new List<string>();
            for (int i = 0; i < IPlst.Count; i++)
            {
                IPDlist.Add(string.Format("{0}  {1} * {2} days {3} hrs _ {4}", IPlst[i].基材, IPlst[i].等級, IPlst[i].測試Days, IPlst[i].測試時間, IPlst[i].測試結果));//Al = 65 *10days
            }
            MapXls2ColRow(sheet1, stPosition + "146", string.Join("\n", IPDlist), cswp);

            MapXls2ColRow(sheet1, stPosition + "147", rd.IP_測試結果, cswp);
        }

        //--------------------
        MapXls2ColRow(sheet1, stPosition + "148", string.Format("{0}{1}", rd.耐鹽水測試SaltWater, rd.耐鹽水測試Option != "" ? " " + rd.耐鹽水測試Option : ""), cswp);
        MapXls2ColRow(sheet1, stPosition + "149", rd.耐鹽水測試SaltTemp, cswp);
        MapXls2ColRow(sheet1, stPosition + "150", string.Format("{0}{1}", rd.耐鹽水測試SaltDays.idays(), rd.耐鹽水測試SaltTime.ihrs()), cswp);
        MapXls2ColRow(sheet1, stPosition + "151", rd.耐鹽水測試SaltWaterResults, cswp);
    }
    private void UL_Process(ResultData rd, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);
        string stSumPosition = Char.ConvertFromUtf32(stAsciiCode + 1);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "152", rd.UL耐燃測試V_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "153", rd.UL耐燃測試V_第一次燃燒秒數, cswp);
        MapXls2ColRow(sheet1, stPosition + "154", rd.UL耐燃測試V_第二次燃燒秒數, cswp);
        MapXls2ColRow(sheet1, stPosition + "155", rd.UL耐燃測試V_耐燃等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "156", rd.UL耐燃測試HB_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "157", rd.UL耐燃測試HB_燃燒速率, cswp);
        MapXls2ColRow(sheet1, stPosition + "158", rd.UL耐燃測試HB_HB等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "159", rd.HWI_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "160", rd.HWI_燃燒秒數, cswp);
        MapXls2ColRow(sheet1, stPosition + "161", rd.HWI_等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "162", rd.HAI_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "163", rd.HAI_測試數量, cswp);
        MapXls2ColRow(sheet1, stPosition + "164", rd.HAI_等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "165", rd.HVTR_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "166", rd.HVTR_測試速率, cswp);
        MapXls2ColRow(sheet1, stPosition + "167", rd.HVTR_等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "168", rd.CTI_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "169", rd.CTI_燃燒電壓, cswp);
        MapXls2ColRow(sheet1, stPosition + "170", rd.CTI_等級, cswp);
        //--------------------
        MapXls2ColRow(sheet1, stPosition + "171", rd.灼熱絲測試_測試厚度, cswp);
        MapXls2ColRow(sheet1, stPosition + "172", rd.灼熱絲測試_GWFI起燃溫度, cswp);
        MapXls2ColRow(sheet1, stPosition + "173", rd.灼熱絲測試_GWIT起燃溫度, cswp);
        MapXls2ColRow(sheet1, stPosition + "174", rd.灼熱絲測試_GWT起燃溫度, cswp);
        //--------------------
    }
    private void Comment_Process(RD測試分析結果紀錄表 分析結果data, ISheet sheet1, ICellStyle cswp, int stAsciiCode)
    {
        string stPosition = Char.ConvertFromUtf32(stAsciiCode);

        MapXls2ColRow(sheet1, stPosition + "175", 分析結果data.等級, cswp);
        MapXls2ColRow(sheet1, stPosition + "176", 分析結果data.備註, cswp);
    }

    void SetCellProp(IRow row, int idx, string data, ICellStyle ics)
    {
        row.CreateCell(idx).SetCellValue(data);
        row.GetCell(idx).CellStyle = ics;

    }


    private void addImageToXlsItem(HSSFWorkbook hssfworkbook, ISheet _sheet, System.Drawing.Bitmap img, int column, int row)
    {
        MemoryStream Memory = new MemoryStream();
        img.Save(Memory, System.Drawing.Imaging.ImageFormat.Jpeg);

        //byte[] data = File.ReadAllBytes("someImage.png");
        int pictureIndex = hssfworkbook.AddPicture(Memory.GetBuffer(), PictureType.PNG);
        ICreationHelper helper = hssfworkbook.GetCreationHelper();
        IDrawing drawing = _sheet.CreateDrawingPatriarch();
        IClientAnchor anchor = helper.CreateClientAnchor();
        anchor.AnchorType = (int)AnchorType.MOVE_AND_RESIZE;

        anchor.Col1 = column;//0 index based column
        anchor.Row1 = row;//0 index based row

        IPicture picture = drawing.CreatePicture(anchor, pictureIndex);
        picture.Resize();
        //set start position
        anchor.Dx1 = 0 * 10;
        anchor.Dy1 = 18;
    }

    public System.Drawing.Bitmap GenColorImg(string hexString, int width = 85, int height = 20)
    {
        byte r = byte.Parse(hexString.Substring(1, 2), NumberStyles.HexNumber);
        byte g = byte.Parse(hexString.Substring(3, 2), NumberStyles.HexNumber);
        byte b = byte.Parse(hexString.Substring(5, 2), NumberStyles.HexNumber);

        System.Drawing.Bitmap bmpimg = new System.Drawing.Bitmap(width, height); // provide width and height based on the barcode image to be generated. harcoded for sample purpose
        System.Drawing.Graphics bmpgraphics = System.Drawing.Graphics.FromImage(bmpimg);
        bmpgraphics.Clear(System.Drawing.Color.FromArgb(r, g, b)); // Provide this, else the background will be black by default
        return bmpimg;
    }
}

public static class Test
{
    //如果傳入資料非空白，帶入min字串，否則不帶入
    public static string imin(this string timestr, string prefix = "")
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("min", "")) ? string.Format("{0}{1} min", prefix, timestr.Trim()) : "";
    }
    public static string ihrs(this string timestr, string prefix = "")
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("hrs", "").Replace("hr", "")) ? string.Format("{0}{1} hrs", prefix, timestr.Trim()) : "";
    }
    public static string idays(this string timestr, string prefix = "")
    {
        return (timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("days", "").Replace("day", ""))) ? string.Format("{0}{1} days", prefix, timestr.Trim()) : "";
    }
    public static string itemp(this string timestr, string prefix = "")
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("℃", "")) ? string.Format("{0}{1}℃", prefix, timestr.Trim()) : "";
    }
    public static string iequal(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr) ? string.Format("= {0}", timestr.Trim()) : "";
    }
    public static string iRH(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("RH", "")) ? string.Format("{0}RH", timestr.Trim()) : "";
    }
    public static string iselect(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("Select", "")) ? string.Format("{0}", timestr.Trim()) : "";
    }
    public static string iother(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("Other:", "")) ? string.Format("{0}", timestr.Trim()) : "";
    }
    public static string ipercent(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("%", "")) ? string.Format("{0}%", timestr.Trim()) : "";
    }
    public static string iKg(this string timestr)
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("Kg", "")) ? string.Format("{0}Kg", timestr.Trim()) : "";
    }
    public static string icycles(this string timestr, string prefix = "")
    {
        return timestr != null && !string.IsNullOrWhiteSpace(timestr.Replace("cycles", "")) ? string.Format("{0}{1} cycles", prefix, timestr.Trim()) : "";
    }
}