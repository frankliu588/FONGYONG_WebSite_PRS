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

//目前此頁沒使用，因為此系統不需要帳號相關管理，給定預設權限即可。

public partial class Pages_PRS_SystemManagement : System.Web.UI.Page
{
    private static string 程式編號 = "8";
    protected static string 頁面名稱 = "系統帳號管理功能";
    private static List<Modelclass.PropDisplay> DisplayList = new List<Modelclass.PropDisplay>();

    private void init()
    {
        RadioButtonList[] rblst = {rb0001, rb0002, rb0003, rb0004, rb0005,
                                   rb0101, rb0102,
                                   rb0901, rb0902
                                    };
        //string[] data_idx = { "0", "1", "2", "3", "4", "5",
        //                      "6", "7",
        //                      "8", "9"
        //                           };
        //DisplayList.Clear();
        //for (int i = 0; i < rblst.Length; i++)
        //{
        //    Modelclass.PropDisplay pd = new Modelclass.PropDisplay();

        //    pd.rb = rblst[i];
        //    pd.權限代碼 = data_idx[i];
        //    DisplayList.Add(pd);
        //}
        DisplayList = Funclass.Assign(rbl: rblst.ToList());

        Session["CodeIDX"] = 程式編號;
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        init();

        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();

            //check sessioID是否有0802權限
            if (!string.IsNullOrWhiteSpace((string)Session["ID"]))
            {
                //string expressid = (string)Session["ID"];
                //if (!CheckAuthority(expressid) && expressid.ToLower() != "tiladmin")
                //{
                //    Response.Write(string.Format("<script language='javascript'>alert('此帳號無此頁權限!!');location.href='../login.aspx'</script>")); Response.End();
                //}
            }
            else
            {
                Response.Write(string.Format("<script language='javascript'>alert('請先登入!!');location.href='../login.aspx'</script>")); Response.End();
            }


            loadDataName();

            //foreach (RadioButtonList a in rbList)
            //{
            //    a.Items.Add(new ListItem("啟用", "1"));
            //    a.Items.Add(new ListItem("關閉", "0"));

            //    //a.Items[1].Selected = true;
            //    //if (a.ID == "rb0402")
            //    //{
            //    //    a.Items.Add(new ListItem("異動", "2"));
            //    //    a.Items.Add(new ListItem("列印", "3"));
            //    //}
            //}


            rbchkAll.Items.Add(new ListItem("全啟用", "1"));
            rbchkAll.Items.Add(new ListItem("全關閉", "0"));


        }

        foreach (RadioButtonList a in DisplayList.Select(x => x.rb).ToArray())
        {
            for (int i = 0; i < a.Items.Count; i++)
            {
                a.Items[i].Attributes.Add("class", "radio radio-inline");
            }
        }
        for (int i = 0; i < rbchkAll.Items.Count; i++)
        {
            rbchkAll.Items[i].Attributes.Add("class", "checkbox checkbox-inline");
        }
        for (int i = 0; i < rb是否停用.Items.Count; i++)
        {
            rb是否停用.Items[i].Attributes.Add("class", "checkbox checkbox-inline");
        }

        //SetCheckBoxStyle(chk0402);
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
        ddlIDList.DataSource = 使用者資料表Controller.GetUserList();

