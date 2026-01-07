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

//目前此頁沒使用，已經整併到data_input內
public partial class PRS_ExperimentRecord : System.Web.UI.Page
{
    protected static string 頁面名稱 = "實驗記錄搜尋";
    private static string 程式編號 = "2";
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
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadSelectData();
            DateTime 第一天 = new DateTime(DateTime.Now.Year, DateTime.Now.Month, 1);
            DateTime 最後天 = new DateTime(DateTime.Now.AddMonths(1).Year, DateTime.Now.AddMonths(1).Month, 1).AddDays(-1);
            txtdate_star.Text = 第一天.ToString("yyyy/MM/dd");
            txtdate_end.Text = 最後天.ToString("yyyy/MM/dd");
        }
        else
        {
            if (SubmitSender.GetType().ToString().IndexOf("Button") >= 0)
            {
                if (SubmitSender.ID.IndexOf("cmdSearch") >= 0)
                {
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
        ddl主類別.Items.Insert(0, new ListItem("請選擇", ""));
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

    protected void GridView2_OnRowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            if (!string.IsNullOrEmpty(e.Row.Cells[5].Text))//主鍵
            {
                Button 編輯按鈕 = (Button)e.Row.FindControl("編輯");

                編輯按鈕.OnClientClick = string.Format("location.href='../Pages/PRS_ExperimentRecord_Edit.aspx?oid={0}'", e.Row.Cells[5].Text);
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
        Response.Redirect("../Pages/PRS_ExperimentRecord_Edit.aspx?oid=0");
    }

    #region 取得資料(GvgetData)
    public void GetGridViewData(int pSize, int pIndex)
    {
        DataSet ds = 取得搜尋資料(pSize, pIndex);
        GridView2.DataSource = ds;
        GridView2.DataBind();
        //----------------------
        
        //int TotalColumns = ds.Tables[0].Rows.Count;
        if(string.IsNullOrWhiteSpace(hidVirtualItemCount.Value))
        {
            hidVirtualItemCount.Value = "0";
        }
        int TotalColumns = Convert.ToInt32(hidVirtualItemCount.Value);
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

    private DataSet 取得搜尋資料(int pSize, int pIndex)
    {
        string sConnectionString = System.Web.Configuration.WebConfigurationManager.ConnectionStrings["conn"].ToString();
        SqlConnection sqlConn = new SqlConnection(sConnectionString);
        SqlCommand sqlCommCount = new SqlCommand();
        SqlCommand sqlComm = new SqlCommand();
        try
        {
            #region 排序資訊
            string SortType = "ASC";
            string SortColumn = "主鍵";
            #endregion

            string sqlCount = @" SELECT COUNT(主鍵) AS 總數
                                      FROM 檢視_RD製程實驗紀錄表
                                      WHERE 1=1 ";
            string sql = string.Format(@"
                    SELECT ROW_NUMBER() OVER (ORDER BY {0} {1}) AS ROWNO, * 
                    FROM 檢視_RD製程實驗紀錄表
                    WHERE 1=1 ", SortColumn, SortType);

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
            if (ddl次類別.SelectedItem!=null && ddl次類別.SelectedItem.Value != "")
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
            #endregion     
            #region 實驗編號
            if (!string.IsNullOrWhiteSpace(txt實驗編號.Text))
            {
                sb.AppendLine(" and 實驗編號 = @實驗編號 ");
                sqlComm.Parameters.Add("@實驗編號", SqlDbType.NVarChar).Value = txt實驗編號.Text;
                sqlCommCount.Parameters.Add("@實驗編號", SqlDbType.NVarChar).Value = txt實驗編號.Text;
            }
            #endregion  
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

    #endregion

}