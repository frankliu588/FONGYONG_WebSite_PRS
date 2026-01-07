<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_ExperimentRecord_Edit.aspx.cs" Inherits="PRS_ExperimentRecord_Edit"
    ViewStateEncryptionMode="Always" %>
<%-- 目前此頁與編輯頁沒用到 --%>
<%@ Register TagPrefix="uc" TagName="UC_Pager" Src="~/App_UC/UC_RWDPager.ascx" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="Server">
    <script language="javascript" type="text/javascript">

        function pageLoad() {

            initControl();
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                //$('#datepicker').datepicker({ format: 'yyyy-dd-mm' });

                $('.selectpicker').selectpicker();
                $(".RefDataMapping").focusout(function () {
                    var data = $("#<%=txt溫度.ClientID %>").val();

                    $("#<%=txt溫度.ClientID %>").val(Intl.NumberFormat().format(2500));


                });
            }
        }

        $(document).ready(function () {

            initControl();
        });//end ready

     


        //限制輸入數字
        function ValidateNumber(pnumber) {
            if (pnumber.length > 0) {
                if (/^\d+$/.test(pnumber)) {
                    return true;
                }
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





        function initControl() {
            $('#datepicker').datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: "yyyy/mm/dd"
            });

            混和Area隱藏();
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

        function checkitemForTable() {
            var pids = []; var mwbids = [];
        //$("*[data_name=itemchk] input:checkbox:checked").parent().each(function () {
        //    if (pids.indexOf($(this).attr('data_hwb')) == -1) {
        //        pids.push($(this).attr('data_hwb'));
        //        mwbids.push($(this).attr('data_mwb'));
        //    }
        //});
     <%--       $("#<%=hidLockHwb.ClientID %>").val(pids.join(","));
                    $("#<%=hidLockMwb.ClientID %>").val(mwbids.join(","));--%>
        }


        function div原料Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div原料clear(); }
            原料新增流程();
        }
        function div原料clear() {
            $("#<%=hid_實驗區editidx.ClientID%>").val("");

            $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("");
            $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
            $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
            $("#<%=hid_txt實驗區_批號.ClientID%>").val("");
            $("#<%=hid_txt實驗區_內容資料.ClientID%>").val("");
        }
        function 原料頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 原料新增流程() {
            //判斷是否輸入
            if (原料頁判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val($("#<%=ddl原料.ClientID %> option:selected").text());
                $("#<%=hid_txt實驗區_比例.ClientID%>").val($("#<%=txt比例.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val($("#<%=txt秤重.ClientID%>").val());
                $("#<%=hid_txt實驗區_批號.ClientID%>").val($("#<%=txt批號.ClientID%>").val());
                $("#<%=原料新增後關閉.ClientID %>").trigger("click");
                div原料clear();
            }
        }
        //------------------
        function 混和Area隱藏() {
            var ary = ["Area手攪拌混合", "Area混合機D", "Area混合機H", "Area混合機PD"
                , "Area混練機M", "Area混練機R", "Area混練機K", "Area混合機MT"
                , "Area真空攪拌混合", "Area抽真空"];

            for (let i = 0; i < ary.length; i++) {
                $("#" + ary[i]).hide();
            }
        }
        function ddl混和類型下拉判斷() {
            混和Area隱藏();
            if ($("#<%=ddl混合類型.ClientID%>").val() != "") {
                var idx = parseInt($("#<%=ddl混合類型.ClientID%>").val()) - 1;
                var ary = ["Area手攪拌混合", "Area混合機D", "Area混合機H", "Area混合機PD"
                    , "Area混練機M", "Area混練機R", "Area混練機K", "Area混合機MT"
                    , "Area真空攪拌混合", "Area抽真空"];
                $("#" + ary[idx]).show();
            }
        }
        function div混合Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div混合clear(); }
            混合新增流程();
        }
        function div混合clear() {
            div原料clear();
        }
        function 混合頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }
        function 混合新增流程() {
            //判斷是否輸入
            if (混合頁判斷()) {
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
                $("#<%=hid_txt實驗區_批號.ClientID%>").val("");




                var ary = [];
                var itemidx = $("#<%=ddl混合類型.ClientID %> option:selected").val();
                switch (itemidx) {
                    case "1":
                        if ($("input[id*='itemchk'][type='checkbox']").prop("checked")) {
                            ary.push("Mix: BigMix");
                        }
                        else {
                            var txtMix = $("#<%=txtMix.ClientID %>").val();
                            ary.push("Mix:" + txtMix + " min");
                        }
                        break;
                    case "2"://混合機D
                        var 混合機D = $("#<%=txt混合機D.ClientID %>").val();
                        var ddl混合機D = $("#<%=ddl混合機D.ClientID %> option:selected").val();
                        ary.push("Drill:" + 混合機D + " " + ddl混合機D);
                        break;
                    case "3"://混合機H
                        var 混合機H_HS = $("#<%=txt混合機H_HS.ClientID %>").val();
                        var 混合機H_Time = $("#<%=txt混合機H_Time.ClientID %>").val();
                        var ddl混合機H = $("#<%=ddl混合機H.ClientID %> option:selected").val();
                        ary.push("H.S.:" + 混合機H_HS + " rpm");
                        ary.push("Time:" + 混合機H_Time + " " + ddl混合機H);
                        break;
                    case "4"://混合機PD
                        var 混合機PD_P = $("#<%=txt混合機PD_P.ClientID %>").val();
                        var 混合機PD_D = $("#<%=txt混合機PD_D.ClientID %>").val();
                        var 混合機PD_加熱溫度 = $("#<%=txt混合機PD_加熱溫度.ClientID %>").val();
                        var 混合機PD_加熱時間 = $("#<%=txt混合機PD_加熱時間.ClientID %>").val();
                        var ddl混合機PD_加熱時間 = $("#<%=ddl混合機PD_加熱時間.ClientID %> option:selected").val();
                        var 混合機PD_Vac = $("#<%=ddl混合機PD_Vac.ClientID %> option:selected").val();
                        ary.push("P:" + 混合機H_HS + " rpm");
                        ary.push("D:" + 混合機PD_D + " rpm");
                        ary.push("△:" + 混合機PD_加熱溫度 + " ℃");
                        ary.push("Time:" + 混合機PD_加熱時間 + " " + ddl混合機PD_加熱時間);
                        ary.push("w Vac:" + 混合機PD_Vac);
                        break;
                    case "5"://混練機M
                        var 混練機M = $("#<%=txt混練機M.ClientID %>").val();
                        ary.push("Mill:" + 混練機M + " times");
                        break;
                    case "6"://混練機R
                        var 混練機R_Ribon = $("#<%=txt混練機R_Ribon.ClientID %>").val();
                        var ddl混練機R_Ribon = $("#<%=ddl混練機R_Ribon.ClientID %> option:selected").val();
                        var ddl混練機RVac = $("#<%=ddl混練機RVac.ClientID %> option:selected").val();
                        ary.push("Ribon:" + 混練機R_Ribon + " " + ddl混練機R_Ribon);
                        ary.push("w Vac:" + ddl混練機RVac);
                        break;
                    case "7"://混練機K
                        var 混練機K_Kneader = $("#<%=txt混練機K_Kneader.ClientID %>").val();
                        var ddl混練機K_Kneader = $("#<%=ddl混練機K_Kneader.ClientID %> option:selected").val();
                        var ddl混練機KVac = $("#<%=ddl混練機KVac.ClientID %> option:selected").val();
                        ary.push("Kneader:" + 混練機K_Kneader + " " + ddl混練機K_Kneader);
                        ary.push("w Vac:" + ddl混練機KVac);
                        break;
                    case "8"://混合機MT
                        var 混合機MT = $("#<%=txt混合機MT.ClientID %>").val();
                        var 混合機MT_Time = $("#<%=txt混合機MT_Time.ClientID %>").val();
                        var ddl混合機MT_Time = $("#<%=ddl混合機MT_Time.ClientID %> option:selected").val();
                        var ddl混合機MT_Vac = $("#<%=ddl混合機MT_Vac.ClientID %> option:selected").val();
                        ary.push("Motor:" + 混合機MT + " rpm");
                        ary.push("Time:" + 混合機MT_Time + " " + ddl混合機MT_Time);
                        ary.push("w Vac:" + ddl混合機MT_Vac);
                        break;
                    case "9"://真空攪拌混合
                        var 真空攪拌混合 = $("#<%=txt真空攪拌混合.ClientID %>").val();
                        var 真空攪拌混合_Time = $("#<%=txt真空攪拌混合_Time.ClientID %>").val();
                        var 真空攪拌混合_次數 = $("#<%=txt真空攪拌混合_次數.ClientID %>").val();
                        ary.push("Vac Mix:" + 真空攪拌混合 + " rpm");
                        ary.push("Time:" + 真空攪拌混合_Time + " min");
                        ary.push("Times:" + 真空攪拌混合_次數 + " times");
                        break;
                    case "10"://抽真空
                        var 抽真空Vac = $("#<%=txt抽真空Vac.ClientID %>").val();
                        var ddl抽真空Vac = $("#<%=ddl抽真空Vac.ClientID %> option:selected").val();
                        ary.push("Vac:" + 抽真空Vac + " " + ddl抽真空Vac);
                        break;
                }

                if ($("#<%=ddl混合類型.ClientID%>").val() != "") {
                    var idx = parseInt($("#<%=ddl混合類型.ClientID%>").val()) - 1;
                    var ItemName = ["Area手攪拌混合", "Area混合機D", "Area混合機H", "Area混合機PD"
                        , "Area混練機M", "Area混練機R", "Area混練機K", "Area混合機MT"
                        , "Area真空攪拌混合", "Area抽真空"];
                    var ItemData = ItemName[idx].replace("Area", "");

                    $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("混合" + "[" + ItemData + "]");
                }

                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(ary.toString());
                $("#<%=混合新增後關閉.ClientID %>").trigger("click");
                div混合clear();
            }
        }

        function itemchkChange() {
            if ($("input[id*='itemchk'][type='checkbox']").prop("checked")) {
                $("#<%=txtMix.ClientID%>").val("");
                $("#<%=txtMix.ClientID%>").prop("disabled", true);
            }
            else {
                $("#<%=txtMix.ClientID%>").prop("disabled", false);
            }
        }

        //------------------
        function div加熱Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div加熱clear(); }
            加熱新增流程();
        }
        function div加熱clear() {
            div原料clear();
        }
        function 加熱頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }
        function 加熱新增流程() {
            //判斷是否輸入
            if (加熱頁判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("加熱");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
                $("#<%=hid_txt實驗區_批號.ClientID%>").val("");

                var Heatsource = $("#<%=ddl加熱類型.ClientID %> option:selected").val();
                var HeatTemp = $("#<%=txt加熱溫度.ClientID %>").val();
                var HeatTime = $("#<%=txt加熱時間.ClientID %>").val();
                var HeatTimeMin = $("#<%=ddl加熱時間.ClientID %> option:selected").val();
                var wN2 = $("#<%=ddl加熱N2.ClientID %> option:selected").val();
                var wVac = $("#<%=ddl加熱Vac.ClientID %> option:selected").val();
                var ary = [];
                ary.push("Heat source:" + Heatsource);
                ary.push("Heat Temp:" + HeatTemp + "℃");
                ary.push("Heat Time:" + HeatTime + " " + HeatTimeMin);
                ary.push("w N2:" + wN2);
                ary.push("w Vac:" + wVac);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(ary.toString());
                $("#<%=加熱新增後關閉.ClientID %>").trigger("click");
                div加熱clear();
            }
        }
        //------------------
        function div冷卻Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div冷卻clear(); }
            冷卻新增流程();
        }
        function div冷卻clear() {
            div原料clear();
        }
        function 冷卻頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 冷卻新增流程() {
            //判斷是否輸入
            if (冷卻頁判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("冷卻");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
                $("#<%=hid_txt實驗區_批號.ClientID%>").val("");

                var Cooltype = $("#<%=ddl冷卻類型.ClientID %> option:selected").val();
                var CoolTemp = $("#<%=txt冷卻溫度.ClientID %>").val();
                var CoolTime = $("#<%=txt冷卻時間.ClientID %>").val();
                var CoolTimeMin = $("#<%=ddl冷卻時間.ClientID %> option:selected").val();

                var ary = [];
                ary.push("Cool type:" + Cooltype);
                ary.push("Cool Temp:" + CoolTemp + "℃");
                ary.push("Cool Time:" + CoolTime + " " + CoolTimeMin);

                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(ary.toString());
                $("#<%=冷卻新增後關閉.ClientID %>").trigger("click");
                div冷卻clear();
            }
        }
        //------------------
        function div過濾Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div過濾clear(); }
            過濾新增流程();
        }
        function div過濾clear() {
            div原料clear();
        }
        function 過濾頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 過濾新增流程() {
            //判斷是否輸入
            if (過濾頁判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("過濾");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
                $("#<%=hid_txt實驗區_批號.ClientID%>").val("");

                var mesh = $("#<%=ddl濾網目數.ClientID %> option:selected").val();
                var vac = $("#<%=ddl過濾Vac.ClientID %> option:selected").val();
                var mesh_other = '';
                if (mesh == "其他") {
                    mesh = $("#<%=txt濾網目數.ClientID %>").val()
                }
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val("Filter type：" + mesh + ",w Vac：" + vac);
                $("#<%=過濾新增後關閉.ClientID %>").trigger("click");
                div過濾clear();
            }
        }
        function 濾網目數下拉判斷() {
            if ($("#<%=ddl濾網目數.ClientID%>").val() == "其他") {
                $("#<%=txt濾網目數.ClientID%>").show();
            } else {
                $("#<%=txt濾網目數.ClientID%>").hide();
            }
        }



        function div實驗區Add(idx, opt1, opt2, opt3, opt4, opt5) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt5);

                $("#<%=txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=txt實驗區_重量.ClientID%>").val(opt3);
                $("#<%=txt實驗區_批號.ClientID%>").val(opt4);
                $("#<%=txt實驗區_內容資料.ClientID%>").val(opt5);
            }
            else { div過濾clear(); }
            $("#div實驗區").modal("show");
            $("#div實驗區").appendTo("body");
        }
        function 實驗區新增流程() {
            //判斷是否輸入
            if (實驗區判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val($("#<%=txt實驗區_原料名稱.ClientID%>").val());
                $("#<%=hid_txt實驗區_比例.ClientID%>").val($("#<%=txt實驗區_比例.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val($("#<%=txt實驗區_重量.ClientID%>").val());
                $("#<%=hid_txt實驗區_批號.ClientID%>").val($("#<%=txt實驗區_批號.ClientID%>").val());
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val($("#<%=txt實驗區_內容資料.ClientID%>").val());

                $("#<%=實驗區新增後關閉.ClientID %>").trigger("click");
                div過濾clear();
                $("#div實驗區").modal("hide");
            }
        }
        function 實驗區判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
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
            <li><a href="PRS_ExperimentRecord.aspx" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span>實驗參數編輯
        </span></h1>
        <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="edit-form">
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            實驗日期：
                        </div>
                        <div class="td">
                            <%--<asp:TextBox runat="server" ID="txt實驗日期" CssClass="form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" />--%>
                            <div class="input-group date">
                                <asp:TextBox ID="txt實驗日期" runat="server" CssClass="datepicker form-control pull-right" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                    <i class="icon-calendar-full"></i>
                                </div>
                            </div>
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
                                    <asp:TextBox runat="server" ID="txt溫度" CssClass="form-control txt RefDataMapping" placeholder="##.#" MaxLength="4" />
                                </li>
                                <li>℃ 
                                </li>
                            </ul>
                        </div>
                        <div class="td hd">
                            濕度：
                        </div>
                        <div class="td">
                            <asp:TextBox runat="server" ID="txt濕度" CssClass="form-control RefDataMapping" placeholder="##" MaxLength="2" />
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
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            實驗編號：
                        </div>
                        <div class="td">
                            <asp:TextBox runat="server" ID="txt實驗編號" CssClass="form-control" />
                        </div>
                        <div class="td hd">
                        </div>
                        <div class="td">
                        </div>
                    </div>
                </div>



                <ul class="nav nav-tabs mb10 nav-justified" id="Tabs0">
                    <li class="active"><a href="#tab00" data-toggle="tab"><span id="s11">RD製程項目</span></a></li>
                    <li><a href="#tab01" data-toggle="tab"><span id="s21">RD測試結果</span></a></li>
                </ul>
                <div class="tab-content">
                    <div id="tab00" class="tab-pane fade active in">
                        <%-- 原料新增 --%>
                        <div class="edit-form">
                            <h2 class="table-tit"><span>製程添加​</span></h2>
                            <ul class="nav nav-tabs nav-justified mb10" id="Tabs">
                                <li class="active"><a href="#tab0" data-toggle="tab"><span id="s1">原料</span></a></li>
                                <li><a href="#tab1" data-toggle="tab"><span id="s2">混合</span></a></li>
                                <li><a href="#tab2" data-toggle="tab"><span id="s3">加熱</span></a></li>
                                <li><a href="#tab3" data-toggle="tab"><span id="s4">冷卻</span></a></li>
                                <li><a href="#tab4" data-toggle="tab"><span id="s5">過濾</span></a></li>
                            </ul>
                            <div class="tab-content">
                                <div id="tab0" class="tab-pane fade active in">
                                    <div id="Area原料" class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div原料Add();">新增</a>
                                                <input type="button" runat="server" id="原料新增後關閉" style="display: none" onserverclick="原料新增後關閉_Trigger" />
                                                <asp:HiddenField ID="hid_txt實驗區_原料名稱" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_比例" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_秤重量" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_批號" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_內容資料" runat="server" />

                                                <asp:HiddenField ID="hid_實驗區editidx" runat="server" />
                                                原料：
                                            </div>
                                            <div class="td">
                                                <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList runat="server" ID="ddl原料" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </div>
                                            <div class="td hd">
                                                批號：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt批號" CssClass="form-control" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                比例：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt比例" CssClass="form-control" />
                                            </div>
                                            <div class="td hd">
                                                秤重：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt秤重" CssClass="form-control" />
                                            </div>
                                        </div>

                                    </div>
                                </div>
                                <%-- 混合新增 --%>
                                <div id="tab1" class="tab-pane fade">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div混合Add();">新增</a>
                                                <input type="button" runat="server" id="混合新增後關閉" style="display: none" onserverclick="混合新增後關閉_Trigger" />
                                                混合類型：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl混合類型" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl混和類型下拉判斷();">
                                                    <asp:ListItem Value="">請選擇</asp:ListItem>
                                                    <asp:ListItem Value="1">手攪拌混合</asp:ListItem>
                                                    <asp:ListItem Value="2">混合機D</asp:ListItem>
                                                    <asp:ListItem Value="3">混合機H</asp:ListItem>
                                                    <asp:ListItem Value="4">混合機PD</asp:ListItem>
                                                    <asp:ListItem Value="5">混練機M</asp:ListItem>

                                                    <asp:ListItem Value="6">混練機R</asp:ListItem>
                                                    <asp:ListItem Value="7">混練機K</asp:ListItem>
                                                    <asp:ListItem Value="8">混合機MT</asp:ListItem>
                                                    <asp:ListItem Value="9">真空攪拌混合</asp:ListItem>
                                                    <asp:ListItem Value="10">抽真空</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div id="Area手攪拌混合">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mix：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtMix" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>min 
                                                        </li>
                                                        <li>
                                                            <asp:CheckBox ID="itemchk" runat="server" Text='BigMix' CssClass="checkbox" Style="text-align: center;" onclick="itemchkChange()"></asp:CheckBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area混合機D">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Drill：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機D" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機D" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area混合機H">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    H.S.：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機H_HS" CssClass="form-control" placeholder="#,###" />
                                                        </li>
                                                        <li>rpm
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機H_Time" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機H" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area混合機PD">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    P：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機PD_P" CssClass="form-control" placeholder="#,###" />
                                                        </li>
                                                        <li>rpm
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    D：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt混合機PD_D" CssClass="form-control" placeholder="#,###" />
                                                            </li>
                                                            <li>rpm
                                                            </li>
                                                        </ul>
                                                    </ul>
                                                </div>
                                            </div>


                                            <div class="tb-single-rwd">
                                                <div class="td hd" style="font-size: xx-large; font-weight: bold">
                                                    △：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機PD_加熱溫度" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機PD_加熱時間" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機PD_加熱時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    抽真空(w Vac)：
                                                </div>
                                                <div class="td">
                                                    <asp:DropDownList runat="server" ID="ddl混合機PD_Vac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                        <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                        <asp:ListItem Value="No">No</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area混練機M">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mill：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機M" CssClass="form-control" placeholder="##" />
                                                        </li>
                                                        <li>times 
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area混練機R">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Ribon：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機R_Ribon" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混練機R_Ribon" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    抽真空(w Vac)：
                                                </div>
                                                <div class="td">
                                                    <asp:DropDownList runat="server" ID="ddl混練機RVac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                        <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                        <asp:ListItem Value="No">No</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area混練機K">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Kneader：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機K_Kneader" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混練機K_Kneader" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    抽真空(w Vac)：
                                                </div>
                                                <div class="td">
                                                    <asp:DropDownList runat="server" ID="ddl混練機KVac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                        <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                        <asp:ListItem Value="No">No</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>


                                        <div id="Area混合機MT">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Motor：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機MT" CssClass="form-control" placeholder="#,###" />
                                                        </li>
                                                        <li>rpm
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機MT_Time" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機MT_Time" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    抽真空(w Vac)：
                                                </div>
                                                <div class="td">
                                                    <asp:DropDownList runat="server" ID="ddl混合機MT_Vac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                        <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                        <asp:ListItem Value="No">No</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area真空攪拌混合">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Vac Mix：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合" CssClass="form-control" placeholder="#,###" />
                                                        </li>
                                                        <li>rpm
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合_Time" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>min
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Times：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合_次數" CssClass="form-control" placeholder="##" />
                                                        </li>
                                                        <li>times
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area抽真空">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Vac：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抽真空Vac" CssClass="form-control" placeholder="###" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl抽真空Vac" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <%-- 加熱新增 --%>
                                <div id="tab2" class="tab-pane fade">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div加熱Add();">新增</a>
                                                <input type="button" runat="server" id="加熱新增後關閉" style="display: none" onserverclick="加熱新增後關閉_Trigger" />
                                                加熱類型：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl加熱類型" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="RT">RT</asp:ListItem>
                                                    <asp:ListItem Value="FAN">FAN</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                加熱溫度：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加熱溫度" CssClass="form-control" placeholder="###.#" />
                                                    </li>
                                                    <li>℃ 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                加熱時間：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加熱時間" CssClass="form-control" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl加熱時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                加熱(w N2)：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl加熱N2" AppendDataBoundItems="true" CssClass="selectpicker" ToolTip="加熱時有無充氮氣">
                                                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                    <asp:ListItem Value="No">No</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                加熱(w Vac)：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl加熱Vac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                    <asp:ListItem Value="No">No</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <%-- 冷卻新增 --%>
                                <div id="tab3" class="tab-pane fade">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div冷卻Add();">新增</a>
                                                <input type="button" runat="server" id="冷卻新增後關閉" style="display: none" onserverclick="冷卻新增後關閉_Trigger" />
                                                冷卻類型Cool type：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl冷卻類型" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="RT">RT</asp:ListItem>
                                                    <asp:ListItem Value="FAN">FAN</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                冷卻溫度Cool temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt冷卻溫度" CssClass="form-control" placeholder="###.#" />
                                                    </li>
                                                    <li>℃ 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                冷卻時間：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt冷卻時間" CssClass="form-control" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl冷卻時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                                <%-- 過濾新增 --%>
                                <div id="tab4" class="tab-pane fade">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div過濾Add();">新增</a>
                                                <input type="button" runat="server" id="過濾新增後關閉" style="display: none" onserverclick="過濾新增後關閉_Trigger" />
                                                濾網目數：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl濾網目數" AppendDataBoundItems="true" CssClass="selectpicker" data-width="90" onchange="濾網目數下拉判斷();">
                                                            <asp:ListItem Value="40">40</asp:ListItem>
                                                            <asp:ListItem Value="100">100</asp:ListItem>
                                                            <asp:ListItem Value="其他">其他</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt濾網目數" CssClass="form-control" placeholder="###" Style="display: none" />
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                w Vac：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl過濾Vac" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                    <asp:ListItem Value="No">No</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <%-- 顯示區域 --%>
                            <h2 class="table-tit"><span>實驗步驟​</span></h2>
                            <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="table-responsive rim has-foot">
                                        <table class="table table-bordered table-striped tb-multi" id="實驗區頁">
                                            <thead>
                                                <tr>
                                                    <th align="center" width="5%">預烘</th>
                                                    <th align="center" width="5%">步驟</th>
                                                    <th align="center" width="25%">原料名稱</th>
                                                    <th align="center" width="5%">比例</th>
                                                    <th align="center" width="5%">秤重量</th>
                                                    <th align="center" width="5%">批號</th>
                                                    <th align="center" width="40%">實驗參數</th>
                                                    <th align="center" width="10%">動作</th>
                                                </tr>
                                            </thead>
                                            <asp:Repeater ID="實驗區列表" runat="server">
                                                <ItemTemplate>
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <asp:CheckBox ID="itemchk" runat="server" Text=' ' CssClass="checkbox" Style="text-align: center; margin-top: -20px" onclick="checkitemForTable();" data_name="itemchk"></asp:CheckBox>
                                                                <asp:HiddenField runat="server" ID="hidHWB" Value='' />
                                                            </td>
                                                            <td align="center"><%# Container.ItemIndex + 1 %></td>
                                                            <td align="center"><%# Eval("原料名稱")%>
                                                                <asp:Label ID="實驗區_原料名稱" runat="server" Text='<%# Eval("原料名稱") %>' Visible="false"></asp:Label>
                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_比例" runat="server" Text='<%# Eval("比例") %>' Width="50" CssClass="rulea"></asp:Label></td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_秤重量" runat="server" Text='<%# Eval("秤重量") %>' Width="50" CssClass="rulea"></asp:Label></td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_批號" runat="server" Text='<%# Eval("批號") %>' Width="50" CssClass="rulea"></asp:Label></td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_內容資料" runat="server" Text='<%# Eval("內容資料") %>'></asp:Label></td>
                                                            <td align="center">
                                                                <asp:Button ID="judbtnedit" runat="server" Text="修改" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                                <asp:Button ID="judbtndele" runat="server" Text="刪除" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </table>
                                        <table class="table table-striped tb-multi">
                                            <thead>
                                                <tr style=" height:0px">
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="25%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="40%"></th>
                                                    <th align="center" width="10%"></th>
                                                </tr>
                                            </thead>
                                            <asp:Repeater ID="Repeater1" runat="server">
                                                <ItemTemplate>
                                                    <tbody>
                                                        <tr>
                                                            <td></td>
                                                            <td></td>
                                                            <td>
                                                                <asp:Label ID="txtTotal" runat="server" Text="TOTAL"></asp:Label>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="比例總和" runat="server" Text='<%# Eval("比例") %>' Width="50"></asp:Label></td>
                                                            <td>
                                                                <asp:Label ID="秤重量總和" runat="server" Text='<%# Eval("秤重量") %>' Width="50"></asp:Label></td>
                                                            <td></td>
                                                            <td></td>
                                                            <td></td>
                                                        </tr>
                                                    </tbody>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </table>
                                    </div>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:AsyncPostBackTrigger ControlID="原料新增後關閉" />
                                    <asp:AsyncPostBackTrigger ControlID="過濾新增後關閉" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </div>









                    </div>
                    <div id="tab01" class="tab-pane fade">
                    </div>
                </div>









            </ContentTemplate>
        </asp:UpdatePanel>

        <div class="btn-area">
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary wid_100px" OnClick="btnSaveData_Click"></asp:Button>
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-primary wid_100px" OnClick="cmdCancle_Click"></asp:Button>
            <%--<asp:Button ID="Button1" runat="server" Text="TEST" CssClass="btn btn-primary wid_100px" OnClick="cmdTest_Click"></asp:Button>--%>
        </div>


        <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />


    </div>

    <%-- 實驗區視窗 --%>
    <div class="modal fade modal-1" tabindex="-1" id="div實驗區" role="dialog">
        <div class="modal-dialog">
            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">實驗步驟​修改</h4>
                </div>
                <div class="modal-body">
                    <div class="edit-form">
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                <span class="star">＊</span>原料名稱：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_原料名稱" runat="server" CssClass="form-control" placeholder="請輸入"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">比例：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_比例" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">重量：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_重量" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">批號：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_批號" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">內容資料：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_內容資料" runat="server" CssClass="form-control" TextMode="MultiLine" Height="100"></asp:TextBox>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <div class="btn-area">
                                <input type="button" runat="server" id="實驗區新增後關閉" style="display: none" onserverclick="實驗區新增後關閉_Trigger" />
                                <button type="button" class="btn btn-primary" onclick="實驗區新增流程();">儲存後關閉</button>
                                <button type="button" class="btn btn-primary" data-dismiss="modal">關閉</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

