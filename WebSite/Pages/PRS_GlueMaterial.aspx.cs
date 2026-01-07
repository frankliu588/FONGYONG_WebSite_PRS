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


public partial class PRS_GlueMaterial : System.Web.UI.Page
{
    protected static string 頁面名稱 = "膠材類別維護";
    private static string 程式編號 = "0";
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
            LoadSelectData();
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
                    ucPager.PageIndex = 0;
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
    private void LoadSelectData()
    {
        Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new ListItem("All", ""));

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
        string 主類別data = ddl主類別.SelectedValue;
        if (!string.IsNullOrWhiteSpace(主類別data))
        {
            List<string> dicGlueSub = 膠材類別維護Controller.SelectListBy主類別(主類別data).Select(x => x.次類別).ToList();
            if (dicGlueSub != null)
            {
                ddl次類別.Items.Clear();
                ddl次類別.DataSource = dicGlueSub.Distinct().ToList();
                //ddl主類別.DataValueField = "Key";
                //ddl主類別.DataTextField = "Value";
                ddl次類別.DataBind();
            }
        }
        else
        {
            ddl次類別.Items.Clear();
        }
        ddl次類別.Items.Insert(0, new ListItem("All", ""));
    }
    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string 次類別data = ddl次類別.SelectedValue;
        if (!string.IsNullOrWhiteSpace(次類別data))
        {
            List<string> dicGlueMin = 膠材類別維護Controller.SelectListBy次類別(次類別data).Where(x => x.子類別 != null).Select(x => x.子類別).ToList();
            if (dicGlueMin != null)
            {
                ddl子類別.Items.Clear();
                ddl子類別.DataSource = dicGlueMin.Distinct().ToList();
                ddl子類別.DataBind();
            }
        }
        else
        {
            ddl子類別.Items.Clear();
        }
        ddl子類別.Items.Insert(0, new ListItem("All", ""));
    }
    #endregion


    protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (!string.IsNullOrEmpty(e.Row.Cells[5].Text))//主鍵
            {
                Button 編輯按鈕 = (Button)e.Row.FindControl("Edit");

                編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_GlueMaterial_Edit.aspx?oid={0}'", e.Row.Cells[5].Text);
                //decode 使&lt; 變為 >
                e.Row.Cells[4].Text = HttpUtility.HtmlDecode(e.Row.Cells[4].Text);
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
                膠材類別維護Controller.Del(Convert.ToInt32(ID));
                GetGridViewData(PageSize, ucPager.PageIndex);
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
        Response.Redirect("../Pages/PRS_GlueMaterial_Edit.aspx?oid=0");
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        //DataSet ds = 取得搜尋資料(pSize, pIndex);
        var TotalCustDlist = 膠材類別維護Controller.GetAll();

        if (!string.IsNullOrWhiteSpace(ddl主類別.SelectedValue))
        {
            string 主類別 = ddl主類別.SelectedValue;
            TotalCustDlist = TotalCustDlist.Where(x => x.主類別.ToLower() == 主類別.ToLower());
        }

        if (!string.IsNullOrWhiteSpace(ddl次類別.SelectedValue))
        {
            string 次類別 = ddl次類別.SelectedValue;
            TotalCustDlist = TotalCustDlist.Where(x => x.次類別.ToLower() == 次類別.ToLower());
        }

        if (!string.IsNullOrWhiteSpace(ddl子類別.SelectedValue))
        {
            string 子類別 = ddl子類別.SelectedValue;
            TotalCustDlist = TotalCustDlist.Where(x => x.子類別.ToLower() == 子類別.ToLower());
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

    //private DataSet 取得搜尋資料(int pSize, int pIndex)
    //{
    //    string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
    //    SqlConnection sqlConn = new SqlConnection(sConnectionString);
    //    SqlCommand sqlCommCount = new SqlCommand();
    //    SqlCommand sqlComm = new SqlCommand();
    //    try
    //    {
    //        #region 排序資訊
    //        string SortType = "ASC";
    //        string SortColumn = "主鍵";
    //        #endregion

    //        string sqlCount = @" SELECT COUNT(主鍵) AS 總數
    //                                  FROM 檢視_系統_API功能清單
    //                                  WHERE 1=1 ";
    //        string sql = string.Format(@"
    //                SELECT ROW_NUMBER() OVER (ORDER BY {0} {1}) AS ROWNO, * 
    //                FROM 檢視_系統_API功能清單
    //                WHERE 1=1 ", SortColumn, SortType);

    //        string sqlCondition = string.Empty;

    //        //#region ddlAPI
    //        //if (ddlAPI.SelectedItem.Value != "")
    //        //{
    //        //    string sql_data = string.Format(" AND 主鍵 = '{0}'", ddlAPI.SelectedItem.Value);
    //        //    sqlCondition += sql_data;
    //        //}
    //        //#endregion
    //        //#region ddl狀態
    //        //if (ddl狀態.SelectedItem.Value != "")
    //        //{
    //        //    string sql_data = string.Format(" AND 狀態 = '{0}'", ddl狀態.SelectedItem.Value);
    //        //    sqlCondition += sql_data;
    //        //}
    //        //#endregion

    //        sqlCommCount.CommandText = string.Format("{0}{1}", sqlCount, sqlCondition);
    //        sqlCommCount.Connection = sqlConn;
    //        sqlCommCount.CommandTimeout = 1200;
    //        SqlDataAdapter daCount = new SqlDataAdapter(sqlCommCount);
    //        using (DataTable dtCount = new DataTable())
    //        {
    //            daCount.Fill(dtCount);
    //            this.hidVirtualItemCount.Value = dtCount.Rows[0]["總數"].ToString();
    //            sqlCommCount.Connection.Close();
    //        }

    //        string strQuery = string.Format(@"
    //                                    SELECT * FROM (
    //                                    {0}{1}
    //                                    ) a WHERE ROWNO > @Startno AND  ROWNO < @Endno
    //                                    ", sql, sqlCondition);

    //        using (SqlConnection conn = new SqlConnection(sConnectionString))
    //        {
    //            int StartIndex = pIndex * pSize;
    //            int EndIndex = ((pIndex + 1) * pSize) + 1;
    //            sqlComm.Parameters.Add("@Startno", SqlDbType.Int).Value = StartIndex;
    //            sqlComm.Parameters.Add("@Endno", SqlDbType.Int).Value = EndIndex;

    //            sqlComm.CommandText = strQuery;
    //            sqlComm.Connection = conn;
    //            sqlComm.CommandTimeout = 1200;

    //            SqlDataAdapter da = new SqlDataAdapter(sqlComm);
    //            DataSet ds = new DataSet();
    //            da.Fill(ds);
    //            da.Dispose();
    //            conn.Close();
    //            return ds;
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        //LogHelper.ErrorLog(ex.Source, ex.Message);
    //        return null;
    //    }
    //}

    #endregion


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

    }
    private void SaveDataToSession()
    {
        Context.Session.Add("DataInput_主類別", HttpUtility.HtmlEncode(ddl主類別.SelectedValue));
        Context.Session.Add("DataInput_次類別", HttpUtility.HtmlEncode(ddl次類別.SelectedValue));
        Context.Session.Add("DataInput_子類別", HttpUtility.HtmlEncode(ddl子類別.SelectedValue));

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
}