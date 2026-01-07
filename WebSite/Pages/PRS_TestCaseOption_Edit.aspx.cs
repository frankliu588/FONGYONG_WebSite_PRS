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

public partial class PRS_TestCaseOption_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "測試條件維護編輯";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();

    int oid;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            init();
            LoadData();
        }
        Session["CodeIDX"] = 程式編號;
    }

    private void init()
    {
        Dictionary<string, string> dicGlue = 測試條件選項Controller.GetAll主類別();
        ddl測試項目.DataSource = dicGlue;
        ddl測試項目.DataValueField = "Key";
        ddl測試項目.DataTextField = "Value";
        ddl測試項目.DataBind();
        //ddl測試項目.Items.Insert(0, new ListItem("", ""));
    }

    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            if (!string.IsNullOrWhiteSpace(oid) && oid != "0")
            {
                Load測試條件維護(Convert.ToInt32(oid));
            }
        }
    }

    private void Load測試條件維護(int oid)
    {
        測試條件選項 data = 測試條件選項Controller.Select(oid);
        if (data != null)
        {
            ddl測試項目.SelectedValue = HttpUtility.HtmlDecode(data.測試項目);

            txt測試子項目.Text = HttpUtility.HtmlDecode(data.測試子項目);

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
            ID = Save測試條件維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save測試條件維護(int oid)
    {
        try
        {
            測試條件選項 Data = 測試條件選項Controller.Select(oid);
            測試條件選項 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 測試條件選項();
            }

            主表.測試項目 = HttpUtility.HtmlEncode(ddl測試項目.SelectedValue);
            //主表.測試子項目 = HttpUtility.HtmlEncode(ddl測試子項目.SelectedValue);
            主表.測試子項目 = HttpUtility.HtmlEncode(txt測試子項目.Text);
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
                ID = 測試條件選項Controller.Update(測試條件選項Controller.entity, 主表);
            }
            else
            {
                ID = 測試條件選項Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_TestCaseOption.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

}