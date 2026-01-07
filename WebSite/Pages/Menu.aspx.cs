using Microsoft.AspNet.Identity;
using Microsoft.Owin.Security;
using System;
using System.Web;
using System.Web.UI;
using WebSite2;
using Controller;
using System.Data;
using System.Collections.Generic;
using PRSDataFactory;
using System.Reflection.Emit;
using System.Linq;
using System.Web.UI.WebControls;

public partial class Menu : Page
{
    private static List<Modelclass.PropDisplay> DisplayList = new List<Modelclass.PropDisplay>();
    protected static string porplist = "";
    static DateTime new_date = new DateTime();
    protected void Page_Load(object sender, EventArgs e)
    {
        init();
        if (!IsPostBack)
        {
            lbl使用者.Text = (string)Session["UserName"];
            lbl程式版本.Text = Sqlclass.取得程式版本();
            //string ExpressID = (string)Session["ExpressID"];
            string ID = (string)Session["ID"];
            string LoginID = (string)Session["LoginID"];
            string errmsg = string.Empty;

            porplist = LoadBtn(ID);
            //hid_prop.Value = porplist;

            DateTime dd = HttpContext.Current.Timestamp;
            if (dd >= new_date.AddSeconds(30))//限制30秒內登入紀錄LOG一次，避免DB附載大
            {
                系統_登出入LOG紀錄 lg = new 系統_登出入LOG紀錄();
                lg.登入類型 = "I";
                lg.登入帳號 = LoginID;
                lg.登入IP = 取得IP(this.Context.Request);
                //SysLoginLog_Controller.Add(lg);
                //Sqlclass.Del_LoginoutLog_By30Days(ExpressID);
                new_date = dd;
                //string script = string.Format("SetLblData('{0}');", hid_prop.Value);
                //ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "alert", script, true);
            }

        }

    }

    private void init()
    {
        System.Web.UI.HtmlControls.HtmlGenericControl[] lblList = {
                                    lbl0001, lbl0002,lbl0003,lbl0004, lbl0005
                                    //, lbl0101, lbl0102
                                    , lbl0801, lbl0802 };
        //string[] data_idx = { "0", "1", "2", "3", "4", "5",
        //                      "6", "7",
        //                      "8", "9" };
        //DisplayList.Clear();
        //for (int i = 0; i < lblList.Length; i++)
        //{
        //    Modelclass.PropDisplay pd = new Modelclass.PropDisplay();
        //    pd.lbl = lblList[i];
        //    pd.權限代碼 = data_idx[i];
        //    DisplayList.Add(pd);
        //}
        DisplayList = Funclass.Assign(hgc: lblList.ToList());
    }
    private string LoadBtn(string ID)
    {
        string dd = string.Empty;
        var usrdata = 使用者資料表Controller.Select(ID);
        if (usrdata != null)
        {
            dd = usrdata.使用權限;
            List<string> data = usrdata.使用權限.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries).ToList();

            foreach (Modelclass.PropDisplay pd in DisplayList)
            {
                if (data.Any(x => pd.權限代碼.Contains(x)))
                {
                    pd.lbl.Visible = true;
                }
                else
                    pd.lbl.Visible = false;
            }
        }
        return dd;
    }

    private string 取得IP(HttpRequest request)
    {
        //取得真實IP
        string ClientRealIP = string.Empty;
        string REMOTE_ADDR = string.Empty;
        string REMOTE_PORT = string.Empty;
        if (request.ServerVariables["REMOTE_ADDR"] != null)
        {
            REMOTE_ADDR = request.ServerVariables["REMOTE_ADDR"];
        }
        if (request.ServerVariables["HTTP_X_FORWARDED_FOR"] != null)
        {
            ClientRealIP = request.ServerVariables["HTTP_X_FORWARDED_FOR"];
        }
        if (ClientRealIP == "")
        {
            ClientRealIP = REMOTE_ADDR;
        }
        //if (request.ServerVariables["REMOTE_PORT"] != null)
        //{
        //    REMOTE_PORT = request.ServerVariables["REMOTE_PORT"];
        //}

        return ClientRealIP;
    }
}