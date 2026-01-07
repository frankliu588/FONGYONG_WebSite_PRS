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

public partial class PRS_CureAppearance_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "固化結果維護編輯";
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

    private void LoadSelectData()
    {
        Dictionary<string, string> dicGlue = 固化結果Controller.GetAll外觀結果();
        ddl外觀結果.DataSource = dicGlue;
        ddl外觀結果.DataValueField = "Key";
        ddl外觀結果.DataTextField = "Value";
        ddl外觀結果.DataBind();
        ddl外觀結果.Items.Insert(0, new ListItem("All", ""));
    }
    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            if (!string.IsNullOrWhiteSpace(oid) && oid != "0")
            {
                Load固化結果維護(Convert.ToInt32(oid));
            }

        }
    }

    private void Load固化結果維護(int oid)
    {
        固化結果 data = 固化結果Controller.Select(oid);
        if (data != null)
        {
            ddl外觀結果.SelectedValue = HttpUtility.HtmlDecode(data.外觀結果);
            //Load子項目();

            //ddl子項目.SelectedValue = HttpUtility.HtmlDecode(data.子項目);
            txt子項目.Text= HttpUtility.HtmlDecode(data.子項目);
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
            ID = Save固化結果維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save固化結果維護(int oid)
    {
        try
        {
            固化結果 Data = 固化結果Controller.Select(oid);
            固化結果 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 固化結果();
            }

            主表.外觀結果 = HttpUtility.HtmlEncode(ddl外觀結果.SelectedValue);
            主表.子項目 = HttpUtility.HtmlEncode(txt子項目.Text);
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
                ID = 固化結果Controller.Update(固化結果Controller.entity, 主表);
            }
            else
            {
                ID = 固化結果Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_CureAppearance.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        //Load子項目();
    }

    //private void Load子項目()
    //{
    //    string 主類別data = ddl外觀結果.SelectedValue;
    //    ddl子項目.Items.Clear();
    //    if (!string.IsNullOrWhiteSpace(主類別data))
    //    {
    //        List<string> dicGlueSub = 固化結果Controller.SelectListBy外觀結果(主類別data).OrderBy(x => x.排序).Select(x => x.子項目).ToList();
    //        if (dicGlueSub != null)
    //        {
    //            ddl子項目.DataSource = dicGlueSub;
    //            //ddl主類別.DataValueField = "Key";
    //            //ddl主類別.DataTextField = "Value";
    //            ddl子項目.DataBind();
    //        }
    //    }
    //    ddl子項目.Items.Insert(0, new ListItem("All", ""));
    //}
}