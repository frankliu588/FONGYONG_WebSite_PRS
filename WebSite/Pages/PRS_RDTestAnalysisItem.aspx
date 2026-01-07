<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_RDTestAnalysisItem.aspx.cs" Inherits="PRS_RDTestAnalysisItem"
    ViewStateEncryptionMode="Always" %>

<%@ Register TagPrefix="uc" TagName="UC_Pager" Src="~/App_UC/UC_RWDPager.ascx" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="Server">
    <script language="javascript" type="text/javascript">
        function pageLoad() {

            initControl();
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                $('.selectpicker').selectpicker();

            }
        }

        $(document).ready(function () {
            initControl();
            $('.date').datepicker({
                changeMonth: true,
                changeYear: true
            });

        });
        function htmlencode(s) {
            var div = document.createElement('div');
            div.appendChild(document.createTextNode(s));
            return div.innerHTML;
        }
        function htmldecode(s) {
            var div = document.createElement('div');
            div.innerHTML = s;
            return div.innerText || div.textContent;
        }
        //清除鈕(所有欄位-reset)
        function doReset() {
            $("#<%=ddl產品類別.ClientID%>").val("");
            $("#<%=ddl產品類別.ClientID%>").selectpicker('refresh');
            $("#<%=txt特性項目.ClientID%>").val("");
            $("#<%=txt英文代碼.ClientID%>").val("");
        }

        function initControl() {
            $('.date').datepicker({
                changeMonth: true,
                changeYear: true
            });


        }


        function CheckInput() {
            var altMsg = "";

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
        <h1 class="main-title"><span style="color:white">RD Analysis Maintenance
        </span></h1>
        <div class="edit-form">
            <div class="collapse in" id="sub_search">
                <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Primary Class：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="ddl產品類別" AppendDataBoundItems="true" CssClass="selectpicker">
                                    <asp:ListItem Text="Select" Value=""></asp:ListItem>
                                    <asp:ListItem Text="E" Value="E"></asp:ListItem>
                                    <asp:ListItem Text="O" Value="O"></asp:ListItem>
                                    <asp:ListItem Text="PU" Value="PU"></asp:ListItem>
                                    <asp:ListItem Text="S1" Value="S1"></asp:ListItem>
                                    <asp:ListItem Text="S2" Value="S2"></asp:ListItem>
                                    <asp:ListItem Text="S3" Value="S3"></asp:ListItem>
                                    <asp:ListItem Text="SG" Value="SG"></asp:ListItem>
                                    <asp:ListItem Text="PU" Value="PU"></asp:ListItem>
                                    <asp:ListItem Text="UV" Value="UV"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="td hd"></div>
                            <div class="td"></div>
                        </div>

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
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
            <br />
            <a href="#sub_search" class="btn btn-default btn-sm collapse-toggle" data-toggle="collapse" aria-expanded="true"><i></i>
                <span class="c-open">Unfold</span>
                <span class="c-close">Fold</span>
            </a>
        </div>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="btn-area">
                    <span style="vertical-align: top;">
                        <asp:Button runat="server" ID="cmdReset" Text="Clear" OnClientClick="return doReset();" CssClass="btn btn-primary" />
                        <asp:Button runat="server" ID="cmdSearch" Text="Search" OnClientClick="return CheckInput();" CssClass="btn btn-primary" />
                    </span>
                </div>
                <h2 class="table-tit"><span style="color:white">Results of Search​​</span>
                </h2>
                <table width="100%">
                    <tr>
                        <td style="text-align: left">
                            <div class="form">
                                <asp:UpdateProgress ID="UpdateProgress1" runat="server">
                                    <ProgressTemplate>
                                        <div class="spinner-border text-primary" role="status"><span class="sr-only">Searching</span></div>
                                        <span class="text-primary">Searching...Please Wating..</span><br />
                                    </ProgressTemplate>
                                </asp:UpdateProgress>
                                <div class="div查詢成功" id="div查詢成功" runat="server">
                                    <span class="text-left text-primary center-block" style="color: white">
                                        <span class="resultBox_stats_number">
                                            <i class="icon-checkmark-circle"></i>Total <asp:Literal ID="lit查詢總數" runat="server"></asp:Literal> of Search</span>
                                        <br />
                                    </span>
                                </div>
                            </div>
                        </td>
                        <%--                      <td align="right">
                            <asp:Button runat="server" ID="cmdNewAdd" Text="新增測試條件" OnClick="btnNewAdd_Click" CssClass="btn btn-primary-line" />
                        </td>--%>
                    </tr>
                </table>
                <div class="rim">
                    <div class="table-responsive has-foot scroll_table">
                        <div id="SearchResult" style="overflow-x: auto;">
                            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" OnRowDataBound="GridView2_OnRowDataBound" OnRowDeleting="GridView2_RowDeleting"
                                CssClass="table table-bordered table-striped tb-multi" GridLines="None" PageSize="10">
                                <AlternatingRowStyle BackColor="#F1F6FB" />
                                <Columns>
                                    <asp:TemplateField HeaderText="Item" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <%# ( GridView2.PageSize * ucPager.PageIndex) + Container.DataItemIndex + 1%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="特性項目" HeaderText="Properties" />
                                    <asp:BoundField DataField="英文代碼" HeaderText="English Code" />
                                    <asp:TemplateField HeaderText="E" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_E" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別E")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="O" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_O" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別O")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="PU" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_PU" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別PU")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S1" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_S1" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別S1")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="S2" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_S2" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別S2")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="SG" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_SG" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別SG")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="UV" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:CheckBox CssClass="checkbox" runat="server" ID="類型_UV" Style="text-align: center; margin-top: -20px" Text=" " Checked='<%# System.Web.HttpUtility.HtmlEncode(Eval("類別UV")) =="1"?true:false %>' Enabled="false" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="註解" HeaderText="Remark" />
                                    <asp:BoundField DataField="主鍵" HeaderText="" ItemStyle-Width="0px" ControlStyle-Width="0px" ItemStyle-Font-Size="0" />
                                    <asp:TemplateField HeaderText="Functions" ItemStyle-CssClass="table_list_info" HeaderStyle-Width="15%">
                                        <ItemTemplate>
                                            <div class="col-md-12">
                                                <asp:Button ID="編輯" runat="server" Text="Edit" class="btn btn-primary-line wid_100px" />
                                            </div>
                                            <%--                                            <div class="col-md-12">
                                                <asp:Button ID="刪除" runat="server" Text="刪除" CausesValidation="False" OnClientClick="return confirm('確定刪除?')" CommandName="Delete" CssClass="btn btn-primary-line wid_100px" CommandArgument='<%# System.Web.HttpUtility.HtmlEncode(Eval("主鍵")) %>' />
                                            </div>--%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                        <asp:Panel ID="pgView" runat="server">
                            <uc:UC_Pager runat="server" ID="ucPager" PageIndex="0" OnExecCommand="PagerChanged" class="td ct" PageSize="10" />
                        </asp:Panel>
                    </div>
                </div>
                <asp:HiddenField ID="hidVirtualItemCount" runat="server" />
                <asp:HiddenField ID="hidgvPageIndex" runat="server" />
                <input type="hidden" id="hidpids" value="" runat="server" />
                <input type="hidden" id="start" name="start" value="0" runat="server" />
                <input type="hidden" id="docNo" name="docNo" value="0" runat="server" />
                <input type="hidden" id="xtype" name="xtype" value="a" runat="server" />
            </ContentTemplate>
            <Triggers>
            </Triggers>
        </asp:UpdatePanel>
        <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
    </div>

    <script type="text/javascript">
        //查詢loading bar
        Sys.WebForms.PageRequestManager.getInstance().add_beginRequest
            (BeginRequestHandler);
        Sys.WebForms.PageRequestManager.getInstance().add_endRequest
            (EndRequestHandler);
        var checkEvent = false;
        function BeginRequestHandler(sender, args) {
            lcPostbackElementID = '#' + args.get_postBackElement().id;

            if (lcPostbackElementID.indexOf("cmdSearch") >= 0 ||
                //lcPostbackElementID.indexOf("ImageButton1") >= 0 ||
                //lcPostbackElementID.indexOf("ImageButton2") >= 0 ||
                lcPostbackElementID.indexOf("lbtFirst") >= 0 ||
                lcPostbackElementID.indexOf("lbtPrev") >= 0 ||
                lcPostbackElementID.indexOf("lbtNext") >= 0 ||
                lcPostbackElementID.indexOf("lbtLast") >= 0 ||
                lcPostbackElementID.indexOf("lbtNumSerious") >= 0) {
                checkEvent = true;
            } else {
                checkEvent = false;
            }
            if (checkEvent) {
                $(".titleResult").html("<img src='images/ajax-loading.gif'>&nbsp;&nbsp;查詢中，請稍候...");
            }
        }

        function EndRequestHandler(sender, args) {
            $('.date').datepicker({
                changeMonth: true,
                changeYear: true
            });

            if (checkEvent) {
                var docNo = $("#<%= docNo.ClientID %>").val();
                if (docNo != '0') {
                    var infoText = "<span class=\"gr12\">共有 <font color=red>" + docNo + "</font> 筆搜尋結果</span>";
                    $(".titleResult").html(infoText);
                } else {
                    $(".titleResult").html("很抱歉，查無符合的資料");
                }
            }
        }


    </script>
</asp:Content>

