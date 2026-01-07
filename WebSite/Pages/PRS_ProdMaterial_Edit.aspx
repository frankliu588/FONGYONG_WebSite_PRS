<%@ Page Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="PRS_ProdMaterial_Edit.aspx.cs" Inherits="PRS_ProdMaterial_Edit" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style type="text/css">
        /* 隱藏原始的 FileUpload 控制項 */
        input[type='file'] {
            display: none;
        }
    </style>
    <script type="text/javascript">
        $(document).ready(function () {
            //自訂TAG，設定輸入框判斷
            $(".chknum").keyup(function () {
                return ValidateFloat($(this), $(this).val());
            });

            function 次類別下拉判斷() {
                if ($("#<%=ddl次類別.ClientID%>").val() == "Others") {
                    $("#<%=txt次類別.ClientID%>").show();
                } else {
                    $("#<%=txt次類別.ClientID%>").hide();
                }
            }

        });
        function 次類別下拉判斷() {
            if ($("#<%=ddl次類別.ClientID%>").val() == "Others") {
                $("#<%=txt次類別.ClientID%>").show();
            } else {
                $("#<%=txt次類別.ClientID%>").hide();
            }
        }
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
            window.location = 'PRS_ProdMaterial.aspx?k=1';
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
    <asp:Label runat="server" ID="lbl"/>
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
            <li><a href="PRS_ProdMaterial.aspx?k=1" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span style="color: white">Edit Raw Materials Data
        </span></h1>
        <div class="edit-form">
            <div class="tb-single-rwd">
                <div class="td hd">
                    Primary Class：
                </div>
                <div class="td">
                    <%--<asp:TextBox runat="server" ID="txt主類別" CssClass="form-control" />--%>
                    <asp:DropDownList runat="server" ID="ddl主類別" AppendDataBoundItems="true" CssClass="selectpicker" Style="font-size: xx-large; font-weight: bold" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true">
                        <asp:ListItem Value="">Select</asp:ListItem>
                        <asp:ListItem Value="Liquid">Liquid</asp:ListItem>
                        <asp:ListItem Value="Solid">Solid</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="td hd">
                    Secondary Class：
                </div>
                <div class="td">
                    <ul class="inline-block">
                        <li>
                            <asp:DropDownList runat="server" ID="ddl次類別" AppendDataBoundItems="true" CssClass="selectpicker" Style="font-size: xx-large; font-weight: bold" onchange="次類別下拉判斷();">
                                <asp:ListItem Value="">Select</asp:ListItem>
                            </asp:DropDownList>
                        </li>
                        <li>
                            <asp:TextBox runat="server" ID="txt次類別" CssClass="form-control" Style="display: none" />
                        </li>
                    </ul>
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Raw Material Number：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt編號" CssClass="form-control" />
                </div>
                <div class="td hd">
                </div>
                <div class="td">
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Raw Material Name：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt名稱" class="form-control" />
                </div>
                <div class="td hd">
                    Specification：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt規格" class="form-control" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">
                    Remark：
                </div>
                <div class="td">
                    <asp:TextBox runat="server" ID="txt備註" class="form-control" TextMode="MultiLine" />
                </div>
            </div>
            <div class="tb-single-rwd">
                <div class="td hd">Upload file / picture：</div>
                <div class="td">
                    <fieldset class="fieldset_setting">
                        <div style="width: 20%; float: left">
                            <asp:UpdatePanel ID="UpdatePanel11" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                <ContentTemplate>
                                    <table id="UploadFormdata" class="table table-bordered tb-single result" runat="server">
                                        <tr>
                                            <td>
                                                <label class="btn btn-primary-line">
                                                    Select file 
                                                   <asp:FileUpload ID="FileUpload" runat="server" multiple="false" Width="93px" />
                                                </label>
                                            </td>

                                            <td>
                                                <input type="button" runat="server" id="Uploadfile" onserverclick="Uploadfile_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                            </td>
                                        </tr>
                                    </table>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:PostBackTrigger ControlID="Uploadfile" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>
                        <div style="width: 75%; float: right">
                            <asp:UpdatePanel ID="UpdatePanel12" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                <ContentTemplate>
                                    <asp:Panel ID="Panel3" Visible="true" runat="server">
                                        <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                            <tr>
                                                <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                <th style="width: 30%; word-break: break-all">File Name</th>
                                                <th style="width: 20%; word-break: break-all">Action</th>
                                            </tr>
                                            <asp:Repeater ID="Repeater" runat="server" OnItemCommand="Upload_ItemCommand">
                                                <ItemTemplate>
                                                    <div id="uploadlist">
                                                        <tr>
                                                            <td>
                                                                <asp:LinkButton ID="btnlink" runat="server" Text='<%# Eval("檔案名稱") %>' CommandName="dl" CommandArgument='<%# Eval("主鍵") %>'></asp:LinkButton>
                                                            </td>
                                                            <td>
                                                                <asp:Button ID="btnfiledele" runat="server" Text="Delete" CssClass="btn btn-primary-line wid_100px" CommandName="Delete" CommandArgument='<%# Eval("主鍵") %>' />
                                                            </td>
                                                        </tr>
                                                    </div>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </table>
                                    </asp:Panel>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:PostBackTrigger ControlID="Repeater" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>

                    </fieldset>
                </div>
            </div>
        </div>
        <!--按鍵區-->
        <div class="btn-area">

            <input type="button" class="btn btn-primary" value="Cancel" onclick="Cancel()" />
            <asp:HiddenField ID="Hid_returnreason" runat="server" />
            <asp:HiddenField ID="HidFileName" runat="server" />
            <asp:Button ID="BT_CaseConfirm" CssClass="btn btn-primary" Text="Save" OnClick="btn_CaseConfirm" OnClientClick="return CheckInput();" runat="server" />
        </div>
    </div>
    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
</asp:Content>

