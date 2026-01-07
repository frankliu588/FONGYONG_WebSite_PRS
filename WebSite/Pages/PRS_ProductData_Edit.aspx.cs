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

public partial class PRS_ProductData_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "產品資料維護編輯";
    private static string 程式編號 = "2";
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
                Load產品資料(Convert.ToInt32(oid));
            }
        }
    }

    private void Load產品資料(int oid)
    {
        產品資料表 data = 產品資料表Controller.Select(oid);
        if (data != null)
        {
            txt編號.Text = HttpUtility.HtmlDecode(data.編號);
            txt名稱.Text = HttpUtility.HtmlDecode(data.名稱);
            txt排序.Text = HttpUtility.HtmlDecode(data.排序.ToString());
            txt應用狀況.Text = HttpUtility.HtmlDecode(data.應用狀況);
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
            ID = Save產品資料維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save產品資料維護(int oid)
    {
        try
        {
            產品資料表 Data = 產品資料表Controller.Select(oid);
            產品資料表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 產品資料表();
                主表.修改時間 = DateTime.Now;
                主表.修改人員 = (string)Session["ID"].ToString();
                主表.是否刪除 = "N";
            }

            主表.編號 = HttpUtility.HtmlEncode(txt編號.Text);
            主表.名稱 = HttpUtility.HtmlEncode(txt名稱.Text);
            主表.排序 = string.IsNullOrWhiteSpace(txt排序.Text) ? 0 : Convert.ToInt32(HttpUtility.HtmlEncode(txt排序.Text));
            主表.應用狀況 = HttpUtility.HtmlEncode(txt應用狀況.Text);
            主表.備註 = HttpUtility.HtmlEncode(txt備註.Text);
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = 產品資料表Controller.Update(產品資料表Controller.entity, 主表);
            }
            else
            {
                ID = 產品資料表Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_ProductData.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

}