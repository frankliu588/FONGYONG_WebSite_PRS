using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Controller;
using PCOController;
using PRSDataFactory;

public partial class PRS_BaseMaterial_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "基材資料維護編輯";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();

    int oid;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadData();
        }
        Session["CodeIDX"] = 程式編號;
    }


    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            if (!string.IsNullOrWhiteSpace(oid) && oid != "0")
            {
                Load基材資料維護(Convert.ToInt32(oid));
            }
        }
    }

    private void Load材料()
    {
        string 基材data = ddl基材.SelectedValue;

        //if (!string.IsNullOrWhiteSpace(基材data))
        //{
        //    int data = Convert.ToInt32(基材data);
        //    List<string> dicGlueSub = 基材選項Controller.Get類型AllData(data).OrderBy(x => x.排序).Select(x => x.材料).ToList();
        //    if (dicGlueSub != null)
        //    {
        //        ddl材料.DataSource = dicGlueSub;
        //        //ddl主類別.DataValueField = "Key";
        //        //ddl主類別.DataTextField = "Value";
        //        ddl材料.DataBind();
        //    }
        //}
    }

    private void Load基材資料維護(int oid)
    {
        基材選項 data = 基材選項Controller.Select(oid);
        if (data != null)
        {
            ddl基材.SelectedValue = HttpUtility.HtmlDecode(data.類型.ToString());
            //Load材料();

            //ddl材料.SelectedValue = HttpUtility.HtmlDecode(data.材料);
            txt材料.Text = HttpUtility.HtmlDecode(data.材料);

            txt英文代碼.Text = HttpUtility.HtmlDecode(data.英文代碼);

            txt排序.Text = data.排序.HasValue ? HttpUtility.HtmlDecode(data.排序.ToString()) : "";
            txt備註.Text = HttpUtility.HtmlDecode(data.備註);
        }
    }

    protected void btn_CaseConfirm(object sender, EventArgs e)
    {
        try
        {
            儲存資料();
            ShowMsg_DirectPage("資料儲存成功!");
        }
        catch (Exception ce)
        {
            ShowMsg_DirectPage(ce.Message);
        }

    }

    private void 儲存資料()
    {
        int ID = 0;
        string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
        if (!string.IsNullOrWhiteSpace(oid))
        {
            ID = Save基材資料維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save基材資料維護(int oid)
    {
        try
        {
            基材選項 Data = 基材選項Controller.Select(oid);
            基材選項 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 基材選項();
            }
            if (!string.IsNullOrWhiteSpace(ddl基材.SelectedValue))
            {
                int data = Convert.ToInt32(ddl基材.SelectedValue);
                主表.類型 = data;
            }

            //主表.材料 = HttpUtility.HtmlEncode(ddl材料.SelectedValue);
            主表.材料 = HttpUtility.HtmlEncode(txt材料.Text);
            主表.英文代碼 = HttpUtility.HtmlEncode(txt英文代碼.Text);

            if (!string.IsNullOrEmpty(txt排序.Text))
            {
                string 排序 = HttpUtility.HtmlEncode(txt排序.Text);
                主表.排序 = Convert.ToInt32(排序);
            }

            主表.備註 = HttpUtility.HtmlEncode(txt備註.Text);
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = 基材選項Controller.Update(基材選項Controller.entity, 主表);
            }
            else
            {
                ID = 基材選項Controller.Add(主表);
            }
            return 0;
        }
        catch (Exception ce)
        {
            throw ce;
        }
    }

    #endregion

    private void ShowMsg_DirectPage(string msgstr, string direct_option = "y")
    {
        string just_direct = "location.href='../Pages/PRS_BaseMaterial.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

}