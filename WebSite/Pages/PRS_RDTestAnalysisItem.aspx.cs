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
using Org.BouncyCastle.Ocsp;


public partial class PRS_RDTestAnalysisItem : System.Web.UI.Page
{
    protected static string 頁面名稱 = "RD分析測試項目";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    //string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();

    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        //cp = (CustomPrincipal)Context.User;
        if (!IsPostBack)
        {
            int keepData = 0;
            bool existk = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["k"]), out keepData);
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadSelectData();
            LoadFromSession();
            if (existk) { GetGridViewData(10, ucPager.PageIndex); }
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
                    ucPager.PageIndex = 0;//查詢預設第一頁，不受SESSION影響
                    GetGridViewData(10, ucPager.PageIndex);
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
        //Dictionary<string, string> dicGlue = 測試條件選項Controller.GetAll主類別();
        //ddl測試項目.DataSource = dicGlue;
        //ddl測試項目.DataValueField = "Key";
        //ddl測試項目.DataTextField = "Value";
        //ddl測試項目.DataBind();
        //ddl測試項目.Items.Insert(0, new ListItem("全部", ""));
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

    //protected void ddl測試項目_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    string 測試項目 = ddl測試項目.SelectedValue;
    //    ddl測試子項目.Items.Clear();
    //    if (!string.IsNullOrWhiteSpace(測試項目))
    //    {
    //        List<string> dicGlueSub = 測試條件選項Controller.SelectListBy測試項目(測試項目).OrderBy(x => x.排序).Select(x => x.測試子項目).ToList();
    //        if (dicGlueSub != null)
    //        {
    //            ddl測試子項目.DataSource = dicGlueSub;
    //            //ddl主類別.DataValueField = "Key";
    //            //ddl主類別.DataTextField = "Value";
    //            ddl測試子項目.DataBind();
    //        }
    //    }
    //    ddl測試子項目.Items.Insert(0, new ListItem("全部", ""));
    //}
    #endregion


    protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (!string.IsNullOrEmpty(e.Row.Cells[11].Text))//主鍵
            {
                Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

                編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_RDTestAnalysisItem_Edit.aspx?oid={0}'", e.Row.Cells[11].Text);
                //decode 使&lt; 變為 >
                e.Row.Cells[10].Text = HttpUtility.HtmlDecode(e.Row.Cells[10].Text);
            }
        }
    }

    protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        if (e.Values["主鍵"] != null)
        {
            string ID = e.Values["主鍵"].ToString();
            if (!string.IsNullOrEmpty(ID))
            {
                基材選項Controller.Del(Convert.ToInt32(ID));
                GetGridViewData(PageSize, ucPager.PageIndex);
            }
        }
    }

    #region 取得頁數和綁定grid
    protected void PagerChanged(object sender, EventArgs e)
    {
        PageSize = ucPager.PageSize;

        SaveDataToSession();

        GetGridViewData(PageSize, ucPager.PageIndex);
    }
    #endregion


    protected void btnNewAdd_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Pages/PRS_RDTestAnalysisItem_Edit.aspx?oid=0");
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        //DataSet ds = 取得搜尋資料(pSize, pIndex);
        var TotalCustDlist = RD測試分析項目表Controller.GetAll();

        if (!string.IsNullOrWhiteSpace(ddl產品類別.SelectedValue))
        {
            string 產品類別 = ddl產品類別.SelectedValue;
            TotalCustDlist = RD測試分析項目表Controller.SelectListBy類別(TotalCustDlist, 產品類別);
        }

        if (!string.IsNullOrWhiteSpace(txt特性項目.Text))
        {
            string 特性項目 = txt特性項目.Text;
            TotalCustDlist = RD測試分析項目表Controller.SelectListBy特性項目(TotalCustDlist, 特性項目);
        }
        if (!string.IsNullOrWhiteSpace(txt英文代碼.Text))
        {
            string 英文代碼 = txt英文代碼.Text;
            TotalCustDlist = RD測試分析項目表Controller.SelectListBy英文代碼(TotalCustDlist, 英文代碼);
        }

        //if (!string.IsNullOrWhiteSpace(ddl測試子項目.SelectedValue))
        //{
        //    string 測試子項目 = ddl測試子項目.SelectedValue;
        //    TotalCustDlist = TotalCustDlist.Where(x => x.測試子項目.Contains(測試子項目));
        //}

        //CustDlist = CustDlist.Skip(ucPager.PageIndex * ucPager.PageSize).Take(ucPager.PageSize);
        var CustDlist = TotalCustDlist.Skip(pIndex * pSize).Take(pSize);

        SaveDataToSession();

        GridView2.DataSource = CustDlist;
        GridView2.DataBind();
        //----------------------
        int TotalColumns = TotalCustDlist.Count();
        this.hidgvPageIndex.Value = Convert.ToString(pIndex);
        docNo.Value = TotalColumns.ToString();
        hidVirtualItemCount.Value = TotalColumns.ToString();

        lit查詢總數.Text = TotalColumns.ToString();
        ucPager.ItemTotal = TotalColumns;
        ucPager.PageIndex = pIndex;
        ucPager.LoadPager();
        ucPager.Visible = true;

    }
    #endregion

    private void SaveDataToSession()
    {
        Context.Session.Add("RDTestAnalysisItem_產品類別", HttpUtility.HtmlEncode(ddl產品類別.SelectedValue));

        Context.Session.Add("RDTestAnalysisItem_特性項目", HttpUtility.HtmlEncode(txt特性項目.Text));
        Context.Session.Add("RDTestAnalysisItem_英文代碼", HttpUtility.HtmlEncode(txt英文代碼.Text));
        //Context.Session.Add("RDTestAnalysisItem_search_flag", search_flag);
        Context.Session.Add("RDTestAnalysisItem_起始頁", ucPager.PageIndex);
        Context.Session.Add("RDTestAnalysisItem_PageCnt", ucPager.PageCnt);
    }

    private void LoadFromSession()
    {
        ddl產品類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["RDTestAnalysisItem_產品類別"]));

        txt特性項目.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["RDTestAnalysisItem_特性項目"]));
        txt英文代碼.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["RDTestAnalysisItem_英文代碼"]));

        string 起始頁 = HttpUtility.HtmlEncode(CheckSession(Context.Session["RDTestAnalysisItem_起始頁"]));
        if (!string.IsNullOrWhiteSpace(起始頁))
        {
            ucPager.PageIndex = Convert.ToInt32(起始頁);
        }
        string PageCnt = HttpUtility.HtmlEncode(CheckSession(Context.Session["RDTestAnalysisItem_PageCnt"]));
        if (!string.IsNullOrWhiteSpace(PageCnt))
        {
            ucPager.PageCnt = Convert.ToInt32(PageCnt);
        }

        //ucPager.SetPageSize();
        //ucPager.SetdlPageIndex();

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
}