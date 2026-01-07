<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_RDTestAnalysisResult_Edit.aspx.cs" Inherits="PRS_RDTestAnalysisResult_Edit"
    ViewStateEncryptionMode="Always" %>
<%-- 目前此頁與編輯頁沒用到 --%>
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

            $(".RefDataMapping").keyup(function () {

            //var data = $("#<%=txt濕度.ClientID %>").val();
                //$('input[id$="txt溫度"]').val(format("##.#", data));
            //$("#<%=txt溫度.ClientID %>").val(TEST123(data,1));
            //$("#<%=txt溫度.ClientID %>").val(isNumber(data, "##.#"));
            //$("#<%=txt濕度.ClientID %>").val(ValidateNumber(data));
            //ValidateNumber($("#<%=txt濕度.ClientID %>"), $("#<%=txt濕度.ClientID %>").val());
            });


            $("#揮發份AreaOther").hide();
            $("#擠出率AreaOther").hide();
            $("#儲存性_分離YNArea").hide();
            $("#儲存性觀察分離Area").hide();
            $("#儲存性觀察OtherArea").hide();
            $("#固化行程OtherArea").hide();
            $("#固化行程UVOtherArea").hide();

        });//end ready

        function isNumber(n, p) {
            var rtn = "";
            if (!isNaN(parseFloat(n)) && isFinite(n)) {
                //rtn = Intl.NumberFormat().format(n);
                var test = Number.parseInt(n);
                var tt = p.split('.');//tt[0]:整數,tt[1]:小數
                var aa = TEST_Sign(test, tt[0].length);
                //var bb = tt[1].length > 0 ? TEST_Fraction(parseInt(tt[1]), tt[1].length) : "";
                //var cc = aa + tt[1].length > 0 ? "." + bb : ""
                rtn = n;
            }
            //else { rtn = "非數字"; }
            return rtn;//!isNaN(parseFloat(n)) && isFinite(n);
        }

        function TEST_Sign(number, numeric) {
            //return Intl.NumberFormat('zh-TW', { maximumSignificantDigits: numeric }).format(109.123456789);
            //return Intl.NumberFormat().format(number);
            return new Intl.NumberFormat('zh-TW', {
                //minimumFractionDigits: 0,//小數點最少位數
                //maximumFractionDigits: 2,//小數點最多位數
                maximumSignificantDigits: numeric,//左到右幾個字符
                minimumSignificantDigits: 1,
            }).format(number);
        }

        function TEST_Fraction(number, numeric) {
            //return Intl.NumberFormat('zh-TW', { maximumSignificantDigits: numeric }).format(109.123456789);
            //return Intl.NumberFormat().format(number);
            return new Intl.NumberFormat('zh-TW', {
                minimumFractionDigits: 0,//小數點最少位數
                maximumFractionDigits: numeric,//小數點最多位數
                //maximumSignificantDigits: 3,//左到右幾個字符
                //minimumSignificantDigits: 1,//小數點
            }).format(number);

        }
        //xxx:xxx
        function ValidatePercent(e, pnumber) {
            if (!/^\d+[:]?\d*$/.test(pnumber)) {
                $(e).val(/^\d+[:]?\d*/.exec($(e).val()));
            }
            return false;
        }
        //xxx.x
        function ValidateFloat(e, pnumber) {
            if (!/^\d+[.]?\d*$/.test(pnumber)) {
                $(e).val(/^\d+[.]?\d*/.exec($(e).val()));
            }
            return false;
        }
        //限制輸入數字
        function ValidateNumber(e, pnumber) {
            if (!/^\d+?\d*$/.test(pnumber)) {
                $(e).val(/^\d+?\d*/.exec($(e).val()));
            }
            return false;
        }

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

        }

        function ddl揮發份VOC_OnChange() {
            var ddl = $("#<%=ddl揮發份VOC.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#揮發份AreaOther").show();
            } else {
                $("#揮發份AreaOther").hide();
            }
        }

        function ddl擠出率Extrusion_OnChange() {
            var ddl = $("#<%=ddl擠出率Extrusion.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#擠出率AreaOther").show();
            } else {
                $("#擠出率AreaOther").hide();
            }
        }

        function ddl儲存性觀察_OnChange() {
            $("#儲存性_分離YNArea").hide();
            $("#儲存性觀察OtherArea").hide();
            $("#儲存性觀察分離Area").hide();
            var ddl = $("#<%=ddl儲存性觀察.ClientID %> option:selected").text();
            if (ddl == "分離 Separation") {
                $("#儲存性_分離YNArea").show();
                ddl儲存性觀察分離_OnChange();
            }
            else {
                $("#儲存性_分離YNArea").hide();
            }
            if (ddl == "Others") {
                $("#儲存性觀察OtherArea").show();
            } else {
                $("#儲存性觀察OtherArea").hide();
            }
        }

        function ddl儲存性觀察分離_OnChange() {
            var ddl = $("#<%=ddl分離Separation.ClientID %> option:selected").val();
            if (ddl == "Yes") {
                $("#儲存性觀察分離Area").show();
            }
            else {
                $("#儲存性觀察分離Area").hide();
            }
        }

        function ddl固化行程Cure_OnChange() {
        //var ddl主列別 = $("#<%=ddl主類別.ClientID %> option:selected").text();
            var ddl = $("#<%=ddl固化行程Cure.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#固化行程OtherArea").show();
            }
            else {
                $("#固化行程OtherArea").hide();
            }
        }
        function ddlUV固化行程Cure_OnChange() {
            var ddl = $("#<%=ddlUV固化行程.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#固化行程UVOtherArea").show();
            }
            else {
                $("#固化行程UVOtherArea").hide();
            }
        }

        function ddl吸水率_OnChange() {
            var ddl = $("#<%=ddl吸水率.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#吸水率AreaOther").show();
            }
            else {
                $("#吸水率AreaOther").hide();
            }
        }

        function ddl冷熱衝擊TS_OnChange() {
            var ddl = $("#<%=ddl冷熱衝擊TS.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#冷熱衝擊TSOtherArea").show();
                $("#冷熱衝擊TSOptArea").hide();
            }
            else {
                $("#冷熱衝擊TSOtherArea").hide();
                $("#冷熱衝擊TSOptArea").show();
            }
        }

        function ddl耐黃變測試_OnChange() {
            var ddl = $("#<%=ddl耐黃變測試.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#耐黃變測試OtherArea").show();
            } else {
                $("#耐黃變測試OtherArea").hide();
            }
        }
        function initControl() {
            $('.date').datepicker({
                changeMonth: true,
                changeYear: true,
                format: "yyyy/mm/dd"
            });

            ddl揮發份VOC_OnChange();
            ddl擠出率Extrusion_OnChange();
            ddl吸水率_OnChange();
            ddl儲存性觀察_OnChange();
            ddl固化行程Cure_OnChange();
            ddlUV固化行程Cure_OnChange();
            ddl耐黃變測試_OnChange();

            ddl冷熱衝擊TS_OnChange();
            getchk();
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

        function getchk() {
            //if ($("[id=MainContent_chk固化外觀Appearance] input:checked").val() == "25") {
            //    $("#AreaAppearance_Bubble").show();
            //}
            //else
            //    $("#AreaAppearance_Bubble").hide();
            //if ($("[id=MainContent_chk固化外觀Appearance] input:checked").val() == "26") {
            //    $("#AreaAppearance_Crack").show();
            //}
            //else
            //    $("#AreaAppearance_Crack").hide();

            $("#AreaAppearance_Bubble").hide();
            $("#AreaAppearance_Crack").hide();

            $.each($("[id=MainContent_chk固化外觀Appearance] input:checked"), function (i, item) {
                if (item.value == "25") {
                    $("#AreaAppearance_Bubble").show();
                }
                if (item.value == "26") {
                    $("#AreaAppearance_Crack").show();
                }
            });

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
            <li><a href="PRS_RDTestAnalysisResult.aspx" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span style="color:white">RD測試/分析結果編輯
        </span></h1>
        <div class="edit-form">
            <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
                <ContentTemplate>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            實驗日期：
                        </div>
                        <div class="td">
                            <asp:TextBox runat="server" ID="txt實驗日期" CssClass="form-control datepicker" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" />
                        </div>
                        <div class="td hd">
                        </div>
                        <div class="td">
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            溫度：
                        </div>
                        <div class="td">
                            <ul class="inline-block">
                                <li>
                                    <asp:TextBox runat="server" ID="txt溫度" CssClass="form-control" placeholder="##.#" MaxLength="4" />
                                </li>
                                <li>℃ 
                                </li>
                            </ul>
                        </div>
                        <div class="td hd">
                            濕度：
                        </div>
                        <div class="td">
                            <asp:TextBox runat="server" ID="txt濕度" CssClass="form-control" placeholder="##" MaxLength="2" onKeyup="return ValidateNumber(this,this.value);" />
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            對應實驗編號：
                        </div>
                        <div class="td">
                            <%--<asp:TextBox runat="server" ID="txt實驗編號" CssClass="form-control" />--%>
                            <asp:DropDownList runat="server" ID="ddl實驗編號" AppendDataBoundItems="true" CssClass="selectpicker" data-live-search="true" OnSelectedIndexChanged="ddl實驗編號_SelectedIndexChanged" AutoPostBack="true" />
                        </div>
                        <div class="td hd">
                        </div>
                        <div class="td">
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            主類別：
                        </div>
                        <div class="td">
                            <asp:DropDownList runat="server" ID="ddl主類別" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                        </div>
                        <div class="td hd">
                            次類別：
                        </div>
                        <div class="td">
                            <asp:DropDownList runat="server" ID="ddl次類別" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl次類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                        </div>
                    </div>


                    <%-- 原料新增 --%>
                    <div class="edit-form">
                        <ul class="nav nav-tabs mb10 nav-justified" id="Tabs">
                            <li class="active"><a href="#tab0" data-toggle="tab"><span id="s1">測試結果-1</span></a></li>
                            <li><a href="#tab1" data-toggle="tab"><span id="s2">測試結果-2</span></a></li>
                            <li><a href="#tab2" data-toggle="tab"><span id="s3">測試結果-3</span></a></li>
                            <li><a href="#tab3" data-toggle="tab"><span id="s4">測試結果-4</span></a></li>
                        </ul>
                        <div class="tab-content">
                            <div id="tab0" class="tab-pane fade active in">
                                <div class="edit-form">
                                    <div class="tb-single-rwd" id="Area溫度RT" runat="server">
                                        <div class="td hd">
                                            溫度(RT)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt溫度RT" CssClass="form-control" placeholder="##.#" MaxLength="4" onkeyup="return ValidateFloat($(this),value);" />
                                                </li>
                                                <li>℃ 
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td"></div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area濕度RH" runat="server">
                                        <div class="td hd">
                                            濕度(RH)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt濕度RH" CssClass="form-control" placeholder="##" MaxLength="2" onkeyup="return ValidateNumber(this,this.value);" />
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td"></div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area外觀Appearance" runat="server">
                                        <div class="td hd">
                                            外觀(Appearance)：
                                        </div>
                                        <div class="td">
                                            <asp:DropDownList runat="server" ID="ddl外觀" AppendDataBoundItems="true" CssClass="selectpicker">
                                                <asp:ListItem Value="Flowable">Flowable</asp:ListItem>
                                                <asp:ListItem Value="Paste">Paste</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td"></div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area顏色Color" runat="server">
                                        <div class="td hd">
                                            顏色(Color)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt顏色" CssClass="form-control" />
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td"></div>
                                    </div>

                                    <%-- 黏度 --%>
                                    <div id="Area黏度TooLow" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area黏度TooHigh" runat="server">
                                        <div class="td hd">黏度(Too High)： </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt黏度High" CssClass="form-control" placeholder="##" MaxLength="2" onkeyup="return ValidateNumber(this,this.value);" />
                                        </div>
                                        <div class="td hd">黏度(Too Low)：</div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt黏度Low" CssClass="form-control" placeholder="##" MaxLength="2" onkeyup="return ValidateNumber(this,this.value);" />
                                        </div>
                                    </div>
                                    <div id="Area黏度rpm" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area黏度Rotor" runat="server">
                                        <div class="td hd">
                                            黏度(Rotor)：
                                        </div>
                                        <div class="td">
                                            <asp:DropDownList runat="server" ID="ddl黏度Rotor" AppendDataBoundItems="true" CssClass="selectpicker">
                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                        <div class="td hd">
                                            黏度(rpm)：
                                        </div>
                                        <div class="td">
                                            <asp:DropDownList runat="server" ID="ddl黏度rpm" AppendDataBoundItems="true" CssClass="selectpicker">
                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                <asp:ListItem Value="60">60</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="tb-single-rwd" id="Area黏度Viscosity" runat="server">
                                        <div class="td hd">
                                            黏度(Viscosity)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt黏度Viscosity" CssClass="form-control" placeholder="#,###,###.#" MaxLength="9" onkeyup="return ValidateFloat(this,this.value);" ToolTip="取消>1900K cps，可歸類於Too High" />
                                                </li>
                                                <li>cps  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 混合比例 --%>
                                    <div id="Area混合比例EH" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                混合比例E:H<br />
                                                (Mix Ratio)：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt混合比例EH" CssClass="form-control" Width="200px" placeholder="###:###" MaxLength="7" onkeyup="return ValidatePercent(this,this.value);" ToolTip="常用 2:1、3:1、100:15、其他" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>
                                    <div id="Area混合比例EU" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                混合比例EU : HU<br />
                                                (Mix Ratio)：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt混合比例EU" CssClass="form-control" Width="200px" placeholder="###:###" ToolTip="常用 1:1、5:1、其他" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>
                                    <div id="Area混合比例AB" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                混合比例A:B<br />
                                                (Mix Ratio)：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt混合比例AB" CssClass="form-control" Width="200px" placeholder="###:###" ToolTip="常用 1:1、2:1、4:1、5:1、10:1、20:1、其他" MaxLength="7" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>
                                    <div id="Area混合比例ABC" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                混合比例A:B:C<br />
                                                (Mix Ratio)：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt混合比例ABC" CssClass="form-control" Width="200px" placeholder="###:###:###" ToolTip="常用 8:2:1、100:100:3、其他" MaxLength="11" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 混合黏度 --%>
                                    <div id="Area混合黏度rpm" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area混合黏度Rotor" runat="server">
                                        <div class="td hd">
                                            混合黏度(Rotor)：
                                        </div>
                                        <div class="td">
                                            <asp:DropDownList runat="server" ID="ddl混合黏度Rotor" AppendDataBoundItems="true" CssClass="selectpicker">
                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                        <div class="td hd">
                                            混合黏度(rpm)：
                                        </div>
                                        <div class="td">
                                            <asp:DropDownList runat="server" ID="ddlRotorrpm" AppendDataBoundItems="true" CssClass="selectpicker">
                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                <asp:ListItem Value="60">60</asp:ListItem>
                                            </asp:DropDownList>
                                        </div>
                                    </div>
                                    <div class="tb-single-rwd" id="Area混合黏度Viscosity" runat="server">
                                        <div class="td hd">
                                            混合黏度(Viscosity)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt混合黏度Viscosity" CssClass="form-control" placeholder="#,###,###.#" MaxLength="9" />
                                                </li>
                                                <li>cps  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 針入度 --%>
                                    <div class="tb-single-rwd" id="Area針入度Penetration" runat="server">
                                        <div class="td hd">
                                            針入度(Penetration)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt針入度Penetration" CssClass="form-control" placeholder="###.#" MaxLength="4" />
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 比重 --%>
                                    <div class="tb-single-rwd" id="Area比重Density" runat="server">
                                        <div class="td hd">
                                            比重(Density)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt比重Density" CssClass="form-control" placeholder="##.###" MaxLength="5" />
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 混合比重 --%>
                                    <div class="tb-single-rwd" id="Area混合比重MixDensity" runat="server">
                                        <div class="td hd">
                                            混合比重(Mix Density)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt混合比重MixDensity" CssClass="form-control" placeholder="##.###" MaxLength="5" />
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 操作時間 --%>
                                    <div class="tb-single-rwd" id="Area操作時間PotLife" runat="server">
                                        <div class="td hd">
                                            操作時間(Pot Life)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt操作時間PotLife" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl操作時間PotLife" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 結皮時間 --%>
                                    <div class="tb-single-rwd" id="Area結皮時間SkinTime" runat="server">
                                        <div class="td hd">
                                            結皮時間(Skin Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt結皮時間SkinTime" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl結皮時間SkinTime" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 表乾時間-薄 --%>
                                    <%-- 表乾時間-厚 --%>
                                    <div id="Area表乾時間厚TackFreeTimeThick" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area表乾時間薄TackFreeTimeThin" runat="server">
                                        <div class="td hd">
                                            表乾時間-薄(Tack Free Time -Thin)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt表乾時間薄" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl表乾時間薄" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                            表乾時間-厚(Tack Free Time -Thick)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt表乾時間厚" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl表乾時間厚" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <%-- 揮發份VOC --%>
                                    <div class="tb-single-rwd" id="Area揮發份VOC" runat="server">
                                        <div class="td hd">
                                            揮發份(VOC)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl揮發份VOC" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl揮發份VOC_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                                <li>% 
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td"></div>
                                    </div>
                                    <div id="揮發份AreaOther">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_01" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_02" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl揮發份VOC_01" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>

                                                        +</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_03" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_04" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl揮發份VOC_02" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                        +</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_05" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt揮發份VOC_06" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl揮發份VOC_03" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>

                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- 擠出率Extrusion --%>
                                    <div class="tb-single-rwd" id="Area擠出率Extrusion" runat="server">
                                        <div class="td hd">
                                            擠出率(Extrusion)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl擠出率Extrusion" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl擠出率Extrusion_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                                <li>g/sec
                                                </li>
                                                <li>
                                                    <div id="擠出率AreaOther">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt擠出率_O1" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>Kg*</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt擠出率_O2" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>sec</li>
                                                        </ul>
                                                    </div>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 離油測試 --%>
                                    <div class="tb-single-rwd" id="Area離油測試Bleed" runat="server">
                                        <div class="td hd">
                                            離油測試(Bleed)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt離油測試" CssClass="form-control" placeholder="#,###" MaxLength="5" />
                                                </li>
                                                <li>%
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>


                                    <%-- 油擴散 --%>
                                    <div id="Area油擴散Time" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area油擴散OilDiffusion" runat="server">

                                        <div class="td hd">
                                            油擴散(Oil Diffusion)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt油擴散OilDiffusion" CssClass="form-control" placeholder="##.#" MaxLength="5" />
                                                </li>
                                                <li>mm
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                            油擴散(Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt油擴散Time" CssClass="form-control" placeholder="##.#" MaxLength="5" />
                                                </li>
                                                <li>hrs
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 滴落溫度 --%>
                                    <div class="tb-single-rwd" id="Area滴落溫度DropPoint" runat="server">
                                        <div class="td hd">
                                            滴落溫度<br />
                                            (Drop Point)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt滴落溫度" CssClass="form-control" placeholder="##.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>



                                    <%-- 硬度 (Hardness) --%>
                                    <div class="tb-single-rwd" id="Area硬度HardnessShore" runat="server">
                                        <div class="td hd">
                                            硬度 (Hardness Shore)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt硬度Shore" CssClass="form-control" placeholder="###" MaxLength="3" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl硬度Shore" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                        <asp:ListItem Value="Shore 00">Shore 00</asp:ListItem>
                                                        <asp:ListItem Value="Shore A">Shore A</asp:ListItem>
                                                        <asp:ListItem Value="Shore D">Shore D</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd" id="Area硬度HardnessPensil" runat="server">
                                            硬度 (Hardness Pensil)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt硬度Pensil" CssClass="form-control" placeholder="###" MaxLength="3" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl硬度Pensil" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="B">B</asp:ListItem>
                                                        <asp:ListItem Value="H">H</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 折射率 --%>
                                    <div class="tb-single-rwd" id="Area折射率RI" runat="server">
                                        <div class="td hd">
                                            折射率(RI)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt折射率RI" CssClass="form-control" placeholder="##.####" MaxLength="7" />
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 收縮率 --%>
                                    <div class="tb-single-rwd" id="Area收縮率Shrinakge" runat="server">
                                        <div class="td hd">
                                            收縮率(Shrinakge)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt收縮率Shrinakge" CssClass="form-control" placeholder="##.##" MaxLength="5" />
                                                </li>
                                                <li>%
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 吸水率(Test mothod) --%>
                                    <div></div>
                                    <div class="tb-single-rwd" id="Area吸水率Testmethod" runat="server">
                                        <div class="td hd">
                                            吸水率(Test method)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl吸水率" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl吸水率_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>

                                    </div>
                                    <div id="吸水率AreaOther">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt吸水率_溫度" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt吸水率_時間" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl吸水率_單位" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hrs">hrs</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area吸水率WaterAbsorption" runat="server">
                                        <div class="td hd">吸水率 WA(Water Absorption)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt吸水率WA" CssClass="form-control" placeholder="##.###" MaxLength="6" />
                                                </li>
                                                <li>%
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div id="tab1" class="tab-pane fade">
                                <div class="edit-form">
                                    <%-- 儲存性觀察 --%>
                                    <div class="tb-single-rwd" id="Area儲存性觀察Stability" runat="server">
                                        <div class="td hd">
                                            儲存性觀察(Stability)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl儲存性觀察" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl儲存性觀察_OnChange();" data-width="180">
                                                    </asp:DropDownList>
                                                </li>
                                                <li>
                                                    <div id="儲存性_分離YNArea">
                                                        <asp:DropDownList runat="server" ID="ddl分離Separation" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl儲存性觀察分離_OnChange();" data-width="80">
                                                            <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                            <asp:ListItem Value="No">No</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </div>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <div id="儲存性觀察分離Area">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                分離(Separation)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlupperlayer" AppendDataBoundItems="true" CssClass="selectpicker">
                                                            <asp:ListItem Value="clear">clear</asp:ListItem>
                                                            <asp:ListItem Value="non-clear">non-clear</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                沉澱(Precipitation)
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl沉澱precipitation" AppendDataBoundItems="true" CssClass="selectpicker">
                                                            <asp:ListItem Value="soft">soft</asp:ListItem>
                                                            <asp:ListItem Value="hard">hard</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                    <div id="儲存性觀察OtherArea">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt儲存性觀察" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area固化行程Cure" runat="server">
                                        <div class="td hd">
                                            固化行程(Cure)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl固化行程Cure" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl固化行程Cure_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td"></div>
                                    </div>
                                    <div id="固化行程OtherArea">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_01" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_02" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl固化行程_01" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                        +</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_03" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_04" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl固化行程_02" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                        +</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_05" CssClass="form-control" placeholder="###" MaxLength="3" Width="60px" />
                                                    </li>
                                                    <li>℃</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化行程Other_06" CssClass="form-control" placeholder="##" MaxLength="2" Width="60px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl固化行程_03" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>


                                    <%-- 硬化時間 --%>
                                    <div class="tb-single-rwd" id="Area硬化時間HardenTime" runat="server">
                                        <div class="td hd">
                                            硬化時間(Harden Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt硬化時間" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl硬化時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 固化時間 --%>
                                    <div class="tb-single-rwd" id="Area固化時間CuredTime" runat="server">
                                        <div class="td hd">
                                            固化時間(Cured Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt固化時間" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl固化時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="min">min</asp:ListItem>
                                                        <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        <asp:ListItem Value="day">day</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>
                                    <%-- UV固化行程UV --%>
                                    <div class="tb-single-rwd" id="AreaUV固化行程UV" runat="server">
                                        <div class="td hd">
                                            UV固化行程(UV)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddlUV固化行程" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddlUV固化行程Cure_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td"></div>
                                    </div>
                                    <div id="固化行程UVOtherArea">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt固化行程UVOther" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>

                                    <%-- UV固化時間 --%>
                                    <div class="tb-single-rwd" id="AreaUV固化時間UVCureTime" runat="server">
                                        <div class="td hd">
                                            UV固化時間<br />
                                            (UV Cure Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtUV固化時間" CssClass="form-control" placeholder="###" MaxLength="3" />
                                                </li>
                                                <li>Sec
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                        </div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- UV固化初始能量 --%>
                                    <div id="Area固化結束能量FinalEnergy" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area固化初始能量InitialEnergy" runat="server">
                                        <div class="td hd">
                                            UV固化初始能量<br />
                                            (Initial Energy)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtUV固化初始能量" CssClass="form-control" placeholder="##.####" MaxLength="7" />
                                                </li>
                                                <li>mJ/cm2
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                            UV固化結束能量<br />
                                            (Final Energy)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtUV固化結束能量" CssClass="form-control" placeholder="##.####" MaxLength="7" />
                                                </li>
                                                <li>mJ/cm2
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>

                                    <%-- 固化外觀(Color) --%>
                                    <div class="tb-single-rwd" id="Area固化外觀Color" runat="server">
                                        <div class="td hd">
                                            固化外觀(Color)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:CheckBoxList runat="server" ID="chk固化外觀Color" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                    </asp:CheckBoxList>
                                                    <asp:TextBox runat="server" ID="txt固化外觀ColorOther" CssClass="form-control" />
                                                </li>
                                            </ul>
                                        </div>

                                    </div>

                                    <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>
                                    <%-- 固化外觀(Dryness) --%>
                                    <div class="tb-single-rwd" id="Area固化外觀Dryness" runat="server">
                                        <div class="td hd">
                                            固化外觀(Dryness)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:CheckBoxList runat="server" ID="chk固化外觀Dryness" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                    </asp:CheckBoxList>
                                                    <asp:TextBox runat="server" ID="txt固化外觀DrynessOther" CssClass="form-control" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>


                                    <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>


                                    <%-- 固化外觀(Appearance) --%>
                                    <div class="tb-single-rwd" id="Area固化外觀Appearance" runat="server">
                                        <div class="td hd">
                                            固化外觀(Appearance)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6" OnChange="getchk();">
                                                    </asp:CheckBoxList>
                                                    <asp:TextBox runat="server" ID="txt固化外觀AppearanceOther" CssClass="form-control" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <div class="tb-single-rwd" id="AreaAppearance_Bubble">
                                        <div class="td hd">
                                            Bubble：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance_Bubble" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                    </asp:CheckBoxList>
                                                    <asp:TextBox runat="server" ID="txt固化外觀Appearance_BubbleOther" CssClass="form-control" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="tb-single-rwd" id="AreaAppearance_Crack">
                                        <div class="td hd">
                                            Crack：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance_Crack" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                    </asp:CheckBoxList>
                                                    <asp:TextBox runat="server" ID="txt固化外觀Appearance_CrackOther" CssClass="form-control" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                </div>
                            </div>
                            <div id="tab2" class="tab-pane fade">
                                <div class="edit-form">

                                    <%-- 抗張強度_測試溫度 --%>
                                    <div id="Area抗張強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area抗張強度Tensile" runat="server">

                                        <div class="td hd">
                                            抗張強度(Tensile)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗張強度Tensile" CssClass="form-control" placeholder="#,###.##" MaxLength="10" Width="150px" />
                                                </li>
                                                <li>psi
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗張強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 拉伸率_測試溫度 --%>
                                    <div id="Area拉伸率測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area拉伸率Elongation" runat="server">
                                        <div class="td hd">
                                            拉伸率(Elongation)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt拉伸率Elongation" CssClass="form-control" placeholder="###.##" MaxLength="6" />
                                                </li>
                                                <li>%
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt拉伸率_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>

                                    </div>

                                    <%-- 抗撕裂強度_測試溫度 --%>
                                    <div id="Area抗撕裂強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area抗撕裂強度Tear" runat="server">
                                        <div class="td hd">
                                            抗撕裂強度(Tear)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗撕裂強度Tear" CssClass="form-control" placeholder="###.##" MaxLength="6" Width="150px" />
                                                </li>
                                                <li>ppi 
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗撕裂強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 抗壓強度_測試溫度 --%>
                                    <div id="Area抗壓強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area抗壓強度Compression" runat="server">
                                        <div class="td hd">
                                            抗壓強度(Compression)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗壓強度Compression" CssClass="form-control" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                </li>
                                                <li>psi  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗壓強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 抗彎曲強度_測試溫度 --%>

                                    <div id="Area抗彎曲強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area抗彎曲強度Flexture" runat="server">
                                        <div class="td hd">
                                            抗彎曲強度(Flexture)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗彎曲強度Flexture" CssClass="form-control" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                </li>
                                                <li>psi  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt抗彎曲強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />
                                    <%-- 壓縮回彈率_施力_測試溫度 --%>
                                    <div id="Area壓縮回彈率施力Load" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area壓縮回彈率Recovery" runat="server">
                                        <div class="td hd">
                                            壓縮回彈率(Recovery)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt壓縮回彈率Recovery" CssClass="form-control" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                </li>
                                                <li>psi
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">
                                            施力(Load)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt施力Load" CssClass="form-control" placeholder="##.#" MaxLength="4" Width="100px" />
                                                </li>
                                                <li>Kg
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="tb-single-rwd" id="Area壓縮回彈率測試溫度Tempeature" runat="server">
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt壓縮回彈率_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試時間(Time)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt壓縮回彈率_測試時間" CssClass="form-control" placeholder="###" MaxLength="3" Width="150px" />
                                                </li>
                                                <li>hrs
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="tb-single-rwd" id="Area壓縮回彈率測試時間Time" runat="server">
                                    </div>
                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />

                                    <%-- 導熱率 --%>
                                    <div id="Area導熱率Probe" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area導熱率TCItem" runat="server">

                                        <div class="td hd">
                                            導熱率(TC Item)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl導熱率TC" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                        <asp:ListItem Value="A part">A part</asp:ListItem>
                                                        <asp:ListItem Value="B part">B part</asp:ListItem>
                                                        <asp:ListItem Value="Mixed">Mixed</asp:ListItem>
                                                        <asp:ListItem Value="Cured">Cured</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>


                                        <div class="td hd">導熱率(Probe)：</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl導熱率Probe" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                        <asp:ListItem Value="KS-1">KS-1</asp:ListItem>
                                                        <asp:ListItem Value="TR-1">TR-1</asp:ListItem>
                                                        <asp:ListItem Value="SH-1">SH-1</asp:ListItem>
                                                        <asp:ListItem Value="RK-1">RK-1</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>

                                    </div>
                                    <div id="Area導熱率rho" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area導熱率K" runat="server">
                                        <div class="td hd">
                                            導熱率(K)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt導熱率K" CssClass="form-control" placeholder="##.###" MaxLength="6" Width="150px" />
                                                </li>
                                                <li>W/mK   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">導熱率(rho)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt導熱率rho" CssClass="form-control" placeholder="###.##" MaxLength="6" Width="100px" />
                                                </li>
                                                <li>℃-cm/W 
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <div class="tb-single-rwd" id="Area導熱率Temp" runat="server">
                                        <div class="td hd">
                                            導熱率(Temp)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt導熱率Temp" CssClass="form-control" placeholder="##.#" MaxLength="4" />
                                                </li>
                                                <li>℃   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 熱變形溫度 --%>
                                    <div class="tb-single-rwd" id="Area熱變形溫度HDT" runat="server">
                                        <div class="td hd">
                                            熱變形溫度(HDT)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt熱變形溫度HDT" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 反應熱 --%>
                                    <div class="tb-single-rwd" id="Area反應熱DSC" runat="server">
                                        <div class="td hd">
                                            反應熱(DSC)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt反應熱DSC" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 玻璃軟化溫度 --%>
                                    <div id="Area玻璃軟化溫度TMSTg" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area玻璃軟化溫度DSCTg" runat="server">
                                        <div class="td hd">
                                            玻璃軟化溫度(DSC-Tg)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt玻璃軟化溫度DSCTg" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">玻璃軟化溫度(TMS-Tg)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt玻璃軟化溫度TMSTg" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <%-- 線性熱膨脹係數 --%>
                                    <div id="Area線性熱膨脹係數CLTE2" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area線性熱膨脹係數CLTE1" runat="server">
                                        <div class="td hd">
                                            線性熱膨脹係數(CLTE-α1)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt線性熱膨脹係數CLTE1" CssClass="form-control" placeholder="###.#" MaxLength="5" Width="100px" />
                                                </li>
                                                <li>ppm/℃  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">線性熱膨脹係數(CLTE-α2)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt線性熱膨脹係數CLTE2" CssClass="form-control" placeholder="###.#" MaxLength="5" Width="100px" />
                                                </li>
                                                <li>ppm/℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 耐衝擊測試 --%>
                                    <div class="tb-single-rwd" id="Area耐衝擊測試IZOD" runat="server">
                                        <div class="td hd">
                                            耐衝擊測試(IZOD)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt耐衝擊測試IZOD" CssClass="form-control" placeholder="#,###.##" MaxLength="10" Width="150px" />
                                                </li>
                                                <li>J/cm    
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 球壓測試 --%>
                                    <div id="Area球壓測試測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area球壓測試BPT" runat="server">
                                        <div class="td hd">
                                            球壓測試(BPT)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt球壓測試BPT" CssClass="form-control" placeholder="#.##" MaxLength="4" Width="150px" />
                                                </li>
                                                <li>mm   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt球壓測試_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 介電強度 --%>
                                    <div class="tb-single-rwd" id="Area介電強度DS" runat="server">
                                        <div class="td hd">
                                            介電強度(D.S.)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt介電強度DS" CssClass="form-control" placeholder="###.#" MaxLength="4" Width="150px" />
                                                </li>
                                                <li>KV/mm   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 體積阻抗 --%>
                                    <div class="tb-single-rwd" id="Area體積阻抗VR" runat="server">
                                        <div class="td hd">
                                            體積阻抗(V.R.)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt體積阻抗VR" CssClass="form-control" placeholder="###.#" MaxLength="4" Width="100px" />
                                                </li>
                                                <li>*10^##)Ω⸱cm   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />

                                    <%-- UL測試: 燃燒時間 --%>
                                    <div id="AreaUL測試厚度ULTestThickness" runat="server"></div>
                                    <div class="tb-single-rwd" id="AreaUL測試燃燒時間ULTestBurnningTime" runat="server">

                                        <div class="td hd">
                                            UL測試: 燃燒時間(UL Test-Burnning Time)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtUL測試_燃燒時間" CssClass="form-control" placeholder="###" MaxLength="3" Width="100px" />
                                                </li>
                                                <li>sec    
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">UL測試: 厚度(UL Test-Thickness)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtUL測試_厚度" CssClass="form-control" placeholder="#.#" MaxLength="5" Width="100px" />
                                                </li>
                                                <li>mm
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- UL測試: 等級 --%>
                                    <div class="tb-single-rwd" id="AreaUL測試等級ULTestLevel" runat="server">
                                        <div class="td hd">
                                            UL測試: 等級(UL Test- Level)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddlUL測試_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="V0">V0</asp:ListItem>
                                                        <asp:ListItem Value="V1">V1</asp:ListItem>
                                                        <asp:ListItem Value="V2">V2</asp:ListItem>
                                                        <asp:ListItem Value="HB">HB</asp:ListItem>
                                                        <asp:ListItem Value="NG">NG</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 高溫高濕 --%>
                                    <div id="Area高溫高濕測試時間Time" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area高溫高濕HTHH" runat="server">
                                        <div class="td hd">
                                            高溫高濕(HTHH)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt高溫高濕HTHH" CssClass="form-control" placeholder="##" MaxLength="2" Width="100px" />
                                                </li>
                                                <li>℃/RH    
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試時間(Time)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt高溫高濕_測試時間" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="100px" />
                                                </li>
                                                <li>hrs
                                                </li>
                                            </ul>
                                        </div>

                                    </div>
                                    <%-- 冷熱衝擊 --%>

                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <div class="tb-single-rwd" id="Area冷熱衝擊TS" runat="server">
                                                <div class="td hd">
                                                    冷熱衝擊(T.S.)：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl冷熱衝擊TS" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl冷熱衝擊TS_SelectedIndexChanged" AutoPostBack="true" OnChange="ddl冷熱衝擊TS_OnChange();">
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>
                                                            <div id="冷熱衝擊TSOptArea">
                                                                <asp:DropDownList runat="server" ID="ddl冷熱衝擊TSOption" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                </asp:DropDownList>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div id="冷熱衝擊TSOtherArea">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <asp:TextBox runat="server" ID="txt冷熱衝擊TSOther" CssClass="form-control" />
                                                    </div>
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                    </div>
                                                </div>
                                            </div>
                                        </ContentTemplate>
                                    </asp:UpdatePanel>
                                    <div class="tb-single-rwd" id="Area測試循環次數Cycle" runat="server">
                                        <div class="td hd">測試循環次數(Cycle)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt測試循環次數Cycle" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="100px" />
                                                </li>
                                                <li>hrs
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 耐黃變測試 --%>
                                    <div class="tb-single-rwd" id="Area耐黃變測試Yellowing" runat="server">
                                        <div class="td hd">
                                            耐黃變測試(Yellowing)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl耐黃變測試" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120" onchange="ddl耐黃變測試_OnChange();">
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td"></div>
                                    </div>
                                    <div id="耐黃變測試OtherArea">
                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐黃變測試Other" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>
                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />

                                    <%-- 耐鹽水測試 --%>
                                    <div id="Area耐鹽水測試選項" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area耐鹽水測試" runat="server">
                                        <div class="td hd">
                                            耐鹽水測試(Salt Water)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt耐鹽水測試" CssClass="form-control" placeholder="#,###" MaxLength="5" />
                                                </li>
                                                <li>%</li>
                                            </ul>
                                        </div>
                                        <div class="td hd">耐鹽水測試(Salt Water)：</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl耐鹽水測試" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                        <asp:ListItem Value="Fog">Fog</asp:ListItem>
                                                        <asp:ListItem Value="Dip">Dip</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                    </div>
                                    <%-- 耐鹽水測試_溫度時間 --%>
                                    <div id="Area耐鹽水測試時間SaltTime" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area耐鹽水測試溫度SaltTemp" runat="server">
                                        <div class="td hd">
                                            耐鹽水測試(Salt Temp)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt耐鹽水測試SaltTemp" CssClass="form-control" placeholder="##.#" MaxLength="4" />
                                                </li>
                                                <li>℃    
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">耐鹽水測試(Salt Time)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt耐鹽水測試SaltTime" CssClass="form-control" placeholder="#,###" MaxLength="5" Width="150px" />
                                                </li>
                                                <li>hrs
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <%-- 耐鹽水測試_測試結果 --%>
                                    <div class="tb-single-rwd" id="Area耐鹽水測試結果SaltWaterResults" runat="server">
                                        <div class="td hd">
                                            耐鹽水測試(Salt Water Results)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt耐鹽水測試Results" CssClass="form-control" />
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />

                                    <%-- 遠紅外線分析 --%>
                                    <div class="tb-single-rwd" id="Area遠紅外線分析IR" runat="server">
                                        <div class="td hd">
                                            遠紅外線分析(IR)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt遠紅外線分析" CssClass="form-control" />
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 液相層析儀HPLC --%>
                                    <div class="tb-single-rwd" id="Area液相層析儀HPLC" runat="server">
                                        <div class="td hd">
                                            液相層析儀(HPLC)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt液相層析儀HPLC" CssClass="form-control" />
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>
                                    <%-- 液相層析儀GPC --%>
                                    <div class="tb-single-rwd" id="Area液相層析儀GPC" runat="server">
                                        <div class="td hd">
                                            液相層析儀(GPC)：
                                        </div>
                                        <div class="td">
                                            <asp:TextBox runat="server" ID="txt液相層析儀GPC" CssClass="form-control" />
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                <ContentTemplate>
                                                    <table id="UploadFormdata" class="table table-bordered tb-single result">
                                                        <tr>
                                                            <td>
                                                                <asp:FileUpload ID="File_upload" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                            </td>
                                                            <td>
                                                                <input type="button" runat="server" id="Uploadfile" onserverclick="Uploadfile_Click" value="上傳" class="btn btn-primary-line wid_100px">
                                                            </td>
                                                        </tr>
                                                    </table>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:PostBackTrigger ControlID="Uploadfile" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>



                                </div>
                                <%-- END editform --%>
                            </div>
                            <div id="tab3" class="tab-pane fade">
                                <div class="edit-form">
                                    <%-- 剪切接著強度_測試溫度 --%>
                                    <div id="Area剪切接著強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area剪切接著強度Lapshear" runat="server">
                                        <div class="td hd">
                                            剪切接著強度(Lap shear)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt剪切接著強度Lapshear" CssClass="form-control" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                </li>
                                                <li>psi  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt剪切接著強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>

                                    </div>

                                    <%-- 剝離接著強度_測試溫度 --%>
                                    <div id="Area剝離接著強度測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area剝離接著強度Peel" runat="server">

                                        <div class="td hd">
                                            剝離接著強度(Peel)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt剝離接著強度Peel" CssClass="form-control" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                </li>
                                                <li>psi  
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt剝離接著強度_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                    <%-- 接著測試 --%>
                                    <div class="tb-single-rwd" id="Area接著測試Adhesive" runat="server">
                                        <div class="td hd">
                                            接著測試(Adhesive)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:DropDownList runat="server" ID="ddl接著測試" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                        <asp:ListItem Value="X">X</asp:ListItem>
                                                        <asp:ListItem Value="○">○</asp:ListItem>
                                                        <asp:ListItem Value="●">●</asp:ListItem>
                                                    </asp:DropDownList>
                                                </li>
                                                <li></li>
                                            </ul>
                                        </div>
                                        <div class="td hd"></div>
                                        <div class="td">
                                        </div>
                                    </div>

                                    <%-- 百格接著測試_測試溫度 --%>
                                    <div id="Area百格接著測試測試溫度Tempeature" runat="server"></div>
                                    <div class="tb-single-rwd" id="Area百格接著測試100cuts" runat="server">
                                        <div class="td hd">
                                            百格接著測試(100 cuts)：
                                        </div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt百格接著測試" CssClass="form-control" placeholder="###" MaxLength="3" Width="100px" />
                                                </li>
                                                <li>/100) off   
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="td hd">測試溫度(Tempeature)</div>
                                        <div class="td">
                                            <ul class="inline-block">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txt百格接著測試_測試溫度" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                </li>
                                                <li>℃
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ContentTemplate>
            </asp:UpdatePanel>
        </div>
        <div class="btn-area">
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary wid_100px" OnClick="btnSaveData_Click"></asp:Button>
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-primary wid_100px" OnClick="cmdCancle_Click"></asp:Button>
            <%--<asp:Button ID="Button1" runat="server" Text="TEST" CssClass="btn btn-primary wid_100px" OnClick="cmdTest_Click"></asp:Button>--%>
        </div>
        <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
    </div>
</asp:Content>

