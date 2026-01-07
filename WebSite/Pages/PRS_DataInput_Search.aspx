<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_DataInput_Search.aspx.cs" Inherits="PRS_DataInput_Search"
    ViewStateEncryptionMode="Always" %>

<%@ Register TagPrefix="uc" TagName="UC_Pager" Src="~/App_UC/UC_RWDPager.ascx" %>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="Server">

    <script language="javascript" type="text/javascript">

        function pageLoad() {

            initControl();
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                $('.selectpicker').selectpicker();

                //$('#datepicker').datepicker({
                //    "setDate": new Date(),
                //    assumeNearbyYear: true
                //});
                $('#datepicker').datepicker({
                    changeMonth: true,
                    changeYear: true,
                    dateFormat: "yyyy/mm/dd"
                });
            }
        }

        $(document).ready(function () {
            initControl();
            $("input[id*='chkNotInTime'][type='checkbox']").prop("checked", true);

            CheckNoTime();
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
            $("#<%=ddl主類別.ClientID%>").val("");
            $("#<%=ddl主類別.ClientID%>").selectpicker('refresh');
            $("#<%=ddl次類別.ClientID%>").val("");
            $("#<%=ddl次類別.ClientID%>").selectpicker('refresh');
            $("#<%=ddl子類別.ClientID%>").val("");
            $("#<%=ddl子類別.ClientID%>").selectpicker('refresh');

<%--            $("#<%=txtdate_star.ClientID %>").val('');
            $("#<%=txtdate_end.ClientID %>").val('');--%>

            $("#<%=txt實驗編號.ClientID %>").val('');

            $("#<%=txt全文檢索.ClientID %>").val('');
            $("#<%=txt檔名搜尋.ClientID %>").val('');

            $("#<%=ddl欄位內容1.ClientID %>").val('');
            $("#<%=ddl欄位內容1.ClientID %>").selectpicker('refresh');
            $("#<%=txt欄位內容資料1.ClientID %>").val('');

            $("#<%=txt配方編號.ClientID %>").val('');
            $("#<%=txt產品編號.ClientID %>").val('');


        }

        function initControl() {
            $('#datepicker').datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: "yyyy/mm/dd"
            });

            //唯讀不顯示日期清單
            //$('input.datepicker').each(function () {
            //    if ($(this).prop('readonly') == false) {
            //        $(this).datepicker({
            //            changeMonth: true,
            //            changeYear: true,
            //            dateFormat: "yyyy/mm/dd"
            //        });
            //    }
            //});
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
        function CheckNoTime() {
            if ($("input[id*='chkNotInTime'][type='checkbox']").prop("checked") == true) {
                $("#<%=txtdate_star.ClientID %>").prop("disabled", true);
                $("#<%=txtdate_end.ClientID %>").prop("disabled", true);
            }
            else {
                $("#<%=txtdate_star.ClientID %>").prop("disabled", false);
                $("#<%=txtdate_end.ClientID %>").prop("disabled", false);

                var now = new Date();
                var nowdate = now.getDate().toString();
                var nowmonth = now.getMonth();
                var nowmonth1 = nowmonth.toString();
                if (nowdate.length == 1) {
                    nowdate = "0" + nowdate;
                }
                if ((nowmonth + 1).toString().length == 1) {
                    nowmonth1 = "0" + (nowmonth + 1).toString();
                }

                var str_NowDate = (now.getFullYear() - 2) + "/" + nowmonth1 + "/" + nowdate;
                var str_NowEndDate = (now.getFullYear()) + "/" + nowmonth1 + "/" + nowdate;
                $("#<%=txtdate_star.ClientID %>").val(str_NowDate);
                $("#<%=txtdate_end.ClientID %>").val(str_NowEndDate);

            }
        }

        function OpenViewWin(val) {
            window = window.open('PRS_ProdView.aspx?t=' + val
                , 'frame1'
                , 'top=100, left=300,width=800,height=600, toolbar=no, menubar=no, scrollbars=yes, resizable=no,location=center, status=no');

        }

        function checkitemForTable() {
            var pids = [];
            $("*[data_name=itemchk] input:checkbox:checked").parent().each(function () {
                if (pids.indexOf($(this).attr('data_id')) == -1) {
                    pids.push($(this).attr('data_id'));
                }
                if (pids.length > 10) {
                    alert("Max 10 records...");
                    $(this).find('input').prop('checked', false);
                    pids.pop($(this).attr('data_id'));
                }
            });
            $("#<%=hidExportXLSId.ClientID %>").val(pids.join(","));
            //alert(pids.join(","));
        }


        function QueryCheck() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { infoAlert(errmsg); return false; }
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
        <h1 class="main-title"><span style="color: white">Search for Experimental Data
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
                                <asp:DropDownList runat="server" ID="ddl主類別" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                            </div>
                            <div class="td hd">
                                Secondary Class：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="ddl次類別" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl次類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Third Class：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="ddl子類別" AppendDataBoundItems="true" CssClass="selectpicker"></asp:DropDownList>
                            </div>
                            <div class="td hd">
                            </div>
                            <div class="td">
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Experiment Date：
                            </div>
                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <div class="input-group date">
                                            <asp:TextBox ID="txtdate_star" runat="server" CssClass="datepicker form-control pull-right" Style="width: 130px" data-date-format="yyyy/mm/dd"></asp:TextBox>
                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                <i class="icon-calendar-full"></i>
                                            </div>
                                        </div>
                                    </li>
                                    <li>~</li>
                                    <li>
                                        <div class="input-group date">
                                            <asp:TextBox ID="txtdate_end" runat="server" CssClass="datepicker form-control pull-right" Style="width: 130px" data-date-format="yyyy/mm/dd"></asp:TextBox>
                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                <i class="icon-calendar-full"></i>
                                            </div>
                                        </div>
                                    </li>
                                    <li>
                                        <asp:CheckBox ID="chkNotInTime" runat="server" Text="." Value="0" CssClass="checkbox checkbox-inline" ToolTip="勾選將不加入時間限制" onchange="CheckNoTime();"></asp:CheckBox>
                                    </li>
                                </ul>
                            </div>
                            <div class="td hd">
                                Experiment No.：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗編號" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Formula No.：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt配方編號" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="td hd">Product No.：</div>
                            <div class="td">
                                <asp:TextBox ID="txt產品編號" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Full Text Search：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt全文檢索" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="td hd">
                                FileName Search：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt檔名搜尋" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Column Search：
                            </div>

                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl欄位內容1" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true" data-width="185">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="主類別">產品類別Class</asp:ListItem>
                                            <asp:ListItem Value="原料名稱">原料名稱Raw Material Name</asp:ListItem>
                                            <asp:ListItem Value="批號">原料號碼Raw Material number</asp:ListItem>
                                            <asp:ListItem Value="實驗編號">實驗編號Expt.#</asp:ListItem>

                                            <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                            <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                            <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                            <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                            <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                            <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                            <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                            <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                            <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                            <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                            <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                            <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                            <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                            <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                            <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                            <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                            <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                            <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                            <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                            <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                            <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                            <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                            <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                            <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                            <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                            <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                            <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                            <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                            <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                            <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                            <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                            <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                            <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                            <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                            <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                            <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                            <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                            <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                            <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                            <asp:ListItem Value="DMA">DMA</asp:ListItem>
                                            <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                            <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                            <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                            <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                            <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                            <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                            <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                            <asp:ListItem Value="HWI">HWI</asp:ListItem>
                                            <asp:ListItem Value="HAI">HAI</asp:ListItem>
                                            <asp:ListItem Value="HVTR">HVTR</asp:ListItem>
                                            <asp:ListItem Value="CTI">CTI</asp:ListItem>
                                            <asp:ListItem Value="灼熱絲測試">灼熱絲測試</asp:ListItem>

                                            <asp:ListItem Value="高溫高濕">高溫高濕</asp:ListItem>
                                            <asp:ListItem Value="冷熱衝擊">冷熱衝擊</asp:ListItem>
                                            <asp:ListItem Value="高溫測試">高溫測試</asp:ListItem>
                                            <asp:ListItem Value="低溫測試">低溫測試</asp:ListItem>
                                            <asp:ListItem Value="加嚴高濕測試">加嚴高濕測試</asp:ListItem>
                                            <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                            <asp:ListItem Value="UV測試">UV測試</asp:ListItem>
                                            <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                            <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                            <asp:ListItem Value="耐鹽水測試">耐鹽水測試</asp:ListItem>
                                            <asp:ListItem Value="遠紅外線分析">遠紅外線分析</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddlValRange1" AppendDataBoundItems="true" CssClass="selectpicker" data-width="70">
                                            <asp:ListItem Value="Like">Like</asp:ListItem>
                                            <asp:ListItem Value="=">=</asp:ListItem>
                                            <asp:ListItem Value="<"><</asp:ListItem>
                                            <asp:ListItem Value=">">></asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:TextBox ID="txt欄位內容資料1" runat="server" CssClass="form-control" Width="150px"></asp:TextBox>
                                    </li>
                                </ul>

                            </div>
                            <div class="td hd">
                                Display Colume：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="Display1" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                    <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                    <asp:ListItem Value="混合比例EH_MixRatio">混合比例Mix Ratio</asp:ListItem>
                                    <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                    <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                    <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                    <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                    <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                    <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                    <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                    <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                    <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                    <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                    <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                    <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                    <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                    <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                    <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                    <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                    <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                    <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                    <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                    <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                    <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>
                                    <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                    <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                    <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                    <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                    <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                    <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                    <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                    <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                    <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                    <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                    <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                    <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                    <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                    <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                    <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                    <asp:ListItem Value="DMA_測試結果">DMA</asp:ListItem>
                                    <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                    <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                    <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                    <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                    <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                    <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                    <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                    <asp:ListItem Value="HWI_測試厚度">HWI</asp:ListItem>
                                    <asp:ListItem Value="HAI_測試厚度">HAI</asp:ListItem>
                                    <asp:ListItem Value="HVTR_測試厚度">HVTR</asp:ListItem>
                                    <asp:ListItem Value="CTI_測試厚度">CTI</asp:ListItem>
                                    <asp:ListItem Value="灼熱絲測試_測試厚度">灼熱絲測試</asp:ListItem>

                                    <asp:ListItem Value="高溫高濕HTHH結果">高溫高濕</asp:ListItem>
                                    <asp:ListItem Value="冷熱衝擊TS結果">冷熱衝擊</asp:ListItem>
                                    <asp:ListItem Value="高溫測試_測試結果">高溫測試</asp:ListItem>
                                    <asp:ListItem Value="低溫測試_測試結果">低溫測試</asp:ListItem>
                                    <asp:ListItem Value="加嚴高濕測試_測試結果">加嚴高濕測試</asp:ListItem>
                                    <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                    <asp:ListItem Value="UV測試_測試結果">UV測試</asp:ListItem>
                                    <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                    <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                    <asp:ListItem Value="耐鹽水測試SaltWaterResults">耐鹽水測試</asp:ListItem>
                                    <asp:ListItem Value="遠紅外線分析IR">遠紅外線分析</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                </asp:DropDownList>

                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Column Search：
                            </div>

                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl欄位內容2" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true" data-width="185">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="主類別">產品類別Class</asp:ListItem>
                                            <asp:ListItem Value="原料名稱">原料名稱Raw Material Name</asp:ListItem>
                                            <asp:ListItem Value="批號">原料號碼Raw Material number</asp:ListItem>
                                            <asp:ListItem Value="實驗編號">實驗編號Expt.#</asp:ListItem>

                                            <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                            <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                            <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                            <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                            <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                            <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                            <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                            <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                            <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                            <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                            <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                            <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                            <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                            <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                            <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                            <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                            <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                            <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                            <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                            <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                            <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                            <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                            <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                            <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                            <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                            <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                            <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                            <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                            <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                            <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                            <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                            <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                            <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                            <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                            <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                            <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                            <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                            <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                            <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                            <asp:ListItem Value="DMA">DMA</asp:ListItem>
                                            <asp:ListItem Value="TGA">TGA</asp:ListItem>
                                            <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                            <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                            <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                            <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                            <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                            <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                            <asp:ListItem Value="HWI">HWI</asp:ListItem>
                                            <asp:ListItem Value="HAI">HAI</asp:ListItem>
                                            <asp:ListItem Value="HVTR">HVTR</asp:ListItem>
                                            <asp:ListItem Value="CTI">CTI</asp:ListItem>
                                            <asp:ListItem Value="灼熱絲測試">灼熱絲測試</asp:ListItem>

                                            <asp:ListItem Value="高溫高濕">高溫高濕</asp:ListItem>
                                            <asp:ListItem Value="冷熱衝擊">冷熱衝擊</asp:ListItem>
                                            <asp:ListItem Value="高溫測試">高溫測試</asp:ListItem>
                                            <asp:ListItem Value="低溫測試">低溫測試</asp:ListItem>
                                            <asp:ListItem Value="加嚴高濕測試">加嚴高濕測試</asp:ListItem>
                                            <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                            <asp:ListItem Value="UV測試">UV測試</asp:ListItem>
                                            <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                            <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                            <asp:ListItem Value="耐鹽水測試">耐鹽水測試</asp:ListItem>
                                            <asp:ListItem Value="遠紅外線分析">遠紅外線分析</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddlValRange2" AppendDataBoundItems="true" CssClass="selectpicker" data-width="70">
                                            <asp:ListItem Value="Like">Like</asp:ListItem>
                                            <asp:ListItem Value="=">=</asp:ListItem>
                                            <asp:ListItem Value="<"><</asp:ListItem>
                                            <asp:ListItem Value=">">></asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:TextBox ID="txt欄位內容資料2" runat="server" CssClass="form-control" Width="150px"></asp:TextBox>
                                    </li>
                                </ul>

                            </div>
                            <div class="td hd">
                                Display Colume：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="Display2" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true">
                                    <asp:ListItem Value="">Select</asp:ListItem>
                                    <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                    <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                    <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                    <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                    <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                    <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                    <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                    <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                    <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                    <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                    <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                    <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                    <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                    <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                    <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                    <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                    <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                    <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                    <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                    <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                    <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                    <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                    <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                    <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                    <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                    <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                    <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                    <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                    <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                    <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                    <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                    <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                    <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                    <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                    <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                    <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                    <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                    <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                    <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                    <asp:ListItem Value="DMA_測試結果">DMA</asp:ListItem>
                                    <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                    <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                    <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                    <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                    <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                    <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                    <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                    <asp:ListItem Value="HWI_測試厚度">HWI</asp:ListItem>
                                    <asp:ListItem Value="HAI_測試厚度">HAI</asp:ListItem>
                                    <asp:ListItem Value="HVTR_測試厚度">HVTR</asp:ListItem>
                                    <asp:ListItem Value="CTI_測試厚度">CTI</asp:ListItem>
                                    <asp:ListItem Value="灼熱絲測試_測試厚度">灼熱絲測試</asp:ListItem>

                                    <asp:ListItem Value="高溫高濕HTHH結果">高溫高濕</asp:ListItem>
                                    <asp:ListItem Value="冷熱衝擊TS結果">冷熱衝擊</asp:ListItem>
                                    <asp:ListItem Value="高溫測試_測試結果">高溫測試</asp:ListItem>
                                    <asp:ListItem Value="低溫測試_測試結果">低溫測試</asp:ListItem>
                                    <asp:ListItem Value="加嚴高濕測試_測試結果">加嚴高濕測試</asp:ListItem>
                                    <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                    <asp:ListItem Value="UV測試_測試結果">UV測試</asp:ListItem>
                                    <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                    <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                    <asp:ListItem Value="耐鹽水測試SaltWaterResults">耐鹽水測試</asp:ListItem>
                                    <asp:ListItem Value="遠紅外線分析IR">遠紅外線分析</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                </asp:DropDownList>

                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Column Search：
                            </div>

                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl欄位內容3" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true" data-width="185">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="主類別">產品類別Class</asp:ListItem>
                                            <asp:ListItem Value="原料名稱">原料名稱Raw Material Name</asp:ListItem>
                                            <asp:ListItem Value="批號">原料號碼Raw Material number</asp:ListItem>
                                            <asp:ListItem Value="實驗編號">實驗編號Expt.#</asp:ListItem>

                                            <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                            <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                            <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                            <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                            <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                            <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                            <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                            <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                            <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                            <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                            <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                            <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                            <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                            <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                            <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                            <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                            <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                            <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                            <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                            <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                            <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                            <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                            <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                            <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                            <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                            <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                            <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                            <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                            <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                            <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                            <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                            <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                            <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                            <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                            <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                            <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                            <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                            <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                            <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                            <asp:ListItem Value="DMA">DMA</asp:ListItem>
                                            <asp:ListItem Value="TGA">TGA</asp:ListItem>
                                            <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                            <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                            <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                            <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                            <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                            <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                            <asp:ListItem Value="HWI">HWI</asp:ListItem>
                                            <asp:ListItem Value="HAI">HAI</asp:ListItem>
                                            <asp:ListItem Value="HVTR">HVTR</asp:ListItem>
                                            <asp:ListItem Value="CTI">CTI</asp:ListItem>
                                            <asp:ListItem Value="灼熱絲測試">灼熱絲測試</asp:ListItem>

                                            <asp:ListItem Value="高溫高濕">高溫高濕</asp:ListItem>
                                            <asp:ListItem Value="冷熱衝擊">冷熱衝擊</asp:ListItem>
                                            <asp:ListItem Value="高溫測試">高溫測試</asp:ListItem>
                                            <asp:ListItem Value="低溫測試">低溫測試</asp:ListItem>
                                            <asp:ListItem Value="加嚴高濕測試">加嚴高濕測試</asp:ListItem>
                                            <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                            <asp:ListItem Value="UV測試">UV測試</asp:ListItem>
                                            <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                            <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                            <asp:ListItem Value="耐鹽水測試">耐鹽水測試</asp:ListItem>
                                            <asp:ListItem Value="遠紅外線分析">遠紅外線分析</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddlValRange3" AppendDataBoundItems="true" CssClass="selectpicker" data-width="70">
                                            <asp:ListItem Value="Like">Like</asp:ListItem>
                                            <asp:ListItem Value="=">=</asp:ListItem>
                                            <asp:ListItem Value="<"><</asp:ListItem>
                                            <asp:ListItem Value=">">></asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:TextBox ID="txt欄位內容資料3" runat="server" CssClass="form-control" Width="150px"></asp:TextBox>
                                    </li>
                                </ul>

                            </div>
                            <div class="td hd">
                                Display Colume：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="Display3" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true">
                                    <asp:ListItem Value="">Select</asp:ListItem>

                                    <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                    <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                    <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                    <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                    <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                    <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                    <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                    <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                    <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                    <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                    <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                    <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                    <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                    <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                    <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                    <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                    <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                    <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                    <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                    <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                    <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                    <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                    <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                    <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                    <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                    <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                    <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                    <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                    <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                    <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                    <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                    <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                    <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                    <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                    <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                    <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                    <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                    <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                    <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                    <asp:ListItem Value="DMA_測試結果">DMA</asp:ListItem>
                                    <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                    <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                    <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                    <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                    <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                    <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                    <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                    <asp:ListItem Value="HWI_測試厚度">HWI</asp:ListItem>
                                    <asp:ListItem Value="HAI_測試厚度">HAI</asp:ListItem>
                                    <asp:ListItem Value="HVTR_測試厚度">HVTR</asp:ListItem>
                                    <asp:ListItem Value="CTI_測試厚度">CTI</asp:ListItem>
                                    <asp:ListItem Value="灼熱絲測試_測試厚度">灼熱絲測試</asp:ListItem>

                                    <asp:ListItem Value="高溫高濕HTHH結果">高溫高濕</asp:ListItem>
                                    <asp:ListItem Value="冷熱衝擊TS結果">冷熱衝擊</asp:ListItem>
                                    <asp:ListItem Value="高溫測試_測試結果">高溫測試</asp:ListItem>
                                    <asp:ListItem Value="低溫測試_測試結果">低溫測試</asp:ListItem>
                                    <asp:ListItem Value="加嚴高濕測試_測試結果">加嚴高濕測試</asp:ListItem>
                                    <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                    <asp:ListItem Value="UV測試_測試結果">UV測試</asp:ListItem>
                                    <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                    <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                    <asp:ListItem Value="耐鹽水測試SaltWaterResults">耐鹽水測試</asp:ListItem>
                                    <asp:ListItem Value="遠紅外線分析IR">遠紅外線分析</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                </asp:DropDownList>

                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Column Search：
                            </div>

                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl欄位內容4" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true" data-width="185">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="主類別">產品類別Class</asp:ListItem>
                                            <asp:ListItem Value="原料名稱">原料名稱Raw Material Name</asp:ListItem>
                                            <asp:ListItem Value="批號">原料號碼Raw Material number</asp:ListItem>
                                            <asp:ListItem Value="實驗編號">實驗編號Expt.#</asp:ListItem>

                                            <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                            <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                            <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                            <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                            <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                            <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                            <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                            <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                            <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                            <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                            <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                            <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                            <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                            <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                            <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                            <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                            <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                            <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                            <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                            <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                            <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                            <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                            <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                            <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                            <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                            <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                            <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                            <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                            <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                            <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                            <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                            <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                            <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                            <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                            <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                            <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                            <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                            <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                            <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                            <asp:ListItem Value="DMA">DMA</asp:ListItem>
                                            <asp:ListItem Value="TGA">TGA</asp:ListItem>
                                            <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                            <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                            <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                            <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                            <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                            <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                            <asp:ListItem Value="HWI">HWI</asp:ListItem>
                                            <asp:ListItem Value="HAI">HAI</asp:ListItem>
                                            <asp:ListItem Value="HVTR">HVTR</asp:ListItem>
                                            <asp:ListItem Value="CTI">CTI</asp:ListItem>
                                            <asp:ListItem Value="灼熱絲測試">灼熱絲測試</asp:ListItem>

                                            <asp:ListItem Value="高溫高濕">高溫高濕</asp:ListItem>
                                            <asp:ListItem Value="冷熱衝擊">冷熱衝擊</asp:ListItem>
                                            <asp:ListItem Value="高溫測試">高溫測試</asp:ListItem>
                                            <asp:ListItem Value="低溫測試">低溫測試</asp:ListItem>
                                            <asp:ListItem Value="加嚴高濕測試">加嚴高濕測試</asp:ListItem>
                                            <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                            <asp:ListItem Value="UV測試">UV測試</asp:ListItem>
                                            <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                            <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                            <asp:ListItem Value="耐鹽水測試">耐鹽水測試</asp:ListItem>
                                            <asp:ListItem Value="遠紅外線分析">遠紅外線分析</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddlValRange4" AppendDataBoundItems="true" CssClass="selectpicker" data-width="70">
                                            <asp:ListItem Value="Like">Like</asp:ListItem>
                                            <asp:ListItem Value="=">=</asp:ListItem>
                                            <asp:ListItem Value="<"><</asp:ListItem>
                                            <asp:ListItem Value=">">></asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:TextBox ID="txt欄位內容資料4" runat="server" CssClass="form-control" Width="150px"></asp:TextBox>
                                    </li>
                                </ul>

                            </div>
                            <div class="td hd">
                                Display Colume：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="Display4" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true">
                                    <asp:ListItem Value="">Select</asp:ListItem>

                                    <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                    <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                    <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                    <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                    <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                    <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                    <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                    <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                    <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                    <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                    <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                    <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                    <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                    <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                    <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                    <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                    <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                    <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                    <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                    <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                    <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                    <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                    <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                    <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                    <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                    <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                    <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                    <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                    <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                    <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                    <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                    <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                    <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                    <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                    <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                    <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                    <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                    <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                    <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                    <asp:ListItem Value="DMA_測試結果">DMA</asp:ListItem>
                                    <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                    <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                    <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                    <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                    <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                    <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                    <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                    <asp:ListItem Value="HWI_測試厚度">HWI</asp:ListItem>
                                    <asp:ListItem Value="HAI_測試厚度">HAI</asp:ListItem>
                                    <asp:ListItem Value="HVTR_測試厚度">HVTR</asp:ListItem>
                                    <asp:ListItem Value="CTI_測試厚度">CTI</asp:ListItem>
                                    <asp:ListItem Value="灼熱絲測試_測試厚度">灼熱絲測試</asp:ListItem>

                                    <asp:ListItem Value="高溫高濕HTHH結果">高溫高濕</asp:ListItem>
                                    <asp:ListItem Value="冷熱衝擊TS結果">冷熱衝擊</asp:ListItem>
                                    <asp:ListItem Value="高溫測試_測試結果">高溫測試</asp:ListItem>
                                    <asp:ListItem Value="低溫測試_測試結果">低溫測試</asp:ListItem>
                                    <asp:ListItem Value="加嚴高濕測試_測試結果">加嚴高濕測試</asp:ListItem>
                                    <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                    <asp:ListItem Value="UV測試_測試結果">UV測試</asp:ListItem>
                                    <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                    <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                    <asp:ListItem Value="耐鹽水測試SaltWaterResults">耐鹽水測試</asp:ListItem>
                                    <asp:ListItem Value="遠紅外線分析IR">遠紅外線分析</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                </asp:DropDownList>

                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                Column Search：
                            </div>

                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl欄位內容5" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true" data-width="185">
                                            <asp:ListItem Value="">Select</asp:ListItem>

                                            <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                            <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                            <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                            <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                            <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                            <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                            <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                            <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                            <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                            <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                            <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                            <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                            <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                            <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                            <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                            <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                            <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                            <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                            <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                            <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                            <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                            <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                            <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                            <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                            <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                            <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                            <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                            <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                            <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                            <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                            <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                            <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                            <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                            <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                            <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                            <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                            <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                            <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                            <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                            <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                            <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                            <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                            <asp:ListItem Value="DMA">DMA</asp:ListItem>
                                            <asp:ListItem Value="TGA">TGA</asp:ListItem>
                                            <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                            <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                            <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                            <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                            <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                            <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                            <asp:ListItem Value="HWI">HWI</asp:ListItem>
                                            <asp:ListItem Value="HAI">HAI</asp:ListItem>
                                            <asp:ListItem Value="HVTR">HVTR</asp:ListItem>
                                            <asp:ListItem Value="CTI">CTI</asp:ListItem>
                                            <asp:ListItem Value="灼熱絲測試">灼熱絲測試</asp:ListItem>

                                            <asp:ListItem Value="高溫高濕">高溫高濕</asp:ListItem>
                                            <asp:ListItem Value="冷熱衝擊">冷熱衝擊</asp:ListItem>
                                            <asp:ListItem Value="高溫測試">高溫測試</asp:ListItem>
                                            <asp:ListItem Value="低溫測試">低溫測試</asp:ListItem>
                                            <asp:ListItem Value="加嚴高濕測試">加嚴高濕測試</asp:ListItem>
                                            <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>

                                            <asp:ListItem Value="UV測試">UV測試</asp:ListItem>
                                            <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                            <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                            <asp:ListItem Value="耐鹽水測試">耐鹽水測試</asp:ListItem>
                                            <asp:ListItem Value="遠紅外線分析">遠紅外線分析</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                            <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>

                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddlValRange5" AppendDataBoundItems="true" CssClass="selectpicker" data-width="70">
                                            <asp:ListItem Value="Like">Like</asp:ListItem>
                                            <asp:ListItem Value="=">=</asp:ListItem>
                                            <asp:ListItem Value="<"><</asp:ListItem>
                                            <asp:ListItem Value=">">></asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                    <li>
                                        <asp:TextBox ID="txt欄位內容資料5" runat="server" CssClass="form-control" Width="150px"></asp:TextBox>
                                    </li>
                                </ul>

                            </div>
                            <div class="td hd">
                                Display Colume：
                            </div>
                            <div class="td">
                                <asp:DropDownList runat="server" ID="Display5" AppendDataBoundItems="true" CssClass="selectpicker" title="請選擇..." data-live-search="true">
                                    <asp:ListItem Value="">Select</asp:ListItem>

                                    <asp:ListItem Value="外觀Appearance">外觀Appearance</asp:ListItem>
                                    <asp:ListItem Value="黏度Viscosity">黏度Viscosity</asp:ListItem>
                                    <asp:ListItem Value="混合比例MixRatio">混合比例Mix Ratio</asp:ListItem>
                                    <asp:ListItem Value="混合黏度Viscosity">混合黏度Mix Viscosity</asp:ListItem>
                                    <asp:ListItem Value="針入度Penetration">針入度Penetration</asp:ListItem>
                                    <asp:ListItem Value="比重Density">比重Density</asp:ListItem>
                                    <asp:ListItem Value="混合比重MixDensity">混合比重Mix Density</asp:ListItem>
                                    <asp:ListItem Value="操作時間PotLife">操作時間Pot Life</asp:ListItem>
                                    <asp:ListItem Value="結皮時間SkinTime">結皮時間Skin Time</asp:ListItem>
                                    <asp:ListItem Value="表乾時間薄TackFreeTime_Thin">表乾時間-薄Tack Free Time-Thin</asp:ListItem>
                                    <asp:ListItem Value="表乾時間厚TackFreeTime_Thick">表乾時間-厚Tack Free Time-Thick</asp:ListItem>
                                    <asp:ListItem Value="揮發份VOC">揮發份VOC</asp:ListItem>

                                    <asp:ListItem Value="擠出率Extrusion">擠出率Extrusion</asp:ListItem>
                                    <asp:ListItem Value="離油測試Bleed">離油測試Bleed</asp:ListItem>
                                    <asp:ListItem Value="油擴散OilDiffusion">油擴散Oil Diffusion</asp:ListItem>
                                    <asp:ListItem Value="滴落溫度DropPoint">滴落溫度Drop Point</asp:ListItem>

                                    <asp:ListItem Value="固化行程">固化行程Cure</asp:ListItem>
                                    <asp:ListItem Value="硬化時間HardenTime">硬化時間Harden Time</asp:ListItem>
                                    <asp:ListItem Value="固化時間CuredTime">固化時間Cured Time</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceColor">固化外觀Appearance Color</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceAppearance">固化外觀Appearance Cured Appearance</asp:ListItem>
                                    <asp:ListItem Value="固化外觀AppearanceDryness">固化外觀 Appearance Dryness</asp:ListItem>
                                    <asp:ListItem Value="硬度Hardness">硬度Hardness</asp:ListItem>
                                    <asp:ListItem Value="折射率RI">折射率RI</asp:ListItem>
                                    <asp:ListItem Value="收縮率Shrinakge">收縮率Shrinakge</asp:ListItem>
                                    <asp:ListItem Value="吸水率">吸水率Water Absorption</asp:ListItem>

                                    <asp:ListItem Value="抗張強度">抗張強度Tensile</asp:ListItem>

                                    <asp:ListItem Value="抗撕裂強度">抗撕裂強度Tear</asp:ListItem>
                                    <asp:ListItem Value="抗壓強度">抗壓強度Compression</asp:ListItem>
                                    <asp:ListItem Value="抗彎曲強度">抗彎曲強度Flexture</asp:ListItem>
                                    <asp:ListItem Value="壓縮回彈率">壓縮回彈率Recovery</asp:ListItem>
                                    <asp:ListItem Value="剪切接著強度">剪切接著強度Lap shear</asp:ListItem>
                                    <asp:ListItem Value="剝離接著強度">剝離接著強度Peel</asp:ListItem>
                                    <asp:ListItem Value="接著測試">接著測試Adhesive</asp:ListItem>
                                    <asp:ListItem Value="百格接著測試">百格接著測試100 cuts</asp:ListItem>
                                    <asp:ListItem Value="導熱率">導熱率Thermal conductivity</asp:ListItem>
                                    <asp:ListItem Value="熱變形溫度HDT">熱變形溫度HDT</asp:ListItem>
                                    <asp:ListItem Value="反應熱DSC">反應熱Reaction energy</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度DSCTg">玻璃轉化溫度DSC-Tg</asp:ListItem>
                                    <asp:ListItem Value="玻璃轉化溫度TMATg">玻璃轉化溫度TMA-Tg</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE1">線性熱膨脹係數CLTE-α1</asp:ListItem>
                                    <asp:ListItem Value="線性熱膨脹係數CLTE2">線性熱膨脹係數CLTE-α2</asp:ListItem>
                                    <asp:ListItem Value="耐衝擊測試IZOD">耐衝擊測試IZOD</asp:ListItem>
                                    <asp:ListItem Value="球壓測試">球壓測試BPT</asp:ListItem>
                                    <asp:ListItem Value="介電強度DS">介電強度D.S.</asp:ListItem>
                                    <asp:ListItem Value="體積阻抗VR">體積阻抗V.R.</asp:ListItem>

                                    <asp:ListItem Value="DMA_測試結果">DMA</asp:ListItem>
                                    <asp:ListItem Value="TGA_結果">TGA</asp:ListItem>
                                    <asp:ListItem Value="表面阻抗SR">表面阻抗</asp:ListItem>
                                    <asp:ListItem Value="絕緣阻抗">絕緣阻抗</asp:ListItem>
                                    <asp:ListItem Value="D495電弧阻抗">D495電弧阻抗</asp:ListItem>
                                    <asp:ListItem Value="介電常數與逸散因子">介電常數與逸散因子</asp:ListItem>

                                    <asp:ListItem Value="UL耐燃測試V">UL 耐燃測試 -V</asp:ListItem>
                                    <asp:ListItem Value="UL耐燃測試HB">UL 耐燃測試 -HB</asp:ListItem>
                                    <asp:ListItem Value="HWI_測試厚度">HWI</asp:ListItem>
                                    <asp:ListItem Value="HAI_測試厚度">HAI</asp:ListItem>
                                    <asp:ListItem Value="HVTR_測試厚度">HVTR</asp:ListItem>
                                    <asp:ListItem Value="CTI_測試厚度">CTI</asp:ListItem>
                                    <asp:ListItem Value="灼熱絲測試_測試厚度">灼熱絲測試</asp:ListItem>

                                    <asp:ListItem Value="高溫高濕HTHH結果">高溫高濕</asp:ListItem>
                                    <asp:ListItem Value="冷熱衝擊TS結果">冷熱衝擊</asp:ListItem>
                                    <asp:ListItem Value="高溫測試_測試結果">高溫測試</asp:ListItem>
                                    <asp:ListItem Value="低溫測試_測試結果">低溫測試</asp:ListItem>
                                    <asp:ListItem Value="加嚴高濕測試_測試結果">加嚴高濕測試</asp:ListItem>
                                    <asp:ListItem Value="耐黃變測試Yellowing">耐黃變測試Yellowing</asp:ListItem>


                                    <asp:ListItem Value="UV測試_測試結果">UV測試</asp:ListItem>
                                    <asp:ListItem Value="耐化性">耐化性測試</asp:ListItem>
                                    <asp:ListItem Value="IP">IP測試</asp:ListItem>

                                    <asp:ListItem Value="耐鹽水測試SaltWaterResults">耐鹽水測試</asp:ListItem>
                                    <asp:ListItem Value="遠紅外線分析IR">遠紅外線分析</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀HPLC">液相層析儀HPLC</asp:ListItem>
                                    <asp:ListItem Value="液相層析儀GPC">液相層析儀GPC</asp:ListItem>


                                </asp:DropDownList>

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
        <div class="btn-area">
            <span style="vertical-align: top;">
                <asp:Button runat="server" ID="cmdReset" Text="Clear" OnClientClick="return doReset();" CssClass="btn btn-primary" />
                <asp:Button runat="server" ID="cmdSearch" Text="Search" OnClientClick="return CheckInput();" CssClass="btn btn-primary" />

                <asp:Button ID="btn產製報告" runat="server" Text="Export Excel" class="btn btn-primary" OnClientClick="return QueryCheck();" BackColor="#003399" />
            </span>
        </div>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <h2 class="table-tit"><span style="color: white">Results of Search​​</span>
                </h2>

                <table width="100%">
                    <tr>
                        <td style="text-align: left">
                            <div class="form">
                                <asp:UpdateProgress ID="UpdateProgress1" runat="server">
                                    <ProgressTemplate>
                                        <div class="spinner-border text-primary" role="status"><span class="sr-only">Searching</span></div>
                                        <span class="text-primary" style="color: white">Searching...Please Wating..</span><br />
                                    </ProgressTemplate>
                                </asp:UpdateProgress>
                                <div class="div查詢成功" id="div查詢成功" runat="server">
                                    <span class="text-left text-primary center-block" style="color: white">
                                        <span class="resultBox_stats_number">
                                            <i class="icon-checkmark-circle"></i>Total
                                            <asp:Literal ID="lit查詢總數" runat="server"></asp:Literal>
                                            of Search</span>
                                        <br />
                                    </span>
                                </div>
                            </div>
                        </td>
                        <%--                        <td align="right">
                            <asp:Button runat="server" ID="cmdNewAdd" Text="新增RD測試/分析結果紀錄" OnClick="btnNewAdd_Click" CssClass="btn btn-primary-line" />
                        </td>--%>
                    </tr>
                </table>
                <div class="rim">
                    <div class="table-responsive has-foot scroll_table">
                        <div id="SearchResult" style="overflow-x: auto;">
                            <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" OnRowDataBound="GridView2_OnRowDataBound" OnRowCommand="GridView2_OnRowCommand" OnRowDeleting="GridView2_RowDeleting"
                                CssClass="table table-bordered table-striped tb-multi" GridLines="None" PageSize="10">
                                <AlternatingRowStyle BackColor="#F1F6FB" />
                                <Columns>
                                    <asp:TemplateField HeaderText="Item" ItemStyle-CssClass="table_list_info" HeaderStyle-Width="10px">
                                        <ItemTemplate>
                                            <a href="javascript:;" id="btnGlobalSearch" style="width: 80px" onclick="OpenViewWin('<%# HttpUtility.HtmlEncode(Eval("主鍵")) %>');">
                                                <%# ( GridView2.PageSize * ucPager.PageIndex) + Container.DataItemIndex + 1%>
                                            </a>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField ItemStyle-CssClass="wid_50px">
                                        <HeaderTemplate>
                                            report
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="itemchk" runat="server" Text=' ' CssClass="checkbox" Style="text-align: center; margin-top: -20px" onclick="checkitemForTable(this);" data_name="itemchk" data_id='<%#Eval("主鍵")%>' data_mwb=''></asp:CheckBox>
                                            <asp:HiddenField runat="server" ID="hidID" Value='' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="主鍵" HeaderText="" ItemStyle-Width="0px" ControlStyle-Width="0px" ItemStyle-Font-Size="0" />
                                    <asp:BoundField DataField="實驗記錄表主鍵" HeaderText="" ItemStyle-Width="0px" ControlStyle-Width="0px" ItemStyle-Font-Size="0" />
                                    <asp:BoundField DataField="實驗日期_字串" HeaderText="Experiment Date" />
                                    <%-- <asp:TemplateField>
                                        <HeaderTemplate>
                                            Primary<br />
                                            Class
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <%# System.Web.HttpUtility.HtmlEncode(Eval("主類別"))%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            Secondary<br />
                                            Class
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <%# System.Web.HttpUtility.HtmlEncode(Eval("次類別"))%>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="子類別" HeaderText="Third Class" />
                                    <asp:BoundField DataField="實驗編號" HeaderText="Experiment No." />--%>
                                    <asp:BoundField DataField="產品編號" HeaderText="Product No." />
                                    <%--<asp:BoundField DataField="配方編號" HeaderText="Formula No." />--%>
                                    <asp:TemplateField HeaderText="Formula No." ItemStyle-CssClass="table_list_info" ItemStyle-Width="100px">
                                        <ItemTemplate>
                                            <asp:Label ID="lbl配方編號" runat="server" Text=""></asp:Label>
                                            <asp:HiddenField ID="hf配方編號" runat="server" Value='<%# Eval("配方編號") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="等級" HeaderText="Quality" />
                                    <asp:TemplateField HeaderText="L1" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:Label ID="lblL1" runat="server" Text='<%# Eval("L1") %>'></asp:Label>
                                            <asp:HiddenField ID="hfL1" runat="server" Value='<%# Eval("L1") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="L2" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:Label ID="lblL2" runat="server" Text='<%# Eval("L2") %>'></asp:Label>
                                            <asp:HiddenField ID="hfL2" runat="server" Value='<%# Eval("L2") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="L3" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:Label ID="lblL3" runat="server" Text='<%# Eval("L3") %>'></asp:Label>
                                            <asp:HiddenField ID="hfL3" runat="server" Value='<%# Eval("L3") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="L4" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:Label ID="lblL4" runat="server" Text='<%# Eval("L4") %>'></asp:Label>
                                            <asp:HiddenField ID="hfL4" runat="server" Value='<%# Eval("L4") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="L5" ItemStyle-CssClass="table_list_info">
                                        <ItemTemplate>
                                            <asp:Label ID="lblL5" runat="server" Text='<%# Eval("L5") %>'></asp:Label>
                                            <asp:HiddenField ID="hfL5" runat="server" Value='<%# Eval("L5") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Functions" ItemStyle-CssClass="table_list_info" HeaderStyle-Width="15%">
                                        <ItemTemplate>
                                            <div>
                                                <asp:Button ID="編輯" runat="server" Text="Edit" class="btn btn-primary-line wid_120px" />
                                                <asp:Button ID="複製案件" runat="server" Text="Copy" class="btn btn-primary-line" CommandName="CopyData" CommandArgument='<%# HttpUtility.HtmlEncode(Eval("實驗記錄表主鍵")) %>' OnClientClick="return confirm('Are You Sure?');" />
                                                <asp:Button ID="刪除" runat="server" Text="Delete" class="btn btn-primary-line" CommandName="Delete" CommandArgument='<%# HttpUtility.HtmlEncode(Eval("實驗記錄表主鍵")) %>' OnClientClick="return confirm('Are You Sure?');" />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                        <asp:Panel ID="pgView" runat="server">
                            <uc:UC_Pager runat="server" ID="ucPager" PageIndex="0" OnExecCommand="PagerChanged" class="td ct" />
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
                <asp:PostBackTrigger ControlID="cmdSearch" />
                <asp:PostBackTrigger ControlID="btn產製報告" />
            </Triggers>
        </asp:UpdatePanel>

        <asp:HiddenField ID="hidExportXLSId" runat="server" />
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
            //$('.date').datepicker({
            //    changeMonth: true,
            //    changeYear: true
            //});
            $('#datepicker').datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: "yyyy/mm/dd"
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