        ddlIDList.DataTextField = "Value";
        ddlIDList.DataValueField = "Key";
        ddlIDList.DataBind();
        ddlIDList.Items.Insert(0, new ListItem("請選擇", ""));
    }

    protected void rbchkAll_SelectedIndexChanged(object sender, EventArgs e)
    {
        reload(rbchkAll.SelectedValue);
    }

    protected void ddlIDList_SelectedIndexChanged(object sender, EventArgs e)
    {
        //if (ddlIDList.SelectedItem.Text.Contains("已指定"))
        //{
        //    btnloadData.Visible = true;
        //}
        //else
        //{
        //    btnloadData.Visible = false;
        //}
    }

    private void reload(string val = "1")
    {
        foreach (Modelclass.PropDisplay pd in DisplayList)
        {
            if (val == "1")
            {
                pd.rb.SelectedValue = "y";
            }
            else
                pd.rb.SelectedValue = "n";
        }
    }
    protected void btnLoadData_Click(object sender, EventArgs e)
    {
        var usrdata = 使用者資料表Controller.Select(ddlIDList.SelectedValue);
        if (usrdata != null)
        {
            txt姓名.Text = usrdata.姓名;
            txt帳號.Text = usrdata.帳號;

            txt單位名稱.Text = usrdata.單位名稱;
            txt分機.Text = usrdata.分機;
            txtEMAIL.Text = usrdata.EMAIL;
            rb是否停用.SelectedValue = usrdata.是否停用;

            List<string> data = usrdata.使用權限.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries).ToList();
            foreach (Modelclass.PropDisplay pd in DisplayList)
            {
                if (data.Any(x => pd.權限代碼.Contains(x)))
                {
                    pd.rb.SelectedValue = "y";
                }
                else
                    pd.rb.SelectedValue = "n";
            }
        }
    }

    //loadLINELITMIT(ddlExpress.SelectedValue);
    //DataTable data = Sqlclass.GetWEBSYSMANAGE_Data(ddlExpress.SelectedValue);
    //if (data != null && data.Rows.Count > 0)
    //{
    //    //RadioButtonList[] rbList = { rb0101, rb0102, rb0201, rb0301, rb0401, rb0402
    //    //                        , rb0501, rb0502, rb0503, rb0504, rb0505
    //    //                        , rb0601, rb0602, rb0603, rb0604, rb0605
    //    //                        , rb0701, rb0702, rb0703, rb0704, rb0705
    //    //                        , rb0801, rb0802,rb0803
    //    //                        , rb0001, rb0002, rb0003, rb0004, rb0005
    //    //                        };
    //    //string[] colitemname = { "U0101", "U0102", "U0201", "U0301", "U0401", "U0402"
    //    //                       , "U0501", "U0502", "U0503", "U0504", "U0505"
    //    //                       , "U0601", "U0602", "U0603", "U0604", "U0605"
    //    //                       , "U0701", "U0702", "U0703", "U0704", "U0705"
    //    //                       , "U0801", "U0802", "U0803"
    //    //                       , "U0001", "U0002", "U0003", "U0004", "U0005"
    //    //                       };
    //    for (int i = 0; i < colitemname.Length; i++)
    //    {
    //        if (colitemname[i] == "U0402")
    //        {
    //            string colprop = data.Rows[0][colitemname[i]].ToString();
    //            if (colprop.Length == 3)
    //            {
    //                string r0402 = colprop.Substring(0, 1);
    //                string c0402_異動 = colprop.Substring(1, 1);
    //                string c0402_列印 = colprop.Substring(2, 1);

    //                rb0402.SelectedValue = r0402;
    //                chk0402_異動.Checked = c0402_異動 == "1" ? true : false;
    //                chk0402_列印.Checked = c0402_列印 == "1" ? true : false;
    //            }
    //            else if (colprop.Length == 1)
    //            {
    //                rb0402.SelectedValue = colprop;
    //                chk0402_異動.Checked = false;
    //                chk0402_列印.Checked = false;
    //            }
    //        }
    //        else
    //        {
    //            rbList[i].SelectedValue = data.Rows[0][colitemname[i]].ToString();
    //        }

    //    }
    //}

    //0803載入另外判斷權限-不納入原有判斷內
    //bool exist0803 = Sqlclass.Check0803ExpressExist(ddlExpress.SelectedValue, "");
    //資料交換紀錄查詢Area.Visible = exist0803;
    //if (exist0803)
    //{
    //    string stat = Sqlclass.Get0803ExpressSTATE(ddlExpress.SelectedValue);
    //    rb0803.SelectedValue = stat == "Y" ? "1" : "0";
    //}
    protected void btnSaveData_Click(object sender, EventArgs e)
    {
        if (ddlIDList.SelectedValue == "")
        {
            string 傳回字串1 = "請選擇【帳號名稱】!!";
            string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                               alert('{0}');</script>", 傳回字串1);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
            return;
        }

        foreach (Modelclass.PropDisplay pd in DisplayList)
        {
            if (pd.rb.SelectedValue == "")
            {
                string 傳回字串1 = "請選擇功能啟用或關閉!!";
                string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                               alert('{0}');</script>", 傳回字串1);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
                return;
            }
        }

        try
        {
            string 傳回值 = string.Empty;
            var usrdata = 使用者資料表Controller.Select(ddlIDList.SelectedValue);
            if (usrdata != null)
            {
                string 權限list = string.Join(",", DisplayList.Where(x => x.rb.SelectedValue == "y").Select(x => x.權限代碼));
                usrdata.使用權限 = 權限list;
                //------
                usrdata.姓名 = HttpUtility.HtmlEncode(txt姓名.Text);
                usrdata.帳號 = HttpUtility.HtmlEncode(txt帳號.Text);

                //usrdata.密碼 = PRSEntities.DesEncrypt(HttpUtility.HtmlEncode(txt密碼.Text));

                usrdata.單位名稱 = HttpUtility.HtmlEncode(txt單位名稱.Text);
                usrdata.分機 = HttpUtility.HtmlEncode(txt分機.Text);
                usrdata.EMAIL = HttpUtility.HtmlEncode(txtEMAIL.Text);
                usrdata.是否停用 = rb是否停用.SelectedValue;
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

                loadDataName();
            }
        }
        catch (Exception ce)
        {
            string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                                   alert('{0}');</script>", ce.Message);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
        }




    }

    protected void btnAddData_Click(object sender, EventArgs e)
    {
        if (ddlIDList.SelectedValue != "")
        {
            string 傳回字串1 = "新增帳號不須選擇【帳號名稱】!!";
            string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                               alert('{0}');</script>", 傳回字串1);
            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
            return;
        }
        foreach (Modelclass.PropDisplay pd in DisplayList)
        {
            if (pd.rb.SelectedValue == "")
            {
                string 傳回字串1 = "請選擇功能啟用或關閉!!";
                string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                               alert('{0}');</script>", 傳回字串1);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);
                return;
            }
        }

        try
        {
            string 傳回值 = string.Empty;
            使用者資料表 usrdata = new 使用者資料表();

            string 權限list = string.Join(",", DisplayList.Where(x => x.rb.SelectedValue == "y").Select(x => x.權限代碼));
            usrdata.使用權限 = 權限list;
            //------
            usrdata.使用者編號 = 使用者資料表Controller.GetNewUserID();
            usrdata.姓名 = HttpUtility.HtmlEncode(txt姓名.Text);
            usrdata.帳號 = HttpUtility.HtmlEncode(txt帳號.Text);

            usrdata.密碼 = PRSEntities.DesEncrypt("123");//新增密碼給預設

            usrdata.單位名稱 = HttpUtility.HtmlEncode(txt單位名稱.Text);
            usrdata.分機 = HttpUtility.HtmlEncode(txt分機.Text);
            usrdata.EMAIL = HttpUtility.HtmlEncode(txtEMAIL.Text);
            usrdata.是否停用 = rb是否停用.SelectedValue;
            //-----
            usrdata.建立時間 = DateTime.Now;
            usrdata.建立人員 = Session["ID"].ToString();
            usrdata.修改時間 = DateTime.Now;
            usrdata.修改人員 = Session["ID"].ToString();

            傳回值 = 使用者資料表Controller.Add(usrdata);


            if (傳回值 != "")
            {
                string 傳回字串1 = "新增使用者帳號成功。預設密碼為123，為了安全性請登入後變更密碼!!";
                string 傳回SCRIPT = string.Format(@"<script type=""text/javascript"">
                                                   alert('{0}');</script>", 傳回字串1);
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "傳回字串", 傳回SCRIPT, false);

                loadDataName();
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