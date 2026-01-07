using Controller;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Security.Claims;
using System.Security.Principal;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class MainMaster : MasterPage
{
    private const string AntiXsrfTokenKey = "__AntiXsrfToken";
    private const string AntiXsrfUserNameKey = "__AntiXsrfUserName";
    private string _antiXsrfTokenValue;

    protected void Page_Init(object sender, EventArgs e)
    {
        // The code below helps to protect against XSRF attacks
        var requestCookie = Request.Cookies[AntiXsrfTokenKey];
        Guid requestCookieGuidValue;
        if (requestCookie != null && Guid.TryParse(requestCookie.Value, out requestCookieGuidValue))
        {
            // Use the Anti-XSRF token from the cookie
            _antiXsrfTokenValue = requestCookie.Value;
            Page.ViewStateUserKey = _antiXsrfTokenValue;

            var responseCookie = new HttpCookie(AntiXsrfTokenKey)
            {
                HttpOnly = true,
                Value = _antiXsrfTokenValue,
                Expires = DateTime.Today.AddDays(7)
            };
            if (System.Web.Security.FormsAuthentication.RequireSSL && Request.IsSecureConnection)
            {
                responseCookie.Secure = true;
            }
            Response.Cookies.Set(responseCookie);
        }
        else
        {
            // Generate a new Anti-XSRF token and save to the cookie
            _antiXsrfTokenValue = Guid.NewGuid().ToString("N");
            Page.ViewStateUserKey = _antiXsrfTokenValue;

            var responseCookie = new HttpCookie(AntiXsrfTokenKey)
            {
                HttpOnly = true,
                Value = _antiXsrfTokenValue
                ,
                Expires = DateTime.Today.AddDays(7)
            };
            if (System.Web.Security.FormsAuthentication.RequireSSL && Request.IsSecureConnection)
            {
                responseCookie.Secure = true;
            }
            Response.Cookies.Set(responseCookie);
        }

        Page.PreLoad += master_Page_PreLoad;


        if (string.IsNullOrWhiteSpace((string)Session["ID"]))
        {
            Response.Write(string.Format("<script language='javascript'>alert('Please Login!!');location.href='../login.aspx'</script>")); Response.End();
        }
    }

    protected void master_Page_PreLoad(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Set Anti-XSRF token
            ViewState[AntiXsrfTokenKey] = Page.ViewStateUserKey;
            ViewState[AntiXsrfUserNameKey] = Context.User.Identity.Name ?? String.Empty;

            //check request IP
            //取得真實IP避免有些透過DNS或內部IP連入
            //if (Controller.Sqlclass.判斷IP(Controller.Sqlclass.取得真實IP(Context.Request)))
            //{
            //    Context.Response.ContentType = "text/plain";
            //    string RVal = "您的IP不符合驗證。(IP validation failed.)";
            //    Context.Response.Write(RVal);
            //    Context.Response.Flush();
            //    Context.Response.End();
            //    //throw new InvalidOperationException("您的IP不符合驗證，無法使用本網站。");
            //}
        }
        else
        {
            // Validate the Anti-XSRF token
            if ((string)ViewState[AntiXsrfTokenKey] != _antiXsrfTokenValue
                || (string)ViewState[AntiXsrfUserNameKey] != (Context.User.Identity.Name ?? String.Empty))
            {
                throw new InvalidOperationException("Validation of Anti-XSRF token failed.");
            }
        }

    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserName"] == null || Session["ID"] == null)
        {
            Response.Redirect("~/login.aspx?err=");
        }
        else
        {
            //取得頁面資料
            if (Session["ID"] != null && Context.Request.Url.Segments.Length == 3)
            {
                string[] segdata = Context.Request.Url.Segments[2].Split('_');
                if (segdata.Length == 2)//menu不須處理
                //if (Context.Request.Url.Segments[2].Contains("PRS_"))//只處理PRS_開頭網頁判斷權限-未來要判斷權限從頁面變更CodeIDX與DB增加權限即可。
                {
                    string getID = (string)Session["ID"].ToString();
                    var usrdata = 使用者資料表Controller.Select(getID);
                    if (usrdata == null)
                    {
                        DirectShowMsg(Context);
                    }
                    List<string> data = usrdata.使用權限.Split(new string[] { "," }, StringSplitOptions.RemoveEmptyEntries).ToList();
                    //CodeIDX空或沒資料，暫時允許開放，等頁面指定後即可自動判斷權限，沒資料下一次進入判斷即可。
                    string CodeIdx = (string)(Session["CodeIDX"] ?? "");
                    if (!string.IsNullOrWhiteSpace(CodeIdx) && !data.Contains(CodeIdx))
                    {
                        DirectShowMsg(Context);
                        Session["CodeIDX"] = "";
                    }
                }
            }
        }
    }

    private void DirectShowMsg(HttpContext Context)
    {
        //Context.Response.ContentType = "text/plain";
        string RVal = "<h1>無此頁面權限</h1>";
        Context.Response.Write(RVal);
        Context.Response.Flush();
        Context.Response.End();
    }

    protected void Unnamed_LoggingOut(object sender, LoginCancelEventArgs e)
    {
        Context.GetOwinContext().Authentication.SignOut();
    }
}