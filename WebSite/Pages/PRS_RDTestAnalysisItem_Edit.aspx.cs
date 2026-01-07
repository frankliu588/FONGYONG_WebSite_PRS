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

public partial class PRS_RDTestAnalysisItem_Edit : System.Web.UI.Page
{
    protected static string 頁面名稱 = "RD分析測試項目編輯";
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
                LoadRD測試分析項目表(Convert.ToInt32(oid));
            }
        }
    }

    private void LoadRD測試分析項目表(int oid)
    {
        RD測試分析項目表 data = RD測試分析項目表Controller.Select(oid);
        if (data != null)
        {
            txt特性項目.Text = HttpUtility.HtmlDecode(data.特性項目);
            txt英文代碼.Text = HttpUtility.HtmlDecode(data.英文代碼);
            txt註解.Text = HttpUtility.HtmlDecode(data.註解);
            txt使用機器方法.Text = HttpUtility.HtmlDecode(data.使用機器方法);

            類型_E.Checked = data.類別E == "1" ? true : false;
            類型_O.Checked = data.類別O == "1" ? true : false;
            類型_PU.Checked = data.類別PU == "1" ? true : false;
            類型_S1.Checked = data.類別S1 == "1" ? true : false;
            類型_S2.Checked = data.類別S2 == "1" ? true : false;
            類型_SG.Checked = data.類別SG == "1" ? true : false;
            類型_UV.Checked = data.類別UV == "1" ? true : false;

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
            ID = Save測試分析項目表(Convert.ToInt32(oid));
        }
    }

    #region 儲存
    private int Save測試分析項目表(int oid)
    {
        try
        {
            RD測試分析項目表 Data = RD測試分析項目表Controller.Select(oid);
            RD測試分析項目表 主表 = null;
            if (Data != null)
            {
                主表 = Data;
            }
            else
            {
                主表 = new RD測試分析項目表();
            }

            主表.特性項目 = HttpUtility.HtmlEncode(txt特性項目.Text);
            主表.英文代碼 = HttpUtility.HtmlEncode(txt英文代碼.Text);

            主表.類別E = 類型_E.Checked ? "1" : "0";
            主表.類別O = 類型_O.Checked ? "1" : "0";
            主表.類別PU = 類型_PU.Checked ? "1" : "0";
            主表.類別S1 = 類型_S1.Checked ? "1" : "0";
            主表.類別S2 = 類型_S2.Checked ? "1" : "0";
            主表.類別SG = 類型_SG.Checked ? "1" : "0";
            主表.類別UV = 類型_UV.Checked ? "1" : "0";

            //if (!string.IsNullOrEmpty(txt排序.Text))
            //{
            //    string 排序 = HttpUtility.HtmlEncode(txt排序.Text);
            //    主表.排序 = Convert.ToInt32(排序);
            //}
            主表.使用機器方法 = HttpUtility.HtmlEncode(txt使用機器方法.Text);
            主表.註解 = HttpUtility.HtmlEncode(txt註解.Text);
            主表.修改時間 = DateTime.Now;
            主表.修改人員 = (string)Session["ID"].ToString();

            int ID = 0;
            if (Data != null)
            {
                ID = RD測試分析項目表Controller.Update(RD測試分析項目表Controller.entity, 主表);
            }
            else
            {
                ID = RD測試分析項目表Controller.Add(主表);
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
        string just_direct = "location.href='../Pages/PRS_RDTestAnalysisItem.aspx';";
        string just_back = "history.back();";
        msgstr = msgstr.Replace("'", "").Replace('"', '”').Replace("(", "（").Replace(")", "）").Replace(";", "；");
        Response.Write(string.Format("<script language='javascript'>alert('{0}!!');{1}</script>", msgstr.ToString(), direct_option == "y" ? just_direct : just_back)); Response.End();
    }

}