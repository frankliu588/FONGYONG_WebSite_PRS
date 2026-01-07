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

public partial class PRS_GlueMaterial_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "膠材類別維護編輯";
    private static string 程式編號 = "0";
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


    private void LoadData()
    {
        if (Request.QueryString["oid"] != null)//edit
        {
            string oid = HttpUtility.HtmlDecode(Request.QueryString["oid"]);
            if (!string.IsNullOrWhiteSpace(oid) && oid != "0")
            {
                Load膠材類別維護(Convert.ToInt32(oid));

            }

        }
    }

    private void init()
    {
        Dictionary<string, string> dicGlue = 膠材類別維護Controller.GetAll主類別();
        ddl主類別.DataSource = dicGlue;
        ddl主類別.DataValueField = "Key";
        ddl主類別.DataTextField = "Value";
        ddl主類別.DataBind();
        ddl主類別.Items.Insert(0, new System.Web.UI.WebControls.ListItem("Select", ""));
    }
    private void Load膠材類別維護(int oid)
    {
        膠材類別維護 data = 膠材類別維護Controller.Select(oid);
        if (data != null)
        {
            //txt主類別.Text = HttpUtility.HtmlDecode(data.主類別);
            //txt次類別.Text = HttpUtility.HtmlDecode(data.次類別);
            //txt子類別.Text = HttpUtility.HtmlDecode(data.子類別);
            ddl主類別.SelectedValue = HttpUtility.HtmlEncode(data.主類別);
            主類別Change(ddl主類別.SelectedValue);

            ddl次類別.SelectedValue = HttpUtility.HtmlEncode(data.次類別);
            次類別Change();

            ddl子類別.SelectedValue = HttpUtility.HtmlEncode(data.子類別);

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
            ID = Save膠材類別維護(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save膠材類別維護(int oid)
    {
        try
        {
            膠材類別維護 Data = 膠材類別維護Controller.Select(oid);
            膠材類別維護 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new 膠材類別維護();
            }

            主表.主類別 = HttpUtility.HtmlEncode(ddl主類別.SelectedValue);
            主表.次類別 = HttpUtility.HtmlEncode(ddl次類別.SelectedValue);
            主表.子類別 = HttpUtility.HtmlEncode(ddl子類別.SelectedValue);
            主表.備註 = HttpUtility.HtmlEncode(txt備註.Text);
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = 膠材類別維護Controller.Update(膠材類別維護Controller.entity, 主表);
            }
            else
            {
                ID = 膠材類別維護Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_GlueMaterial.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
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

    protected void ddl主類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        string data = ddl主類別.SelectedValue;
        主類別Change(data);
    }


    protected void ddl次類別_SelectedIndexChanged(object sender, EventArgs e)
    {
        次類別Change();
    }
}