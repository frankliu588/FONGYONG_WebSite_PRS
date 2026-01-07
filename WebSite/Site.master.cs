using System;
using System.Collections.Generic;
using System.Security.Claims;
using System.Security.Principal;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class SiteMaster : MasterPage
{
    private const string AntiXsrfTokenKey = "__AntiXsrfToken";
    private const string AntiXsrfUserNameKey = "__AntiXsrfUserName";
    private string _antiXsrfTokenValue = null;

    protected void Page_Init(object sender, EventArgs e)
    {
        // The code below helps to protect against XSRF attacks
        //var requestCookie = Request.Cookies[AntiXsrfTokenKey];
        //Guid requestCookieGuidValue;
        //if (requestCookie != null && Guid.TryParse(requestCookie.Value, out requestCookieGuidValue))
        //{
        //    // Use the Anti-XSRF token from the cookie
        //    _antiXsrfTokenValue = requestCookie.Value;
        //    Page.ViewStateUserKey = _antiXsrfTokenValue;
        //}
        //else
        //{
        //    // Generate a new Anti-XSRF token and save to the cookie
        //    _antiXsrfTokenValue = Guid.NewGuid().ToString("N");
        //    Page.ViewStateUserKey = _antiXsrfTokenValue;

        //    var responseCookie = new HttpCookie(AntiXsrfTokenKey)
        //    {
        //        HttpOnly = true,
        //        Value = _antiXsrfTokenValue
        //    };
        //    if (FormsAuthentication.RequireSSL && Request.IsSecureConnection)
        //    {
        //        responseCookie.Secure = true;
        //    }
        //    Response.Cookies.Set(responseCookie);
        //}

        Page.PreLoad += master_Page_PreLoad;
    }

    protected void master_Page_PreLoad(object sender, EventArgs e)
    {
        //if (!IsPostBack)
        //{
        //    // Set Anti-XSRF token
        //    ViewState[AntiXsrfTokenKey] = Page.ViewStateUserKey;
        //    ViewState[AntiXsrfUserNameKey] = Context.User.Identity.Name ?? String.Empty;
        //}
        //else
        //{
        //    // Validate the Anti-XSRF token
        //    if ((string)ViewState[AntiXsrfTokenKey] != _antiXsrfTokenValue
        //        || (string)ViewState[AntiXsrfUserNameKey] != (Context.User.Identity.Name ?? String.Empty))
        //    {
        //        throw new InvalidOperationException("Validation of Anti-XSRF token failed.");
        //    }
        //}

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

    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Unnamed_LoggingOut(object sender, LoginCancelEventArgs e)
    {
        Context.GetOwinContext().Authentication.SignOut();
    }

}