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


public partial class PRS_CustManagement : System.Web.UI.Page
{
    protected static string 頁面名稱 = "應用目的維護";
    private static string 程式編號 = "2";
    PRSEntities entities = new PRSEntities();
    public int PageSize = 10;
    //string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
    #region 頁面載入-事件
    protected void Page_Load(object sender, EventArgs e)
    {
        Control SubmitSender = getPostBackControl();
        //cp = (CustomPrincipal)Context.User;
        int keepData = 0;
        bool existk = Int32.TryParse(HttpUtility.HtmlDecode(Request.QueryString["k"]), out keepData);
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            //LoadSelectData();
            LoadFromSession();
            if (existk)
            {
                ucPager.PageIndex = 0;
                GetGridViewData(10, ucPager.PageIndex);
            }
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
                    SaveDataToSession();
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
    //private void LoadSelectData()
    //{
    //    Dictionary<string, string> dic_api = 客戶管理維護Controller.GetCustList();
    //    ddlAPI.DataSource = dic_api;
    //    ddlAPI.DataValueField = "Key";
    //    ddlAPI.DataTextField = "Value";
    //    ddlAPI.DataBind();
    //    ddlAPI.Items.Insert(0, new ListItem("全部", ""));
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
    #endregion


    protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (!string.IsNullOrEmpty(e.Row.Cells[3].Text))//主鍵
            {
                Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

                編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_CustManagement_Edit.aspx?oid={0}'", e.Row.Cells[3].Text);
                //decode 使&lt; 變為 >
                e.Row.Cells[2].Text = HttpUtility.HtmlDecode(e.Row.Cells[2].Text);
            }
        }
    }

    protected void GridView2_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        if (e.Values.Contains("主鍵"))
        {
            try
            {
                string Key_id = e.Values["主鍵"].ToString();
                if (!string.IsNullOrWhiteSpace(Key_id))
                {
                    int 主鍵 = Convert.ToInt32(Key_id);
                    應用目的表Controller.Del(主鍵);
                    string script = string.Format("alert('刪除完成!')");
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
    #region 取得頁數和綁定grid
    protected void PagerChanged(object sender, EventArgs e)
    {
        PageSize = ucPager.PageSize;
        GetGridViewData(PageSize, ucPager.PageIndex);
    }
    #endregion


    protected void btnNewAdd_Click(object sender, EventArgs e)
    {
        Response.Redirect("../Pages/PRS_CustManagement_Edit.aspx?oid=0");
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        //DataSet ds = 取得搜尋資料(pSize, pIndex);
        var TotalCustDlist = 應用目的表Controller.GetAll();

        if (!string.IsNullOrWhiteSpace(txt應用目的.Text))
        {
            string 應用目的 = txt應用目的.Text;
            TotalCustDlist = TotalCustDlist.Where(x => x.應用目的.Contains(應用目的));
        }

        if (!string.IsNullOrWhiteSpace(txt備註.Text))
        {
            string 備註 = txt備註.Text;
            TotalCustDlist = TotalCustDlist.Where(x => x.備註.Contains(備註));
        }

        //CustDlist = CustDlist.Skip(ucPager.PageIndex * ucPager.PageSize).Take(ucPager.PageSize);
        var CustDlist = TotalCustDlist.Skip(pIndex * pSize).Take(pSize);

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

        //div查詢成功.Style.Add("display","inline");
    }

    #endregion
    private void LoadFromSession()
    {
        txt應用目的.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_應用目的"]));
        txt備註.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInput_備註"]));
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

    private void SaveDataToSession()
    {
        Context.Session.Add("DataInput_應用目的", HttpUtility.HtmlEncode(txt應用目的.Text));
        Context.Session.Add("DataInput_備註", HttpUtility.HtmlEncode(txt備註.Text));


    }
}