<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="MngService_Login" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>帳號登入</title>
    <%--<link href="css/css.css" rel="stylesheet" type="text/css">--%>
    <script language="JavaScript" type="text/javascript">
        function Reset() {
            $.Login1_UserName.value = "";
            $.Login1_Password.value = "";
        }

        function doClick(buttonName, e) {

            //the purpose of this function is to allow the enter key to 
            //point to the correct button to click.
            var key;
            if (window.event)
                key = window.event.keyCode;     //IE
            else
                key = e.which;     //firefox



            if (key == 13) {
                //Get the button the user wants to have clicked
                var btn = document.getElementById(buttonName);

                if (btn != null) { //If we find the button click it
                    btn.click();
                    event.keyCode = 0
                }
            }
        }



    </script>
    <%--   <link rel='stylesheet prefetch' href='~/Content/css' type="text/css">--%>
    <script src='Scripts/console_runner.js' type="text/javascript"></script>
    <script src='Scripts/events_runner.js' type="text/javascript"></script>
    <script src='Scripts/css_live_reload_init.js' type="text/javascript"></script>
    <%--   <link rel='stylesheet prefetch' href='Scripts/normalize.min.css' type="text/css">--%>

    <%--    <link href="Bootstrap/strap/inc/plugin/bootstrap/bootstrap.css" rel="stylesheet">
    <link href="Bootstrap/strap/inc/css/icomoon/style.css" rel="stylesheet">
    <link rel="stylesheet" href="Bootstrap/strap/inc/plugin/CopyToClipboard/css/code-box-copy.css">
    <link rel="stylesheet" href="Bootstrap/strap/inc/plugin/bootstrap-select/css/bootstrap-select.css">
    <link href="Bootstrap/strap/inc/css/cf-layout.css" rel="stylesheet">--%>

    <script src='Scripts/prefixfree.min.js' type="text/javascript"></script>

    <style class="cp-pen-styles" type="text/css">
        @import url(https://fonts.googleapis.com/css?family=Open+Sans);

        .btn {
            display: inline-block;
            *display: inline;
            *zoom: 1;
            padding: 4px 10px 4px;
            margin-bottom: 0;
            font-size: 13px;
            line-height: 18px;
            color: #333333;
            text-align: center;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.75);
            vertical-align: middle;
            background-color: #f5f5f5;
            background-image: -moz-linear-gradient(top, #ffffff, #e6e6e6);
            background-image: -ms-linear-gradient(top, #ffffff, #e6e6e6);
            background-image: -webkit-gradient(linear, 0 0, 0 100%, from(#ffffff), to(#e6e6e6));
            background-image: -webkit-linear-gradient(top, #ffffff, #e6e6e6);
            background-image: -o-linear-gradient(top, #ffffff, #e6e6e6);
            background-image: linear-gradient(top, #ffffff, #e6e6e6);
            background-repeat: repeat-x;
            filter: progid:dximagetransform.microsoft.gradient(startColorstr=#ffffff, endColorstr=#e6e6e6, GradientType=0);
            border-color: #e6e6e6 #e6e6e6 #e6e6e6;
            border-color: rgba(0, 0, 0, 0.1) rgba(0, 0, 0, 0.1) rgba(0, 0, 0, 0.25);
            border: 1px solid #e6e6e6;
            -webkit-border-radius: 4px;
            -moz-border-radius: 4px;
            border-radius: 4px;
            -webkit-box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2), 0 1px 2px rgba(0, 0, 0, 0.05);
            -moz-box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2), 0 1px 2px rgba(0, 0, 0, 0.05);
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2), 0 1px 2px rgba(0, 0, 0, 0.05);
            cursor: pointer;
            *margin-left: .3em;
        }

            .btn:hover, .btn:active, .btn.active, .btn.disabled, .btn[disabled] {
                background-color: #e6e6e6;
            }

        .btn-large {
            padding: 9px 14px;
            font-size: 15px;
            line-height: normal;
            -webkit-border-radius: 5px;
            -moz-border-radius: 5px;
            border-radius: 5px;
        }

        .btn:hover {
            color: #333333;
            text-decoration: none;
            background-color: #e6e6e6;
            background-position: 0 -15px;
            -webkit-transition: background-position 0.1s linear;
            -moz-transition: background-position 0.1s linear;
            -ms-transition: background-position 0.1s linear;
            -o-transition: background-position 0.1s linear;
            transition: background-position 0.1s linear;
        }

        .btn-primary, .btn-primary:hover {
            text-shadow: 0 -1px 0 rgba(0, 0, 0, 0.25);
            color: #ffffff;
        }

            .btn-primary.active {
                color: rgba(255, 255, 255, 0.75);
            }

        .btn-primary {
            background-color: #4a77d4;
            background-image: -moz-linear-gradient(top, #6eb6de, #4a77d4);
            background-image: -ms-linear-gradient(top, #6eb6de, #4a77d4);
            background-image: -webkit-gradient(linear, 0 0, 0 100%, from(#6eb6de), to(#4a77d4));
            background-image: -webkit-linear-gradient(top, #6eb6de, #4a77d4);
            background-image: -o-linear-gradient(top, #6eb6de, #4a77d4);
            background-image: linear-gradient(top, #6eb6de, #4a77d4);
            background-repeat: repeat-x;
            filter: progid:dximagetransform.microsoft.gradient(startColorstr=#6eb6de, endColorstr=#4a77d4, GradientType=0);
            border: 1px solid #3762bc;
            text-shadow: 1px 1px 1px rgba(0,0,0,0.4);
            box-shadow: inset 0 1px 0 rgba(255, 255, 255, 0.2), 0 1px 2px rgba(0, 0, 0, 0.5);
        }

            .btn-primary:hover, .btn-primary:active, .btn-primary.active, .btn-primary.disabled, .btn-primary[disabled] {
                filter: none;
                background-color: #4a77d4;
            }

        .btn-block {
            width: 100%;
            display: block;
        }

        * {
            -webkit-box-sizing: border-box;
            -moz-box-sizing: border-box;
            -ms-box-sizing: border-box;
            -o-box-sizing: border-box;
            box-sizing: border-box;
        }

        html {
            width: 100%;
            height: 100%;
            overflow: hidden;
        }

        body {
            width: 100%;
            height: 100%;
            font-family: 'Open Sans', sans-serif;
            background: #092756;
            background: -moz-radial-gradient(0% 100%, ellipse cover, rgba(104,128,138,.4) 10%,rgba(138,114,76,0) 40%),-moz-linear-gradient(top, rgba(57,173,219,.25) 0%, rgba(42,60,87,.4) 100%), -moz-linear-gradient(-45deg, #6eb6de 0%, #483D8B 100%);
            background: -webkit-radial-gradient(0% 100%, ellipse cover, rgba(104,128,138,.4) 10%,rgba(138,114,76,0) 40%), -webkit-linear-gradient(top, rgba(57,173,219,.25) 0%,rgba(42,60,87,.4) 100%), -webkit-linear-gradient(-45deg, #6eb6de 0%,#483D8B 100%);
            background: -o-radial-gradient(0% 100%, ellipse cover, rgba(104,128,138,.4) 10%,rgba(138,114,76,0) 40%), -o-linear-gradient(top, rgba(57,173,219,.25) 0%,rgba(42,60,87,.4) 100%), -o-linear-gradient(-45deg, #6eb6de 0%,#483D8B 100%);
            background: -ms-radial-gradient(0% 100%, ellipse cover, rgba(104,128,138,.4) 10%,rgba(138,114,76,0) 40%), -ms-linear-gradient(top, rgba(57,173,219,.25) 0%,rgba(42,60,87,.4) 100%), -ms-linear-gradient(-45deg, #6eb6de 0%,#483D8B 100%);
            background: -webkit-radial-gradient(0% 100%, ellipse cover, rgba(104,128,138,.4) 10%,rgba(138,114,76,0) 40%), linear-gradient(to bottom, rgba(57,173,219,.25) 0%,rgba(42,60,87,.4) 100%), linear-gradient(135deg, #6eb6de 0%,#483D8B 100%);
            filter: progid:DXImageTransform.Microsoft.gradient( startColorstr='#3E1D6D', endColorstr='#092756',GradientType=1 );
        }

        .login {
            position: absolute;
            top: 50%;
            left: 50%;
            margin: -150px 0 0 -150px;
            width: 300px;
            height: 300px;
        }

            .login h1 {
                color: #fff;
                text-shadow: 0 0 10px rgba(0,0,0,0.3);
                letter-spacing: 1px;
                text-align: center;
            }

        input {
            width: 100%;
            margin-bottom: 10px;
            background: rgba(0,0,0,0.3);
            border: none;
            outline: none;
            padding: 10px;
            font-size: 13px;
            color: #fff;
            text-shadow: 1px 1px 1px rgba(0,0,0,0.3);
            border: 1px solid rgba(0,0,0,0.3);
            border-radius: 4px;
            box-shadow: inset 0 -5px 45px rgba(100,100,100,0.2), 0 1px 1px rgba(255,255,255,0.2);
            -webkit-transition: box-shadow .5s ease;
            -moz-transition: box-shadow .5s ease;
            -o-transition: box-shadow .5s ease;
            -ms-transition: box-shadow .5s ease;
            transition: box-shadow .5s ease;
        }

            input:focus {
                box-shadow: inset 0 -5px 45px rgba(100,100,100,0.4), 0 1px 1px rgba(255,255,255,0.2);
            }

        #bg {
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            width: 100%;
            height: 100%;
        }
    </style>
</head>
<body>
    <div style="text-align: center; padding-top: 50px; margin-left: -70px;">
        <img src="../images/logo.png" alt="寰亞化工" />
    </div>
    <div id="loginWrapper" class="pngFix">
        <div id="wrapperInner">
            <form runat="server" method="post">
                <div id="content">
                    <div class="login" style="background-color: dimgray; width: 450px; margin-left: -250px; padding-left: 80px">
                        <h1 style="margin-left: -60px;">
                            <asp:Label ID="title" runat="server" Font-Bold="true" Font-Size="XX-Large" ForeColor="White" Text="Log in verification" Style="font-family: Microsoft JhengHei;" /></h1>
                        <hr />
                        <div id="maindiv" runat="server">
                            <table class="table_setting">
                                <tr>
                                    <th>
                                        <asp:Label ID="UserNameLabel" runat="server" AssociatedControlID="UserName" Font-Bold="true" Font-Size="Medium" ForeColor="White" Style="font-family: Microsoft JhengHei; width: 280px"> Account：</asp:Label>
                                    </th>
                                    <td>
                                        <asp:TextBox ID="UserName" runat="server" TabIndex="1" CssClass="col-md-1 control-label" Width="250" />
                                    </td>
                                </tr>

                                <tr>
                                    <th>
                                        <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="Password" Font-Bold="true" Font-Size="Large" ForeColor="White" Style="font-family: Microsoft JhengHei;"> PIN：</asp:Label>
                                    </th>
                                    <td>
                                        <asp:TextBox ID="Password" runat="server" TabIndex="2" CssClass="col-md-1 control-label" TextMode="Password" Width="250" />
                                    </td>
                                </tr>

                            </table>
                            <div class="submitBox">
                                <asp:Button ID="btnLogin" runat="server" Text="Log in" TabIndex="4" OnClick="btnLogin_Click" ValidationGroup="Login1" Enabled="true" CssClass="btn btn-primary btn-block btn-large" Style="margin-left: 25px; font-family: Microsoft JhengHei;" Width="300px" />
                            </div>
                        </div>
                        <asp:Label runat="server" ID="lbl程式版本" Text="Version：1.0.0.1 0C14" Font-Bold="true" Style="margin-left: 60px; font-family: Microsoft JhengHei;" ForeColor="White" />
                        <br />
                        <asp:Label runat="server" ID="lblErrorMsg" Text="" Font-Bold="true" Style="margin-left: 60px" ForeColor="Red" />
                    </div>
                </div>
            </form>
        </div>
    </div>



</body>

</html>
