using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;
using System.Data;
using System.Text;
using System.Web.Configuration;
using Controller;
using System.Configuration;
using PRSDataFactory;

public partial class MngService_Login : System.Web.UI.Page
{
    private string til_addata = ConfigurationManager.AppSettings["tiladmin"];
    static bool check_ok = false;
    private string EXPRESS_ID = "";
    private string MYUSERNAME = string.Empty;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            lbl程式版本.Text = Sqlclass.取得程式版本();


            if (Request.QueryString["r"] != null || !string.IsNullOrWhiteSpace(Request.QueryString["r"]))
            {
                //string ExpressID = (string)Session["ExpressID"];
                string ID = (string)Session["ID"];
                string LoginID = (string)Session["LoginID"];

                Session["ID"] = "";
                Session["UserName"] = "";
                Session["LoginID"] = "";
            }
            else
            {
                Session["ID"] = "";
                Session["UserName"] = "";
                Session["LoginID"] = "";
            }
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            lblErrorMsg.Text = "";
            //TextBox UserName = (TextBox)Page.FindControl("UserName");
            //TextBox Password = (TextBox)Page.FindControl("Password");
            //TextBox txtCheckCode = (TextBox)Login1.FindControl("txtCheckCode");

            string ExpressID = string.Empty;
            string BoxNo = string.Empty;
            string SameBox = string.Empty;
            string EXPRESSSNAME = string.Empty;
            //try
            //{
            if (string.IsNullOrWhiteSpace(UserName.Text) || string.IsNullOrWhiteSpace(Password.Text)) return;

            string CheckUserName = HttpUtility.HtmlEncode(UserName.Text);
            if (使用者資料表Controller.LoginCheck(CheckUserName, Password.Text))
            {
                //lblErrorMsg.Text = "GOGO!!";
                使用者資料表 usr = 使用者資料表Controller.SelectBy帳號(CheckUserName);
                //判斷帳號是否已停用
                if (usr != null && usr.是否停用 == "N")
                {
                    Session["ID"] = usr.使用者編號;
                    Session["UserName"] = usr.姓名;
                    Session["LoginID"] = usr.帳號;

                    //Context.GetOwinContext().Authentication.SignIn();
                    //FormsAuthentication.SetAuthCookie(usr.使用者編號, false);

                    Response.Redirect("Pages/Menu.aspx");
                }
                else
                {
                    lblErrorMsg.Text = "Account is Disabled!!";
                }
            }
            else
                lblErrorMsg.Text = "Error Account or PIN!!";
            //}
            //catch(Exception ex)
            //{
            //    Log_Error_Controller.Log_Add("登入錯誤錯誤：" + ex.Source, ex.Message, ex.StackTrace, ex.InnerException != null ? ex.InnerException.Message : "", ex.HelpLink);
            //}
        }
    }



    protected void btnCancel_Click(object sender, EventArgs e)
    {
        //TextBox UserName = (TextBox)Login1.FindControl("UserName");
        //TextBox Password = (TextBox)Login1.FindControl("Password");

        UserName.Text = "";
        Password.Text = "";

    }

    protected void btnChangeVerifyCode_Click(object sender, EventArgs e)
    {
        // todo: 改變驗證碼

        //Image imgCheckCode = (Image)Login1.FindControl("imgCheckCode");

        //imgCheckCode.ImageUrl = 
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