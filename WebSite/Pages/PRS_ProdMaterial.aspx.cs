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

public partial class PRS_ProdMaterial : System.Web.UI.Page
{
    protected static string 頁面名稱 = "原料維護";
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
            if (!string.IsNullOrEmpty(e.Row.Cells[6].Text))//主鍵
            {
                Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

                編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_ProdMaterial_Edit.aspx?oid={0}'", e.Row.Cells[6].Text);
                //decode 使&lt; 變為 >
                e.Row.Cells[3].Text = HttpUtility.HtmlDecode(e.Row.Cells[3].Text);//Specification
                e.Row.Cells[4].Text = HttpUtility.HtmlDecode(e.Row.Cells[4].Text);//Remark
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
                    產品原料表Controller.Del(主鍵);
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
        Response.Redirect("../Pages/PRS_ProdMaterial_Edit.aspx?oid=0");
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        //DataSet ds = 取得搜尋資料(pSize, pIndex);
        var TotalCustDlist = 產品原料表Controller.GetAllItems();
        
        SaveDataToSession();

        if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue))
        {
            string 主類別 = ddl主類別.SelectedValue;
            TotalCustDlist = TotalCustDlist.Where(x => x.主類別 == 主類別);
        }
        if (!string.IsNullOrWhiteSpace(ddl次類別.SelectedValue))
        {
            string 次類別 = ddl次類別.SelectedValue;
            TotalCustDlist = TotalCustDlist.Where(x => x.次類別.Contains(次類別));
        }
        if (!string.IsNullOrWhiteSpace(txt產品編號.Text))
        {
            string 產品編號 = txt產品編號.Text;
            TotalCustDlist = TotalCustDlist.Where(x => x.編號.Contains(產品編號));
        }

        if (!string.IsNullOrWhiteSpace(txt產品名稱.Text))
        {
            string 產品名稱 = txt產品名稱.Text;
            TotalCustDlist = TotalCustDlist.Where(x => x.名稱.Contains(產品名稱));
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
    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        Setddl次類別();
    }
    private void Setddl次類別()
    {
        string 主類別data = ddl主類別.SelectedValue;
        ddl次類別.Items.Clear();
        if (!string.IsNullOrWhiteSpace(主類別data))
        {
            List<string> lst = SelectItem(主類別data);
            List<string> dicGlueSub = 產品原料表Controller.Get次類別By主類別(主類別data);
            if (dicGlueSub != null)
            {
                lst.AddRange(dicGlueSub);//固定,與後面變動合併
                ddl次類別.DataSource = lst.Distinct();
                ddl次類別.DataBind();
            }
        }
        ddl次類別.Items.Insert(0, new ListItem("Select", ""));
    }

    private List<string> SelectItem(string 主類別data)
    {
        List<string> lst = new List<string>();

        switch (主類別data.ToLower())
        {
            case "liquid":
                lst.Add("Epoxy");
                lst.Add("PU");
                lst.Add("Silicone");
                lst.Add("UV");
                lst.Add("Acrylate");
                break;
            case "solid":
                lst.Add("Aluminum Oxide");
                lst.Add("Aluminum Trihydrate");
                lst.Add("Calcium Carbonate");
                lst.Add("Carbon Black");
                lst.Add("Calcium Silicate");
                break;
        }
        return lst;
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
        ddl主類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInputM_主類別"]));
        Setddl次類別();

        ddl次類別.SelectedValue = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInputM_次類別"]));
        txt產品編號.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInputM_產品編號"]));
        txt產品名稱.Text = HttpUtility.HtmlEncode(CheckSession(Context.Session["DataInputM_產品名稱"]));

    }
    private void SaveDataToSession()
    {
        Context.Session.Add("DataInputM_主類別", HttpUtility.HtmlEncode(ddl主類別.SelectedValue));
        Context.Session.Add("DataInputM_次類別", HttpUtility.HtmlEncode(ddl次類別.SelectedValue));

        Context.Session.Add("DataInputM_產品編號", HttpUtility.HtmlEncode(txt產品編號.Text));
        Context.Session.Add("DataInputM_產品名稱", HttpUtility.HtmlEncode(txt產品名稱.Text));

        Context.Session.Add("DataInput_起始頁", ucPager.PageIndex);
        Context.Session.Add("DataInput_PageCnt", ucPager.PageCnt);
    }
}