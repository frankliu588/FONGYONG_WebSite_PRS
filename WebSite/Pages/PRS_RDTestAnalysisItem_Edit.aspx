<%@ Page Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="PRS_RDTestAnalysisItem_Edit.aspx.cs" Inherits="PRS_RDTestAnalysisItem_Edit" %>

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
            window.location = 'PRS_RDTestAnalysisItem.aspx?k=1';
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
            <font color="black">User：</font>
            <font color="yellow">
                <asp:Label ID="lbl使用者" runat="server"></asp:Label></font>
                <a href="../Login.aspx?r=o" style="color: white">[Log out]</a>​
        </strong>
    </div>
    <div class="breadcrumb-hold">
        <ol class="breadcrumb">
            <li><a href="Menu.aspx" style="color: cyan">Home page</a></li>
            <li><a href="PRS_RDTestAnalysisItem.aspx" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span style="color:white">Edit RD Analysis
        </span></h1>
        <div class="edit-form">
            <div class="tb-single-rwd">
                <div class="td hd">
                     Properties：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt特性項目" class="form-control" />
                </div>
                <div class="td hd">
                    English Code：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt英文代碼" class="form-control" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Primary Class：
                </div>
                <div class="td">
                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_E" Text="E" />
                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_O" Text="O" />
                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_PU" Text="PU" />

                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_S1" Text="S1" />
                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_S2" Text="S2" />

                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_SG" Text="SG" />
                    <asp:CheckBox CssClass="checkbox checkbox-inline" runat="server" ID="類型_UV" Text="UV" />
                </div>
                <div class="td hd">
                    Use Machine/Method
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt使用機器方法" class="form-control" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Remark：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt註解" class="form-control" TextMode="MultiLine" MaxLength="500" />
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

