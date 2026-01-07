using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using NPOI.HSSF.UserModel;
using NPOI.SS.UserModel;
using Oracle.ManagedDataAccess.Client;
using System.Text;
using Controller;
using NPOI.SS.Formula.Functions;
using PRSDataFactory;
using System.Security.Cryptography;

public partial class Pages_PRS_ChangePassword : System.Web.UI.Page
{
    protected static string 頁面名稱 = "變更密碼";
    private static string 程式編號 = "7";
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();

            //if (!string.IsNullOrWhiteSpace((string)Session["ID"]))
            //{
            //    //string expressid = (string)Session["ID"];
            //    //if (!CheckAuthority(expressid) && expressid.ToLower() != "tiladmin")
            //    //{
            //    //    Response.Write(string.Format("<script language='javascript'>alert('此帳號無此頁權限!!');location.href='../login.aspx'</script>")); Response.End();
            //    //}
            //}
            //else
            //{
            //    Response.Write(string.Format("<script language='javascript'>alert('請先登入!!');location.href='../login.aspx'</script>")); Response.End();
            //}
            loadDataName();

        }
        Session["CodeIDX"] = 程式編號;
    }

    //private bool CheckAuthority(string expressid)
    //{
    //    bool CheckOk = false;
    //    DataTable dt = Sqlclass.GetWEBSYSMANAGE_Data(expressid);
    //    if (dt != null && dt.Rows.Count > 0)
    //    {
    //        string U802 = dt.Rows[0]["U0802"].ToString();
    //        CheckOk = U802 == "1" ? true : false;
    //    }
    //    return CheckOk;
    //}

    private void loadDataName()
    {
        string ID = (string)Session["ID"];
        txtID.Text = ID;
        var usrdata = 使用者資料表Controller.Select(ID);
        if (usrdata != null)
        {
            txt姓名.Text = usrdata.姓名;
            txt帳號.Text = usrdata.帳號;

            txt單位名稱.Text = usrdata.單位名稱;
            txt分機.Text = usrdata.分機;
            txtEMAIL.Text = usrdata.EMAIL;
        }
    }



    protected void btnSaveData_Click(object sender, EventArgs e)
    {
        try
        {
            string 傳回值 = string.Empty;
            string ID = (string)Session["ID"];
            var usrdata = 使用者資料表Controller.Select(ID);
            if (usrdata != null)
            {
                string txtdata = txtPw.Text;
                usrdata.密碼 = PRSEntities.DesEncrypt(HttpUtility.HtmlEncode(txtdata));
                //-----
                usrdata.修改時間 = DateTime.Now;
                usrdata.修改人員 = Session["ID"].ToString();
                傳回值 = 使用者資料表Controller.Update(使用者資料表Controller.entity, usrdata);
            }

            if (傳回值 != "")
            {
                string 傳回字串1 = "儲存成功!!";
                string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                                   alert('{0}');</script>", 傳回字串1);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
            }
        }
        catch (Exception ce)
        {
            string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                                   alert('{0}');</script>", ce.Message);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
        }

    }
}