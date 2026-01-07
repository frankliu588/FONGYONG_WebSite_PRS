<%@ Page Title="系統帳號管理功能" Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="PRS_ChangePassword.aspx.cs" Inherits="Pages_PRS_ChangePassword" Async="true" %>

<%@ Register TagPrefix="uc" TagName="UC_Pager" Src="~/App_UC/UC_RWDPager.ascx" %>
<asp:Content runat="server" ID="BodyContent" ContentPlaceHolderID="MainContent">
    <style type="text/css">
        th {
            border-bottom: 1px solid #ccc;
            background: #E7E7E7;
            font-weight: bold
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
        });
        function pageLoad() {
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                $('.selectpicker').selectpicker();
                $('.datepicker').datepicker({
                    changeYear: true,
                    changeMonth: true,
                    format: 'yyyy/mm/dd'
                });
            }
        }
        function CheckInput() {
            var altMsg = "";
            if ($("#<%=txtPw.ClientID %>").val() == "") {
                altMsg += "密碼不能為空!";
            }
            if (altMsg != "") {
                alert(altMsg); return false;
            }
            else {
                return true;
            }
        }
    </script>
    <asp:ScriptManager ID="ScriptManager1" runat="server" AsyncPostBackTimeout="300">
    </asp:ScriptManager>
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
            <li><a href="Menu.aspx" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title" style="color: white">Change PIN</h1>
        <div class="edit-form">
            <div class="collapse in" id="form-cc1">
                <asp:UpdatePanel ID="UpdatePanel" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        <table class="table table-bordered tb-single result">
                            <tr>
                                <th width="20%">Account Name
                                </th>
                                <td width="30%">
                                    <ul class="inline-block">
                                        <li>
                                            <%-- <asp:DropDownList ID="ddlIDList" runat="server" Font-Size="Large" OnSelectedIndexChanged="ddlIDList_SelectedIndexChanged" AutoPostBack="true" CssClass="selectpicker"></asp:DropDownList><br />--%>
                                            <asp:TextBox ID="txtID" runat="server" CssClass="form-control" Enabled="false" />
                                        </li>
                                        <li>
                                            <%--<asp:Button ID="btnloadData" runat="server" Text="載入資料" CssClass="btn btn-primary wid_100px" OnClick="btnLoadData_Click" Visible="true"></asp:Button>--%>
                                        </li>
                                    </ul>
                                </td>
                                <td></td>
                            </tr>
                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">Name
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt姓名" runat="server" CssClass="form-control" Enabled="false" />
                                    </td>
                                    <th width="20%">Account No.
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt帳號" runat="server" CssClass="form-control" Enabled="false" />
                                    </td>
                                </tr>
                                <tr>
                                    <th>Group</th>
                                    <td>
                                        <asp:TextBox ID="txt單位名稱" runat="server" CssClass="form-control" Enabled="false" />
                                    </td>
                                    <th width="20%">Extension No.
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt分機" runat="server" CssClass="form-control" Enabled="false" />
                                    </td>
                                </tr>
                                <tr>
                                    <th>EMAIL</th>
                                    <td>
                                        <asp:TextBox ID="txtEMAIL" runat="server" CssClass="form-control" Enabled="false" />
                                    </td>
                                    <th width="20%"></th>
                                    <td></td>
                                </tr>
                            </table>
                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">Change PIN</th>
                                    <td>
                                        <asp:TextBox ID="txtPw" runat="server" CssClass="form-control" TextMode="Password" Font-Bold="true" Font-Size="XX-Large"/>
                                    </td>
                                </tr>
                            </table>
                        </table>
                    </ContentTemplate>
                    <Triggers>
                        <%--<asp:PostBackTrigger ControlID="ImageButton1" />--%>
                    </Triggers>
                </asp:UpdatePanel>
            </div>
            <div class="clearfix mb20 visible-xs"></div>
            <a href="#form-cc1" class="btn btn-default btn-sm collapse-toggle " data-toggle="collapse" aria-expanded="true"><i></i>
                <span class="c-open">Unfold</span>
                <span class="c-close">Fold</span>
            </a>
        </div>
        <div class="btn-area">
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary wid_100px" OnClick="btnSaveData_Click" OnClientClick="return CheckInput();"></asp:Button>
        </div>
    </div>
    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
</asp:Content>

