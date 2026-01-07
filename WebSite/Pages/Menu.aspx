<%@ Page Title="功能選擇" Language="C#" MasterPageFile="~/Pages/Main.Master" AutoEventWireup="true" CodeFile="Menu.aspx.cs" Inherits="Menu" Async="true" %>

<asp:Content runat="server" ID="BodyContent" ContentPlaceHolderID="MainContent">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel='stylesheet prefetch' href='test.css'>
    <script type="text/javascript">
</script>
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
    <div class="container">
        <h2><font color="white"><strong>Function Seletion</strong></font></h2>
        <asp:HiddenField ID="hid_prop" runat="server" />
        <div class="row">
            <a href="#collapse-0" class="table-tit" data-toggle="collapse"><span>Basic Maintenance</span></a>
            <div class="collapse in" id="collapse-0">
                <div class="form-group">
                    <div class="items-collection">
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0001" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_GlueMaterial.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Glue Class Information<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items-collection">
                            <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="Div2" runat="server">
                                <div class="info-block block-info clearfix">
                                    <label class="btn btn-default">
                                        <a href="PRS_ProductData.aspx" style="font-size: large; height: 40px; align-content: center">
                                            <strong>Products Information<br/>Maintenance</strong>
                                        </a>
                                    </label>
                                </div>
                            </div>

                            <div class="items-collection">
                                <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="Div3" runat="server">
                                    <div class="info-block block-info clearfix">
                                        <label class="btn btn-default">
                                            <a href="PRS_ProdMaterial.aspx" style="font-size: large; height: 40px; align-content: center">
                                                <strong>Raw Materials Information<br/> Maintenance</strong>
                                            </a>
                                        </label>
                                    </div>
                                </div>

                                <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0003" runat="server">
                                    <div class="info-block block-info clearfix">
                                        <label class="btn btn-default">
                                            <a href="PRS_CustManagement.aspx" style="font-size: large; height: 40px; align-content: center">
                                                <strong>Applications<br/>Maintenance</strong>
                                            </a>
                                        </label>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <a href="#collapse-1" class="table-tit" data-toggle="collapse"><span>Products Experimental Data</span></a>
            <div class="collapse in" id="collapse-1">
                <div class="form-group">
                    <div class="items-collection">
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lb0100" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_DataInput.aspx?oid=0" style="font-size: large; height: 60px; align-content: center">
                                        <strong>Add New Products<br />Experimental Data
                                        </strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="Div1" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_DataInput_Search.aspx" style="font-size: large; height: 60px; align-content: center">
                                        <strong>Search for<br />Experimental Data
                                        </strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0101" runat="server" visible="false">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_ExperimentRecord.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>實驗參數<br />
                                            查詢與編輯
                                        </strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0102" runat="server" visible="false">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_RDTestAnalysisResult.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>RD測試/分析結果<br />
                                            查詢與編輯</strong>
                                    </a>
                                </label>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
        <div class="row">
            <a href="#collapse-2" class="table-tit collapsed" data-toggle="collapse"><span>Setup System Parameters</span></a>
            <div class="collapse" id="collapse-2">
                <div class="form-group">
                    <div class="items-collection">
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0005" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_BaseMaterial.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Base Material Information<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0002" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_CureOption.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Curing Schedule<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0004" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_CureAppearance.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Cured Results<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0006" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_TestCaseOption.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Test Condition<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0008" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_RDTestAnalysisItem.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>RD Analysis<br/>Maintenance</strong>
                                    </a>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="row">
            <a href="#collapse-3" class="table-tit" data-toggle="collapse"><span>Other Functions</span></a>
            <div class="collapse in" id="collapse-3">
                <div class="form-group">
                    <div class="items-collection">
                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0801" runat="server">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_ChangePassword.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>Change PIN</strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3" id="lbl0802" runat="server" visible="false">
                            <div class="info-block block-info clearfix">
                                <label class="btn btn-default">
                                    <a href="PRS_SystemManagement.aspx" style="font-size: large; height: 40px; align-content: center">
                                        <strong>系統帳號管理功能</strong>
                                    </a>
                                </label>
                            </div>
                        </div>

                        <%--                        <asp:Panel ID="pnlIP連入封鎖管理" runat="server" Visible="false">
                            <div class="items col-xs-6 col-sm-3 col-md-3 col-lg-3">
                                <div class="info-block block-info clearfix">
                                    <label class="btn btn-default" id="Label1" runat="server">
                                        <a href="EHU0804_BLOCKIPQuery.aspx">
                                            <div class="itemcontent">
                                                <img src="../images/IP_block.jpg" width="40" height="40">
                                                <h5>IP連入封鎖管理</h5>
                                            </div>
                                        </a>
                                    </label>
                                </div>
                            </div>
                        </asp:Panel>--%>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <br />
    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
</asp:Content>
