using Microsoft.AspNet.Identity;
using Microsoft.Owin.Security;
using System;
using System.Web;
using System.Web.UI;
using WebSite2;
using Controller;
using System.Web.Security;

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Security;
using System.Text;
using System.Web.Configuration;

public partial class Login_OLD : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //RegisterHyperLink.NavigateUrl = "Register";
        //OpenAuthLogin.ReturnUrl = Request.QueryString["ReturnUrl"];
        //var returnUrl = HttpUtility.UrlEncode(Request.QueryString["ReturnUrl"]);
        //if (!String.IsNullOrEmpty(returnUrl))
        //{
        //    RegisterHyperLink.NavigateUrl += "?ReturnUrl=" + returnUrl;
        //}
    }

    protected void LogIn(object sender, EventArgs e)
    {
        string test = string.Empty;

        //bool check_ok = Sqlclass.連線確認帳號是否存在(UserName.Text, Password.Text);
        //if (check_ok)
        //{
        //    var url = String.Format("Pages/Menu.aspx");
        //    Response.Redirect(url);
        //}
        //else
        //{
        //    FailureText.Text = "錯誤使用者或密碼..";
        //    ErrorMessage.Visible = true;
        //}


        //if (IsValid)
        //{
        //    // Validate the user password
        //    var manager = new UserManager();
        //    ApplicationUser user = manager.Find(UserName.Text, Password.Text);
        //    if (user != null)
        //    {
        //        IdentityHelper.SignIn(manager, user, RememberMe.Checked);
        //        IdentityHelper.RedirectToReturnUrl(Request.QueryString["ReturnUrl"], Response);
        //    }
        //    else
        //    {
        //        FailureText.Text = "Invalid username or password.";
        //        ErrorMessage.Visible = true;
        //    }
        //}

        //if (IsValid)
        //{
        //    bool check_ok = Sqlclass.連線確認帳號是否存在(UserName.Text, Password.Text);
        //    if (check_ok)
        //    {
        //        Context.GetOwinContext().Authentication.SignIn();
        //        FormsAuthentication.SetAuthCookie(UserName.Text, false);

     

        //        Response.Redirect("Pages/Menu.aspx");
                //IdentityHelper.RedirectToReturnUrl("/Pages/Menu.aspx", Response);

                //var manager = new UserManager();
                //var user = new ApplicationUser() { UserName = UserName.Text };
                //IdentityResult result = manager.Create(user, Password.Text);
                //if (result.Succeeded)
                //{
                //    IdentityHelper.SignIn(manager, user, isPersistent: false);
                //    IdentityHelper.RedirectToReturnUrl("/Pages/Menu.aspx", Response);
                //}
                //else
                //{
                //    foreach (var error in result.Errors)
                //    {
                //        ModelState.AddModelError("", error);
                //    }
                //    FailureText.Text = "ERROR";
                //    ErrorMessage.Visible = true;
                    
                //    Response.End();
                //}
            //}
            //else
            //{
            //    FailureText.Text = "錯誤帳號或密碼!!";
            //    ErrorMessage.Visible = true;
            //}

            //if (check_ok)
            //{
            //    Context.GetOwinContext().Authentication.SignIn();
            //    FormsAuthentication.SetAuthCookie(UserName.Text, false);
            //    IdentityHelper.SignIn(manager, user, RememberMe.Checked);
            //    IdentityHelper.RedirectToReturnUrl(Request.QueryString["ReturnUrl"], Response);
            //    //Context.User.Identity.Name = UserName.Text;

            //    //var url = String.Format("Pages/Menu.aspx");
            //    //Response.Redirect(url);

            //}
            //else
            //{

            //}
        //}
    }


    protected void Login1_Authenticate(object sender, AuthenticateEventArgs e)
    {
        TextBox UserName = (TextBox)Login1.FindControl("UserName");
        TextBox Password = (TextBox)Login1.FindControl("Password");
        Literal FailureText = (Literal)Login1.FindControl("FailureText");

        // 檢查必填欄位
        //if (UserName.Text.Trim() == "")
        //{ Response.Write("<script language='javascript'>alert('請輸入帳號!!');history.back();</script>"); Response.End(); }


        //// 檢查是否有填入密碼
        //if (Password.Text.Trim() == "")
        //{ Response.Write("<script language='javascript'>alert('請輸入密碼!!');history.back();</script>"); Response.End(); }


        ////Modify by Johnes define:測試 不需加入驗證碼加快程式debug速度

        //// 檢查是否有填入驗證碼
        //if (txtCheckCode.Text.Trim() == "")
        //{ Response.Write("<script language='javascript'>alert('請輸入驗證碼!!');history.back();</script>"); Response.End(); }



        //if (Session["CheckCode"] == null)
        //{ Response.Write("<script language='javascript'>alert('驗證碼過期，請重新登入!!');location.href='Login.aspx';</script>"); Response.End(); }


        //利用Session驗證
        //if (String.Compare(Session["CheckCode"].ToString(), txtCheckCode.Text, false) != 0)
        //{ Response.Write("<script language='javascript'>alert('驗證碼錯誤，請重新輸入!!');history.back();</script>"); Response.End(); }


        //bool check_ok = Sqlclass.連線確認帳號是否存在(UserName.Text, Password.Text);

        bool check_ok = false;
        if (check_ok)
        {
            Session["UserName"] = UserName.Text;
            e.Authenticated = true;

            // 執行FormsAuthentication.RedirectFromLoginPage，並且將是否記住帳號一併處理   
            FormsAuthentication.RedirectFromLoginPage(UserName.Text, false);

            if (Request.QueryString["ReturnUrl"] != null)
            {
                //e.Authenticated = true;
                Response.Redirect(Request.QueryString["ReturnUrl"]);
            }
            else
            {
                //Modify by Johnes 2013/10/27 define:密碼修改檢查-使用者登入時，成功登入後，系統檢查是否敲入密碼為(大寫+小寫+數字)的組合
                //bool bDetectPassword = false;
                //bDetectPassword = _DetectPassword(Password.Text);

                //if (bDetectPassword == true)
                //{
                    Session["ValitePassword"] = "true";
                    //Response.Redirect("~/Pages/Menu.aspx");

                    var url = String.Format("Pages/Menu.aspx");
                    Response.Redirect(url);

                    Response.End();
                //}
                //else
                //{
                //    Session["ValitePassword"] = "false";
                //    Response.Redirect("UserUpdatePassword.aspx");
                //}

                //Response.Redirect("Main.aspx");
            }
            try
            {
                int setTime = int.Parse(WebConfigurationManager.AppSettings["SessionTimeout"].ToString());
                Session.Timeout = setTime;
            }
            catch
            {
                Session.Timeout = 60;
            }

        }
        else
        { 
            FailureText.Text = "錯誤帳號或密碼!!";
           //ErrorMessage.Visible = true;
            Response.Write("<script language='javascript'>alert('錯誤帳號或密碼!!');history.back();</script>"); Response.End(); }

    }
}