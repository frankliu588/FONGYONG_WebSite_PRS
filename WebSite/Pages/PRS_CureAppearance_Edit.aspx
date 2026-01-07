<%@ Page Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="PRS_CureAppearance_Edit.aspx.cs" Inherits="PRS_CureAppearance_Edit" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <script type="text/javascript">
        $(document).ready(function () {
        });

        function CheckInput() {
            var alertStr = "";
            if (alertStr != "") {
                alert(alertStr);
                return false;
            }
            else
                return true;
        }

        function Cancel() {
            window.location = 'PRS_CureAppearance.aspx?k=1';
        }


        function ValidateNumber(e, pnumber) {
            if (pnumber.length > 0) {
                if (!/^\d+$/.test(pnumber)) {
                    e.value = /^\d+/.exec(e.value);
                    if (e.value == "null") { e.value = ""; }
                }
            }
            return false;
        }
        function ValidateFloat(e, pnumber) {
            if (!/^\d+?\d*$/.test(pnumber)) {
                $(e).val(/^\d+?\d*/.exec($(e).val()));
            }
            return false;
        }

        function pageLoad() {
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                $('.selectpicker').selectpicker();

            }
        }
    </script>

    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <asp:HiddenField ID="hidInterface" runat="server" Value="1" />
    <asp:HiddenField ID="hidopt1" runat="server" Value="" />
    <asp:HiddenField ID="hidopt0" runat="server" Value="" />
    <asp:HiddenField ID="hidopt0_txt" runat="server" Value="" />
    <img src="../images/logo1.png" width="72" height="72" />
    <asp:Label ID="Label3" runat="server" Text="Lab Experiment Recording System" Style="font-family: 微軟正黑體; vertical-align: -0.4em" Font-Bold="true" Font-Size="XX-Large" ForeColor="White" />
    <div align="right">
        <strong>
            <font color="black">使用者：</font>
            <font color="yellow">
                <asp:Label ID="lbl使用者" runat="server"></asp:Label></font>
            <a href="../Login.aspx?r=o" style="color: white">[Log out]</a>​
        </strong>
    </div>
    <div class="breadcrumb-hold">
        <ol class="breadcrumb">
            <li><a href="Menu.aspx" style="color: cyan">Home page</a></li>
            <li><a href="PRS_CureAppearance.aspx" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span style="color: white">Edit Cured Results
        </span></h1>
        <div class="edit-form">
            <div class="tb-single-rwd">
                <div class="td hd">
                    Cured Appearance：
                </div>
                <div class="td">
                    <asp:DropDownList runat="server" ID="ddl外觀結果" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                </div>
                <div class="td hd">
                    Cured Subitem：
                </div>
                <div class="td">
                    <%--<asp:DropDownList runat="server" ID="ddl子項目" AppendDataBoundItems="true" CssClass="selectpicker"></asp:DropDownList>--%>
                    <asp:TextBox runat="server" ID="txt子項目" class="form-control" Text="0" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Order：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt排序" class="form-control" Text="0" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Remark：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt備註" class="form-control" TextMode="MultiLine" MaxLength="500" />
                </div>
            </div>
        </div>
        <!--按鍵區-->
        <div class="btn-area">
            <input type="button" class="btn btn-primary" value="Cancel" onclick="Cancel()" />
            <asp:HiddenField ID="Hid_returnreason" runat="server" />
            <asp:Button ID="BT_CaseConfirm" CssClass="btn btn-primary" Text="Save" OnClick="btn_CaseConfirm" OnClientClick="return CheckInput();" runat="server" />
        </div>
    </div>
    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
</asp:Content>

