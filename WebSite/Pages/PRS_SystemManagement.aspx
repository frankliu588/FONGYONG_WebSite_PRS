<%@ Page Title="系統帳號管理功能" Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="PRS_SystemManagement.aspx.cs" Inherits="Pages_PRS_SystemManagement" Async="true" %>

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
            //$(".chknum").keyup(function () {
            //    return ValidateFloat($(this), $(this).val());
            //});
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
        <h1 class="main-title" style="color:white"><%=頁面名稱%></h1>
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
                                            <asp:DropDownList ID="ddlIDList" runat="server" Font-Size="Large" OnSelectedIndexChanged="ddlIDList_SelectedIndexChanged" AutoPostBack="true" CssClass="selectpicker"></asp:DropDownList><br />
                                        </li>
                                        <li>
                                            <asp:Button ID="btnloadData" runat="server" Text="載入資料" CssClass="btn btn-primary wid_100px" OnClick="btnLoadData_Click" Visible="true"></asp:Button>
                                        </li>
                                    </ul>
                                </td>
                                <td>
                                    <asp:RadioButtonList ID="rbchkAll" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline" RepeatLayout="Flow" RepeatColumns="4" OnSelectedIndexChanged="rbchkAll_SelectedIndexChanged" AutoPostBack="true">
                                    </asp:RadioButtonList>
                                </td>
                            </tr>
                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">Name
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt姓名" runat="server" CssClass="form-control" />
                                    </td>
                                    <th width="20%">Account No.
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt帳號" runat="server" CssClass="form-control" />
                                    </td>
                                </tr>
                                <tr>
                                    <th>Group</th>
                                    <td>
                                        <asp:TextBox ID="txt單位名稱" runat="server" CssClass="form-control" />
                                    </td>
                                    <th width="20%">Extension No.
                                    </th>
                                    <td width="30%">
                                        <asp:TextBox ID="txt分機" runat="server" CssClass="form-control" />
                                    </td>
                                </tr>
                                <tr>
                                    <th>EMAIL</th>
                                    <td>
                                        <asp:TextBox ID="txtEMAIL" runat="server" CssClass="form-control" />
                                    </td>
                                    <th width="20%">是否停用
                                    </th>
                                    <td>
                                        <asp:RadioButtonList ID="rb是否停用" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4" data-width="20%">
                                            <asp:ListItem Text="是" Value="Y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="N" Selected="True"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                </tr>
                            </table>
                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">膠材類別維護
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0001" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                    <th width="20%">產品資料維護
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0002" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                </tr>
                                <tr>
                                    <th width="20%">客戶管理維護
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0003" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                    <th>產品資料維護</th>
                                    <td>
                                        <asp:RadioButtonList ID="rb0004" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                </tr>
                                <tr>
                                    <th width="20%">系統參數設定
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0005" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                    <th></th>
                                    <td></td>
                                </tr>
                            </table>
                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">產品測試紀錄維護
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0101" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4" data-width="20%">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                    <th width="20%">產品測試紀錄查詢
                                    </th>
                                    <td>
                                        <asp:RadioButtonList ID="rb0102" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4" data-width="20%">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                </tr>
                            </table>

                            <table class="table table-bordered result edit-form">
                                <tr>
                                    <th width="20%">修改密碼
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0901" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
                                    </td>
                                    <th width="20%">系統帳號管理功能
                                    </th>
                                    <td width="30%">
                                        <asp:RadioButtonList ID="rb0902" runat="server" RepeatDirection="Horizontal" CssClass="radio radio-inline pull-left" RepeatLayout="Flow" RepeatColumns="4">
                                            <asp:ListItem Text="是" Value="y"></asp:ListItem>
                                            <asp:ListItem Text="否" Value="n"></asp:ListItem>
                                        </asp:RadioButtonList>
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
            <asp:Button ID="btnSave" runat="server" Text="儲存" CssClass="btn btn-primary wid_100px" OnClick="btnSaveData_Click"></asp:Button>
            <asp:Button ID="btnAdd" runat="server" Text="新增" CssClass="btn btn-primary wid_100px" OnClick="btnAddData_Click"></asp:Button>
        </div>
    </div>
    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
</asp:Content>

