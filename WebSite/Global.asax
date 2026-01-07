<%@ Application Language="C#" %>
<%@ Import Namespace="WebSite2" %>
<%@ Import Namespace="System.Web.Optimization" %>
<%@ Import Namespace="System.Web.Routing" %>

<script RunAt="server">

    void Application_Start(object sender, EventArgs e)
    {
        RouteConfig.RegisterRoutes(RouteTable.Routes);
        BundleConfig.RegisterBundles(BundleTable.Bundles);
    }

    void Application_End(object sender, EventArgs e)
    {
        //  應用程式關閉時執行的程式碼
        if (Request != null && Request.IsAuthenticated == true)
        {
            FormsAuthentication.SignOut();
            Response.Cookies["UserInfo"].Expires = DateTime.Now;
        }

    }

    void Session_End(object sender, EventArgs e)
    {
        // 工作階段結束時執行的程式碼。 
        // 注意: 只有在 Web.config 檔將 sessionstate 模式設定為 InProc 時，
        // 才會引發 Session_End 事件。如果將工作階段模式設定為 StateServer 
        // 或 SQLServer，就不會引發這個事件。
        try
        {
            if (Request != null && Request.IsAuthenticated == true)
            {
                Session["ID"] = "";
                Session["UserName"] = "";
                Session["LoginID"] = "";
                //Session["BoxNo"] = "";
                //Session["SameBox"] = "";

                FormsAuthentication.SignOut();
                Response.Cookies["UserInfo"].Expires = DateTime.Now;
            }
        }
        catch
        {

        }
    }

    //protected void Application_AuthenticateRequest(Object sender, EventArgs e)
    //{
    //    if (Request != null && Request.IsAuthenticated == true)
    //    {
    //        IsAuth = true;
    //        sUserCode = Context.User.Identity.Name;
    //    }
    //    else
    //    {
    //        FormsAuthentication.SetAuthCookie(sUserCode, false);
    //        Response.Redirect("Home/default.aspx");
    //    }
    //}
</script>
