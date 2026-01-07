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

public partial class PRS_CureOption_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "固化行程維護編輯";
    private static string 程式編號 = "1";
    PRSEntities entities = new PRSEntities();

    int oid;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            LoadSelectData();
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
                Load固化行程維護(Convert.ToInt32(oid));
            }

        }
    }

    private void LoadSelectData()
    {
        Dictionary<string, string> dicGlue = 固化行程選項Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new ListItem("All", ""));

    }

    private void Load固化行程維護(int oid)
    {
        固化行程選項 data = 固化行程選項Controller.Select(oid);
        if (data != null)
        {
            ddl主類別.SelectedValue = HttpUtility.HtmlDecode(data.主類別);
            //Load固化條件();

            //ddl固化條件.SelectedValue = HttpUtility.HtmlDecode(data.固化條件);
            txt固化條件.Text = HttpUtility.HtmlDecode(data.固化條件);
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
            ID = Save固化行程維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save固化行程維護(int oid)
    {
        try
        {
            固化行程選項 Data = 固化行程選項Controller.Select(oid);
            固化行程選項 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 固化行程選項();
            }

            主表.主類別 = HttpUtility.HtmlEncode(ddl主類別.SelectedValue);
            //主表.固化條件 = HttpUtility.HtmlEncode(ddl固化條件.SelectedValue);
            主表.固化條件 = HttpUtility.HtmlEncode(txt固化條件.Text);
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
                ID = 固化行程選項Controller.Update(固化行程選項Controller.entity, 主表);
            }
            else
            {
                ID = 固化行程選項Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_CureOption.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        //Load固化條件();
    }
    //private void Load固化條件()
    //{
    //    ddl固化條件.Items.Clear();
    //    string 主類別data = ddl主類別.SelectedValue;
    //    if (!string.IsNullOrWhiteSpace(主類別data))
    //    {
    //        List<string> dicGlueSub = 固化行程選項Controller.SelectListBy主類別(主類別data).OrderBy(x => x.排序).Select(x => x.固化條件).ToList();
    //        if (dicGlueSub != null)
    //        {
    //            ddl固化條件.DataSource = dicGlueSub;
    //            //ddl主類別.DataValueField = "Key";
    //            //ddl主類別.DataTextField = "Value";
    //            ddl固化條件.DataBind();
    //        }
    //    }
    //    else
    //    {
    //        ddl固化條件.Items.Clear();
    //    }
    //    ddl固化條件.Items.Insert(0, new ListItem("All", ""));
    //}
}