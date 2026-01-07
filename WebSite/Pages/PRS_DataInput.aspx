<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_DataInput.aspx.cs" Inherits="PRS_DataInput"
    ViewStateEncryptionMode="Always" %>

<%@ Register TagPrefix="uc" TagName="UC_Pager" Src="~/App_UC/UC_RWDPager.ascx" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="Server">
    <style type="text/css">
        /* 隱藏原始的 FileUpload 控制項 */
        input[type='file'] {
            display: none;
        }

        /* 自定義的按鈕樣式 */
        .custom-file-upload {
            display: inline-block;
            padding: 6px 12px;
            cursor: pointer;
            background-color: #007BFF;
            color: white;
            border-radius: 4px;
        }
    </style>
    <script src="../Scripts/w3color.js" type="text/javascript"></script>
    <script language="javascript" type="text/javascript">

        function pageLoad() {

            initControl();
            var isAsyncPostback = Sys.WebForms.PageRequestManager.getInstance().get_isInAsyncPostBack();
            if (isAsyncPostback) {
                //混和Area隱藏();
                $('.selectpicker').selectpicker();
                $("#<%=ddl主類別.ClientID %>").change(function (event) {
                    event.preventDefault(); //This makes the standard event not happen
                    if (confirm('Change Primary Class will Clear All Data, Are You Sure?')) {
                        $("#<%=hid主類別ChangeYN.ClientID %>").val('Y');
                    }
                });

                //自訂TAG，設定輸入框判斷
                $(".chknum").keyup(function () {
                    return ValidateFloat($(this), $(this).val());
                });

                $(".chkper").keyup(function () {
                    var a = $("#<%=txt比例.ClientID %>").val();
                    var b = $("#<%=txt倍數.ClientID %>").val();
                    $("#<%=txt秤重.ClientID %>").val(decimal(a * b, 4));
                });
                $(".chkprod").keyup(function () {
                    var a = $("#<%=txt產品混合_比例.ClientID %>").val();
                    var b = $("#<%=txt產品混合_倍數.ClientID %>").val();
                    $("#<%=txt產品混合_秤重.ClientID %>").val(decimal(a * b, 4));
                });
                $(".chkmodal").keyup(function () {
                    var a = $("#<%=txt實驗區_比例.ClientID %>").val();
                    var b = $("#<%=txt實驗區_倍數.ClientID %>").val();
                    $("#<%=txt實驗區_重量.ClientID %>").val(decimal(a * b, 4));
                });
            }
        }
        function decimal(num, v) {
            var vv = Math.pow(10, v);
            return Math.round(num * vv) / vv;
        }
        $(document).ready(function () {

            $("#揮發份AreaOther").hide();
            $("#擠出率AreaOther").hide();
            //$("#儲存性_分離YNArea").hide();
            $("#儲存性觀察分離Area").hide();
            //$("#儲存性觀察OtherArea").hide();
            $("#固化行程OtherArea").hide();
            $("#固化行程UVOtherArea").hide();

            //other輸入框隱藏
            $("#MainContent_txt固化外觀DrynessOther").hide();
            $("#<%=txt固化外觀AppearanceOther.ClientID %>").hide();
            $("#<%=txt固化外觀Appearance_BubbleOther.ClientID %>").hide();
            $("#<%=txt固化外觀Appearance_CrackOther.ClientID %>").hide();

            //TEST4
            $("#<%=txt剪切接著強度_測試基材其他.ClientID %>").hide();
            $("#<%=txt剝離接著強度_測試基材其他.ClientID %>").hide();
            $("#<%=txt接著測試_基材其他.ClientID %>").hide();



            $("#<%=ddl主類別.ClientID %>").change(function (event) {
                event.preventDefault(); //This makes the standard event not happen
                if (confirm('變更主類別將會清除所有資料，是否變更??')) {
                    $("#<%=hid主類別ChangeYN.ClientID %>").val('Y');
                }
            });

            //$('#div實驗區').on('keypress', function (e) {
            //    if (e.which === 13) {
            //        e.preventDefault();
            //    }
            //});
            //停用ENTER，避免出現[div實驗區]輸入視窗
            //OK
            //document.addEventListener('keydown', function (e) {
            //    if (e.key === 'Enter') {
            //        e.preventDefault();
            //    }
            //});
            //OK
            $(document).on('keydown', function (e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                }
            });

            //自訂TAG，設定輸入框判斷
            $(".chknum").keyup(function () {
                return ValidateFloat($(this), $(this).val());
            });

            $(".chkper").keyup(function () {
                var a = $("#<%=txt比例.ClientID %>").val();
                var b = $("#<%=txt倍數.ClientID %>").val();
                $("#<%=txt秤重.ClientID %>").val(decimal(a * b, 4));
            });
            $(".chkprod").keyup(function () {
                var a = $("#<%=txt產品混合_比例.ClientID %>").val();
                var b = $("#<%=txt產品混合_倍數.ClientID %>").val();
                $("#<%=txt產品混合_秤重.ClientID %>").val(decimal(a * b, 4));
            });
            $(".chkmodal").keyup(function () {
                var a = $("#<%=txt實驗區_比例.ClientID %>").val();
                var b = $("#<%=txt實驗區_倍數.ClientID %>").val();
                $("#<%=txt實驗區_重量.ClientID %>").val(decimal(a * b, 4));
            });
            //取得日期
            //var t = new Date();
            //mm1 = ((t.getMonth()) < 10) ? "0" + (t.getMonth()) : (t.getMonth());
            //mm2 = ((t.getMonth() + 1) < 10) ? "0" + (t.getMonth() + 1) : (t.getMonth() + 1);
            //dd = (t.getDate() < 10) ? "0" + t.getDate() : t.getDate();
            //var str_NowDate = t.getFullYear() + "/" + mm2 + "/" + dd;

            initControl();

        });//end ready

        function InitRWDTabAll() {
            InitRWDTab0();
            InitRWDTab();
            InitRWDTab2();
        }


        //RD製成項目/RD測試結果-2
        function InitRWDTab0() {
            $('#Tabs0 li').each(function (index) {
                $('#Tabs0 li').eq(index).removeClass('active');
                $('#Tabs0_content').children().eq(index).removeClass('active');
            });
        }
        //製程添加​-5
        function InitRWDTab() {
            $('#Tabs li').each(function (index) {
                $('#Tabs li').eq(index).removeClass('active');
                $('#Tabs_content').children().eq(index).removeClass('active');
            });
        }
        //測試項目結果​-4
        function InitRWDTab2() {
            $('#Tabs01 li').each(function (index) {
                $('#Tabs01 li').eq(index).removeClass('active');
                $('#Tabs01_content').children().eq(index).removeClass('active');
            });
        }
        //上傳檔案葉面只有PAGE4,5,6(之前只有3,4)，指定分類即可
        function SetTabPage(idx) {
            InitRWDTab0();
            InitRWDTab();
            InitRWDTab2();

            if (idx == 0) {//page4
                //測試結果主PAGE
                $('#Tabs0 li').eq(1).addClass('active in');
                $('#Tabs0_content').children().eq(1).addClass('active in');
                //副子頁
                $('#Tabs01 li').eq(4).addClass('active in');
                $('#Tabs01_content').children().eq(4).addClass('active in');
            }
            else if (idx == 1) {//page5
                $('#Tabs0 li').eq(1).addClass('active in');
                $('#Tabs0_content').children().eq(1).addClass('active in');
                //副子頁
                $('#Tabs01 li').eq(5).addClass('active in');
                $('#Tabs01_content').children().eq(5).addClass('active in');
            }
            else {//page6
                $('#Tabs0 li').eq(1).addClass('active in');
                $('#Tabs0_content').children().eq(1).addClass('active in');
                //副子頁
                $('#Tabs01 li').eq(6).addClass('active in');
                $('#Tabs01_content').children().eq(6).addClass('active in');
            }
        }



        //清除鈕(所有欄位-reset)
        function doReset() {

        }

        function initControl() {

            $("#<%=txt產品編號.ClientID%>").prop('readonly', true);

            $('#datepicker').datepicker({
                changeMonth: true,
                changeYear: true,
                dateFormat: "yyyy/mm/dd"
            });
            //唯讀不顯示日期清單
            $('input.datepicker').each(function () {
                if ($(this).prop('readonly') == false) {
                    $(this).datepicker({
                        changeMonth: true,
                        changeYear: true,
                        dateFormat: "yyyy/mm/dd"
                    });
                }
            });

            //混和Area隱藏();
            //keep show type
            if ($("#<%=ddl混合類型.ClientID%>").val() != "") {
                var idx = parseInt($("#<%=ddl混合類型.ClientID%>").val()) - 1;
                $("#" + Mixary[idx]).show();
            }
            //---------------
            ddl黏度Viscosity_OnChange();
            //ddl揮發份VOC_OnChange();
            //ddl擠出率Extrusion_OnChange();
            ddl吸水率_OnChange();
            ddl儲存性觀察_OnChange();
            ddl儲存性觀察分離_OnChange();
            ddl固化行程Cure_OnChange();
            ddlUV固化行程Cure_OnChange();
            ddl耐黃變測試_OnChange();

            //ddl冷熱衝擊TS_OnChange();
            getchk();

            Chk固化外觀Color('10');
            Chk固化外觀Dryness('50');
            Chk固化外觀Appearance_Bubble('39');
            Chk固化外觀Appearance_Crack('49');
            //------------
            Chk剪切接著強度_測試基材('34');
            Chk剝離接著強度_測試基材('34');
            Chk接著測試_基材('24');
            Chk百格接著測試_基材('24');

            ChkIP測試_基材('24');

            ReSetTab();
            //ReSetSubPage();
        }

        function CheckInput() {
            var altMsg = "";
            if ($("#<%=ddl主類別.ClientID %>").val() == "") { altMsg = "[主類別]不能為空!"; }
            if ($("#<%=ddl次類別.ClientID %>").val() == "") { altMsg = "[次類別]不能為空!"; }
            if ($("#<%=txt實驗日期.ClientID %>").val() == "") { altMsg = "[實驗日期]不能為空!"; }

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


        function div原料Add(idx, opt1, opt2, opt3, opt4, opt5, opt6, opt7) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            var opt6 = opt6 || "";
            var opt7 = opt7 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val(opt5);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt6);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt7);
            }
            else { div原料clear(); }
            原料新增流程();
        }
        function div原料clear() {
            $("#<%=hid_實驗區editidx.ClientID%>").val("");

            $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("");
            $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
            $("#<%=hid_txt實驗區_倍數.ClientID%>").val("");
            $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
            $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val("");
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
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val($("#<%=txt原料名稱.ClientID %>").val());
                $("#<%=hid_txt實驗區_比例.ClientID%>").val($("#<%=txt比例.ClientID%>").val());
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val($("#<%=txt倍數.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val($("#<%=txt秤重.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val($("#<%=ddl秤重.ClientID %> option:selected").val());
                $("#<%=hid_txt實驗區_批號.ClientID%>").val($("#<%=txt批號.ClientID%>").val());
                $("#<%=原料新增後關閉.ClientID %>").trigger("click");
                div原料clear();
            }
        }
        function div產品混合Add(i) {

            產品混合新增流程();
        }
        function 產品混合新增流程() {
            //判斷是否輸入
            if (原料頁判斷()) {
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val($("#<%=txt產品混合_原料.ClientID %>").val());
                $("#<%=hid_txt實驗區_比例.ClientID%>").val($("#<%=txt產品混合_比例.ClientID%>").val());
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val($("#<%=txt產品混合_倍數.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val($("#<%=txt產品混合_秤重.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val($("#<%=ddl產品混合_秤重.ClientID %> option:selected").val());
                $("#<%=hid_txt實驗區_批號.ClientID%>").val($("#<%=txt產品混合_批號.ClientID%>").val());
                $("#<%=原料新增後關閉.ClientID %>").trigger("click");
                div原料clear();
            }
        }

        //------------------
        var Mixary = ["Area手攪拌混合", "Area混合機D", "Area混合機H", "Area混合機PD"
            , "Area混練機M", "Area混練機R", "Area混練機K", "Area混合機MT", "Area混合機U", "Area混合機RT"
            , "Area真空攪拌混合", "Area抽真空"];
        function 混和Area隱藏() {
            for (let i = 0; i < Mixary.length; i++) {
                $("#" + Mixary[i]).hide();
            }
        }
        function ddl混和類型下拉判斷() {
            混和Area隱藏();
            if ($("#<%=ddl混合類型.ClientID%>").val() != "") {
                var idx = parseInt($("#<%=ddl混合類型.ClientID%>").val()) - 1;
                $("#" + Mixary[idx]).show();
            }
        }
        function div混合Add() {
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
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val("");
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val("");
                $("#<%=hid_txt實驗區_批號.ClientID%>").val("");

                var ary = [];
                var itemidx = $("#<%=ddl混合類型.ClientID %> option:selected").val();
                switch (itemidx) {
                    case "1":
                        if ($("input[id*='itemchk'][type='checkbox']").prop("checked")) {
                            ary.push("Mix: BagMix");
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
                    case "9"://混合機U
                        var 混合機U_Tune = $("#<%=txt混合機U_Tune.ClientID %>").val();
                        var 混合機U_Time = $("#<%=txt混合機U_Time.ClientID %>").val();
                        var ddl混合機U_Time = $("#<%=ddl混合機U_Time.ClientID %> option:selected").val();
                        var 混合機U_Temp = $("#<%=txt混合機U_Temp.ClientID %>").val();
                        ary.push("Tune:" + 混合機U_Tune + " KHz");
                        ary.push("Time:" + 混合機U_Time + " " + ddl混合機U_Time);
                        ary.push("Temperature:" + 混合機U_Temp + " ℃");
                        break;
                    case "10"://混合機RT
                        var 混合機RT_Speed = $("#<%=txt混合機RT_Speed.ClientID %>").val();
                        var 混合機RT_Time = $("#<%=txt混合機RT_Time.ClientID %>").val();
                        var ddl混合機RT = $("#<%=ddl混合機RT.ClientID %> option:selected").val();
                        var 混合機RT_Temp = $("#<%=txt混合機RT_Temp.ClientID %>").val();
                        ary.push("Speed:" + 混合機RT_Speed + " rpm");
                        ary.push("Time:" + 混合機RT_Time + " " + ddl混合機RT);
                        ary.push("Temperature:" + 混合機RT_Temp + " ℃");
                        break;
                    case "11"://真空攪拌混合
                        var 真空攪拌混合 = $("#<%=txt真空攪拌混合.ClientID %>").val();
                        var 真空攪拌混合_Time = $("#<%=txt真空攪拌混合_Time.ClientID %>").val();
                        var 真空攪拌混合_次數 = $("#<%=txt真空攪拌混合_次數.ClientID %>").val();
                        ary.push("Vac Mix:" + 真空攪拌混合 + " rpm");
                        ary.push("Time:" + 真空攪拌混合_Time + " min");
                        ary.push("Times:" + 真空攪拌混合_次數 + " times");
                        break;
                    case "12"://抽真空
                        var 抽真空Vac = $("#<%=txt抽真空Vac.ClientID %>").val();
                        var ddl抽真空Vac = $("#<%=ddl抽真空Vac.ClientID %> option:selected").val();
                        ary.push("Vac:" + 抽真空Vac + " " + ddl抽真空Vac);
                        break;
                }

                if ($("#<%=ddl混合類型.ClientID%>").val() != "") {
                    var idx = parseInt($("#<%=ddl混合類型.ClientID%>").val()) - 1;
                    var ItemName = ["Hand mix", "Drill mix", "High Speed mix", "PD mix", "Mill", "Ribon mix"
                        , "Kneader", "Motor mix", "Ultrasonic", "Rotary", "Vac mix", "Vac"];
                    var ItemData = ItemName[idx];

                    $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("Mix " + "[" + ItemData + "]");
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
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("Heat");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val("");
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
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("Cool");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val("");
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

        function div硬度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt硬度_硬度計.ClientID%>").val($("#<%=ddl硬度計Hardness.ClientID %> option:selected").val());
            $("#<%=hidtxt硬度.ClientID%>").val($("#<%=txt硬度Hardness.ClientID %>").val());
            $("#<%=hidtxt硬度_位置.ClientID%>").val($("#<%=ddl硬度Hardness_測試位置.ClientID %> option:selected").val());
            $("#<%=hidtxt硬度_溫度.ClientID%>").val($("#<%=txt硬度_測試溫度.ClientID %>").val());
            $("#<%=hidtxt硬度_測試日期.ClientID%>").val($("#<%=txt硬度_測試日期.ClientID %>").val());
            $("#<%=hidtxt硬度_備註.ClientID%>").val($("#<%=txt硬度_備註.ClientID %>").val());

            硬度新增流程();
        }
        function div硬度clear() {

            $("#<%=txt硬度Hardness.ClientID%>").val("");
            $("#<%=txt硬度_測試溫度.ClientID%>").val("");
            $("#<%=txt硬度_備註.ClientID%>").val("");
            $("#<%=ddl硬度計Hardness.ClientID%>").val("");
            $("#<%=ddl硬度計Hardness.ClientID%>").selectpicker('refresh');
            $("#<%=ddl硬度Hardness_測試位置.ClientID%>").val("");
            $("#<%=ddl硬度Hardness_測試位置.ClientID%>").selectpicker('refresh');


            $("#<%=hidtxt硬度_硬度計.ClientID%>").val("");
            $("#<%=hidtxt硬度.ClientID%>").val("");
            $("#<%=hidtxt硬度_測試日期.ClientID%>").val("");
            $("#<%=hidtxt硬度_溫度.ClientID%>").val("");
            $("#<%=hidtxt硬度_位置.ClientID%>").val("");
            $("#<%=hidtxt硬度_備註.ClientID%>").val("");
        }
        function 硬度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 硬度新增流程() {
            //判斷是否輸入
            if (硬度頁判斷()) {
                $("#<%=硬度新增後關閉.ClientID %>").trigger("click");
                div硬度clear();
            }
        }
        //------------------
        function div黏度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt黏度_黏度.ClientID%>").val($("#<%=txt黏度.ClientID %>").val());
            $("#<%=hidtxt黏度_轉速.ClientID%>").val($("#<%=ddl黏度rpm.ClientID %> option:selected").val());
        //$("#<%=hidtxt黏度_TI值.ClientID%>").val($("#<%=txt熱阻率rho.ClientID %>").val());

            $("#<%=hidtxt黏度_轉子.ClientID%>").val($("#<%=ddl黏度Rotor.ClientID %> option:selected").val());
            $("#<%=hidtxt黏度_溫度.ClientID%>").val($("#<%=txt黏度Temp.ClientID %>").val());
            $("#<%=hidtxt黏度_日期.ClientID%>").val($("#<%=txt黏度_日期.ClientID %>").val());
            黏度新增流程();
        }
        function div黏度clear() {

            $("#<%=txt黏度.ClientID%>").val("");
            $("#<%=txt黏度Temp.ClientID%>").val("");
        //$("#<%=txt黏度_日期.ClientID%>").val("");

            $("#<%=ddl黏度rpm.ClientID%>").val("");
            $("#<%=ddl黏度rpm.ClientID%>").selectpicker('refresh');
            $("#<%=ddl黏度Rotor.ClientID%>").val("");
            $("#<%=ddl黏度Rotor.ClientID%>").selectpicker('refresh');

            $("#<%=hidtxt黏度_黏度.ClientID%>").val("");
            $("#<%=hidtxt黏度_轉速.ClientID%>").val("");
            $("#<%=hidtxt黏度_TI值.ClientID%>").val("");
            $("#<%=hidtxt黏度_轉子.ClientID%>").val("");
            $("#<%=hidtxt黏度_溫度.ClientID%>").val("");
            $("#<%=hidtxt黏度_日期.ClientID%>").val("");
        }
        function 黏度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 黏度新增流程() {
            //判斷是否輸入
            if (黏度頁判斷()) {
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=黏度新增後關閉.ClientID %>").trigger("click");
                div黏度clear();
            }
        }
        //------------------
        function div耐化性Add(idx, opt1, opt2, opt3, opt4) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";

            if (idx != undefined) {
<%--                $("#<%=hid耐化性測試_idx.ClientID%>").val(idx);
                $("#<%=hidtxt耐化性測試_測試日期.ClientID%>").val(opt1);
                $("#<%=hidtxt耐化性測試_測試溶劑.ClientID%>").val(opt2);
                $("#<%=hidtxt耐化性測試_測試溫度.ClientID%>").val(opt3);
                $("#<%=hidtxt耐化性測試_測試時間.ClientID%>").val(opt4);

                $("#<%=txt耐化性測試_測試日期.ClientID%>").val(opt1);
                $("#<%=txt耐化性測試_測試溶劑.ClientID%>").val(opt2);
                $("#<%=txt耐化性測試_測試溫度.ClientID%>").val(opt3);
                $("#<%=txt耐化性測試_測試時間.ClientID%>").val(opt4);--%>
            }
            else {
                $("#<%=hidtxt耐化性測試_測試日期.ClientID%>").val($("#<%=txt耐化性測試_測試日期.ClientID %>").val());
                $("#<%=hidtxt耐化性測試_測試溶劑.ClientID%>").val($("#<%=txt耐化性測試_測試溶劑.ClientID %>").val());
                $("#<%=hidtxt耐化性測試_測試溫度.ClientID%>").val($("#<%=txt耐化性測試_測試溫度.ClientID %>").val());
                $("#<%=hidtxt耐化性測試_測試Days.ClientID%>").val($("#<%=txt耐化性測試_Days.ClientID %>").val());
                $("#<%=hidtxt耐化性測試_測試時間.ClientID%>").val($("#<%=txt耐化性測試_測試時間.ClientID %>").val());
                $("#<%=hidtxt耐化性測試_測試結果.ClientID%>").val($("#<%=txt耐化性測試_Result.ClientID %>").val());
            }
            耐化性新增流程();
        }
        function div耐化性clear() {
            $("#<%=txt耐化性測試_測試日期.ClientID%>").val("");
            $("#<%=txt耐化性測試_測試溶劑.ClientID%>").val("");
            $("#<%=txt耐化性測試_測試溫度.ClientID%>").val("");
            $("#<%=txt耐化性測試_Days.ClientID%>").val("");
            $("#<%=txt耐化性測試_測試時間.ClientID%>").val("");
            $("#<%=txt耐化性測試_Result.ClientID%>").val("");

            $("#<%=hidtxt耐化性測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt耐化性測試_測試溶劑.ClientID%>").val("");
            $("#<%=hidtxt耐化性測試_測試溫度.ClientID%>").val("");
            $("#<%=hidtxt耐化性測試_測試Days.ClientID%>").val("");
            $("#<%=hidtxt耐化性測試_測試時間.ClientID%>").val("");
            $("#<%=hidtxt耐化性測試_測試結果.ClientID%>").val('');
        }
        function 耐化性頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 耐化性新增流程() {
            //判斷是否輸入
            if (耐化性頁判斷()) {
                $("#<%=耐化性測試新增後關閉.ClientID %>").trigger("click");
                div耐化性clear();
            }
        }
        //------------------
        function divIP測試Add(idx, opt1, opt2, opt3) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";

            if (idx != undefined) {
                $("#<%=hidIP測試_idx.ClientID%>").val(idx);
                $("#<%=hidtxtIP測試_測試日期.ClientID%>").val(opt1);
                $("#<%=hidtxtIP測試_基材.ClientID%>").val(opt2);
                $("#<%=hidtxtIP測試_等級.ClientID%>").val(opt3);

                $("#<%=txtIP測試_測試日期.ClientID%>").val(opt1);

                $("#<%=txtIP測試_等級.ClientID%>").val(opt3);
            }
            else {
                $("#<%=hidtxtIP測試_測試日期.ClientID%>").val($("#<%=txtIP測試_測試日期.ClientID %>").val());
                $("#<%=hidtxtIP測試_基材.ClientID%>").val(GetChkIP測試_基材Value());
                $("#<%=hidtxtIP測試_等級.ClientID%>").val($("#<%=txtIP測試_等級.ClientID %>").val());
                $("#<%=hidtxtIP測試_測試結果.ClientID%>").val($("#<%=txtIP測試_Result.ClientID %>").val());

                $("#<%=hidtxtIP測試_測試Days.ClientID%>").val($("#<%=txtIP測試_Days.ClientID %>").val());
                $("#<%=hidtxtIP測試_測試時間.ClientID%>").val($("#<%=txtIP測試_Time.ClientID %>").val());
            }
            IP新增流程();
        }
        function divIPclear() {
            $("#<%=txtIP測試_測試日期.ClientID%>").val("");
            $("#<%=chkIP測試_基材.ClientID %> input").prop("checked", false);
            $("#<%=txtIP測試_等級.ClientID%>").val("");
            $("#<%=txtIP測試_Days.ClientID%>").val("");
            $("#<%=txtIP測試_Time.ClientID%>").val("");
            $("#<%=txtIP測試_Result.ClientID %>").val("");

            $("#<%=hidtxtIP測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxtIP測試_基材.ClientID%>").val("");
            $("#<%=hidtxtIP測試_等級.ClientID%>").val("");
            $("#<%=hidtxtIP測試_測試結果.ClientID%>").val('');

            $("#<%=hidtxtIP測試_測試Days.ClientID%>").val('');
            $("#<%=hidtxtIP測試_測試時間.ClientID%>").val('');
        }
        function IP頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function IP新增流程() {
            //判斷是否輸入
            if (IP頁判斷()) {
                $("#<%=IP測試新增後關閉.ClientID %>").trigger("click");
                divIPclear();
            }
        }
        //------------------
        function div固化行程Add() {
            //由於有不同主類別,需解析
            var CureData = $("#<%=ddl固化行程Cure.ClientID %> option:selected").text();
            var data = CureData.split('*');
            if (data.length == 2) {

                if (data[0] == "RT") {
                    $("#<%=hidtxt固化行程_方法.ClientID%>").val(data[0]);
                    $("#<%=hidtxt固化行程_溫度.ClientID%>").val("");
                }
                else {
                    $("#<%=hidtxt固化行程_方法.ClientID%>").val("");
                    $("#<%=hidtxt固化行程_溫度.ClientID%>").val(data[0].replace("℃", ""));
                }

                if (data[1].indexOf('day') > 0) {
                    if (data[1].indexOf('days') > 0) {
                        $("#<%=hidtxt固化行程_單位.ClientID%>").val("days");
                        $("#<%=hidtxt固化行程_時間.ClientID%>").val(data[1].replace('days', ''));
                    }
                    else {
                        $("#<%=hidtxt固化行程_單位.ClientID%>").val("day");
                        $("#<%=hidtxt固化行程_時間.ClientID%>").val(data[1].replace('day', ''));
                    }
                }
                else if (data[1].indexOf('hr') > 0) {
                    if (data[1].indexOf('hrs') > 0) {
                        $("#<%=hidtxt固化行程_單位.ClientID%>").val("hrs");
                        $("#<%=hidtxt固化行程_時間.ClientID%>").val(data[1].replace('hrs', ''));
                    }
                    else {
                        $("#<%=hidtxt固化行程_單位.ClientID%>").val("hr");
                        $("#<%=hidtxt固化行程_時間.ClientID%>").val(data[1].replace('hr', ''));
                    }
                }
            }
            else {
                $("#<%=hidtxt固化行程_方法.ClientID%>").val("");
                $("#<%=hidtxt固化行程_溫度.ClientID%>").val($("#<%=txt固化行程Other_01.ClientID %>").val());
                $("#<%=hidtxt固化行程_時間.ClientID%>").val($("#<%=txt固化行程Other_02.ClientID %>").val());
                $("#<%=hidtxt固化行程_單位.ClientID%>").val($("#<%=ddl固化行程_01.ClientID %> option:selected").val());

            }

            $("#<%=hidtxt固化行程_測試日期.ClientID%>").val($("#<%=txt固化行程_測試日期.ClientID %>").val());

            固化行程新增流程();
        }
        function div固化行程clear() {

            $("#<%=hidtxt固化行程_方法.ClientID%>").val("");
            $("#<%=hidtxt固化行程_溫度.ClientID%>").val("");
            $("#<%=hidtxt固化行程_時間.ClientID%>").val("");
            $("#<%=hidtxt固化行程_單位.ClientID%>").val("");
            $("#<%=hidtxt固化行程.ClientID%>").val("");
            $("#<%=hidtxt固化行程_測試日期.ClientID%>").val("");

            $("#<%=txt固化行程Other_01.ClientID%>").val("");
            $("#<%=txt固化行程Other_02.ClientID%>").val("");

            $("#<%=ddl固化行程_01.ClientID%>").val("");
            $("#<%=ddl固化行程_01.ClientID%>").selectpicker('refresh');

        }
        function 固化行程頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 固化行程新增流程() {
            //判斷是否輸入
            if (固化行程頁判斷()) {
                $("#<%=固化行程新增後關閉.ClientID %>").trigger("click");
                div固化行程clear();
            }
        }
        //------------------
        function div吸水率Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            if ($("#<%=ddl吸水率.ClientID %> option:selected").text() == "RT*24hrs") {
                $("#<%=hidtxt吸水率_方法.ClientID%>").val("RT");
                $("#<%=hidtxt吸水率_溫度.ClientID%>").val("");
                $("#<%=hidtxt吸水率_時間.ClientID%>").val("24");
                $("#<%=hidtxt吸水率_單位.ClientID%>").val("hrs");
            }
            else if ($("#<%=ddl吸水率.ClientID %> option:selected").text() == "Boil water *1hr") {
                $("#<%=hidtxt吸水率_方法.ClientID%>").val("Boil water");
                $("#<%=hidtxt吸水率_溫度.ClientID%>").val("");
                $("#<%=hidtxt吸水率_時間.ClientID%>").val("1");
                $("#<%=hidtxt吸水率_單位.ClientID%>").val("hrs");
            }
            else if ($("#<%=ddl吸水率.ClientID %> option:selected").text() == "RT*72hrs") {
                $("#<%=hidtxt吸水率_方法.ClientID%>").val("RT");
                $("#<%=hidtxt吸水率_溫度.ClientID%>").val("");
                $("#<%=hidtxt吸水率_時間.ClientID%>").val("72");
                $("#<%=hidtxt吸水率_單位.ClientID%>").val("hrs");
            }
            else if ($("#<%=ddl吸水率.ClientID %> option:selected").text() == "Others") {
                $("#<%=hidtxt吸水率_方法.ClientID%>").val("Others");
                $("#<%=hidtxt吸水率_溫度.ClientID%>").val($("#<%=txt吸水率_溫度.ClientID %>").val());
                $("#<%=hidtxt吸水率_時間.ClientID%>").val($("#<%=txt吸水率_時間.ClientID %>").val());
                $("#<%=hidtxt吸水率_單位.ClientID%>").val($("#<%=ddl吸水率_單位.ClientID %> option:selected").val());
            }

            $("#<%=hidtxt吸水率.ClientID%>").val($("#<%=txt吸水率WA.ClientID %>").val());
            $("#<%=hidtxt吸水率_測試日期.ClientID%>").val($("#<%=txt吸水率_測試日期.ClientID %>").val());

            吸水率新增流程();
        }
        function div吸水率clear() {

            $("#<%=hidtxt吸水率_方法.ClientID%>").val("");
            $("#<%=hidtxt吸水率_溫度.ClientID%>").val("");
            $("#<%=hidtxt吸水率_時間.ClientID%>").val("");
            $("#<%=hidtxt吸水率_單位.ClientID%>").val("");
            $("#<%=hidtxt吸水率.ClientID%>").val("");
            $("#<%=hidtxt吸水率_測試日期.ClientID%>").val("");

            $("#<%=txt吸水率_溫度.ClientID%>").val("");
            $("#<%=txt吸水率_時間.ClientID%>").val("");

            $("#<%=ddl吸水率_單位.ClientID%>").val("");
            $("#<%=ddl吸水率_單位.ClientID%>").selectpicker('refresh');

            $("#<%=txt吸水率WA.ClientID%>").val("");

        }
        function 吸水率頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 吸水率新增流程() {
            //判斷是否輸入
            if (吸水率頁判斷()) {
                $("#<%=吸水率新增後關閉.ClientID %>").trigger("click");
                div吸水率clear();
            }
        }
        //------------------
        function div抗張強度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt抗張強度_測試日期.ClientID%>").val($("#<%=txt抗張強度_測試日期.ClientID %>").val());
            $("#<%=hidtxt抗張強度_拉伸率.ClientID%>").val($("#<%=txt拉伸率Elongation.ClientID %>").val());
            $("#<%=hidtxt抗張強度_強度.ClientID%>").val($("#<%=txt抗張強度Tensile.ClientID %>").val());
            $("#<%=hidtxt抗張強度_溫度.ClientID%>").val($("#<%=txt抗張強度_測試溫度.ClientID %>").val());

            抗張強度新增流程();
        }
        function div抗張強度clear() {
        //$("#<%=txt抗張強度_測試日期.ClientID%>").val("");
            $("#<%=txt拉伸率Elongation.ClientID%>").val("");
            $("#<%=txt抗張強度Tensile.ClientID%>").val("");
            $("#<%=txt抗張強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt抗張強度_測試日期.ClientID%>").val("");
            $("#<%=hidtxt抗張強度_拉伸率.ClientID%>").val("");
            $("#<%=hidtxt抗張強度_強度.ClientID%>").val("");
            $("#<%=hidtxt抗張強度_溫度.ClientID%>").val("");
        }
        function 抗張強度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 抗張強度新增流程() {
            //判斷是否輸入
            if (抗張強度頁判斷()) {
                $("#<%=抗張強度新增後關閉.ClientID %>").trigger("click");
                div抗張強度clear();
            }
        }
        //------------------
        function div抗撕裂強度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt抗撕裂強度_測試日期.ClientID%>").val($("#<%=txt抗撕裂強度_測試日期.ClientID %>").val());

            $("#<%=hidtxt抗撕裂強度_強度.ClientID%>").val($("#<%=txt抗撕裂強度Tear.ClientID %>").val());
            $("#<%=hidtxt抗撕裂強度_溫度.ClientID%>").val($("#<%=txt抗撕裂強度_測試溫度.ClientID %>").val());

            抗撕裂強度新增流程();
        }
        function div抗撕裂強度clear() {
        // $("#<%=txt抗撕裂強度_測試日期.ClientID%>").val("");
            $("#<%=txt抗撕裂強度Tear.ClientID%>").val("");
            $("#<%=txt抗撕裂強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt抗撕裂強度_測試日期.ClientID%>").val("");
            $("#<%=hidtxt抗撕裂強度_強度.ClientID%>").val("");
            $("#<%=hidtxt抗撕裂強度_溫度.ClientID%>").val("");
        }
        function 抗撕裂強度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 抗撕裂強度新增流程() {
            //判斷是否輸入
            if (抗撕裂強度頁判斷()) {
                $("#<%=抗撕裂強度新增後關閉.ClientID %>").trigger("click");
                div抗撕裂強度clear();
            }
        }
        //------------------
        function div抗壓強度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt抗壓強度_測試日期.ClientID%>").val($("#<%=txt抗壓強度_測試日期.ClientID %>").val());
            $("#<%=hidtxt抗壓強度_強度.ClientID%>").val($("#<%=txt抗壓強度Compression.ClientID %>").val());
            $("#<%=hidtxt抗壓強度_溫度.ClientID%>").val($("#<%=txt抗壓強度_測試溫度.ClientID %>").val());

            抗壓強度新增流程();
        }
        function div抗壓強度clear() {
        //$("#<%=txt抗壓強度_測試日期.ClientID%>").val("");
            $("#<%=txt抗壓強度Compression.ClientID%>").val("");
            $("#<%=txt抗壓強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt抗壓強度_測試日期.ClientID%>").val("");
            $("#<%=hidtxt抗壓強度_強度.ClientID%>").val("");
            $("#<%=hidtxt抗壓強度_溫度.ClientID%>").val("");
        }
        function 抗壓強度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 抗壓強度新增流程() {
            //判斷是否輸入
            if (抗壓強度頁判斷()) {
                $("#<%=抗壓強度新增後關閉.ClientID %>").trigger("click");
                div抗壓強度clear();
            }
        }
        //------------------
        function div抗彎曲強度Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt抗彎曲強度_測試日期.ClientID%>").val($("#<%=txt抗彎曲強度_測試日期.ClientID %>").val());

            $("#<%=hidtxt抗彎曲強度_強度.ClientID%>").val($("#<%=txt抗彎曲強度Flexture.ClientID %>").val());
            $("#<%=hidtxt抗彎曲強度_溫度.ClientID%>").val($("#<%=txt抗彎曲強度_測試溫度.ClientID %>").val());

            抗彎曲強度新增流程();
        }
        function div抗彎曲強度clear() {
        //$("#<%=txt抗彎曲強度_測試日期.ClientID%>").val("");
            $("#<%=txt抗彎曲強度Flexture.ClientID%>").val("");
            $("#<%=txt抗彎曲強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt抗彎曲強度_測試日期.ClientID%>").val("");
            $("#<%=hidtxt抗彎曲強度_強度.ClientID%>").val("");
            $("#<%=hidtxt抗彎曲強度_溫度.ClientID%>").val("");
        }
        function 抗彎曲強度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 抗彎曲強度新增流程() {
            //判斷是否輸入
            if (抗彎曲強度頁判斷()) {
                $("#<%=抗彎曲強度新增後關閉.ClientID %>").trigger("click");
                div抗彎曲強度clear();
            }
        }
        //------------------
        function div剪切接著強度測試Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt剪切接著強度測試_測試日期.ClientID%>").val($("#<%=txt剪切接著強度_測試日期.ClientID %>").val());
            $("#<%=hidtxt剪切接著強度測試_基材.ClientID%>").val(GetChk剪切接著強度_測試基材Value());
            $("#<%=hidtxt剪切接著強度測試_強度.ClientID%>").val($("#<%=txt剪切接著強度Lapshear.ClientID %>").val());
            $("#<%=hidtxt剪切接著強度測試_溫度.ClientID%>").val($("#<%=txt剪切接著強度_測試溫度.ClientID %>").val());

            剪切接著強度新增流程();
        }
        function div剪切接著強度clear() {
        //$("#<%=txt剪切接著強度_測試日期.ClientID%>").val("");
            $("#<%=chk剪切接著強度_測試基材.ClientID %> input").prop("checked", false);
            $("#<%=txt剪切接著強度_測試基材其他.ClientID%>").val("");

            $("#<%=txt剪切接著強度Lapshear.ClientID%>").val("");
            $("#<%=txt剪切接著強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt剪切接著強度測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt剪切接著強度測試_基材.ClientID%>").val("");
            $("#<%=hidtxt剪切接著強度測試_強度.ClientID%>").val("");
            $("#<%=hidtxt剪切接著強度測試_溫度.ClientID%>").val("");
        }
        function 剪切接著強度頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 剪切接著強度新增流程() {
            //判斷是否輸入
            if (剪切接著強度頁判斷()) {
                $("#<%=剪切接著強度新增後關閉.ClientID %>").trigger("click");
                div剪切接著強度clear();
            }
        }
        //------------------

        function div剝離接著強度測試Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt剝離接著強度測試_測試日期.ClientID%>").val($("#<%=txt剝離接著強度_測試日期.ClientID %>").val());
            $("#<%=hidtxt剝離接著強度測試_基材.ClientID%>").val(GetChk剝離接著強度測試_測試基材Value());
            $("#<%=hidtxt剝離接著強度測試_強度.ClientID%>").val($("#<%=txt剝離接著強度Peel.ClientID %>").val());
            $("#<%=hidtxt剝離接著強度測試_溫度.ClientID%>").val($("#<%=txt剝離接著強度_測試溫度.ClientID %>").val());

            剝離接著強度測試新增流程();
        }
        function div剝離接著強度測試clear() {
        //$("#<%=txt剝離接著強度_測試日期.ClientID%>").val("");
            $("#<%=chk剝離接著強度_測試基材.ClientID %> input").prop("checked", false);
            $("#<%=txt剝離接著強度_測試基材其他.ClientID%>").val("");

            $("#<%=txt剝離接著強度Peel.ClientID%>").val("");
            $("#<%=txt剝離接著強度_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt剝離接著強度測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt剝離接著強度測試_基材.ClientID%>").val("");
            $("#<%=hidtxt剝離接著強度測試_強度.ClientID%>").val("");
            $("#<%=hidtxt剝離接著強度測試_溫度.ClientID%>").val("");
        }
        function 剝離接著強度測試頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 剝離接著強度測試新增流程() {
            //判斷是否輸入
            if (剝離接著強度測試頁判斷()) {
                $("#<%=剝離接著強度新增後關閉.ClientID %>").trigger("click");
                div剝離接著強度測試clear();
            }
        }
        //------------------
        function div接著測試Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt接著測試_測試日期.ClientID%>").val($("#<%=txt接著測試_測試日期.ClientID %>").val());
            $("#<%=hidtxt接著測試_基材.ClientID%>").val(GetChk接著測試_測試基材Value());
            $("#<%=hidtxt接著測試.ClientID%>").val($("#<%=ddl接著測試.ClientID %> option:selected").val());

            接著測試新增流程();
        }
        function div接著測試clear() {
        //$("#<%=txt接著測試_測試日期.ClientID%>").val("");
            $("#<%=chk接著測試_基材.ClientID %> input").prop("checked", false);
            $("#<%=txt接著測試_基材其他.ClientID%>").val("");
            $("#<%=ddl接著測試.ClientID%>").val("");
            $("#<%=ddl接著測試.ClientID%>").selectpicker('refresh');

            $("#<%=hidtxt接著測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt接著測試_基材.ClientID%>").val("");
            $("#<%=hidtxt接著測試.ClientID%>").val("");
        }
        function 接著測試頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 接著測試新增流程() {
            //判斷是否輸入
            if (接著測試頁判斷()) {
                $("#<%=接著測試新增後關閉.ClientID %>").trigger("click");
                div接著測試clear();
            }
        }
        //------------------
        function div百格接著測試Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt百格接著測試_測試日期.ClientID%>").val($("#<%=txt百格接著測試_測試日期.ClientID %>").val());
            $("#<%=hidtxt百格接著測試_基材.ClientID%>").val(GetChk百格接著測試_測試基材Value());
            $("#<%=hidtxt百格接著測試_百格接著.ClientID%>").val($("#<%=txt百格接著測試.ClientID %>").val());
            $("#<%=hidtxt百格接著測試_溫度.ClientID%>").val($("#<%=txt百格接著測試_測試溫度.ClientID %>").val());

            百格接著測試新增流程();
        }
        function div百格接著測試clear() {
        //$("#<%=txt百格接著測試_測試日期.ClientID%>").val("");
            $("#<%=chk百格接著測試_基材.ClientID %> input").prop("checked", false);
            $("#<%=txt百格接著測試_基材其他.ClientID%>").val("");
            $("#<%=txt百格接著測試.ClientID%>").val("");
            $("#<%=txt百格接著測試_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt百格接著測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt百格接著測試_基材.ClientID%>").val("");
            $("#<%=hidtxt百格接著測試_百格接著.ClientID%>").val("");
            $("#<%=hidtxt百格接著測試_溫度.ClientID%>").val("");
        }
        function 百格接著測試頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 百格接著測試新增流程() {
            //判斷是否輸入
            if (百格接著測試頁判斷()) {
                $("#<%=百格接著測試新增後關閉.ClientID %>").trigger("click");
                div百格接著測試clear();
            }
        }
        //------------------
        function div球壓測試Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt球壓測試_測試日期.ClientID%>").val($("#<%=txt球壓測試_測試日期.ClientID %>").val());
            $("#<%=hidtxt球壓測試_強度.ClientID%>").val($("#<%=txt球壓測試BPT.ClientID %>").val());
            $("#<%=hidtxt球壓測試_溫度.ClientID%>").val($("#<%=txt球壓測試_測試溫度.ClientID %>").val());

            球壓測試新增流程();
        }
        function div球壓測試clear() {
        //$("#<%=txt球壓測試_測試日期.ClientID%>").val("");
            $("#<%=txt球壓測試BPT.ClientID%>").val("");
            $("#<%=txt球壓測試_測試溫度.ClientID%>").val("");

            $("#<%=hidtxt球壓測試_測試日期.ClientID%>").val("");
            $("#<%=hidtxt球壓測試_強度.ClientID%>").val("");
            $("#<%=hidtxt球壓測試_溫度.ClientID%>").val("");
        }
        function 球壓測試頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 球壓測試新增流程() {
            //判斷是否輸入
            if (球壓測試頁判斷()) {
                $("#<%=球壓測試新增後關閉.ClientID %>").trigger("click");
                div球壓測試clear();
            }
        }
        //------------------
        function div絕緣阻抗Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分

            $("#<%=hidtxt絕緣阻抗_絕緣阻抗.ClientID%>").val($("#<%=txt絕緣阻抗IR.ClientID %>").val());
            $("#<%=hidtxt絕緣阻抗_測試阻抗.ClientID%>").val($("#<%=txt絕緣阻抗IR_測試阻抗.ClientID %>").val());
            $("#<%=hidtxt絕緣阻抗_阻抗單位.ClientID%>").val($("#<%=ddl絕緣阻抗IR_測試阻抗單位.ClientID %>").val());
            var vol = $("#<%=txt絕緣阻抗IR_測試電壓起.ClientID %>").val() + "~" + $("#<%=txt絕緣阻抗IR_測試電壓迄.ClientID %>").val()
            $("#<%=hidtxt絕緣阻抗_測試電壓.ClientID%>").val(vol);
            $("#<%=hidtxt絕緣阻抗_測試日期.ClientID%>").val($("#<%=txt絕緣阻抗IR測試日期.ClientID %>").val());

            絕緣阻抗新增流程();
        }
        function div絕緣阻抗clear() {
            $("#<%=txt絕緣阻抗IR.ClientID%>").val("");
            $("#<%=txt絕緣阻抗IR_測試阻抗.ClientID%>").val("");
            $("#<%=ddl絕緣阻抗IR_測試阻抗單位.ClientID%>").val("");
            $("#<%=ddl絕緣阻抗IR_測試阻抗單位.ClientID%>").selectpicker('refresh');

            $("#<%=txt絕緣阻抗IR_測試電壓起.ClientID%>").val("");
            $("#<%=txt絕緣阻抗IR_測試電壓迄.ClientID%>").val("");
        //$("#<%=txt絕緣阻抗IR測試日期.ClientID%>").val("");

            $("#<%=hidtxt絕緣阻抗_絕緣阻抗.ClientID%>").val("");
            $("#<%=hidtxt絕緣阻抗_測試阻抗.ClientID%>").val("");
            $("#<%=hidtxt絕緣阻抗_阻抗單位.ClientID%>").val("");
            $("#<%=hidtxt絕緣阻抗_測試電壓.ClientID%>").val("");
            $("#<%=hidtxt絕緣阻抗_測試日期.ClientID%>").val("");
        }
        function 絕緣阻抗頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 絕緣阻抗新增流程() {
            //判斷是否輸入
            if (絕緣阻抗頁判斷()) {
                $("#<%=絕緣阻抗新增後關閉.ClientID %>").trigger("click");
                div絕緣阻抗clear();
            }
        }
        //------------------
        function div介電常數與逸散因子Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt介電常數與逸散因子_測試日期.ClientID%>").val($("#<%=txt介電常數與逸散因子_測試日期.ClientID %>").val());
            $("#<%=hidtxt介電常數與逸散因子_測試溫度.ClientID%>").val($("#<%=txt介電常數與逸散因子_測試溫度.ClientID %>").val());
            $("#<%=hidtxt介電常數與逸散因子_測試頻率.ClientID%>").val($("#<%=txt介電常數與逸散因子_測試頻率.ClientID %>").val());
            $("#<%=hidtxt介電常數與逸散因子_頻率單位.ClientID%>").val($("#<%=ddl介電常數與逸散因子_頻率單位.ClientID %> option:selected").val());
            $("#<%=hidtxt介電常數與逸散因子_介電常數.ClientID%>").val($("#<%=txt介電常數與逸散因子_介電常數.ClientID %>").val());
            $("#<%=hidtxt介電常數與逸散因子_逸散因子.ClientID%>").val($("#<%=txt介電常數與逸散因子_逸散因子.ClientID %>").val());

            介電常數與逸散因子新增流程();
        }
        function div介電常數與逸散因子clear() {
            $("#<%=txt介電常數與逸散因子_測試日期.ClientID%>").val("");
            $("#<%=txt介電常數與逸散因子_測試溫度.ClientID%>").val("");
            $("#<%=txt介電常數與逸散因子_測試頻率.ClientID%>").val("");
            $("#<%=ddl介電常數與逸散因子_頻率單位.ClientID%>").val("");
            $("#<%=ddl介電常數與逸散因子_頻率單位.ClientID%>").selectpicker('refresh');
            $("#<%=txt介電常數與逸散因子_介電常數.ClientID%>").val("");
            $("#<%=txt介電常數與逸散因子_逸散因子.ClientID%>").val("");

            $("#<%=hidtxt介電常數與逸散因子_測試日期.ClientID%>").val("");
            $("#<%=hidtxt介電常數與逸散因子_測試溫度.ClientID%>").val("");
            $("#<%=hidtxt介電常數與逸散因子_測試頻率.ClientID%>").val("");
            $("#<%=hidtxt介電常數與逸散因子_頻率單位.ClientID%>").val("");
            $("#<%=hidtxt介電常數與逸散因子_介電常數.ClientID%>").val("");
            $("#<%=hidtxt介電常數與逸散因子_逸散因子.ClientID%>").val("");
        }
        function 介電常數與逸散因子頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 介電常數與逸散因子新增流程() {
            //判斷是否輸入
            if (介電常數與逸散因子頁判斷()) {
                $("#<%=介電常數與逸散因子新增後關閉.ClientID %>").trigger("click");
                div介電常數與逸散因子clear();
            }
        }
        //------------------
        function div導熱率Add() {
            //後面編輯沒有跳出視窗，可省略JS其他部分
            $("#<%=hidtxt導熱率_測試日期.ClientID%>").val($("#<%=txt導熱率_測試日期.ClientID %>").val());
            $("#<%=hidtxt導熱率_導熱率.ClientID%>").val($("#<%=txt導熱率K.ClientID %>").val());
            $("#<%=hidtxt導熱率_熱阻率.ClientID%>").val($("#<%=txt熱阻率rho.ClientID %>").val());
            $("#<%=hidtxt導熱率_備註.ClientID%>").val($("#<%=txt導熱率_備註.ClientID %>").val());

            $("#<%=hidtxt導熱率_溫度.ClientID%>").val($("#<%=txt導熱率_測試溫度.ClientID %>").val());
            $("#<%=hidtxt導熱率_探針.ClientID%>").val($("#<%=ddl導熱率Probe.ClientID %> option:selected").val());
            $("#<%=hidtxt導熱率_項目.ClientID%>").val($("#<%=ddl導熱率TC.ClientID %> option:selected").val());
            導熱率新增流程();
        }
        function div導熱率clear() {
        //$("#<%=txt導熱率_測試日期.ClientID%>").val("");
            $("#<%=txt導熱率K.ClientID%>").val("");
            $("#<%=txt熱阻率rho.ClientID%>").val("");
            $("#<%=txt導熱率_測試溫度.ClientID%>").val("");
            $("#<%=txt導熱率_備註.ClientID%>").val("");

            $("#<%=ddl導熱率Probe.ClientID%>").val("");
            $("#<%=ddl導熱率Probe.ClientID%>").selectpicker('refresh');
            $("#<%=ddl導熱率TC.ClientID%>").val("");
            $("#<%=ddl導熱率TC.ClientID%>").selectpicker('refresh');

            $("#<%=hidtxt導熱率_測試日期.ClientID%>").val("");
            $("#<%=hidtxt導熱率_導熱率.ClientID%>").val("");
            $("#<%=hidtxt導熱率_熱阻率.ClientID%>").val("");
            $("#<%=hidtxt導熱率_溫度.ClientID%>").val("");
            $("#<%=hidtxt導熱率_探針.ClientID%>").val("");
            $("#<%=hidtxt導熱率_項目.ClientID%>").val("");
        }
        function 導熱率頁判斷() {
            var errmsg = "";
            if (errmsg == "") { return true; }
            else { alert(errmsg); return false; }
        }

        function 導熱率新增流程() {
            //判斷是否輸入
            if (導熱率頁判斷()) {
                $("#<%=導熱率新增後關閉.ClientID %>").trigger("click");
                div導熱率clear();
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
                $("#<%=hid_實驗區editidx.ClientID%>").val("");
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val("Filter");
                $("#<%=hid_txt實驗區_比例.ClientID%>").val("");
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val("");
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
        //---------------
        function div實驗區Add(idx, opt1, opt2, opt3, opt4, opt5, opt6, opt7) {
            var opt1 = opt1 || "";
            var opt2 = opt2 || "";
            var opt3 = opt3 || "";
            var opt4 = opt4 || "";
            var opt5 = opt5 || "";
            var opt6 = opt6 || "";
            var opt7 = opt7 || "";
            if (idx != undefined) {
                $("#<%=hid_實驗區editidx.ClientID%>").val(idx);
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=hid_txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val(opt3);
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val(opt4);
                $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val(opt5);
                $("#<%=hid_txt實驗區_批號.ClientID%>").val(opt6);
                $("#<%=hid_txt實驗區_內容資料.ClientID%>").val(opt7);
                //------------
                $("#<%=txt實驗區_原料名稱.ClientID%>").val(opt1);
                $("#<%=txt實驗區_比例.ClientID%>").val(opt2);
                $("#<%=txt實驗區_倍數.ClientID%>").val(opt3);
                $("#<%=txt實驗區_重量.ClientID%>").val(opt4);
                $("#<%=ddl實驗區_重量單位.ClientID%>").val(opt5);
                $("#<%=ddl實驗區_重量單位.ClientID%>").selectpicker('refresh');
                $("#<%=txt實驗區_批號.ClientID%>").val(opt6);
                $("#<%=txt實驗區_內容資料.ClientID%>").val(opt7);
            }
            else { div過濾clear(); }
            $("#div實驗區").modal("show");
            $("#div實驗區").appendTo("body");
        }
        function 實驗區新增流程() {
            //判斷是否輸入
            if (實驗區判斷()) {
                $("#<%=hid_txt實驗區_原料名稱.ClientID%>").val($("#<%=txt實驗區_原料名稱.ClientID %>").val());
                $("#<%=hid_txt實驗區_比例.ClientID%>").val($("#<%=txt實驗區_比例.ClientID%>").val());
                $("#<%=hid_txt實驗區_倍數.ClientID%>").val($("#<%=txt實驗區_倍數.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量.ClientID%>").val($("#<%=txt實驗區_重量.ClientID%>").val());
                $("#<%=hid_txt實驗區_秤重量單位.ClientID%>").val($("#<%=ddl實驗區_重量單位.ClientID %> option:selected").val());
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
        //---------------------------
        function ValidatePercent(e, pnumber) {
            if (!/^\d+[:]?\d*$/.test(pnumber)) {
                $(e).val(/^\d+[:]?\d*/.exec($(e).val()));
            }
            return false;
        }
        //xxx.x
        //加入判斷負
        function ValidateFloat(e, pnumber) {
            if (!/^[-]?\d+[.]?\d*$/.test(pnumber)) {
                $(e).val(/^[-]?\d+[.]?\d*/.exec($(e).val()));
            }
            return false;
        }
        function ValidateNegtiveFloat(e, pnumber) {
            var neg = false;
            if (pnumber.indexOf("-") > -1) {
                neg = true;
                pnumber = pnumber.replace('-', '');
            }
            if (pnumber != "") {
                if (!/^\d+[.]?\d*$/.test(pnumber)) {
                    if (neg)
                        $(e).val(-/^\d+[.]?\d*/.exec($(e).val()));
                    else
                        $(e).val(/^\d+[.]?\d*/.exec($(e).val()));

                }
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
        function ddl黏度Viscosity_OnChange() {
            var ddl = $("#<%=ddl黏度Viscosity.ClientID %> option:selected").text();
            if (ddl == "Viscosity") {
                $("#黏度AreaOther").show();
            } else {
                $("#黏度AreaOther").hide();
            }
        }
<%--        function ddl揮發份VOC_OnChange() {
            var ddl = $("#<%=ddl揮發份VOC.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#揮發份AreaOther").show();
            } else {
                $("#揮發份AreaOther").hide();
            }
        }--%>

<%--        function ddl擠出率Extrusion_OnChange() {
            var ddl = $("#<%=ddl擠出率Extrusion.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#擠出率AreaOther").show();
            } else {
                $("#擠出率AreaOther").hide();
            }
        }--%>

        function ddl儲存性觀察_OnChange() {
<%--            $("#儲存性_分離YNArea").hide();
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
            }--%>
        }

        function ddl儲存性觀察分離_OnChange() {
            var ddl = $("#<%=ddl分離Separation.ClientID %> option:selected").text();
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

        function ddl耐黃變測試_OnChange() {
            var ddl = $("#<%=ddl耐黃變測試.ClientID %> option:selected").text();
            if (ddl == "Others") {
                $("#耐黃變測試OtherArea").show();
            } else {
                $("#耐黃變測試OtherArea").hide();
            }
        }

        function getchk() {
            $("#AreaAppearance_Bubble").hide();
            $("#AreaAppearance_Crack").hide();
            $("#MainContent_txt固化外觀AppearanceOther").hide();

            $.each($("[id=MainContent_chk固化外觀Appearance] input:checked"), function (i, item) {
                if (item.value == "25") {
                    $("#AreaAppearance_Bubble").show();
                }
                if (item.value == "26") {
                    $("#AreaAppearance_Crack").show();
                }
                //others
                if (item.value == "29") {
                    $("#MainContent_txt固化外觀AppearanceOther").show();
                }
            });
        }

        function ddl主類別_OnChange() {
            initControl();
        }

        function Chk固化外觀Color(bidx) { //Others
            $("#MainContent_txt固化外觀ColorOther").hide();
            $.each($("#MainContent_chk固化外觀Color input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#MainContent_txt固化外觀ColorOther").show();
                    return;
                }
            });
        }
        function Chk固化外觀Dryness(bidx) { //Others
            $("#<%=txt固化外觀DrynessOther.ClientID %>").hide();
            $.each($("#<%=chk固化外觀Dryness.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt固化外觀DrynessOther.ClientID %>").show();
                    return;
                }
            });
        }
        function Chk固化外觀Appearance_Bubble(bidx) { //Others
            $("#<%=txt固化外觀Appearance_BubbleOther.ClientID %>").hide();
            $.each($("#<%=chk固化外觀Appearance_Bubble.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt固化外觀Appearance_BubbleOther.ClientID %>").show();
                    return;
                }
            });
        }
        function Chk固化外觀Appearance_Crack(bidx) { //Others
            $("#<%=txt固化外觀Appearance_CrackOther.ClientID %>").hide();
            $.each($("#<%=chk固化外觀Appearance_Crack.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt固化外觀Appearance_CrackOther.ClientID %>").show();
                    return;
                }
            });
        }

        function Chk剪切接著強度_測試基材(bidx) { //Others:34
            $("#<%=txt剪切接著強度_測試基材其他.ClientID %>").hide();
            $.each($("#<%=chk剪切接著強度_測試基材.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt剪切接著強度_測試基材其他.ClientID %>").show();
                    return;
                }
            });
        }
        function GetChk剪切接著強度_測試基材Value() {
            var ary = [];
            $.each($("#<%=chk剪切接著強度_測試基材.ClientID %> input:checked"), function (i, item) {
                if (item.parentNode.innerText == "Others") {
                    ary.push(item.parentNode.innerText + "(" + $("#<%=txt剪切接著強度_測試基材其他.ClientID %>").val() + ")");
                }
                else
                    ary.push(item.parentNode.innerText);
            });
            return ary.join(",");
        }
        //---
        function Chk剝離接著強度_測試基材(bidx) { //Others:34
            $("#<%=txt剝離接著強度_測試基材其他.ClientID %>").hide();
            $.each($("#<%=chk剝離接著強度_測試基材.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt剝離接著強度_測試基材其他.ClientID %>").show();
                    return;
                }
            });
        }
        function GetChk剝離接著強度測試_測試基材Value() {
            var ary = [];
            $.each($("#<%=chk剝離接著強度_測試基材.ClientID %> input:checked"), function (i, item) {
                if (item.parentNode.innerText == "Others") {
                    ary.push(item.parentNode.innerText + "(" + $("#<%=txt剝離接著強度_測試基材其他.ClientID %>").val() + ")");
                }
                else
                    ary.push(item.parentNode.innerText);
            });
            return ary.join(",");
        }
        //-----
        function Chk接著測試_基材(bidx) { //Others:24
            $("#<%=txt接著測試_基材其他.ClientID %>").hide();
            $.each($("#<%=chk接著測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt接著測試_基材其他.ClientID %>").show();
                }
            });
        }
        function GetChk接著測試_測試基材Value() {
            var ary = [];
            $.each($("#<%=chk接著測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.parentNode.innerText == "Others") {
                    ary.push(item.parentNode.innerText + "(" + $("#<%=txt接著測試_基材其他.ClientID %>").val() + ")");
                }
                else
                    ary.push(item.parentNode.innerText);
            });
            return ary.join(",");
        }
        //----
        function Chk百格接著測試_基材(bidx) { //Others:24
            $("#<%=txt百格接著測試_基材其他.ClientID %>").hide();
            $.each($("#<%=chk百格接著測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txt百格接著測試_基材其他.ClientID %>").show();
                    return;
                }
            });
        }
        function GetChk百格接著測試_測試基材Value() {
            var ary = [];
            $.each($("#<%=chk百格接著測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.parentNode.innerText == "Others") {
                    ary.push(item.parentNode.innerText + "(" + $("#<%=txt百格接著測試_基材其他.ClientID %>").val() + ")");
                }
                else
                    ary.push(item.parentNode.innerText);
            });
            return ary.join(",");
        }
        //----
        function ChkIP測試_基材(bidx) {
            $("#<%=txtIP測試_基材其他.ClientID %>").hide();
            $.each($("#<%=chkIP測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.value == bidx) {
                    $("#<%=txtIP測試_基材其他.ClientID %>").show();
                    return;
                }
            });
        }
        function GetChkIP測試_基材Value() {
            var ary = [];
            $.each($("#<%=chkIP測試_基材.ClientID %> input:checked"), function (i, item) {
                if (item.parentNode.innerText == "Others") {
                    ary.push(item.parentNode.innerText + "(" + $("#<%=txtIP測試_基材其他.ClientID %>").val() + ")");
                }
                else
                    ary.push(item.parentNode.innerText);
            });
            return ary.join(",");
        }


        function wrongInput() {
        }
        function clearWrongInput() {
            //document.getElementById("entercolorDIV").className = "";
            //document.getElementById("wronginputDIV").style.display = "none";
        }
        var colorhex = "#000000";
        var color = "#000000";
        var colorObj = w3color(color);
        function mouseOverColor(hex) {
            document.getElementById("divpreview").style.visibility = "visible";
            document.getElementById("divpreview").style.backgroundColor = hex;
            $("#divpreview").text(hex);

            document.body.style.cursor = "pointer";
        }
        function mouseOutMap() {
            if (hh == 0) {
                document.getElementById("divpreview").style.visibility = "hidden";
            } else {
                hh = 0;
            }
            document.getElementById("divpreview").style.backgroundColor = colorObj.toHexString();
            document.body.style.cursor = "";
        }
        var hh = 0;
        function clickColor(hex, seltop, selleft, html5) {
            var c, cObj, colormap, areas, i, areacolor, cc;
            if (html5 && html5 == 5) {
                c = document.getElementById("html5colorpicker").value;
            } else {
                if (hex == 0) {
                    c = document.getElementById("entercolor").value;
                } else {
                    c = hex;
                }
            }
            cObj = w3color(c);
            colorhex = cObj.toHexString().toUpperCase();
            if (cObj.valid) {
                clearWrongInput();
            } else {
                wrongInput();
                return;
            }
            $("#MainContent_txt顏色").val(colorhex);
            document.getElementById("MainContent_txt顏色").style.backgroundColor = colorhex;

            hslLum_top();
        }

        function hslLum_top() {
            document.getElementById("lumtopcontainer").innerHTML = "";
            var i, a, match;
            //var color = document.getElementById("MainContent_txt顏色").innerHTML;
            var color = document.getElementById("MainContent_txt顏色").value;
            var hslObj = w3color(color);
            var h = hslObj.hue;
            var s = hslObj.sat;
            var l = hslObj.lightness;
            var arr = [];
            for (i = 0; i <= 20; i++) {
                arr.push(w3color("hsl(" + h + "," + s + "," + (i * 0.05) + ")"));
            }
            arr.reverse();
            a = "<h3 class='w3-center'></h3><table class='colorTable' style='width:100%;'>";
            match = 0;
            for (i = 0; i < arr.length; i++) {
                if (match == 0 && Math.round(l * 100) == Math.round(arr[i].lightness * 100)) {
                    a += "<tr><td></td><td></td><td></td></tr>";
                    a += "<tr>";
                    a += "<td style='text-align:right;'><b>" + Math.round(l * 100) + "%&nbsp;</b></td>";
                    a += "<td style='background-color:" + w3color(hslObj).toHexString() + "'><br><br></td>";
                    a += "<td>&nbsp;<b>" + w3color(hslObj).toHexString() + "</b></td>";
                    a += "</tr>";
                    a += "<tr><td></td><td></td><td></td></tr>";
                    match = 1;
                } else {
                    if (match == 0 && l > arr[i].lightness) {
                        a += "<tr><td></td><td></td><td></td></tr>";
                        a += "<tr>";
                        a += "<td style='text-align:right;'><b>" + Math.round(l * 100) + "%&nbsp;</b></td>";
                        a += "<td style='background-color:" + w3color(hslObj).toHexString() + "'></td>";
                        a += "<td>&nbsp;<b>" + w3color(hslObj).toHexString() + "</b></td>";
                        a += "</tr>";
                        a += "<tr><td></td><td></td><td></td></tr>";
                        match = 1;
                    }
                    a += "<tr>";
                    a += "<td style='width:40px;text-align:right;'>" + Math.round(arr[i].lightness * 100) + "%&nbsp;</td>";
                    a += "<td style='cursor:pointer;background-color:" + arr[i].toHexString() + "' onclick='clickColor(\"" + arr[i].toHexString() + "\")'></td>";
                    a += "<td style='width:80px;'>&nbsp;" + arr[i].toHexString() + "</td>";
                    a += "</tr>";
                }
            }
            a += "</table>";
            document.getElementById("lumtopcontainer").innerHTML = a;
        }

        function mouseOverColor2(hex) {
            document.getElementById("divpreview2").style.visibility = "visible";
            document.getElementById("divpreview2").style.backgroundColor = hex;
            $("#divpreview2").text(hex);

            document.body.style.cursor = "pointer";
        }
        function mouseOutMap2() {
            if (hh == 0) {
                document.getElementById("divpreview2").style.visibility = "hidden";
            } else {
                hh = 0;
            }
            document.getElementById("divpreview2").style.backgroundColor = colorObj.toHexString();
            document.body.style.cursor = "";
        }
        function clickColor2(hex, seltop, selleft, html5) {
            var c, cObj, colormap, areas, i, areacolor, cc;
            if (html5 && html5 == 5) {
                c = document.getElementById("html5colorpicker2").value;
            } else {
                if (hex == 0) {
                    c = document.getElementById("entercolor2").value;
                } else {
                    c = hex;
                }
            }
            cObj = w3color(c);
            colorhex = cObj.toHexString().toUpperCase();
            if (cObj.valid) {
                clearWrongInput();
            } else {
                wrongInput();
                return;
            }
            $("#MainContent_txt固化外觀Color").val(colorhex);
            document.getElementById("MainContent_txt固化外觀Color").style.backgroundColor = colorhex;

            hslLum_top2();
        }
        function hslLum_top2() {
            document.getElementById("lumtopcontainer2").innerHTML = "";
            var i, a, match;
            var color = document.getElementById("MainContent_txt固化外觀Color").value;
            var hslObj = w3color(color);
            var h = hslObj.hue;
            var s = hslObj.sat;
            var l = hslObj.lightness;
            var arr = [];
            for (i = 0; i <= 20; i++) {
                arr.push(w3color("hsl(" + h + "," + s + "," + (i * 0.05) + ")"));
            }
            arr.reverse();
            a = "<h3 class='w3-center'></h3><table class='colorTable' style='width:100%;'>";
            match = 0;
            for (i = 0; i < arr.length; i++) {
                if (match == 0 && Math.round(l * 100) == Math.round(arr[i].lightness * 100)) {
                    a += "<tr><td></td><td></td><td></td></tr>";
                    a += "<tr>";
                    a += "<td style='text-align:right;'><b>" + Math.round(l * 100) + "%&nbsp;</b></td>";
                    a += "<td style='background-color:" + w3color(hslObj).toHexString() + "'><br><br></td>";
                    a += "<td>&nbsp;<b>" + w3color(hslObj).toHexString() + "</b></td>";
                    a += "</tr>";
                    a += "<tr><td></td><td></td><td></td></tr>";
                    match = 1;
                } else {
                    if (match == 0 && l > arr[i].lightness) {
                        a += "<tr><td></td><td></td><td></td></tr>";
                        a += "<tr>";
                        a += "<td style='text-align:right;'><b>" + Math.round(l * 100) + "%&nbsp;</b></td>";
                        a += "<td style='background-color:" + w3color(hslObj).toHexString() + "'></td>";
                        a += "<td>&nbsp;<b>" + w3color(hslObj).toHexString() + "</b></td>";
                        a += "</tr>";
                        a += "<tr><td></td><td></td><td></td></tr>";
                        match = 1;
                    }
                    a += "<tr>";
                    a += "<td style='width:40px;text-align:right;'>" + Math.round(arr[i].lightness * 100) + "%&nbsp;</td>";
                    a += "<td style='cursor:pointer;background-color:" + arr[i].toHexString() + "' onclick='clickColor2(\"" + arr[i].toHexString() + "\")'></td>";
                    a += "<td style='width:80px;'>&nbsp;" + arr[i].toHexString() + "</td>";
                    a += "</tr>";
                }
            }
            a += "</table>";
            document.getElementById("lumtopcontainer2").innerHTML = a;
        }

        function OpenProdWin(val) {
            window = window.open('PRS_Prod_Picker.aspx?t=' + val
                , 'frame1'
                , 'top=200, left=300,width=800,height=500, toolbar=no, menubar=no, scrollbars=yes, resizable=no,location=no, status=no');

        }


        function OpenWin(val) {
            var RMData = "";
            if (val == 0) {
                var RMval = document.getElementById('MainContent_txt配方編號').value;
                if (RMval.length != 0) { RMData = "&RM=" + RMval; }
            }
            else if (val == 1) {
                var RMval = document.getElementById('MainContent_txt原料名稱').value;
                if (RMval.length != 0) { RMData = "&RM=" + RMval; }
            }
            window = window.open('PRS_Material_Picker.aspx?t=' + val + RMData
                , 'frame1'
                , 'top=200, left=300,width=800,height=500, toolbar=no, menubar=no, scrollbars=yes, resizable=no,location=no, status=no');
            RMData = "";
        }
        window.onbeforeunload = function () {
            var val = document.getElementById('MainContent_txt原料名稱').value
        }



        function TabChange(idx) {
            $("#<%= hidCurrentTab.ClientID %>").val(idx);
            $("#<%= hidCurrentPage.ClientID %>").val('0');
            //Session["DataInput_CurrentTab"] = idx;
            //Session["DataInput_CurrentPage"] = "0";
            //document.getElementById('<%= hidCurrentTab.ClientID %>').value = idx;
            //document.getElementById('<%= hidCurrentPage.ClientID %>').value = "0";
            //

            $("#<%=btTab.ClientID %>").trigger("click");
            //var sessionValue = '<%= Session["MyData"] %>';
           // SetSessionData($("#<%= hidCurrentTab.ClientID %>").val(), $("#<%= hidCurrentPage.ClientID %>").val());
            //saveSessionData($("#<%= hidCurrentTab.ClientID %>").val(), $("#<%= hidCurrentPage.ClientID %>").val());
            ReSetTab();
        }

        function ReSetTab() {
            var cidx = $("#<%= hidCurrentTab.ClientID %>").val();
            var pidx = $("#<%= hidCurrentPage.ClientID %>").val();
            //var cidx = '<%= Session["DataInput_CurrentTab"]??"0" %>';
            //var pidx = '<%= Session["DataInput_CurrentPage"]??"0" %>';

        <%--    var cidx = document.getElementById('<%= hidCurrentTab.ClientID %>').value;
            var pidx = document.getElementById('<%= hidCurrentPage.ClientID %>').value; --%>
            
            //cidx = 1;
            //pidx = 0;
            InitRWDTabAll();
            //$('#Tabs0 li').eq(cidx).addClass('active in');
            if (cidx == 0) {
                $('#Tabs0 li').eq(cidx).addClass('active in');
                $('#Tabs0_content').children().eq(0).addClass('active in');//default to show page
            }
            else {
                $('#Tabs0 li').eq(cidx).addClass('active in');
                $('#Tabs0_content').children().eq(1).addClass('active in');//default to show page
                //副子頁
                $('#Tabs01 li').eq(pidx).addClass('active in');
                $('#Tabs01_content').children().eq(pidx).addClass('active in');
            }
        }

        function PageChange(idx) {
            $("#<%= hidCurrentPage.ClientID %>").val(idx);
            //alert("page=" + idx);
          
            //Session["DataInput_CurrentPage"] = idx;
            //document.getElementById('<%= hidCurrentPage.ClientID %>').value = idx;
            //SetSessionData($("#<%= hidCurrentTab.ClientID %>").val(), $("#<%= hidCurrentPage.ClientID %>").val());
            //saveSessionData($("#<%= hidCurrentTab.ClientID %>").val(), $("#<%= hidCurrentPage.ClientID %>").val());

            ReSetSubPage();
        }

       function ReSetSubPage() {
            var cidx = $("#<%= hidCurrentTab.ClientID %>").val();
            var pidx = $("#<%= hidCurrentPage.ClientID %>").val();
            InitRWDTab();
            if (cidx == "0") {
                $('#Tabs li').eq(cidx).addClass('active in');
                $('#Tabs_content').children().eq(pidx).addClass('active in');
            }
            else {
                $('#Tabs01 li').eq(cidx).addClass('active in');
                $('#Tabs01_content').children().eq(pidx).addClass('active in');
                $("#<%=btPage.ClientID %>").trigger("click");
            }
           //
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
            <li><a href="PRS_DataInput_Search.aspx?k=1" style="color: cyan">Previous page</a>​</li>
        </ol>
    </div>
    <div class="content">
        <h1 class="main-title"><span style="color: white">Add New / Edit Products Experimental Data
        </span></h1>
        <asp:UpdatePanel ID="UpdatePanel4" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="edit-form">
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            Experiment No.：
                        </div>
                        <div class="td">
                            <asp:TextBox runat="server" ID="txt實驗編號" CssClass="form-control" MaxLength="20" />
                        </div>
                        <div class="td hd">
                            Experiment Date：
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

                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            Temperature：
                        </div>
                        <div class="td">
                            <ul class="inline-block">
                                <li>
                                    <asp:TextBox runat="server" ID="txt溫度" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
                                </li>
                                <li>℃ 
                                </li>
                            </ul>
                        </div>
                        <div class="td hd">
                            Humidity：
                        </div>
                        <div class="td">
                            <ul class="inline-block">
                                <li>
                                    <asp:TextBox runat="server" ID="txt濕度" CssClass="form-control chknum" placeholder="##" MaxLength="2" />
                                </li>
                                <li>RH
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            Primary Class：
                        </div>
                        <div class="td">
                            <asp:DropDownList runat="server" ID="ddl主類別" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true" />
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
                            Applications：
                        </div>
                        <div class="td">
                            <asp:CheckBoxList runat="server" ID="chk應用目的" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal"></asp:CheckBoxList>
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            Product No.：
                        </div>
                        <div class="td">
                            <ul class="inline-block">
                                <li>
                                    <asp:TextBox runat="server" ID="txt產品編號" CssClass="form-control" Style="width: 300px" />
                                </li>
                                <li>
                                    <a href="javascript:;" class="btn btn-primary-line" id="btnGlobalSearch" style="width: 80px;" onclick="OpenProdWin(0);"><i class="icon-Search"></i>Search</a>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="tb-single-rwd">
                        <div class="td hd">
                            Formula No.：
                        </div>
                        <div class="td">
                            <ul class="inline-block">
                                <li>
                                    <asp:TextBox runat="server" ID="txt配方編號" CssClass="form-control" MaxLength="30" Width="300px" Style="font-weight: bolder;" />
                                </li>
                                <li>
                                    <%--                                    <a class="btn btn-primary-line wid_100px" onclick="div配方編號Add();" id="btn配方編號Newadd">NewAdd</a>
                                    <input type="button" runat="server" id="配方編號新增後關閉" style="display: none" onserverclick="配方編號新增後關閉_Trigger" />--%>
                                    <%-- <a href="javascript:;" class="btn btn-primary-line" id="btnGlobalMaterialSearch" style="width: 80px" onclick="OpenWin(0);"><i class="icon-Search"></i>Search</a>--%>
                                </li>
                            </ul>
                        </div>
                        <div class="td hd">
                        </div>
                        <div class="td">
                        </div>
                    </div>
                    <%-- 資料彙集區 --%>
                    <%--<asp:UpdatePanel ID="UpdatePanel18" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <div class="tb-single-rwd">
                                <div class="td hd">
                                    <asp:HiddenField ID="hidtxt配方編號_配方編號" runat="server" />
                                    <asp:HiddenField ID="hid配方編號_idx" runat="server" />
                                </div>
                                <div class="td">
                                    <div class="table-responsive rim has-foot">
                                        <table class="table table-bordered table-striped tb-multi" id="配方編號頁">
                                            <thead>
                                                <tr>
                                                    <th align="center" width="8%">Formula No.</th>

                                                    <th align="center" width="5%">Functions</th>
                                                </tr>
                                            </thead>
                                            <asp:Repeater ID="Repeater配方編號" runat="server" OnItemDataBound="配方編號_ItemDataBound">
                                                <ItemTemplate>
                                                    <tbody>
                                                        <tr>
                                                            <td align="center">
                                                                <asp:TextBox ID="配方編號_配方編號" runat="server" Text='<%# Eval("配方編號") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                            </td>
                                                            <td align="center">
                                                                <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="配方編號修改刪除" />
                                                                <asp:Button ID="judbtnedit" runat="server" Text="Link" CssClass="btn btn-primary-line" CommandName="link" CommandArgument='<%# Container.ItemIndex %>' OnCommand="配方編號修改刪除" />
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </table>
                                    </div>
                                </div>
                                <div class="td hd"></div>
                                <div class="td"></div>
                            </div>
                        </ContentTemplate>
                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="配方編號新增後關閉" />
                        </Triggers>
                    </asp:UpdatePanel>--%>
                </div>
                <ul class="nav nav-tabs mb10 nav-justified" id="Tabs0">
                    <li class="active"><a href="#tab00" data-toggle="tab" onclick="TabChange(0)"><span id="s01" style="font-weight: bolder; font-size: larger" title="RD Process">RD Process</span></a></li>
                    <li><a href="#tab01" data-toggle="tab" onclick="TabChange(1)"><span id="s02" style="font-weight: bolder; font-size: larger" title="RD Test Results">RD Test Results</span></a></li>
                </ul>
                <div class="tab-content" id="Tabs0_content">
                    <div id="tab00" class="tab-pane fade active in">
                        <%-- 原料新增 --%>
                        <div class="edit-form">
                            <h2 class="table-tit"><span>Making Procedures​</span></h2>
                            <ul class="nav nav-tabs nav-justified mb10" id="Tabs">
                                <li><a href="#tab0" data-toggle="tab" onclick="PageChange(0)"><span id="s001">RM No.</span></a></li>
                                <li><a href="#tab1" data-toggle="tab" onclick="PageChange(1)"><span id="s002">Mixing</span></a></li>
                                <li><a href="#tab2" data-toggle="tab" onclick="PageChange(2)"><span id="s003">Heating</span></a></li>
                                <li><a href="#tab3" data-toggle="tab" onclick="PageChange(3)"><span id="s004">Cooling</span></a></li>
                                <li><a href="#tab4" data-toggle="tab" onclick="PageChange(4)"><span id="s005">Filter</span></a></li>
                                <li><a href="#tab5" data-toggle="tab" onclick="PageChange(5)"><span id="s006">Products Mixing</span></a></li>
                            </ul>
                            <div class="tab-content" id="Tabs_content">
                                <div id="tab0" class="tab-pane fade active in">
                                    <div id="Area原料" class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line" onclick="div原料Add();">NewAdd</a>
                                                <input type="button" runat="server" id="原料新增後關閉" style="display: none" onserverclick="原料新增後關閉_Trigger" />
                                                <asp:HiddenField ID="hid_txt實驗區_原料名稱" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_比例" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_倍數" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_秤重量" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_秤重量單位" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_批號" runat="server" />
                                                <asp:HiddenField ID="hid_txt實驗區_內容資料" runat="server" />

                                                <asp:HiddenField ID="hid_實驗區editidx" runat="server" />
                                                RM No.：
                                            </div>
                                            <div class="td">
                                                <%--   <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:DropDownList runat="server" ID="ddl原料" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl主類別_SelectedIndexChanged" AutoPostBack="true"></asp:DropDownList>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>--%>
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt原料名稱" CssClass="form-control" Style="width: 300px" />
                                                    </li>
                                                    <li>
                                                        <a href="javascript:;" class="btn btn-primary-line" id="btnSearch" style="width: 80px" onclick="OpenWin(1);"><i class="icon-Search"></i>Search</a>

                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Lot No.：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt批號" CssClass="form-control" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Ratio：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt比例" CssClass="form-control chknum chkper" placeholder="###.###" MaxLength="7" />
                                            </div>
                                            <div class="td hd">
                                                Times：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt倍數" CssClass="form-control chknum chkper" placeholder="#,###.##" MaxLength="8" />
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Weight：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt秤重" CssClass="form-control chknum" MaxLength="13" Enabled="false" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl秤重" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="g">g</asp:ListItem>
                                                            <asp:ListItem Value="Kg">Kg</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <%-- 混合新增 --%>
                                <div id="tab1" class="tab-pane fade">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line" onclick="div混合Add();">NewAdd</a>
                                                <input type="button" runat="server" id="混合新增後關閉" style="display: none" onserverclick="混合新增後關閉_Trigger" />
                                                Mix Method：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl混合類型" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl混和類型下拉判斷();">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                    <asp:ListItem Value="1">Hand mix</asp:ListItem>
                                                    <asp:ListItem Value="2">Drill mix</asp:ListItem>
                                                    <asp:ListItem Value="3">High Speed mix</asp:ListItem>
                                                    <asp:ListItem Value="4">PD mix</asp:ListItem>
                                                    <asp:ListItem Value="5">Mill</asp:ListItem>

                                                    <asp:ListItem Value="6">Ribon mix</asp:ListItem>
                                                    <asp:ListItem Value="7">Kneader</asp:ListItem>
                                                    <asp:ListItem Value="8">Motor mix</asp:ListItem>
                                                    <asp:ListItem Value="9">Ultrasonic</asp:ListItem>
                                                    <asp:ListItem Value="10">Rotary</asp:ListItem>
                                                    <asp:ListItem Value="11">Vac mix</asp:ListItem>
                                                    <asp:ListItem Value="12">Vac</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                        </div>
                                        <div id="Area手攪拌混合" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mix：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtMix" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>min 
                                                        </li>
                                                        <li>
                                                            <asp:CheckBox ID="itemchk" runat="server" Text='BagMix' CssClass="checkbox" Style="text-align: center;" onclick="itemchkChange()"></asp:CheckBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area混合機D" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Drill：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機D" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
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

                                        <div id="Area混合機H" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    H.S.：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機H_HS" CssClass="form-control chknum" placeholder="#,###" MaxLength="4" />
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
                                                            <asp:TextBox runat="server" ID="txt混合機H_Time" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機H" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area混合機PD" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    P：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機PD_P" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                                                <asp:TextBox runat="server" ID="txt混合機PD_D" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                                            <asp:TextBox runat="server" ID="txt混合機PD_加熱溫度" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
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
                                                            <asp:TextBox runat="server" ID="txt混合機PD_加熱時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機PD_加熱時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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

                                        <div id="Area混練機M" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mill：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機M" CssClass="form-control chknum" placeholder="##" MaxLength="2" />
                                                        </li>
                                                        <li>times 
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area混練機R" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Ribon：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機R_Ribon" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混練機R_Ribon" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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

                                        <div id="Area混練機K" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Kneader：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混練機K_Kneader" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混練機K_Kneader" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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

                                        <div id="Area混合機MT" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Motor：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機MT" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                                            <asp:TextBox runat="server" ID="txt混合機MT_Time" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機MT_Time" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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

                                        <div id="Area混合機U" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Tune：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機U_Tune" CssClass="form-control chknum" placeholder="##,###" MaxLength="6" />
                                                        </li>
                                                        <li>KHz
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機U_Time" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機U_Time" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="sec">sec</asp:ListItem>
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Temperature：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機U_Temp" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>(℃)
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area混合機RT" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Speed：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機RT_Speed" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                                            <asp:TextBox runat="server" ID="txt混合機RT_Time" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合機RT" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="sec">sec</asp:ListItem>
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Temperature：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合機RT_Temp" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>(℃)
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div id="Area真空攪拌混合" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Vac Mix：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合_Time" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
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
                                                            <asp:TextBox runat="server" ID="txt真空攪拌混合_次數" CssClass="form-control chknum" placeholder="##" MaxLength="2" />
                                                        </li>
                                                        <li>times
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div id="Area抽真空" style="display: none">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Vac：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抽真空Vac" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl抽真空Vac" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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
                                                <a class="btn btn-primary-line" onclick="div加熱Add();">NewAdd</a>
                                                <input type="button" runat="server" id="加熱新增後關閉" style="display: none" onserverclick="加熱新增後關閉_Trigger" />
                                                Heat source：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl加熱類型" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="Oven">Oven</asp:ListItem>
                                                    <asp:ListItem Value="Heat Plate">Heat Plate</asp:ListItem>
                                                    <asp:ListItem Value="Heat Pot">Heat Pot</asp:ListItem>
                                                    <asp:ListItem Value="Heat Rod">Heat Rod</asp:ListItem>
                                                    <asp:ListItem Value="Oil Bath">Oil Bath</asp:ListItem>
                                                    <asp:ListItem Value="Water Bath">Water Bath</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                Heat Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加熱溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃ 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Heat Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加熱時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl加熱時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Heat with N2(w N2)：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl加熱N2" AppendDataBoundItems="true" CssClass="selectpicker" ToolTip="加熱時有無充氮氣">
                                                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                    <asp:ListItem Value="No">No</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                Heat with Vac(w Vac)：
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
                                                <a class="btn btn-primary-line wid_100px" onclick="div冷卻Add();">NewAdd</a>
                                                <input type="button" runat="server" id="冷卻新增後關閉" style="display: none" onserverclick="冷卻新增後關閉_Trigger" />
                                                Cool type：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl冷卻類型" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="RT">RT</asp:ListItem>
                                                    <asp:ListItem Value="Fan">Fan</asp:ListItem>
                                                    <asp:ListItem Value="Water">Water</asp:ListItem>
                                                    <asp:ListItem Value="Cool Water">Cool Water</asp:ListItem>
                                                    <asp:ListItem Value="Coold Room">Coold Room</asp:ListItem>
                                                    <asp:ListItem Value="Freezer">Freezer</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">
                                                Cool Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt冷卻溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃ 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Cool Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt冷卻時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl冷卻時間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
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
                                                <a class="btn btn-primary-line" onclick="div過濾Add();">NewAdd</a> </li>
                                                        <input type="button" runat="server" id="過濾新增後關閉" style="display: none" onserverclick="過濾新增後關閉_Trigger" />
                                                Filter mesh：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl濾網目數" AppendDataBoundItems="true" CssClass="selectpicker" data-width="90" onchange="濾網目數下拉判斷();">
                                                            <asp:ListItem Value="40">40</asp:ListItem>
                                                            <asp:ListItem Value="100">100</asp:ListItem>
                                                            <asp:ListItem Value="其他">Other</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt濾網目數" CssClass="form-control chknum" placeholder="###" MaxLength="3" Style="display: none" />
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                with Vac：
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
                                <%-- 產品混合 --%>
                                <div id="tab5" class="tab-pane fade">
                                    <div id="Area產品混合" class="edit-form">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                <a class="btn btn-primary-line wid_100px" onclick="div產品混合Add();">NewAdd</a>
                                                <input type="button" runat="server" id="Button1" style="display: none" onserverclick="原料新增後關閉_Trigger" />
                                                <strong>Product</strong>：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt產品混合_原料" CssClass="form-control" Style="width: 300px" />
                                                    </li>
                                                    <li>
                                                        <a href="javascript:;" class="btn btn-primary-line" id="btnProdSearch" style="width: 80px" onclick="OpenProdWin(1);"><i class="icon-Search"></i>Search</a>
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Formula No.：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt產品混合_批號" CssClass="form-control" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Ratio：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt產品混合_比例" CssClass="form-control chknum chkprod" placeholder="###.###" MaxLength="7" />
                                            </div>
                                            <div class="td hd">
                                                Times：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt產品混合_倍數" CssClass="form-control chknum chkprod" placeholder="#,###.##" MaxLength="8" />
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Weight：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt產品混合_秤重" CssClass="form-control chknum chkprod" MaxLength="13" Enabled="false" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl產品混合_秤重" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="g">g</asp:ListItem>
                                                            <asp:ListItem Value="Kg">Kg</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <%-- Procedures of Experiment 顯示區域 --%>
                            <h2 class="table-tit"><span>Procedures of Experiment​</span></h2>
                            <asp:UpdatePanel ID="UpdatePanel3" runat="server" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="table-responsive rim has-foot">
                                        <table class="table table-bordered table-striped tb-multi" id="實驗區頁">
                                            <thead>
                                                <tr>
                                                    <th align="center" width="5%">Pre-heat</th>
                                                    <th align="center" width="5%">Procedure</th>
                                                    <th align="center" width="25%">RM No.</th>
                                                    <th align="center" width="5%">Ratio</th>
                                                    <th align="center" width="5%">Times</th>
                                                    <th align="center" width="5%">Weight</th>
                                                    <th align="center" width="1%"></th>
                                                    <th align="center" width="5%">Lot No.</th>
                                                    <th align="center" width="30%">Experiment Parameter</th>
                                                    <th align="center" width="20%">Action</th>
                                                </tr>
                                            </thead>
                                            <asp:Repeater ID="實驗區列表" runat="server" OnItemDataBound="實驗區_ItemDataBound">
                                                <ItemTemplate>
                                                    <tbody>
                                                        <tr>
                                                            <td>
                                                                <asp:CheckBox ID="itemchk" runat="server" Text=' ' CssClass="checkbox" Style="text-align: center; margin-top: -20px" onclick="checkitemForTable();" data_name="itemchk"></asp:CheckBox>
                                                                <asp:HiddenField runat="server" ID="hidHWB" Value='' />
                                                                <asp:HiddenField runat="server" ID="hid秤重量單位" Value='<%# Eval("單位") %>' />
                                                            </td>
                                                            <td align="center"><%# Container.ItemIndex + 1 %></td>
                                                            <td align="center" tooltip="112">
                                                                <%--<%# Eval("原料名稱")%>--%>
                                                                <%-- <asp:Label ID="Label2" runat="server" toolTip='<%# Eval("原料名稱") %>'></asp:Label>--%>
                                                                <asp:Label ID="實驗區_原料名稱" runat="server" Text='<%# Eval("原料名稱") %>' ToolTip='<%# Eval("材料資訊") %>'></asp:Label>
                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_比例" runat="server" Text='<%# Eval("比例") %>' Width="50" CssClass="rulea"></asp:Label>

                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_倍數" runat="server" Text='<%# Eval("倍數") %>' Width="50" CssClass="rulea"></asp:Label>

                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_秤重量" runat="server" Text='<%# Eval("秤重量") %>' Width="50" CssClass="rulea"></asp:Label>

                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("單位") %>' CssClass="rulea"></asp:Label>
                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_批號" runat="server" Text='<%# Eval("批號") %>' Width="50" CssClass="rulea"></asp:Label>

                                                            </td>
                                                            <td align="center">
                                                                <asp:Label ID="實驗區_內容資料" runat="server" Text='<%# Eval("內容資料") %>'></asp:Label></td>
                                                            <td align="center">
                                                                <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" Style="width: 65px" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                                <asp:Button ID="judbtnUp" runat="server" Text="▲" CssClass="btn btn-primary" CommandName="MoveUp" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                                <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" Style="width: 65px" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                                <asp:Button ID="judbtnDown" runat="server" Text="▼" CssClass="btn btn-primary" CommandName="MoveDown" CommandArgument='<%# Container.ItemIndex %>' OnCommand="實驗區修改刪除" />
                                                            </td>
                                                        </tr>
                                                    </tbody>
                                                </ItemTemplate>
                                            </asp:Repeater>
                                        </table>

                                        <table class="table table-striped tb-multi">
                                            <thead>
                                                <tr style="height: 0px">
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="23%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="5%"></th>
                                                    <th align="center" width="40%"></th>
                                                    <th align="center" width="10%"></th>
                                                </tr>
                                            </thead>
                                            <asp:Repeater ID="加總列表" runat="server">
                                                <ItemTemplate>
                                                    <tbody>
                                                        <tr>
                                                            <td></td>
                                                            <td></td>
                                                            <td>
                                                                <asp:Label ID="txtTotal" runat="server" Text="TOTAL"></asp:Label>
                                                            </td>
                                                            <td>
                                                                <asp:Label ID="比例總和" runat="server" Text='<%# Eval("比例") %>' Width="50"></asp:Label>
                                                            </td>
                                                            <td></td>
                                                            <td>
                                                                <asp:Label ID="秤重量總和" runat="server" Text='<%# Eval("秤重量") %>' Width="50"></asp:Label></td>
                                                            <td>g</td>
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

                    <%-- 測試項目結果 --%>
                    <div id="tab01" class="tab-pane fade">
                        <%-- 原料新增 --%>
                        <div class="edit-form">
                            <h2 class="table-tit"><span>Test Results​</span></h2>
                            <ul class="nav nav-tabs mb10 nav-justified" id="Tabs01">
                                <li class="active"><a href="#tab010" data-toggle="tab" onclick="PageChange(0)"><span id="s010" style="font-weight: bolder; font-size: larger" title="Physical properties (物化特性)">Physical</span></a></li>
                                <li><a href="#tab011" data-toggle="tab" onclick="PageChange(1)"><span id="s011" style="font-weight: bolder; font-size: larger;" title="Cured porperties (固化特性)">Cured</span></a></li>
                                <li><a href="#tab012" data-toggle="tab" onclick="PageChange(2)"><span id="s012" style="font-weight: bolder; font-size: larger" title="Mechanical properties (機械特性)">Mechanical</span></a></li>
                                <li><a href="#tab013" data-toggle="tab" onclick="PageChange(3)"><span id="s013" style="font-weight: bolder; font-size: larger" title="Electronic properties (電器特性)">Electronic</span></a></li>
                                <li><a href="#tab014" data-toggle="tab" onclick="PageChange(4)"><span id="s014" style="font-weight: bolder; font-size: larger" title="Thermal properties (熱性質)">Thermal</span></a></li>
                                <li><a href="#tab015" data-toggle="tab" onclick="PageChange(5)"><span id="s015" style="font-weight: bolder; font-size: larger" title="Durability check (環測性質)">Durability</span></a></li>
                                <li><a href="#tab016" data-toggle="tab" onclick="PageChange(6)"><span id="s016" style="font-weight: bolder; font-size: larger" title="Analysis (分析檢測)">Analysis</span></a></li>
                                <li><a href="#tab017" data-toggle="tab" onclick="PageChange(7)"><span id="s017" style="font-weight: bolder; font-size: larger" title="UL(UL檢測)">UL</span></a></li>
                                <li><a href="#tab018" data-toggle="tab" onclick="PageChange(8)"><span id="s018" style="font-weight: bolder; font-size: larger" title="Comment">Comment</span></a></li>
                            </ul>
                            <div class="tab-content" id="Tabs01_content">
                                <%-- tab010_Pysical  --%>
                                <div id="tab010" class="tab-pane fade active in">
                                    <div class="edit-form">
                                        <div class="tb-single-rwd" id="Area溫度RT" runat="server">
                                            <div class="td hd">
                                                Temperature：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt溫度RT" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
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
                                                Humidity：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt濕度RH" CssClass="form-control chknum" placeholder="##" MaxLength="2" />
                                                    </li>
                                                    <li>RH
                                                    </li>
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td"></div>
                                        </div>

                                        <div class="tb-single-rwd" id="Area外觀Appearance" runat="server">
                                            <div class="td hd">
                                                Appearance：
                                            </div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddl外觀" AppendDataBoundItems="true" CssClass="selectpicker">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                    <asp:ListItem Value="Liquid">Liquid</asp:ListItem>
                                                    <asp:ListItem Value="Flowable paste">Flowable paste</asp:ListItem>
                                                    <asp:ListItem Value="Thixotropic paste">Thixotropic paste</asp:ListItem>
                                                    <asp:ListItem Value="Semi-Thixotropic paste">Semi-Thixotropic paste</asp:ListItem>
                                                    <asp:ListItem Value="Solid">Solid</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>

                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Uncured Clarity：
                                            </div>
                                            <div class="td">
                                                <asp:CheckBoxList runat="server" ID="chkUncured外觀Clarity" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="3" onChange="Chk固化外觀Color('10');">
                                                    <asp:ListItem Value="Clear">Clear</asp:ListItem>
                                                    <asp:ListItem Value="Haze">Haze</asp:ListItem>
                                                    <asp:ListItem Value="Cloudy">Cloudy</asp:ListItem>
                                                </asp:CheckBoxList>
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd" id="Area顏色Color" runat="server">
                                            <div class="td hd">
                                                Uncured Color：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt顏色" CssClass="form-control" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd"></div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <div>
                                                            <img style="margin-right: 2px;" src="data:image/webp;base64,UklGRs4GAABXRUJQVlA4TMEGAAAv6YAxEP/DGpIkSzlMTXtQTXF/J7GPk3DQSJKg1Gja94Qm0MTYABnjEJIkQcqWOJE5pnf6d2qRl+j5P4IDsAuEMWAWlAGhMP7hNwuFohAGoxAKUyiETkEUDBVQjkCLCnIMOAsczsCxQA0CiioWOI4/MvCwYBSFQBm/f/7ePApjoRA4RiAMAoMj/E4YheALExAB4xAIgyPY8aGKYgpCieHVfngTPH76+jLQtm3blGRF2b62bdu2bdvmz6855qqMiNdoc0X0n2CSZjHwlsWSe24mrktm4rp4Jq43Z+J6YyauB2fien4m69tzNVaNVWPVWDVWjVVbV1EqSkWpKBWlolTUmgohQogQIoQIIUKIEOutmbmk0cWN3mz0RqMHGz3faOPYnp6xe2rG7rEZu3dn7N6ZsduW2F2Y2P2drI9qrBqrxqqxaqwaq8aqrYcoFaWiVJSKUlEqSkWthRAihAghQogQIoQIIUKstho91eixRu82eqfRtkYXNvq70YavXZbYPZ7Y/T9jdzyx+2bG7oPE7rwZu4sSu0uTVVWNVWPVWDVWjVVj1Vg1Vm0VRakoFaWiVJSKUlEqSkWtoBAihAghQogQIoQIIUKIEKurJI83+r/R8UbfNPqg0XmNLmp0aaONWrs8sXtlxu6hxG77jN2xGbtzE7uzZ+z+nLE7nNjdkKyGaqwaq8aqsWqsGqvGqrFqrNryRakoFaWiVJSKUlEqSkWpqKULIUKIECKECCFCiBAihAghQixPjV5p9FCj7Y2ONTq30dmN/mx0uNENjTZY7YoZu5dn7F5P7K5P7I4kdkdn7M6csTtrxu7XGbvfZuwOzixDNVaNVWPVWDVWjVVj1Vg1Vo1V22pRKkpFqSgVpaJUlIpSUSpKRW2xECKECCFCiBAihAghQogQIoQIsRzNzMuNXm90faMjjY42OrPRWY1+bfRbo4ONNkbtwxm7E4ndjhm762bsbpqx2ztjd9qM3VeJ3eczdp/N2O1L7G6cOXnVWDVWjVVj1Vg1Vo1VY9VYNVaNVTs5USpKRakoFaWiVJSKUlEqSkWpqL5cIoQIIUKIECKECCFCiBAihAghQvTU6ESjHY2ua3RTo72NTmv0VaPPG33WaF+jGxttaNonid0PM3ZXzthdO2N384zd/Yndnhm7U2fsvp6xez+x2z1j98CM3TWJU41VY9VYNVaNVWPVWDVWjVVj1Vg1Vo1EqSgVpaJUlIpSUSpKRakoFaWiVBQIIUKIECKECCFCiBAihAghQogQIoQI4ZXkh0ZXNrq20c2N7m+0p9Gpjb5u9H6j3Y0eaHRNo81IW8Tu/Bm7bxO7qxK7uxK7+xK7hxO7R2bsHp2xe2/G7u3E7t7E7tak8SSsGqvGqrFqrBqrxqqxaqwaq8aqsWpWjPMpFaWiVJSKUlEqSkWpKBWlolQUCiBCiBAihAghQogQIoQIIUKIECKECOGV5PxG3za6qtFdje5r9HCjRxo92ui9Rm83urfRrY0W2cy0xO6CGbtzErs7E7u7Z+xeS+xeTeyeSOyenLF7K7H7J7G7JfHvxqqxaqwaq8aqsWqsGqvGqrFqrJpVGypKRakoFaWiVJSKUlEqSkWpKNXJJkKIECKECCFCiBAihAghQogQIsRWKMkFjc5pdGejuxu91ujVRk80erLRW43+aXRLo0U2RS2x+2vG7ozE7r8ZuxcTu5cSux9n7J5J7F5I7P5N7G6bWdKTsGqsGqvGqrFqrBqrxqqxaqwaa2tTUSpKRakoFaWiVJSKUlEqSrX1iRAihAghQogQIoQIIUKIECLEcpTkr0ZnNPqv0YuNXmr0Y6NnGr3Q6N9GtzVaZHPVErufErvTE7udid0pid33M3Yfzdg9m9jdM2N3deK/zFg1Vo1VY9VYNVaNVWPVWDXWslNRKkpFqSgVpaJUlIpSUapVSIQQIUQIEUKEECFECBFChFgVJfmp0emNdjY6pdH3jT5q9Gyjexpd3WiRTVpL7H5O7L5M7L5L7L5I7D5O7HYldvsTuztmVvhJWDVWjVVj1Vg1Vo1VY9VYq5eKUlEqSkWpKBWlolSUajUTIUQIEUKEECFECBFChFhdJfm50ZeNvmv0RaOPG+1qtL/RNFpks9cSuz8Su19m7D5N7H5P7A7M2B2asbt9xn/VY9VYNVaNVWPVWDVWjbUOqSgVpaJUlIpSUSpKtS6JECKECCFCiBAihAixTkryR6NfGn3a6PdGBxodanR7o0U2jS2xWyR2SewWid0isUtil2TNn4RVY9VYNVaNVWPVWOsZyiGUikI5hEI5ZH0TOcQlQogQIoe4lq4AAA=="
                                                                usemap="#colormap" alt="colormap" data-pagespeed-url-hash="2676211738">
                                                            <map id="colormap" name="colormap" onmouseout="mouseOutMap()">
                                                                <area style="cursor: pointer" shape="poly" coords="63,0,72,4,72,15,63,19,54,15,54,4" onclick="clickColor('#003366',-200,54)" onmouseover="mouseOverColor('#003366')" alt="#003366">
                                                                <area style="cursor: pointer" shape="poly" coords="81,0,90,4,90,15,81,19,72,15,72,4" onclick="clickColor('#336699',-200,72)" onmouseover="mouseOverColor('#336699')" alt="#336699">
                                                                <area style="cursor: pointer" shape="poly" coords="99,0,108,4,108,15,99,19,90,15,90,4" onclick="clickColor('#3366CC',-200,90)" onmouseover="mouseOverColor('#3366CC')" alt="#3366CC">
                                                                <area style="cursor: pointer" shape="poly" coords="117,0,126,4,126,15,117,19,108,15,108,4" onclick="clickColor('#003399',-200,108)" onmouseover="mouseOverColor('#003399')" alt="#003399">
                                                                <area style="cursor: pointer" shape="poly" coords="135,0,144,4,144,15,135,19,126,15,126,4" onclick="clickColor('#000099',-200,126)" onmouseover="mouseOverColor('#000099')" alt="#000099">
                                                                <area style="cursor: pointer" shape="poly" coords="153,0,162,4,162,15,153,19,144,15,144,4" onclick="clickColor('#0000CC',-200,144)" onmouseover="mouseOverColor('#0000CC')" alt="#0000CC">
                                                                <area style="cursor: pointer" shape="poly" coords="171,0,180,4,180,15,171,19,162,15,162,4" onclick="clickColor('#000066',-200,162)" onmouseover="mouseOverColor('#000066')" alt="#000066">
                                                                <area style="cursor: pointer" shape="poly" coords="54,15,63,19,63,30,54,34,45,30,45,19" onclick="clickColor('#006666',-185,45)" onmouseover="mouseOverColor('#006666')" alt="#006666">
                                                                <area style="cursor: pointer" shape="poly" coords="72,15,81,19,81,30,72,34,63,30,63,19" onclick="clickColor('#006699',-185,63)" onmouseover="mouseOverColor('#006699')" alt="#006699">
                                                                <area style="cursor: pointer" shape="poly" coords="90,15,99,19,99,30,90,34,81,30,81,19" onclick="clickColor('#0099CC',-185,81)" onmouseover="mouseOverColor('#0099CC')" alt="#0099CC">
                                                                <area style="cursor: pointer" shape="poly" coords="108,15,117,19,117,30,108,34,99,30,99,19" onclick="clickColor('#0066CC',-185,99)" onmouseover="mouseOverColor('#0066CC')" alt="#0066CC">
                                                                <area style="cursor: pointer" shape="poly" coords="126,15,135,19,135,30,126,34,117,30,117,19" onclick="clickColor('#0033CC',-185,117)" onmouseover="mouseOverColor('#0033CC')" alt="#0033CC">
                                                                <area style="cursor: pointer" shape="poly" coords="144,15,153,19,153,30,144,34,135,30,135,19" onclick="clickColor('#0000FF',-185,135)" onmouseover="mouseOverColor('#0000FF')" alt="#0000FF">
                                                                <area style="cursor: pointer" shape="poly" coords="162,15,171,19,171,30,162,34,153,30,153,19" onclick="clickColor('#3333FF',-185,153)" onmouseover="mouseOverColor('#3333FF')" alt="#3333FF">
                                                                <area style="cursor: pointer" shape="poly" coords="180,15,189,19,189,30,180,34,171,30,171,19" onclick="clickColor('#333399',-185,171)" onmouseover="mouseOverColor('#333399')" alt="#333399">
                                                                <area style="cursor: pointer" shape="poly" coords="45,30,54,34,54,45,45,49,36,45,36,34" onclick="clickColor('#669999',-170,36)" onmouseover="mouseOverColor('#669999')" alt="#669999">
                                                                <area style="cursor: pointer" shape="poly" coords="63,30,72,34,72,45,63,49,54,45,54,34" onclick="clickColor('#009999',-170,54)" onmouseover="mouseOverColor('#009999')" alt="#009999">
                                                                <area style="cursor: pointer" shape="poly" coords="81,30,90,34,90,45,81,49,72,45,72,34" onclick="clickColor('#33CCCC',-170,72)" onmouseover="mouseOverColor('#33CCCC')" alt="#33CCCC">
                                                                <area style="cursor: pointer" shape="poly" coords="99,30,108,34,108,45,99,49,90,45,90,34" onclick="clickColor('#00CCFF',-170,90)" onmouseover="mouseOverColor('#00CCFF')" alt="#00CCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="117,30,126,34,126,45,117,49,108,45,108,34" onclick="clickColor('#0099FF',-170,108)" onmouseover="mouseOverColor('#0099FF')" alt="#0099FF">
                                                                <area style="cursor: pointer" shape="poly" coords="135,30,144,34,144,45,135,49,126,45,126,34" onclick="clickColor('#0066FF',-170,126)" onmouseover="mouseOverColor('#0066FF')" alt="#0066FF">
                                                                <area style="cursor: pointer" shape="poly" coords="153,30,162,34,162,45,153,49,144,45,144,34" onclick="clickColor('#3366FF',-170,144)" onmouseover="mouseOverColor('#3366FF')" alt="#3366FF">
                                                                <area style="cursor: pointer" shape="poly" coords="171,30,180,34,180,45,171,49,162,45,162,34" onclick="clickColor('#3333CC',-170,162)" onmouseover="mouseOverColor('#3333CC')" alt="#3333CC">
                                                                <area style="cursor: pointer" shape="poly" coords="189,30,198,34,198,45,189,49,180,45,180,34" onclick="clickColor('#666699',-170,180)" onmouseover="mouseOverColor('#666699')" alt="#666699">
                                                                <area style="cursor: pointer" shape="poly" coords="36,45,45,49,45,60,36,64,27,60,27,49" onclick="clickColor('#339966',-155,27)" onmouseover="mouseOverColor('#339966')" alt="#339966">
                                                                <area style="cursor: pointer" shape="poly" coords="54,45,63,49,63,60,54,64,45,60,45,49" onclick="clickColor('#00CC99',-155,45)" onmouseover="mouseOverColor('#00CC99')" alt="#00CC99">
                                                                <area style="cursor: pointer" shape="poly" coords="72,45,81,49,81,60,72,64,63,60,63,49" onclick="clickColor('#00FFCC',-155,63)" onmouseover="mouseOverColor('#00FFCC')" alt="#00FFCC">
                                                                <area style="cursor: pointer" shape="poly" coords="90,45,99,49,99,60,90,64,81,60,81,49" onclick="clickColor('#00FFFF',-155,81)" onmouseover="mouseOverColor('#00FFFF')" alt="#00FFFF">
                                                                <area style="cursor: pointer" shape="poly" coords="108,45,117,49,117,60,108,64,99,60,99,49" onclick="clickColor('#33CCFF',-155,99)" onmouseover="mouseOverColor('#33CCFF')" alt="#33CCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="126,45,135,49,135,60,126,64,117,60,117,49" onclick="clickColor('#3399FF',-155,117)" onmouseover="mouseOverColor('#3399FF')" alt="#3399FF">
                                                                <area style="cursor: pointer" shape="poly" coords="144,45,153,49,153,60,144,64,135,60,135,49" onclick="clickColor('#6699FF',-155,135)" onmouseover="mouseOverColor('#6699FF')" alt="#6699FF">
                                                                <area style="cursor: pointer" shape="poly" coords="162,45,171,49,171,60,162,64,153,60,153,49" onclick="clickColor('#6666FF',-155,153)" onmouseover="mouseOverColor('#6666FF')" alt="#6666FF">
                                                                <area style="cursor: pointer" shape="poly" coords="180,45,189,49,189,60,180,64,171,60,171,49" onclick="clickColor('#6600FF',-155,171)" onmouseover="mouseOverColor('#6600FF')" alt="#6600FF">
                                                                <area style="cursor: pointer" shape="poly" coords="198,45,207,49,207,60,198,64,189,60,189,49" onclick="clickColor('#6600CC',-155,189)" onmouseover="mouseOverColor('#6600CC')" alt="#6600CC">
                                                                <area style="cursor: pointer" shape="poly" coords="27,60,36,64,36,75,27,79,18,75,18,64" onclick="clickColor('#339933',-140,18)" onmouseover="mouseOverColor('#339933')" alt="#339933">
                                                                <area style="cursor: pointer" shape="poly" coords="45,60,54,64,54,75,45,79,36,75,36,64" onclick="clickColor('#00CC66',-140,36)" onmouseover="mouseOverColor('#00CC66')" alt="#00CC66">
                                                                <area style="cursor: pointer" shape="poly" coords="63,60,72,64,72,75,63,79,54,75,54,64" onclick="clickColor('#00FF99',-140,54)" onmouseover="mouseOverColor('#00FF99')" alt="#00FF99">
                                                                <area style="cursor: pointer" shape="poly" coords="81,60,90,64,90,75,81,79,72,75,72,64" onclick="clickColor('#66FFCC',-140,72)" onmouseover="mouseOverColor('#66FFCC')" alt="#66FFCC">
                                                                <area style="cursor: pointer" shape="poly" coords="99,60,108,64,108,75,99,79,90,75,90,64" onclick="clickColor('#66FFFF',-140,90)" onmouseover="mouseOverColor('#66FFFF')" alt="#66FFFF">
                                                                <area style="cursor: pointer" shape="poly" coords="117,60,126,64,126,75,117,79,108,75,108,64" onclick="clickColor('#66CCFF',-140,108)" onmouseover="mouseOverColor('#66CCFF')" alt="#66CCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="135,60,144,64,144,75,135,79,126,75,126,64" onclick="clickColor('#99CCFF',-140,126)" onmouseover="mouseOverColor('#99CCFF')" alt="#99CCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="153,60,162,64,162,75,153,79,144,75,144,64" onclick="clickColor('#9999FF',-140,144)" onmouseover="mouseOverColor('#9999FF')" alt="#9999FF">
                                                                <area style="cursor: pointer" shape="poly" coords="171,60,180,64,180,75,171,79,162,75,162,64" onclick="clickColor('#9966FF',-140,162)" onmouseover="mouseOverColor('#9966FF')" alt="#9966FF">
                                                                <area style="cursor: pointer" shape="poly" coords="189,60,198,64,198,75,189,79,180,75,180,64" onclick="clickColor('#9933FF',-140,180)" onmouseover="mouseOverColor('#9933FF')" alt="#9933FF">
                                                                <area style="cursor: pointer" shape="poly" coords="207,60,216,64,216,75,207,79,198,75,198,64" onclick="clickColor('#9900FF',-140,198)" onmouseover="mouseOverColor('#9900FF')" alt="#9900FF">
                                                                <area style="cursor: pointer" shape="poly" coords="18,75,27,79,27,90,18,94,9,90,9,79" onclick="clickColor('#006600',-125,9)" onmouseover="mouseOverColor('#006600')" alt="#006600">
                                                                <area style="cursor: pointer" shape="poly" coords="36,75,45,79,45,90,36,94,27,90,27,79" onclick="clickColor('#00CC00',-125,27)" onmouseover="mouseOverColor('#00CC00')" alt="#00CC00">
                                                                <area style="cursor: pointer" shape="poly" coords="54,75,63,79,63,90,54,94,45,90,45,79" onclick="clickColor('#00FF00',-125,45)" onmouseover="mouseOverColor('#00FF00')" alt="#00FF00">
                                                                <area style="cursor: pointer" shape="poly" coords="72,75,81,79,81,90,72,94,63,90,63,79" onclick="clickColor('#66FF99',-125,63)" onmouseover="mouseOverColor('#66FF99')" alt="#66FF99">
                                                                <area style="cursor: pointer" shape="poly" coords="90,75,99,79,99,90,90,94,81,90,81,79" onclick="clickColor('#99FFCC',-125,81)" onmouseover="mouseOverColor('#99FFCC')" alt="#99FFCC">
                                                                <area style="cursor: pointer" shape="poly" coords="108,75,117,79,117,90,108,94,99,90,99,79" onclick="clickColor('#CCFFFF',-125,99)" onmouseover="mouseOverColor('#CCFFFF')" alt="#CCFFFF">
                                                                <area style="cursor: pointer" shape="poly" coords="126,75,135,79,135,90,126,94,117,90,117,79" onclick="clickColor('#CCCCFF',-125,117)" onmouseover="mouseOverColor('#CCCCFF')" alt="#CCCCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="144,75,153,79,153,90,144,94,135,90,135,79" onclick="clickColor('#CC99FF',-125,135)" onmouseover="mouseOverColor('#CC99FF')" alt="#CC99FF">
                                                                <area style="cursor: pointer" shape="poly" coords="162,75,171,79,171,90,162,94,153,90,153,79" onclick="clickColor('#CC66FF',-125,153)" onmouseover="mouseOverColor('#CC66FF')" alt="#CC66FF">
                                                                <area style="cursor: pointer" shape="poly" coords="180,75,189,79,189,90,180,94,171,90,171,79" onclick="clickColor('#CC33FF',-125,171)" onmouseover="mouseOverColor('#CC33FF')" alt="#CC33FF">
                                                                <area style="cursor: pointer" shape="poly" coords="198,75,207,79,207,90,198,94,189,90,189,79" onclick="clickColor('#CC00FF',-125,189)" onmouseover="mouseOverColor('#CC00FF')" alt="#CC00FF">
                                                                <area style="cursor: pointer" shape="poly" coords="216,75,225,79,225,90,216,94,207,90,207,79" onclick="clickColor('#9900CC',-125,207)" onmouseover="mouseOverColor('#9900CC')" alt="#9900CC">
                                                                <area style="cursor: pointer" shape="poly" coords="9,90,18,94,18,105,9,109,0,105,0,94" onclick="clickColor('#003300',-110,0)" onmouseover="mouseOverColor('#003300')" alt="#003300">
                                                                <area style="cursor: pointer" shape="poly" coords="27,90,36,94,36,105,27,109,18,105,18,94" onclick="clickColor('#009933',-110,18)" onmouseover="mouseOverColor('#009933')" alt="#009933">
                                                                <area style="cursor: pointer" shape="poly" coords="45,90,54,94,54,105,45,109,36,105,36,94" onclick="clickColor('#33CC33',-110,36)" onmouseover="mouseOverColor('#33CC33')" alt="#33CC33">
                                                                <area style="cursor: pointer" shape="poly" coords="63,90,72,94,72,105,63,109,54,105,54,94" onclick="clickColor('#66FF66',-110,54)" onmouseover="mouseOverColor('#66FF66')" alt="#66FF66">
                                                                <area style="cursor: pointer" shape="poly" coords="81,90,90,94,90,105,81,109,72,105,72,94" onclick="clickColor('#99FF99',-110,72)" onmouseover="mouseOverColor('#99FF99')" alt="#99FF99">
                                                                <area style="cursor: pointer" shape="poly" coords="99,90,108,94,108,105,99,109,90,105,90,94" onclick="clickColor('#CCFFCC',-110,90)" onmouseover="mouseOverColor('#CCFFCC')" alt="#CCFFCC">
                                                                <area style="cursor: pointer" shape="poly" coords="117,90,126,94,126,105,117,109,108,105,108,94" onclick="clickColor('#FFFFFF',-110,108)" onmouseover="mouseOverColor('#FFFFFF')" alt="#FFFFFF">
                                                                <area style="cursor: pointer" shape="poly" coords="135,90,144,94,144,105,135,109,126,105,126,94" onclick="clickColor('#FFCCFF',-110,126)" onmouseover="mouseOverColor('#FFCCFF')" alt="#FFCCFF">
                                                                <area style="cursor: pointer" shape="poly" coords="153,90,162,94,162,105,153,109,144,105,144,94" onclick="clickColor('#FF99FF',-110,144)" onmouseover="mouseOverColor('#FF99FF')" alt="#FF99FF">
                                                                <area style="cursor: pointer" shape="poly" coords="171,90,180,94,180,105,171,109,162,105,162,94" onclick="clickColor('#FF66FF',-110,162)" onmouseover="mouseOverColor('#FF66FF')" alt="#FF66FF">
                                                                <area style="cursor: pointer" shape="poly" coords="189,90,198,94,198,105,189,109,180,105,180,94" onclick="clickColor('#FF00FF',-110,180)" onmouseover="mouseOverColor('#FF00FF')" alt="#FF00FF">
                                                                <area style="cursor: pointer" shape="poly" coords="207,90,216,94,216,105,207,109,198,105,198,94" onclick="clickColor('#CC00CC',-110,198)" onmouseover="mouseOverColor('#CC00CC')" alt="#CC00CC">
                                                                <area style="cursor: pointer" shape="poly" coords="225,90,234,94,234,105,225,109,216,105,216,94" onclick="clickColor('#660066',-110,216)" onmouseover="mouseOverColor('#660066')" alt="#660066">
                                                                <area style="cursor: pointer" shape="poly" coords="18,105,27,109,27,120,18,124,9,120,9,109" onclick="clickColor('#336600',-95,9)" onmouseover="mouseOverColor('#336600')" alt="#336600">
                                                                <area style="cursor: pointer" shape="poly" coords="36,105,45,109,45,120,36,124,27,120,27,109" onclick="clickColor('#009900',-95,27)" onmouseover="mouseOverColor('#009900')" alt="#009900">
                                                                <area style="cursor: pointer" shape="poly" coords="54,105,63,109,63,120,54,124,45,120,45,109" onclick="clickColor('#66FF33',-95,45)" onmouseover="mouseOverColor('#66FF33')" alt="#66FF33">
                                                                <area style="cursor: pointer" shape="poly" coords="72,105,81,109,81,120,72,124,63,120,63,109" onclick="clickColor('#99FF66',-95,63)" onmouseover="mouseOverColor('#99FF66')" alt="#99FF66">
                                                                <area style="cursor: pointer" shape="poly" coords="90,105,99,109,99,120,90,124,81,120,81,109" onclick="clickColor('#CCFF99',-95,81)" onmouseover="mouseOverColor('#CCFF99')" alt="#CCFF99">
                                                                <area style="cursor: pointer" shape="poly" coords="108,105,117,109,117,120,108,124,99,120,99,109" onclick="clickColor('#FFFFCC',-95,99)" onmouseover="mouseOverColor('#FFFFCC')" alt="#FFFFCC">
                                                                <area style="cursor: pointer" shape="poly" coords="126,105,135,109,135,120,126,124,117,120,117,109" onclick="clickColor('#FFCCCC',-95,117)" onmouseover="mouseOverColor('#FFCCCC')" alt="#FFCCCC">
                                                                <area style="cursor: pointer" shape="poly" coords="144,105,153,109,153,120,144,124,135,120,135,109" onclick="clickColor('#FF99CC',-95,135)" onmouseover="mouseOverColor('#FF99CC')" alt="#FF99CC">
                                                                <area style="cursor: pointer" shape="poly" coords="162,105,171,109,171,120,162,124,153,120,153,109" onclick="clickColor('#FF66CC',-95,153)" onmouseover="mouseOverColor('#FF66CC')" alt="#FF66CC">
                                                                <area style="cursor: pointer" shape="poly" coords="180,105,189,109,189,120,180,124,171,120,171,109" onclick="clickColor('#FF33CC',-95,171)" onmouseover="mouseOverColor('#FF33CC')" alt="#FF33CC">
                                                                <area style="cursor: pointer" shape="poly" coords="198,105,207,109,207,120,198,124,189,120,189,109" onclick="clickColor('#CC0099',-95,189)" onmouseover="mouseOverColor('#CC0099')" alt="#CC0099">
                                                                <area style="cursor: pointer" shape="poly" coords="216,105,225,109,225,120,216,124,207,120,207,109" onclick="clickColor('#993399',-95,207)" onmouseover="mouseOverColor('#993399')" alt="#993399">
                                                                <area style="cursor: pointer" shape="poly" coords="27,120,36,124,36,135,27,139,18,135,18,124" onclick="clickColor('#333300',-80,18)" onmouseover="mouseOverColor('#333300')" alt="#333300">
                                                                <area style="cursor: pointer" shape="poly" coords="45,120,54,124,54,135,45,139,36,135,36,124" onclick="clickColor('#669900',-80,36)" onmouseover="mouseOverColor('#669900')" alt="#669900">
                                                                <area style="cursor: pointer" shape="poly" coords="63,120,72,124,72,135,63,139,54,135,54,124" onclick="clickColor('#99FF33',-80,54)" onmouseover="mouseOverColor('#99FF33')" alt="#99FF33">
                                                                <area style="cursor: pointer" shape="poly" coords="81,120,90,124,90,135,81,139,72,135,72,124" onclick="clickColor('#CCFF66',-80,72)" onmouseover="mouseOverColor('#CCFF66')" alt="#CCFF66">
                                                                <area style="cursor: pointer" shape="poly" coords="99,120,108,124,108,135,99,139,90,135,90,124" onclick="clickColor('#FFFF99',-80,90)" onmouseover="mouseOverColor('#FFFF99')" alt="#FFFF99">
                                                                <area style="cursor: pointer" shape="poly" coords="117,120,126,124,126,135,117,139,108,135,108,124" onclick="clickColor('#FFCC99',-80,108)" onmouseover="mouseOverColor('#FFCC99')" alt="#FFCC99">
                                                                <area style="cursor: pointer" shape="poly" coords="135,120,144,124,144,135,135,139,126,135,126,124" onclick="clickColor('#FF9999',-80,126)" onmouseover="mouseOverColor('#FF9999')" alt="#FF9999">
                                                                <area style="cursor: pointer" shape="poly" coords="153,120,162,124,162,135,153,139,144,135,144,124" onclick="clickColor('#FF6699',-80,144)" onmouseover="mouseOverColor('#FF6699')" alt="#FF6699">
                                                                <area style="cursor: pointer" shape="poly" coords="171,120,180,124,180,135,171,139,162,135,162,124" onclick="clickColor('#FF3399',-80,162)" onmouseover="mouseOverColor('#FF3399')" alt="#FF3399">
                                                                <area style="cursor: pointer" shape="poly" coords="189,120,198,124,198,135,189,139,180,135,180,124" onclick="clickColor('#CC3399',-80,180)" onmouseover="mouseOverColor('#CC3399')" alt="#CC3399">
                                                                <area style="cursor: pointer" shape="poly" coords="207,120,216,124,216,135,207,139,198,135,198,124" onclick="clickColor('#990099',-80,198)" onmouseover="mouseOverColor('#990099')" alt="#990099">
                                                                <area style="cursor: pointer" shape="poly" coords="36,135,45,139,45,150,36,154,27,150,27,139" onclick="clickColor('#666633',-65,27)" onmouseover="mouseOverColor('#666633')" alt="#666633">
                                                                <area style="cursor: pointer" shape="poly" coords="54,135,63,139,63,150,54,154,45,150,45,139" onclick="clickColor('#99CC00',-65,45)" onmouseover="mouseOverColor('#99CC00')" alt="#99CC00">
                                                                <area style="cursor: pointer" shape="poly" coords="72,135,81,139,81,150,72,154,63,150,63,139" onclick="clickColor('#CCFF33',-65,63)" onmouseover="mouseOverColor('#CCFF33')" alt="#CCFF33">
                                                                <area style="cursor: pointer" shape="poly" coords="90,135,99,139,99,150,90,154,81,150,81,139" onclick="clickColor('#FFFF66',-65,81)" onmouseover="mouseOverColor('#FFFF66')" alt="#FFFF66">
                                                                <area style="cursor: pointer" shape="poly" coords="108,135,117,139,117,150,108,154,99,150,99,139" onclick="clickColor('#FFCC66',-65,99)" onmouseover="mouseOverColor('#FFCC66')" alt="#FFCC66">
                                                                <area style="cursor: pointer" shape="poly" coords="126,135,135,139,135,150,126,154,117,150,117,139" onclick="clickColor('#FF9966',-65,117)" onmouseover="mouseOverColor('#FF9966')" alt="#FF9966">
                                                                <area style="cursor: pointer" shape="poly" coords="144,135,153,139,153,150,144,154,135,150,135,139" onclick="clickColor('#FF6666',-65,135)" onmouseover="mouseOverColor('#FF6666')" alt="#FF6666">
                                                                <area style="cursor: pointer" shape="poly" coords="162,135,171,139,171,150,162,154,153,150,153,139" onclick="clickColor('#FF0066',-65,153)" onmouseover="mouseOverColor('#FF0066')" alt="#FF0066">
                                                                <area style="cursor: pointer" shape="poly" coords="180,135,189,139,189,150,180,154,171,150,171,139" onclick="clickColor('#CC6699',-65,171)" onmouseover="mouseOverColor('#CC6699')" alt="#CC6699">
                                                                <area style="cursor: pointer" shape="poly" coords="198,135,207,139,207,150,198,154,189,150,189,139" onclick="clickColor('#993366',-65,189)" onmouseover="mouseOverColor('#993366')" alt="#993366">
                                                                <area style="cursor: pointer" shape="poly" coords="45,150,54,154,54,165,45,169,36,165,36,154" onclick="clickColor('#999966',-50,36)" onmouseover="mouseOverColor('#999966')" alt="#999966">
                                                                <area style="cursor: pointer" shape="poly" coords="63,150,72,154,72,165,63,169,54,165,54,154" onclick="clickColor('#CCCC00',-50,54)" onmouseover="mouseOverColor('#CCCC00')" alt="#CCCC00">
                                                                <area style="cursor: pointer" shape="poly" coords="81,150,90,154,90,165,81,169,72,165,72,154" onclick="clickColor('#FFFF00',-50,72)" onmouseover="mouseOverColor('#FFFF00')" alt="#FFFF00">
                                                                <area style="cursor: pointer" shape="poly" coords="99,150,108,154,108,165,99,169,90,165,90,154" onclick="clickColor('#FFCC00',-50,90)" onmouseover="mouseOverColor('#FFCC00')" alt="#FFCC00">
                                                                <area style="cursor: pointer" shape="poly" coords="117,150,126,154,126,165,117,169,108,165,108,154" onclick="clickColor('#FF9933',-50,108)" onmouseover="mouseOverColor('#FF9933')" alt="#FF9933">
                                                                <area style="cursor: pointer" shape="poly" coords="135,150,144,154,144,165,135,169,126,165,126,154" onclick="clickColor('#FF6600',-50,126)" onmouseover="mouseOverColor('#FF6600')" alt="#FF6600">
                                                                <area style="cursor: pointer" shape="poly" coords="153,150,162,154,162,165,153,169,144,165,144,154" onclick="clickColor('#FF5050',-50,144)" onmouseover="mouseOverColor('#FF5050')" alt="#FF5050">
                                                                <area style="cursor: pointer" shape="poly" coords="171,150,180,154,180,165,171,169,162,165,162,154" onclick="clickColor('#CC0066',-50,162)" onmouseover="mouseOverColor('#CC0066')" alt="#CC0066">
                                                                <area style="cursor: pointer" shape="poly" coords="189,150,198,154,198,165,189,169,180,165,180,154" onclick="clickColor('#660033',-50,180)" onmouseover="mouseOverColor('#660033')" alt="#660033">
                                                                <area style="cursor: pointer" shape="poly" coords="54,165,63,169,63,180,54,184,45,180,45,169" onclick="clickColor('#996633',-35,45)" onmouseover="mouseOverColor('#996633')" alt="#996633">
                                                                <area style="cursor: pointer" shape="poly" coords="72,165,81,169,81,180,72,184,63,180,63,169" onclick="clickColor('#CC9900',-35,63)" onmouseover="mouseOverColor('#CC9900')" alt="#CC9900">
                                                                <area style="cursor: pointer" shape="poly" coords="90,165,99,169,99,180,90,184,81,180,81,169" onclick="clickColor('#FF9900',-35,81)" onmouseover="mouseOverColor('#FF9900')" alt="#FF9900">
                                                                <area style="cursor: pointer" shape="poly" coords="108,165,117,169,117,180,108,184,99,180,99,169" onclick="clickColor('#CC6600',-35,99)" onmouseover="mouseOverColor('#CC6600')" alt="#CC6600">
                                                                <area style="cursor: pointer" shape="poly" coords="126,165,135,169,135,180,126,184,117,180,117,169" onclick="clickColor('#FF3300',-35,117)" onmouseover="mouseOverColor('#FF3300')" alt="#FF3300">
                                                                <area style="cursor: pointer" shape="poly" coords="144,165,153,169,153,180,144,184,135,180,135,169" onclick="clickColor('#FF0000',-35,135)" onmouseover="mouseOverColor('#FF0000')" alt="#FF0000">
                                                                <area style="cursor: pointer" shape="poly" coords="162,165,171,169,171,180,162,184,153,180,153,169" onclick="clickColor('#CC0000',-35,153)" onmouseover="mouseOverColor('#CC0000')" alt="#CC0000">
                                                                <area style="cursor: pointer" shape="poly" coords="180,165,189,169,189,180,180,184,171,180,171,169" onclick="clickColor('#990033',-35,171)" onmouseover="mouseOverColor('#990033')" alt="#990033">
                                                                <area style="cursor: pointer" shape="poly" coords="63,180,72,184,72,195,63,199,54,195,54,184" onclick="clickColor('#663300',-20,54)" onmouseover="mouseOverColor('#663300')" alt="#663300">
                                                                <area style="cursor: pointer" shape="poly" coords="81,180,90,184,90,195,81,199,72,195,72,184" onclick="clickColor('#996600',-20,72)" onmouseover="mouseOverColor('#996600')" alt="#996600">
                                                                <area style="cursor: pointer" shape="poly" coords="99,180,108,184,108,195,99,199,90,195,90,184" onclick="clickColor('#CC3300',-20,90)" onmouseover="mouseOverColor('#CC3300')" alt="#CC3300">
                                                                <area style="cursor: pointer" shape="poly" coords="117,180,126,184,126,195,117,199,108,195,108,184" onclick="clickColor('#993300',-20,108)" onmouseover="mouseOverColor('#993300')" alt="#993300">
                                                                <area style="cursor: pointer" shape="poly" coords="135,180,144,184,144,195,135,199,126,195,126,184" onclick="clickColor('#990000',-20,126)" onmouseover="mouseOverColor('#990000')" alt="#990000">
                                                                <area style="cursor: pointer" shape="poly" coords="153,180,162,184,162,195,153,199,144,195,144,184" onclick="clickColor('#800000',-20,144)" onmouseover="mouseOverColor('#800000')" alt="#800000">
                                                                <area style="cursor: pointer" shape="poly" coords="171,180,180,184,180,195,171,199,162,195,162,184" onclick="clickColor('#993333',-20,162)" onmouseover="mouseOverColor('#993333')" alt="#993333">
                                                            </map>

                                                            <script>var thistop = ""; var thisleft = "";</script>
                                                            <%--<div id="selectedhexagon" style="visibility: visible; position: relative; width: 21px; height: 21px; background-image: url('../images/img_selectedcolor.gif'); top: -140px; left: 162px;"></div>--%>
                                                            <div id="divpreview" style="background-color: rgb(0, 0, 0); visibility: hidden;">&nbsp;</div>

                                                        </div>

                                                    </li>
                                                    <li>


                                                        <div id="lumtopcontainer" style="width: 300px">
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>

                                        <%-- 黏度 --%>
                                        <div class="edit-form" id="Area黏度Viscosity" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Viscosity</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl黏度Viscosity" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl黏度Viscosity_OnChange();">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="Too High">Too High</asp:ListItem>
                                                                <asp:ListItem Value="Too Low">Too Low</asp:ListItem>
                                                                <asp:ListItem Value="Viscosity">Viscosity</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li></li>

                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <div id="黏度AreaOther">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        Viscosity：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt黏度" CssClass="form-control chknum" placeholder="#,###,###.#" MaxLength="11" ToolTip="Cancel >1900K cps，use Too High" />
                                                            </li>
                                                            <li>cps，Speed：
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl黏度rpm" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                                    <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                                    <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                                    <asp:ListItem Value="3">3</asp:ListItem>
                                                                    <asp:ListItem Value="6">6</asp:ListItem>
                                                                    <asp:ListItem Value="12">12</asp:ListItem>
                                                                    <asp:ListItem Value="30">30</asp:ListItem>
                                                                    <asp:ListItem Value="60">60</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                            <li></li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        Rotor：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl黏度Rotor" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="S61">S61</asp:ListItem>
                                                                    <asp:ListItem Value="S62">S62</asp:ListItem>
                                                                    <asp:ListItem Value="S63">S63</asp:ListItem>
                                                                    <asp:ListItem Value="S64">S64</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                            <li>rpm 
                                                            </li>
                                                            <li>，Temperature： 
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt黏度Temp" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" Width="100px" />
                                                            </li>
                                                            <li>℃  
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="td hd">
                                                        Date：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                            <li>
                                                                <div class="input-group date">
                                                                    <asp:TextBox ID="txt黏度_日期" runat="server" CssClass="datepicker form-control pull-left" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                        <i class="icon-calendar-full"></i>
                                                                    </div>
                                                                </div>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <%-- 資料彙集區 --%>
                                                <asp:UpdatePanel ID="UpdatePanel17" runat="server" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div class="tb-single-rwd">
                                                            <div class="td hd">
                                                                <a class="btn btn-primary-line wid_100px" onclick="div黏度Add();" id="btn黏度Newadd">NewAdd</a>
                                                                <input type="button" runat="server" id="黏度新增後關閉" style="display: none" onserverclick="黏度新增後關閉_Trigger" />
                                                                <asp:HiddenField ID="hidtxt黏度_黏度" runat="server" />
                                                                <asp:HiddenField ID="hidtxt黏度_轉速" runat="server" />
                                                                <asp:HiddenField ID="hidtxt黏度_TI值" runat="server" />
                                                                <asp:HiddenField ID="hidtxt黏度_轉子" runat="server" />
                                                                <asp:HiddenField ID="hidtxt黏度_溫度" runat="server" />
                                                                <asp:HiddenField ID="hidtxt黏度_日期" runat="server" />
                                                                <asp:HiddenField ID="hid黏度_idx" runat="server" />
                                                            </div>
                                                            <div class="td">
                                                                <div class="table-responsive rim has-foot">
                                                                    <table class="table table-bordered table-striped tb-multi" id="黏度頁">
                                                                        <thead>
                                                                            <tr>
                                                                                <th align="center" width="8%">viscosity<p>
                                                                                    (cps)</th>
                                                                                <th align="center" width="8%">Speed<p>
                                                                                    (rpm)</th>
                                                                                <th align="center" width="5%">Thixotrpic<br />
                                                                                    Index</th>
                                                                                <th align="center" width="5%">Rotor</th>
                                                                                <th align="center" width="5%">Temp<br />
                                                                                    (℃)</th>
                                                                                <th align="center" width="10%">Date</th>
                                                                                <th align="center" width="5%">Action</th>
                                                                            </tr>
                                                                        </thead>
                                                                        <asp:Repeater ID="Repeater黏度" runat="server" OnItemDataBound="黏度_ItemDataBound">
                                                                            <ItemTemplate>
                                                                                <tbody>
                                                                                    <tr>
                                                                                        <td align="center">
                                                                                            <asp:TextBox ID="黏度_黏度" runat="server" Text='<%# Eval("黏度") %>' CssClass="form-control wid_100px chknum"></asp:TextBox>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <asp:TextBox ID="黏度_轉速" runat="server" Text='<%# Eval("轉速") %>' CssClass="form-control wid_100px chknum"></asp:TextBox>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <asp:TextBox ID="黏度_TI值" runat="server" Text='<%# Eval("TI值") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <asp:TextBox ID="黏度_轉子" runat="server" Text='<%# Eval("轉子") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <asp:TextBox ID="黏度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px chknum"></asp:TextBox>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <div class="input-group date">
                                                                                                <asp:TextBox ID="黏度_日期" runat="server" Text='<%# Eval("日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                    <i class="icon-calendar-full"></i>
                                                                                                </div>
                                                                                            </div>
                                                                                        </td>
                                                                                        <td align="center">
                                                                                            <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" Style="width: 65px" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="黏度修改刪除" />
                                                                                            <asp:Button ID="judbtnUp" runat="server" Text="▲" CssClass="btn btn-primary-line" CommandName="MoveUp" CommandArgument='<%# Container.ItemIndex %>' OnCommand="黏度修改刪除" />
                                                                                            <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" Style="width: 65px" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="黏度修改刪除" />
                                                                                            <asp:Button ID="judbtnDown" runat="server" Text="▼" CssClass="btn btn-primary-line" CommandName="MoveDown" CommandArgument='<%# Container.ItemIndex %>' OnCommand="黏度修改刪除" />
                                                                                        </td>
                                                                                    </tr>
                                                                                </tbody>
                                                                            </ItemTemplate>
                                                                        </asp:Repeater>
                                                                    </table>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </ContentTemplate>
                                                    <Triggers>
                                                        <asp:AsyncPostBackTrigger ControlID="黏度新增後關閉" />
                                                    </Triggers>
                                                </asp:UpdatePanel>
                                            </div>
                                        </div>

                                        <%-- 混合比例 --%>
                                        <div id="Area混合比例EH" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mix Ratio(E:H)：<br />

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
                                                    Mix Ratio(EU : HU)：<br />
                                                </div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt混合比例EU" CssClass="form-control" Width="200px" placeholder="###:###" MaxLength="7" onkeyup="return ValidatePercent(this,this.value);" ToolTip="常用 1:1、5:1、其他" />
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
                                                    Mix Ratio(A:B)：
                                                </div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt混合比例AB" CssClass="form-control" Width="200px" placeholder="###:###" MaxLength="7" onkeyup="return ValidatePercent(this,this.value);" ToolTip="常用 1:1、2:1、4:1、5:1、10:1、20:1、其他" />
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
                                                    Mix Ratio(A:B:C)：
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
                                        <div class="edit-form" id="Area混合黏度Viscosity" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Mix Viscosity：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度1" CssClass="form-control chknum" placeholder="#,###,###.#" MaxLength="11" ToolTip="取消>1900K cps，可歸類於Too High" />
                                                        </li>
                                                        <li>cps  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度Temp1" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" data-width="60" />
                                                        </li>
                                                        <li>℃  
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度rpm1" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="60">60</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>rpm 
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度Rotor1" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度2" CssClass="form-control chknum" placeholder="#,###,###.#" MaxLength="11" ToolTip="取消>1900K cps，可歸類於Too High" />
                                                        </li>
                                                        <li>cps  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度Temp2" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" data-width="60" />
                                                        </li>
                                                        <li>℃  
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度rpm2" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="60">60</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>rpm 
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度Rotor2" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度3" CssClass="form-control chknum" placeholder="#,###,###.#" MaxLength="11" ToolTip="取消>1900K cps，可歸類於Too High" />
                                                        </li>
                                                        <li>cps  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度Temp3" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" data-width="60" />
                                                        </li>
                                                        <li>℃  
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度rpm3" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="60">60</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>rpm 
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度Rotor3" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度4" CssClass="form-control chknum" placeholder="#,###,###.#" MaxLength="11" ToolTip="取消>1900K cps，可歸類於Too High" />
                                                        </li>
                                                        <li>cps  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt混合黏度Temp4" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" data-width="60" />
                                                        </li>
                                                        <li>℃  
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度rpm4" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="0.3">0.3</asp:ListItem>
                                                                <asp:ListItem Value="0.6">0.6</asp:ListItem>
                                                                <asp:ListItem Value="1.5">1.5</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>

                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="12">12</asp:ListItem>
                                                                <asp:ListItem Value="30">30</asp:ListItem>
                                                                <asp:ListItem Value="60">60</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>rpm 
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl混合黏度Rotor4" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="S61">S61</asp:ListItem>
                                                                <asp:ListItem Value="S62">S62</asp:ListItem>
                                                                <asp:ListItem Value="S63">S63</asp:ListItem>
                                                                <asp:ListItem Value="S64">S64</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>

                                        </div>

                                        <%-- 針入度 --%>
                                        <div class="tb-single-rwd" id="Area針入度Penetration" runat="server">
                                            <div class="td hd">
                                                Penetration：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt針入度Penetration" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>

                                        <%-- 比重 --%>
                                        <div class="tb-single-rwd" id="Area比重Density" runat="server">
                                            <div class="td hd">
                                                Density：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt比重Density" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>
                                        <%-- 混合比重 --%>
                                        <div class="tb-single-rwd" id="Area混合比重MixDensity" runat="server">
                                            <div class="td hd">
                                                Mix Density：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt混合比重MixDensity" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" />
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>

                                        <%-- 操作時間 --%>
                                        <div class="tb-single-rwd" id="Area操作時間PotLife" runat="server">
                                            <div class="td hd">
                                                Pot Life：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt操作時間PotLifehrs" CssClass="form-control chknum" placeholder="####.#" MaxLength="6" Width="150px" />
                                                    </li>
                                                    <li>hrs
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt操作時間PotLife" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="150px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl操作時間PotLife" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>

                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>
                                        <%-- 結皮時間 --%>
                                        <div class="tb-single-rwd" id="Area結皮時間SkinTime" runat="server">
                                            <div class="td hd">
                                                Skin Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt結皮時間SkinTime" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="150px" />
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
                                        <div class="tb-single-rwd" id="Area表乾時間薄TackFreeTimeThin" runat="server">
                                            <div class="td hd">
                                                Tack Free Time -Thin：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt表乾時間薄" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="150px" />
                                                    </li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl表乾時間薄" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="min">min</asp:ListItem>
                                                            <asp:ListItem Value="hr">hr</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 表乾時間-厚 --%>
                                        <div class="tb-single-rwd" id="Area表乾時間厚TackFreeTimeThick" runat="server">
                                            <div class="td hd">
                                                Tack Free Time -Thick：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt表乾時間厚" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="150px" />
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
                                        <div class="edit-form" id="Area揮發份VOC" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">VOC：</strong>
                                            </div>
                                            <%--                                            <div class="tb-single-rwd">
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
                                            </div>--%>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    105℃*2hrs
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVoc105C_2hrs" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    150℃*3hrs
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVoc150C_3hrs" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    200℃*3hrs
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVoc200C_3hrs" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    110℃*2hrs
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVoc110C_2hrs" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    70℃*24hrs
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVoc700C_24hrs" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Others
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVocOther_C" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                        </li>
                                                        <li>℃</li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVocOther_Time" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddlVocOther_TimeUnit" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="min">min</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                <asp:ListItem Value="days">days</asp:ListItem>
                                                            </asp:DropDownList>
                                                            =</li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtVocOther_Percent" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
                                                        </li>
                                                        <li>%</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <%--<div id="揮發份AreaOther">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_01" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_02" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl揮發份VOC_01" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                </asp:DropDownList>

                                                                +</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_03" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_04" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl揮發份VOC_02" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                </asp:DropDownList>
                                                                +</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_05" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt揮發份VOC_06" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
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
                                            </div>--%>
                                        </div>
                                        <%-- 擠出率Extrusion --%>
                                        <div class="edit-form" id="Area擠出率Extrusion" runat="server">
                                            <%--                                            <div class="td hd">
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
                                                                    <asp:TextBox runat="server" ID="txt擠出率_O1" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                                </li>
                                                                <li>Kg*</li>
                                                                <li>
                                                                    <asp:TextBox runat="server" ID="txt擠出率_O2" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                                </li>
                                                                <li>sec</li>
                                                            </ul>
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>--%>

                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Extrusion：</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    4Kg*10sec
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtExtrusion_4Kg10sec" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" />
                                                        </li>
                                                        <li>g/sec</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    6Kg*60sec
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtExtrusion_6Kg60sec" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" />
                                                        </li>
                                                        <li>g/sec</li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Others
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtExtrusionOther_Kg" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>Kg</li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtExtrusionOther_Time" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" />
                                                        </li>
                                                        <li>sec:
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtExtrusionOther_Record" CssClass="form-control chknum" placeholder="#.#" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>g/sec
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>

                                        </div>

                                        <%-- 離油測試 --%>
                                        <div class="tb-single-rwd" id="Area離油測試Bleed" runat="server">
                                            <div class="td hd">
                                                Bleed：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt離油測試" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" />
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
                                        <div class="edit-form" id="Area油擴散OilDiffusion" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Oil Diffusion：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散OilDiffusion1" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
                                                        </li>
                                                        <li>mm
                                                        </li>
                                                        <li>&nbsp&nbsp&nbsp&nbsp Time：
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Day1" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>Days
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Time1" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>hrs
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Oil Diffusion：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散OilDiffusion2" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
                                                        </li>
                                                        <li>mm
                                                        </li>
                                                        <li>&nbsp&nbsp&nbsp&nbsp Time：
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Day2" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>Days
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Time2" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>hrs
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Oil Diffusion：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散OilDiffusion3" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
                                                        </li>
                                                        <li>mm
                                                        </li>
                                                        <li>&nbsp&nbsp&nbsp&nbsp Time：
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Day3" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>Days
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt油擴散Time3" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="150px" />
                                                        </li>
                                                        <li>hrs
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>

                                        </div>

                                        <%-- 滴落溫度 --%>
                                        <div class="tb-single-rwd" id="Area滴落溫度DropPoint" runat="server">
                                            <div class="td hd">
                                                Drop Point：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt滴落溫度" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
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

                                        <%-- 儲存性觀察 --%>
                                        <div class="edit-form" id="Area儲存性觀察Stability" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Stability Observation：</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Observation Condition：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>Temperature
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt儲存性_觀察條件溫度" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                        <li>Humidity
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt儲存性_觀察條件濕度" CssClass="form-control chknum" placeholder="##" MaxLength="2" />
                                                        </li>
                                                        <li>RH
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Separation
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <%--                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl儲存性觀察" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl儲存性觀察_OnChange();" data-width="180">
                                                            </asp:DropDownList>
                                                        </li>--%>
                                                        <li>
                                                            <div id="儲存性_分離YNArea">
                                                                <asp:DropDownList runat="server" ID="ddl分離Separation" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl儲存性觀察分離_OnChange();" data-width="80">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                                                                    <asp:ListItem Value="No">No</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Observation Period
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt觀察期間" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl觀察期間" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                <asp:ListItem Value="day">day</asp:ListItem>
                                                                <asp:ListItem Value="moth">moth</asp:ListItem>
                                                                <asp:ListItem Value="year">year</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div id="儲存性觀察分離Area">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        upper layer：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddlupperlayer" AppendDataBoundItems="true" CssClass="selectpicker">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="clear">clear</asp:ListItem>
                                                                    <asp:ListItem Value="non-clear">non-clear</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="td hd">
                                                        Precipitation
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl沉澱precipitation" AppendDataBoundItems="true" CssClass="selectpicker">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="soft">soft</asp:ListItem>
                                                                    <asp:ListItem Value="hard">hard</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">Bubbles</div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt儲存性觀察_Bubbles" CssClass="form-control" />
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Color changed</div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt儲存性觀察_Colorchanged" CssClass="form-control" />
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>

                                            <div id="儲存性觀察OtherArea"></div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Others</div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt儲存性觀察_其他Others" CssClass="form-control" />
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                        </div>

                                        <%-- 折射率 --%>
                                        <div class="tb-single-rwd" id="Area折射率RI" runat="server">
                                            <div class="td hd">
                                                Refractive Index (RI)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt折射率RI" CssClass="form-control chknum" placeholder="##.####" MaxLength="7" />
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                            </div>
                                            <div class="td">
                                            </div>
                                        </div>

                                    </div>
                                </div>
                                <%-- tab011_Cured  --%>
                                <div id="tab011" class="tab-pane fade">
                                    <div class="edit-form">
                                        <%-- 固化行程 --%>
                                        <div class="edit-form">
                                            <div class="tb-single-rwd" id="Area固化行程Cure" runat="server">
                                                <div class="td hd">
                                                    Cure：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl固化行程Cure" AppendDataBoundItems="true" CssClass="selectpicker" onchange="ddl固化行程Cure_OnChange();">
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt固化行程_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="固化行程OtherArea">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_01" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_02" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl固化行程_01" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                    <asp:ListItem Value="day">day</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                            <%--                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_03" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_04" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl固化行程_02" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                </asp:DropDownList>
                                                                +</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_05" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt固化行程Other_06" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl固化行程_03" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hr">hr</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>--%>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel20" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <a class="btn btn-primary-line wid_100px" onclick="div固化行程Add();" id="btn固化行程Newadd">NewAdd</a>
                                                    <input type="button" runat="server" id="固化行程新增後關閉" style="display: none" onserverclick="固化行程新增後關閉_Trigger" />
                                                    <asp:HiddenField ID="hidtxt固化行程_方法" runat="server" />
                                                    <asp:HiddenField ID="hidtxt固化行程_溫度" runat="server" />
                                                    <asp:HiddenField ID="hidtxt固化行程_時間" runat="server" />
                                                    <asp:HiddenField ID="hidtxt固化行程_單位" runat="server" />
                                                    <asp:HiddenField ID="hidtxt固化行程" runat="server" />
                                                    <asp:HiddenField ID="hidtxt固化行程_測試日期" runat="server" />
                                                    <asp:HiddenField ID="hid固化行程_idx" runat="server" />
                                                    <div class="tb-single-rwd">
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="固化行程頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Method</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="5%">Time</th>
                                                                            <th align="center" width="5%">Unit.</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater固化行程" runat="server" OnItemDataBound="固化行程_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="固化行程_方法" runat="server" Text='<%# Eval("方法") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="固化行程_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100" MaxLength="3"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="固化行程_時間" runat="server" Text='<%# Eval("時間") %>' CssClass="form-contrl" MaxLength="2"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="固化行程_單位" runat="server" Text='<%# Eval("單位") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>

                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="固化行程_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="固化行程修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="固化行程修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="固化行程新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                        <%-- 硬化時間 --%>
                                        <div class="tb-single-rwd" id="Area硬化時間HardenTime" runat="server">
                                            <div class="td hd">
                                                Harden Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt硬化時間" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="150px" />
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
                                                Cured Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt固化時間" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="150px" />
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
                                        <div class="edit-form" id="AreaUV固化行程UV" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    UV：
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
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    UV Cure Time：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtUV固化時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" ToolTip="常用: 30、60、90、120 sec、其他" />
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
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Initial Energy：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtUV固化初始能量" CssClass="form-control chknum" placeholder="##.####" MaxLength="7" />
                                                        </li>
                                                        <li>mJ/cm2
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Final Energy：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txtUV固化結束能量" CssClass="form-control chknum" placeholder="##.####" MaxLength="7" />
                                                        </li>
                                                        <li>mJ/cm2
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>

                                        <%-- 固化外觀(Color) --%>
                                        <div class="edit-form" id="Area固化外觀Appearance" runat="server">
                                            <div class="tb-single-rwd" id="Area固化外觀Color" runat="server">
                                                <div class="td hd">
                                                    Cured Color：
                                                </div>
                                                <div class="td">
                                                    <%--   <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk固化外觀Color" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6" onChange="Chk固化外觀Color('10');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt固化外觀ColorOther" CssClass="form-control" />
                                                        </li>
                                                    </ul>--%>
                                                    <asp:TextBox runat="server" ID="txt固化外觀Color" CssClass="form-control" />
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td"></div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd"></div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <div>
                                                                <img style="margin-right: 2px;" src="data:image/webp;base64,UklGRs4GAABXRUJQVlA4TMEGAAAv6YAxEP/DGpIkSzlMTXtQTXF/J7GPk3DQSJKg1Gja94Qm0MTYABnjEJIkQcqWOJE5pnf6d2qRl+j5P4IDsAuEMWAWlAGhMP7hNwuFohAGoxAKUyiETkEUDBVQjkCLCnIMOAsczsCxQA0CiioWOI4/MvCwYBSFQBm/f/7ePApjoRA4RiAMAoMj/E4YheALExAB4xAIgyPY8aGKYgpCieHVfngTPH76+jLQtm3blGRF2b62bdu2bdvmz6855qqMiNdoc0X0n2CSZjHwlsWSe24mrktm4rp4Jq43Z+J6YyauB2fien4m69tzNVaNVWPVWDVWjVVbV1EqSkWpKBWlolTUmgohQogQIoQIIUKIEOutmbmk0cWN3mz0RqMHGz3faOPYnp6xe2rG7rEZu3dn7N6ZsduW2F2Y2P2drI9qrBqrxqqxaqwaq8aqrYcoFaWiVJSKUlEqSkWthRAihAghQogQIoQIIUKstho91eixRu82eqfRtkYXNvq70YavXZbYPZ7Y/T9jdzyx+2bG7oPE7rwZu4sSu0uTVVWNVWPVWDVWjVVj1Vg1Vm0VRakoFaWiVJSKUlEqSkWtoBAihAghQogQIoQIIUKIEKurJI83+r/R8UbfNPqg0XmNLmp0aaONWrs8sXtlxu6hxG77jN2xGbtzE7uzZ+z+nLE7nNjdkKyGaqwaq8aqsWqsGqvGqrFqrNryRakoFaWiVJSKUlEqSkWpqKULIUKIECKECCFCiBAihAghQixPjV5p9FCj7Y2ONTq30dmN/mx0uNENjTZY7YoZu5dn7F5P7K5P7I4kdkdn7M6csTtrxu7XGbvfZuwOzixDNVaNVWPVWDVWjVVj1Vg1Vo1V22pRKkpFqSgVpaJUlIpSUSpKRW2xECKECCFCiBAihAghQogQIoQIsRzNzMuNXm90faMjjY42OrPRWY1+bfRbo4ONNkbtwxm7E4ndjhm762bsbpqx2ztjd9qM3VeJ3eczdp/N2O1L7G6cOXnVWDVWjVVj1Vg1Vo1VY9VYNVaNVTs5USpKRakoFaWiVJSKUlEqSkWpqL5cIoQIIUKIECKECCFCiBAihAghQvTU6ESjHY2ua3RTo72NTmv0VaPPG33WaF+jGxttaNonid0PM3ZXzthdO2N384zd/Yndnhm7U2fsvp6xez+x2z1j98CM3TWJU41VY9VYNVaNVWPVWDVWjVVj1Vg1Vo1EqSgVpaJUlIpSUSpKRakoFaWiVBQIIUKIECKECCFCiBAihAghQogQIoQI4ZXkh0ZXNrq20c2N7m+0p9Gpjb5u9H6j3Y0eaHRNo81IW8Tu/Bm7bxO7qxK7uxK7+xK7hxO7R2bsHp2xe2/G7u3E7t7E7tak8SSsGqvGqrFqrBqrxqqxaqwaq8aqsWpWjPMpFaWiVJSKUlEqSkWpKBWlolQUCiBCiBAihAghQogQIoQIIUKIECKECOGV5PxG3za6qtFdje5r9HCjRxo92ui9Rm83urfRrY0W2cy0xO6CGbtzErs7E7u7Z+xeS+xeTeyeSOyenLF7K7H7J7G7JfHvxqqxaqwaq8aqsWqsGqvGqrFqrJpVGypKRakoFaWiVJSKUlEqSkWpKNXJJkKIECKECCFCiBAihAghQogQIsRWKMkFjc5pdGejuxu91ujVRk80erLRW43+aXRLo0U2RS2x+2vG7ozE7r8ZuxcTu5cSux9n7J5J7F5I7P5N7G6bWdKTsGqsGqvGqrFqrBqrxqqxaqwaa2tTUSpKRakoFaWiVJSKUlEqSrX1iRAihAghQogQIoQIIUKIECLEcpTkr0ZnNPqv0YuNXmr0Y6NnGr3Q6N9GtzVaZHPVErufErvTE7udid0pid33M3Yfzdg9m9jdM2N3deK/zFg1Vo1VY9VYNVaNVWPVWDXWslNRKkpFqSgVpaJUlIpSUapVSIQQIUQIEUKEECFECBFChFgVJfmp0emNdjY6pdH3jT5q9Gyjexpd3WiRTVpL7H5O7L5M7L5L7L5I7D5O7HYldvsTuztmVvhJWDVWjVVj1Vg1Vo1VY9VYq5eKUlEqSkWpKBWlolSUajUTIUQIEUKEECFECBFChFhdJfm50ZeNvmv0RaOPG+1qtL/RNFpks9cSuz8Su19m7D5N7H5P7A7M2B2asbt9xn/VY9VYNVaNVWPVWDVWjbUOqSgVpaJUlIpSUSpKtS6JECKECCFCiBAihAixTkryR6NfGn3a6PdGBxodanR7o0U2jS2xWyR2SewWid0isUtil2TNn4RVY9VYNVaNVWPVWOsZyiGUikI5hEI5ZH0TOcQlQogQIoe4lq4AAA=="
                                                                    usemap="#colormap2" alt="colormap2" data-pagespeed-url-hash="2676211738">
                                                                <map id="colormap2" name="colormap" onmouseout="mouseOutMap2()">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,0,72,4,72,15,63,19,54,15,54,4" onclick="clickColor2('#003366',-200,54)" onmouseover="mouseOverColor2('#003366')" alt="#003366">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,0,90,4,90,15,81,19,72,15,72,4" onclick="clickColor2('#336699',-200,72)" onmouseover="mouseOverColor2('#336699')" alt="#336699">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,0,108,4,108,15,99,19,90,15,90,4" onclick="clickColor2('#3366CC',-200,90)" onmouseover="mouseOverColor2('#3366CC')" alt="#3366CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,0,126,4,126,15,117,19,108,15,108,4" onclick="clickColor2('#003399',-200,108)" onmouseover="mouseOverColor2('#003399')" alt="#003399">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,0,144,4,144,15,135,19,126,15,126,4" onclick="clickColor2('#000099',-200,126)" onmouseover="mouseOverColor2('#000099')" alt="#000099">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,0,162,4,162,15,153,19,144,15,144,4" onclick="clickColor2('#0000CC',-200,144)" onmouseover="mouseOverColor2('#0000CC')" alt="#0000CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,0,180,4,180,15,171,19,162,15,162,4" onclick="clickColor2('#000066',-200,162)" onmouseover="mouseOverColor2('#000066')" alt="#000066">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,15,63,19,63,30,54,34,45,30,45,19" onclick="clickColor2('#006666',-185,45)" onmouseover="mouseOverColor2('#006666')" alt="#006666">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,15,81,19,81,30,72,34,63,30,63,19" onclick="clickColor2('#006699',-185,63)" onmouseover="mouseOverColor2('#006699')" alt="#006699">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,15,99,19,99,30,90,34,81,30,81,19" onclick="clickColor2('#0099CC',-185,81)" onmouseover="mouseOverColor2('#0099CC')" alt="#0099CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,15,117,19,117,30,108,34,99,30,99,19" onclick="clickColor2('#0066CC',-185,99)" onmouseover="mouseOverColor2('#0066CC')" alt="#0066CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,15,135,19,135,30,126,34,117,30,117,19" onclick="clickColor2('#0033CC',-185,117)" onmouseover="mouseOverColor2('#0033CC')" alt="#0033CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,15,153,19,153,30,144,34,135,30,135,19" onclick="clickColor2('#0000FF',-185,135)" onmouseover="mouseOverColor2('#0000FF')" alt="#0000FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,15,171,19,171,30,162,34,153,30,153,19" onclick="clickColor2('#3333FF',-185,153)" onmouseover="mouseOverColor2('#3333FF')" alt="#3333FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,15,189,19,189,30,180,34,171,30,171,19" onclick="clickColor2('#333399',-185,171)" onmouseover="mouseOverColor2('#333399')" alt="#333399">
                                                                    <area style="cursor: pointer" shape="poly" coords="45,30,54,34,54,45,45,49,36,45,36,34" onclick="clickColor2('#669999',-170,36)" onmouseover="mouseOverColor2('#669999')" alt="#669999">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,30,72,34,72,45,63,49,54,45,54,34" onclick="clickColor2('#009999',-170,54)" onmouseover="mouseOverColor2('#009999')" alt="#009999">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,30,90,34,90,45,81,49,72,45,72,34" onclick="clickColor2('#33CCCC',-170,72)" onmouseover="mouseOverColor2('#33CCCC')" alt="#33CCCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,30,108,34,108,45,99,49,90,45,90,34" onclick="clickColor2('#00CCFF',-170,90)" onmouseover="mouseOverColor2('#00CCFF')" alt="#00CCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,30,126,34,126,45,117,49,108,45,108,34" onclick="clickColor2('#0099FF',-170,108)" onmouseover="mouseOverColor2('#0099FF')" alt="#0099FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,30,144,34,144,45,135,49,126,45,126,34" onclick="clickColor2('#0066FF',-170,126)" onmouseover="mouseOverColor2('#0066FF')" alt="#0066FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,30,162,34,162,45,153,49,144,45,144,34" onclick="clickColor2('#3366FF',-170,144)" onmouseover="mouseOverColor2('#3366FF')" alt="#3366FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,30,180,34,180,45,171,49,162,45,162,34" onclick="clickColor2('#3333CC',-170,162)" onmouseover="mouseOverColor2('#3333CC')" alt="#3333CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="189,30,198,34,198,45,189,49,180,45,180,34" onclick="clickColor2('#666699',-170,180)" onmouseover="mouseOverColor2('#666699')" alt="#666699">
                                                                    <area style="cursor: pointer" shape="poly" coords="36,45,45,49,45,60,36,64,27,60,27,49" onclick="clickColor2('#339966',-155,27)" onmouseover="mouseOverColor2('#339966')" alt="#339966">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,45,63,49,63,60,54,64,45,60,45,49" onclick="clickColor2('#00CC99',-155,45)" onmouseover="mouseOverColor2('#00CC99')" alt="#00CC99">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,45,81,49,81,60,72,64,63,60,63,49" onclick="clickColor2('#00FFCC',-155,63)" onmouseover="mouseOverColor2('#00FFCC')" alt="#00FFCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,45,99,49,99,60,90,64,81,60,81,49" onclick="clickColor2('#00FFFF',-155,81)" onmouseover="mouseOverColor2('#00FFFF')" alt="#00FFFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,45,117,49,117,60,108,64,99,60,99,49" onclick="clickColor2('#33CCFF',-155,99)" onmouseover="mouseOverColor2('#33CCFF')" alt="#33CCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,45,135,49,135,60,126,64,117,60,117,49" onclick="clickColor2('#3399FF',-155,117)" onmouseover="mouseOverColor2('#3399FF')" alt="#3399FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,45,153,49,153,60,144,64,135,60,135,49" onclick="clickColor2('#6699FF',-155,135)" onmouseover="mouseOverColor2('#6699FF')" alt="#6699FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,45,171,49,171,60,162,64,153,60,153,49" onclick="clickColor2('#6666FF',-155,153)" onmouseover="mouseOverColor2('#6666FF')" alt="#6666FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,45,189,49,189,60,180,64,171,60,171,49" onclick="clickColor2('#6600FF',-155,171)" onmouseover="mouseOverColor2('#6600FF')" alt="#6600FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="198,45,207,49,207,60,198,64,189,60,189,49" onclick="clickColor2('#6600CC',-155,189)" onmouseover="mouseOverColor2('#6600CC')" alt="#6600CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="27,60,36,64,36,75,27,79,18,75,18,64" onclick="clickColor2('#339933',-140,18)" onmouseover="mouseOverColor2('#339933')" alt="#339933">
                                                                    <area style="cursor: pointer" shape="poly" coords="45,60,54,64,54,75,45,79,36,75,36,64" onclick="clickColor2('#00CC66',-140,36)" onmouseover="mouseOverColor2('#00CC66')" alt="#00CC66">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,60,72,64,72,75,63,79,54,75,54,64" onclick="clickColor2('#00FF99',-140,54)" onmouseover="mouseOverColor2('#00FF99')" alt="#00FF99">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,60,90,64,90,75,81,79,72,75,72,64" onclick="clickColor2('#66FFCC',-140,72)" onmouseover="mouseOverColor2('#66FFCC')" alt="#66FFCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,60,108,64,108,75,99,79,90,75,90,64" onclick="clickColor2('#66FFFF',-140,90)" onmouseover="mouseOverColor2('#66FFFF')" alt="#66FFFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,60,126,64,126,75,117,79,108,75,108,64" onclick="clickColor2('#66CCFF',-140,108)" onmouseover="mouseOverColor2('#66CCFF')" alt="#66CCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,60,144,64,144,75,135,79,126,75,126,64" onclick="clickColor2('#99CCFF',-140,126)" onmouseover="mouseOverColor2('#99CCFF')" alt="#99CCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,60,162,64,162,75,153,79,144,75,144,64" onclick="clickColor2('#9999FF',-140,144)" onmouseover="mouseOverColor2('#9999FF')" alt="#9999FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,60,180,64,180,75,171,79,162,75,162,64" onclick="clickColor2('#9966FF',-140,162)" onmouseover="mouseOverColor2('#9966FF')" alt="#9966FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="189,60,198,64,198,75,189,79,180,75,180,64" onclick="clickColor2('#9933FF',-140,180)" onmouseover="mouseOverColor2('#9933FF')" alt="#9933FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="207,60,216,64,216,75,207,79,198,75,198,64" onclick="clickColor2('#9900FF',-140,198)" onmouseover="mouseOverColor2('#9900FF')" alt="#9900FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="18,75,27,79,27,90,18,94,9,90,9,79" onclick="clickColor2('#006600',-125,9)" onmouseover="mouseOverColor2('#006600')" alt="#006600">
                                                                    <area style="cursor: pointer" shape="poly" coords="36,75,45,79,45,90,36,94,27,90,27,79" onclick="clickColor2('#00CC00',-125,27)" onmouseover="mouseOverColor2('#00CC00')" alt="#00CC00">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,75,63,79,63,90,54,94,45,90,45,79" onclick="clickColor2('#00FF00',-125,45)" onmouseover="mouseOverColor2('#00FF00')" alt="#00FF00">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,75,81,79,81,90,72,94,63,90,63,79" onclick="clickColor2('#66FF99',-125,63)" onmouseover="mouseOverColor2('#66FF99')" alt="#66FF99">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,75,99,79,99,90,90,94,81,90,81,79" onclick="clickColor2('#99FFCC',-125,81)" onmouseover="mouseOverColor2('#99FFCC')" alt="#99FFCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,75,117,79,117,90,108,94,99,90,99,79" onclick="clickColor2('#CCFFFF',-125,99)" onmouseover="mouseOverColor2('#CCFFFF')" alt="#CCFFFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,75,135,79,135,90,126,94,117,90,117,79" onclick="clickColor2('#CCCCFF',-125,117)" onmouseover="mouseOverColor2('#CCCCFF')" alt="#CCCCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,75,153,79,153,90,144,94,135,90,135,79" onclick="clickColor2('#CC99FF',-125,135)" onmouseover="mouseOverColor2('#CC99FF')" alt="#CC99FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,75,171,79,171,90,162,94,153,90,153,79" onclick="clickColor2('#CC66FF',-125,153)" onmouseover="mouseOverColor2('#CC66FF')" alt="#CC66FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,75,189,79,189,90,180,94,171,90,171,79" onclick="clickColor2('#CC33FF',-125,171)" onmouseover="mouseOverColor2('#CC33FF')" alt="#CC33FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="198,75,207,79,207,90,198,94,189,90,189,79" onclick="clickColor2('#CC00FF',-125,189)" onmouseover="mouseOverColor2('#CC00FF')" alt="#CC00FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="216,75,225,79,225,90,216,94,207,90,207,79" onclick="clickColor2('#9900CC',-125,207)" onmouseover="mouseOverColor2('#9900CC')" alt="#9900CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="9,90,18,94,18,105,9,109,0,105,0,94" onclick="clickColor2('#003300',-110,0)" onmouseover="mouseOverColor2('#003300')" alt="#003300">
                                                                    <area style="cursor: pointer" shape="poly" coords="27,90,36,94,36,105,27,109,18,105,18,94" onclick="clickColor2('#009933',-110,18)" onmouseover="mouseOverColor2('#009933')" alt="#009933">
                                                                    <area style="cursor: pointer" shape="poly" coords="45,90,54,94,54,105,45,109,36,105,36,94" onclick="clickColor2('#33CC33',-110,36)" onmouseover="mouseOverColor2('#33CC33')" alt="#33CC33">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,90,72,94,72,105,63,109,54,105,54,94" onclick="clickColor2('#66FF66',-110,54)" onmouseover="mouseOverColor2('#66FF66')" alt="#66FF66">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,90,90,94,90,105,81,109,72,105,72,94" onclick="clickColor2('#99FF99',-110,72)" onmouseover="mouseOverColor2('#99FF99')" alt="#99FF99">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,90,108,94,108,105,99,109,90,105,90,94" onclick="clickColor2('#CCFFCC',-110,90)" onmouseover="mouseOverColor2('#CCFFCC')" alt="#CCFFCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,90,126,94,126,105,117,109,108,105,108,94" onclick="clickColor2('#FFFFFF',-110,108)" onmouseover="mouseOverColor2('#FFFFFF')" alt="#FFFFFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,90,144,94,144,105,135,109,126,105,126,94" onclick="clickColor2('#FFCCFF',-110,126)" onmouseover="mouseOverColor2('#FFCCFF')" alt="#FFCCFF">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,90,162,94,162,105,153,109,144,105,144,94" onclick="clickColor2('#FF99FF',-110,144)" onmouseover="mouseOverColor2('#FF99FF')" alt="#FF99FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,90,180,94,180,105,171,109,162,105,162,94" onclick="clickColor2('#FF66FF',-110,162)" onmouseover="mouseOverColor2('#FF66FF')" alt="#FF66FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="189,90,198,94,198,105,189,109,180,105,180,94" onclick="clickColor2('#FF00FF',-110,180)" onmouseover="mouseOverColor2('#FF00FF')" alt="#FF00FF">
                                                                    <area style="cursor: pointer" shape="poly" coords="207,90,216,94,216,105,207,109,198,105,198,94" onclick="clickColor2('#CC00CC',-110,198)" onmouseover="mouseOverColor2('#CC00CC')" alt="#CC00CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="225,90,234,94,234,105,225,109,216,105,216,94" onclick="clickColor2('#660066',-110,216)" onmouseover="mouseOverColor2('#660066')" alt="#660066">
                                                                    <area style="cursor: pointer" shape="poly" coords="18,105,27,109,27,120,18,124,9,120,9,109" onclick="clickColor2('#336600',-95,9)" onmouseover="mouseOverColor2('#336600')" alt="#336600">
                                                                    <area style="cursor: pointer" shape="poly" coords="36,105,45,109,45,120,36,124,27,120,27,109" onclick="clickColor2('#009900',-95,27)" onmouseover="mouseOverColor2('#009900')" alt="#009900">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,105,63,109,63,120,54,124,45,120,45,109" onclick="clickColor2('#66FF33',-95,45)" onmouseover="mouseOverColor2('#66FF33')" alt="#66FF33">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,105,81,109,81,120,72,124,63,120,63,109" onclick="clickColor2('#99FF66',-95,63)" onmouseover="mouseOverColor2('#99FF66')" alt="#99FF66">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,105,99,109,99,120,90,124,81,120,81,109" onclick="clickColor2('#CCFF99',-95,81)" onmouseover="mouseOverColor2('#CCFF99')" alt="#CCFF99">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,105,117,109,117,120,108,124,99,120,99,109" onclick="clickColor2('#FFFFCC',-95,99)" onmouseover="mouseOverColor2('#FFFFCC')" alt="#FFFFCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,105,135,109,135,120,126,124,117,120,117,109" onclick="clickColor2('#FFCCCC',-95,117)" onmouseover="mouseOverColor2('#FFCCCC')" alt="#FFCCCC">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,105,153,109,153,120,144,124,135,120,135,109" onclick="clickColor2('#FF99CC',-95,135)" onmouseover="mouseOverColor2('#FF99CC')" alt="#FF99CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,105,171,109,171,120,162,124,153,120,153,109" onclick="clickColor2('#FF66CC',-95,153)" onmouseover="mouseOverColor2('#FF66CC')" alt="#FF66CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,105,189,109,189,120,180,124,171,120,171,109" onclick="clickColor2('#FF33CC',-95,171)" onmouseover="mouseOverColor2('#FF33CC')" alt="#FF33CC">
                                                                    <area style="cursor: pointer" shape="poly" coords="198,105,207,109,207,120,198,124,189,120,189,109" onclick="clickColor2('#CC0099',-95,189)" onmouseover="mouseOverColor2('#CC0099')" alt="#CC0099">
                                                                    <area style="cursor: pointer" shape="poly" coords="216,105,225,109,225,120,216,124,207,120,207,109" onclick="clickColor2('#993399',-95,207)" onmouseover="mouseOverColor2('#993399')" alt="#993399">
                                                                    <area style="cursor: pointer" shape="poly" coords="27,120,36,124,36,135,27,139,18,135,18,124" onclick="clickColor2('#333300',-80,18)" onmouseover="mouseOverColor2('#333300')" alt="#333300">
                                                                    <area style="cursor: pointer" shape="poly" coords="45,120,54,124,54,135,45,139,36,135,36,124" onclick="clickColor2('#669900',-80,36)" onmouseover="mouseOverColor2('#669900')" alt="#669900">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,120,72,124,72,135,63,139,54,135,54,124" onclick="clickColor2('#99FF33',-80,54)" onmouseover="mouseOverColor2('#99FF33')" alt="#99FF33">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,120,90,124,90,135,81,139,72,135,72,124" onclick="clickColor2('#CCFF66',-80,72)" onmouseover="mouseOverColor2('#CCFF66')" alt="#CCFF66">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,120,108,124,108,135,99,139,90,135,90,124" onclick="clickColor2('#FFFF99',-80,90)" onmouseover="mouseOverColor2('#FFFF99')" alt="#FFFF99">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,120,126,124,126,135,117,139,108,135,108,124" onclick="clickColor2('#FFCC99',-80,108)" onmouseover="mouseOverColor2('#FFCC99')" alt="#FFCC99">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,120,144,124,144,135,135,139,126,135,126,124" onclick="clickColor2('#FF9999',-80,126)" onmouseover="mouseOverColor2('#FF9999')" alt="#FF9999">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,120,162,124,162,135,153,139,144,135,144,124" onclick="clickColor2('#FF6699',-80,144)" onmouseover="mouseOverColor2('#FF6699')" alt="#FF6699">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,120,180,124,180,135,171,139,162,135,162,124" onclick="clickColor2('#FF3399',-80,162)" onmouseover="mouseOverColor2('#FF3399')" alt="#FF3399">
                                                                    <area style="cursor: pointer" shape="poly" coords="189,120,198,124,198,135,189,139,180,135,180,124" onclick="clickColor2('#CC3399',-80,180)" onmouseover="mouseOverColor2('#CC3399')" alt="#CC3399">
                                                                    <area style="cursor: pointer" shape="poly" coords="207,120,216,124,216,135,207,139,198,135,198,124" onclick="clickColor2('#990099',-80,198)" onmouseover="mouseOverColor2('#990099')" alt="#990099">
                                                                    <area style="cursor: pointer" shape="poly" coords="36,135,45,139,45,150,36,154,27,150,27,139" onclick="clickColor2('#666633',-65,27)" onmouseover="mouseOverColor2('#666633')" alt="#666633">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,135,63,139,63,150,54,154,45,150,45,139" onclick="clickColor2('#99CC00',-65,45)" onmouseover="mouseOverColor2('#99CC00')" alt="#99CC00">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,135,81,139,81,150,72,154,63,150,63,139" onclick="clickColor2('#CCFF33',-65,63)" onmouseover="mouseOverColor2('#CCFF33')" alt="#CCFF33">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,135,99,139,99,150,90,154,81,150,81,139" onclick="clickColor2('#FFFF66',-65,81)" onmouseover="mouseOverColor2('#FFFF66')" alt="#FFFF66">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,135,117,139,117,150,108,154,99,150,99,139" onclick="clickColor2('#FFCC66',-65,99)" onmouseover="mouseOverColor2('#FFCC66')" alt="#FFCC66">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,135,135,139,135,150,126,154,117,150,117,139" onclick="clickColor2('#FF9966',-65,117)" onmouseover="mouseOverColor2('#FF9966')" alt="#FF9966">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,135,153,139,153,150,144,154,135,150,135,139" onclick="clickColor2('#FF6666',-65,135)" onmouseover="mouseOverColor2('#FF6666')" alt="#FF6666">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,135,171,139,171,150,162,154,153,150,153,139" onclick="clickColor2('#FF0066',-65,153)" onmouseover="mouseOverColor2('#FF0066')" alt="#FF0066">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,135,189,139,189,150,180,154,171,150,171,139" onclick="clickColor2('#CC6699',-65,171)" onmouseover="mouseOverColor2('#CC6699')" alt="#CC6699">
                                                                    <area style="cursor: pointer" shape="poly" coords="198,135,207,139,207,150,198,154,189,150,189,139" onclick="clickColor2('#993366',-65,189)" onmouseover="mouseOverColor2('#993366')" alt="#993366">
                                                                    <area style="cursor: pointer" shape="poly" coords="45,150,54,154,54,165,45,169,36,165,36,154" onclick="clickColor2('#999966',-50,36)" onmouseover="mouseOverColor2('#999966')" alt="#999966">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,150,72,154,72,165,63,169,54,165,54,154" onclick="clickColor2('#CCCC00',-50,54)" onmouseover="mouseOverColor2('#CCCC00')" alt="#CCCC00">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,150,90,154,90,165,81,169,72,165,72,154" onclick="clickColor2('#FFFF00',-50,72)" onmouseover="mouseOverColor2('#FFFF00')" alt="#FFFF00">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,150,108,154,108,165,99,169,90,165,90,154" onclick="clickColor2('#FFCC00',-50,90)" onmouseover="mouseOverColor2('#FFCC00')" alt="#FFCC00">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,150,126,154,126,165,117,169,108,165,108,154" onclick="clickColor2('#FF9933',-50,108)" onmouseover="mouseOverColor2('#FF9933')" alt="#FF9933">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,150,144,154,144,165,135,169,126,165,126,154" onclick="clickColor2('#FF6600',-50,126)" onmouseover="mouseOverColor2('#FF6600')" alt="#FF6600">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,150,162,154,162,165,153,169,144,165,144,154" onclick="clickColor2('#FF5050',-50,144)" onmouseover="mouseOverColor2('#FF5050')" alt="#FF5050">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,150,180,154,180,165,171,169,162,165,162,154" onclick="clickColor2('#CC0066',-50,162)" onmouseover="mouseOverColor2('#CC0066')" alt="#CC0066">
                                                                    <area style="cursor: pointer" shape="poly" coords="189,150,198,154,198,165,189,169,180,165,180,154" onclick="clickColor2('#660033',-50,180)" onmouseover="mouseOverColor2('#660033')" alt="#660033">
                                                                    <area style="cursor: pointer" shape="poly" coords="54,165,63,169,63,180,54,184,45,180,45,169" onclick="clickColor2('#996633',-35,45)" onmouseover="mouseOverColor2('#996633')" alt="#996633">
                                                                    <area style="cursor: pointer" shape="poly" coords="72,165,81,169,81,180,72,184,63,180,63,169" onclick="clickColor2('#CC9900',-35,63)" onmouseover="mouseOverColor2('#CC9900')" alt="#CC9900">
                                                                    <area style="cursor: pointer" shape="poly" coords="90,165,99,169,99,180,90,184,81,180,81,169" onclick="clickColor2('#FF9900',-35,81)" onmouseover="mouseOverColor2('#FF9900')" alt="#FF9900">
                                                                    <area style="cursor: pointer" shape="poly" coords="108,165,117,169,117,180,108,184,99,180,99,169" onclick="clickColor2('#CC6600',-35,99)" onmouseover="mouseOverColor2('#CC6600')" alt="#CC6600">
                                                                    <area style="cursor: pointer" shape="poly" coords="126,165,135,169,135,180,126,184,117,180,117,169" onclick="clickColor2('#FF3300',-35,117)" onmouseover="mouseOverColor2('#FF3300')" alt="#FF3300">
                                                                    <area style="cursor: pointer" shape="poly" coords="144,165,153,169,153,180,144,184,135,180,135,169" onclick="clickColor2('#FF0000',-35,135)" onmouseover="mouseOverColor2('#FF0000')" alt="#FF0000">
                                                                    <area style="cursor: pointer" shape="poly" coords="162,165,171,169,171,180,162,184,153,180,153,169" onclick="clickColor2('#CC0000',-35,153)" onmouseover="mouseOverColor2('#CC0000')" alt="#CC0000">
                                                                    <area style="cursor: pointer" shape="poly" coords="180,165,189,169,189,180,180,184,171,180,171,169" onclick="clickColor2('#990033',-35,171)" onmouseover="mouseOverColor2('#990033')" alt="#990033">
                                                                    <area style="cursor: pointer" shape="poly" coords="63,180,72,184,72,195,63,199,54,195,54,184" onclick="clickColor2('#663300',-20,54)" onmouseover="mouseOverColor2('#663300')" alt="#663300">
                                                                    <area style="cursor: pointer" shape="poly" coords="81,180,90,184,90,195,81,199,72,195,72,184" onclick="clickColor2('#996600',-20,72)" onmouseover="mouseOverColor2('#996600')" alt="#996600">
                                                                    <area style="cursor: pointer" shape="poly" coords="99,180,108,184,108,195,99,199,90,195,90,184" onclick="clickColor2('#CC3300',-20,90)" onmouseover="mouseOverColor2('#CC3300')" alt="#CC3300">
                                                                    <area style="cursor: pointer" shape="poly" coords="117,180,126,184,126,195,117,199,108,195,108,184" onclick="clickColor2('#993300',-20,108)" onmouseover="mouseOverColor2('#993300')" alt="#993300">
                                                                    <area style="cursor: pointer" shape="poly" coords="135,180,144,184,144,195,135,199,126,195,126,184" onclick="clickColor2('#990000',-20,126)" onmouseover="mouseOverColor2('#990000')" alt="#990000">
                                                                    <area style="cursor: pointer" shape="poly" coords="153,180,162,184,162,195,153,199,144,195,144,184" onclick="clickColor2('#800000',-20,144)" onmouseover="mouseOverColor2('#800000')" alt="#800000">
                                                                    <area style="cursor: pointer" shape="poly" coords="171,180,180,184,180,195,171,199,162,195,162,184" onclick="clickColor2('#993333',-20,162)" onmouseover="mouseOverColor2('#993333')" alt="#993333">
                                                                </map>

                                                                <script>var thistop = ""; var thisleft = "";</script>
                                                                <%--<div id="selectedhexagon" style="visibility: visible; position: relative; width: 21px; height: 21px; background-image: url('../images/img_selectedcolor.gif'); top: -140px; left: 162px;"></div>--%>
                                                                <div id="divpreview2" style="background-color: rgb(0, 0, 0); visibility: hidden;">&nbsp;</div>

                                                            </div>

                                                        </li>
                                                        <li>
                                                            <div id="lumtopcontainer2" style="width: 300px">
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>

                                            <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Cured Clarity：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk固化外觀Clarity" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                            </asp:CheckBoxList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>
                                            <%-- 固化外觀(Dryness) --%>
                                            <div id="Area固化外觀Dryness" runat="server">
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        Cured Dryness：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:CheckBoxList runat="server" ID="chk固化外觀Dryness" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6" onChange="Chk固化外觀Dryness('50');">
                                                                </asp:CheckBoxList>
                                                                <asp:TextBox runat="server" ID="txt固化外觀DrynessOther" CssClass="form-control" />
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        Date：
                                                    </div>
                                                    <div class="td">
                                                        <div class="input-group date pull-left">
                                                            <asp:TextBox ID="txt固化外觀DrynessDate" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="td hd">
                                                        Remark：
                                                    </div>
                                                    <div class="td">
                                                        <asp:TextBox ID="txt固化外觀DrynessRemark" runat="server" CssClass="form-control"></asp:TextBox>
                                                    </div>

                                                </div>
                                            </div>

                                            <div style="border: 1px groove rgb(0, 0, 0); text-align: center"></div>

                                            <%-- 固化外觀(Appearance) --%>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Cured Appearance：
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
                                                            <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance_Bubble" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6" onChange="Chk固化外觀Appearance_Bubble('39');">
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
                                                            <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance_Crack" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6" onChange="Chk固化外觀Appearance_Crack('49');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt固化外觀Appearance_CrackOther" CssClass="form-control" />
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                                                                    <div class="tb-single-rwd" id="AreaAppearance_Fluidity">
                                                <div class="td hd">
                                                    Cured Fluidity：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk固化外觀Appearance_Fluidity" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" RepeatColumns="6">
                                                            </asp:CheckBoxList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                              <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>

                                        <%-- 硬度 (Hardness) --%>
                                        <div class="edit-form" id="Area硬度Hardness" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Hardness：</strong>
                                            </div>
                                            <%--                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Hardness Shore：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl硬度Shore" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="Shore 00">Shore 00</asp:ListItem>
                                                                <asp:ListItem Value="Shore A">Shore A</asp:ListItem>
                                                                <asp:ListItem Value="Shore D">Shore D</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt硬度Shore" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="150px" />
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Hardness Pencil：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt硬度Pensil" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="150px" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl硬度Pensil" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="B">B</asp:ListItem>
                                                                <asp:ListItem Value="H">H</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>--%>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Hardness：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl硬度計Hardness" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="Shore 00">Shore 00</asp:ListItem>
                                                                <asp:ListItem Value="Shore A">Shore A</asp:ListItem>
                                                                <asp:ListItem Value="Shore D">Shore D</asp:ListItem>
                                                                <asp:ListItem Value="Pencil B">Pencil B</asp:ListItem>
                                                                <asp:ListItem Value="Pencil H">Pencil H</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt硬度Hardness" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="150px" />
                                                        </li>
                                                </div>
                                                <div class="td hd">
                                                    Test position：
                                                </div>
                                                <div class="td">
                                                    <asp:DropDownList runat="server" ID="ddl硬度Hardness_測試位置" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                        <asp:ListItem Value="Surface">Surface</asp:ListItem>
                                                        <asp:ListItem Value="Inner">Inner</asp:ListItem>
                                                        <asp:ListItem Value="Side">Side</asp:ListItem>
                                                    </asp:DropDownList>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Temperature：
                                                </div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt硬度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="150px" />
                                                </div>
                                                <div class="td hd">Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt硬度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Remark：
                                                </div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt硬度_備註" CssClass="form-control" />
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel25" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <a class="btn btn-primary-line wid_100px" onclick="div硬度Add();" id="btn硬度Newadd">NewAdd</a>
                                                    <input type="button" runat="server" id="硬度新增後關閉" style="display: none" onserverclick="硬度新增後關閉_Trigger" />
                                                    <asp:HiddenField ID="hidtxt硬度_硬度計" runat="server" />
                                                    <asp:HiddenField ID="hidtxt硬度" runat="server" />
                                                    <asp:HiddenField ID="hidtxt硬度_位置" runat="server" />
                                                    <asp:HiddenField ID="hidtxt硬度_溫度" runat="server" />
                                                    <asp:HiddenField ID="hidtxt硬度_測試日期" runat="server" />
                                                    <asp:HiddenField ID="hidtxt硬度_備註" runat="server" />
                                                    <asp:HiddenField ID="hid硬度_idx" runat="server" />
                                                    <div class="tb-single-rwd">
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="硬度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Tester</th>
                                                                            <th align="center" width="10%">Hardness</th>
                                                                            <th align="center" width="5%">Test<br>
                                                                                Position</th>
                                                                            <th align="center" width="5%">Temperature(℃)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Remark</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater硬度" runat="server" OnItemDataBound="硬度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="硬度_硬度計" runat="server" Text='<%# Eval("硬度計") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="硬度" runat="server" Text='<%# Eval("硬度") %>' CssClass="form-control wid_100 chknum" MaxLength="5"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="硬度_位置" runat="server" Text='<%# Eval("測試位置") %>' CssClass="form-contrl"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="硬度_溫度" runat="server" Text='<%# Eval("測試溫度") %>' CssClass="form-control chknum" MaxLength="5"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="硬度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="硬度_備註" runat="server" Text='<%# Eval("備註") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="硬度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="硬度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="硬度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>










                                        <%-- 收縮率 --%>
                                        <div class="tb-single-rwd" id="Area收縮率Shrinakge" runat="server">
                                            <div class="td hd">
                                                Shrinkage：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt收縮率Shrinakge" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" />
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
                                        <div class="edit-form" id="Area吸水率WaterAbsorption" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Water Absorption：</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Test method：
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
                                                                <asp:TextBox runat="server" ID="txt吸水率_溫度" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="60px" />
                                                            </li>
                                                            <li>℃</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt吸水率_時間" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="60px" />
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl吸水率_單位" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                                    <asp:ListItem Value="min">min</asp:ListItem>
                                                                    <asp:ListItem Value="hrs">hrs</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">Water Absorption</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt吸水率WA" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" />
                                                        </li>
                                                        <li>%
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt吸水率_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>



                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel19" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <a class="btn btn-primary-line wid_100px" onclick="div吸水率Add();" id="btn吸水率Newadd">NewAdd</a>
                                                    <input type="button" runat="server" id="吸水率新增後關閉" style="display: none" onserverclick="吸水率新增後關閉_Trigger" />
                                                    <asp:HiddenField ID="hidtxt吸水率_方法" runat="server" />
                                                    <asp:HiddenField ID="hidtxt吸水率_溫度" runat="server" />
                                                    <asp:HiddenField ID="hidtxt吸水率_時間" runat="server" />
                                                    <asp:HiddenField ID="hidtxt吸水率_單位" runat="server" />
                                                    <asp:HiddenField ID="hidtxt吸水率" runat="server" />
                                                    <asp:HiddenField ID="hidtxt吸水率_測試日期" runat="server" />
                                                    <asp:HiddenField ID="hid吸水率_idx" runat="server" />
                                                    <div class="tb-single-rwd">
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="吸水率頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Method</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="5%">Time</th>
                                                                            <th align="center" width="5%">Unit.</th>
                                                                            <th align="center" width="10%">Water<br>
                                                                                Absorption(%)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater吸水率" runat="server" OnItemDataBound="吸水率_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="吸水率_方法" runat="server" Text='<%# Eval("吸水率Testmothod") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="吸水率_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100" MaxLength="3"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="吸水率_時間" runat="server" Text='<%# Eval("時間") %>' CssClass="form-contrl" MaxLength="2"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="吸水率_單位" runat="server" Text='<%# Eval("單位") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="吸水率_吸水率" runat="server" Text='<%# Eval("吸水率WA") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="吸水率_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="吸水率修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="吸水率修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="吸水率新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>




                                        </div>

                                    </div>
                                </div>
                                <%-- tab012_Machenical  --%>
                                <div id="tab012" class="tab-pane fade">
                                    <div class="edit-form">
                                        <%-- 抗張強度 --%>
                                        <div id="Area拉伸率Elongation" runat="server"></div>
                                        <div class="edit-form" id="Area抗張強度Tensile" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Tensile Strength</strong>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Tensile：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗張強度Tensile" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>psi
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Elongation：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt拉伸率Elongation" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" />
                                                        </li>
                                                        <li>%
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <%-- 拉伸率_測試溫度 --%>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗張強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 25℃、40℃、60℃、80℃、其他" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt抗張強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel54" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div抗張強度Add();" id="btn抗張強度Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="抗張強度新增後關閉" style="display: none" onserverclick="抗張強度新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt抗張強度_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗張強度_拉伸率" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗張強度_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗張強度_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid抗張強度_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="抗張強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Tensile Strength(psi)</th>
                                                                            <th align="center" width="10%">Elongation(%)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater抗張強度" runat="server" OnItemDataBound="抗張強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗張強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗張強度_拉伸率" runat="server" Text='<%# Eval("拉伸率") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗張強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="抗張強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗張強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗張強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="抗張強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                        <%-- 抗撕裂強度_測試溫度 --%>
                                        <div class="edit-form" id="Area抗撕裂強度Tear" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Tear Strength</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Tear：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗撕裂強度Tear" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" Width="150px" />
                                                        </li>
                                                        <li>ppi 
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗撕裂強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 25℃、40℃、60℃、80℃、其他" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt抗撕裂強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel55" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div抗撕裂強度Add();" id="btn抗撕裂強度Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="抗撕裂強度新增後關閉" style="display: none" onserverclick="抗撕裂強度新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt抗撕裂強度_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗撕裂強度_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗撕裂強度_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid抗撕裂強度_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="抗撕裂強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Tear Strength(ppi)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater抗撕裂強度" runat="server" OnItemDataBound="抗撕裂強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗撕裂強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗撕裂強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="抗撕裂強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗撕裂強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗撕裂強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="抗撕裂強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                        <%-- 抗壓強度 --%>
                                        <div class="edit-form" id="Area抗壓強度Compression" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Compression Strength</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Compression：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗壓強度Compression" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>psi  
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗壓強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 25℃、40℃、60℃、80℃、其他" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt抗壓強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel56" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div抗壓強度Add();" id="btn抗壓強度Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="抗壓強度新增後關閉" style="display: none" onserverclick="抗壓強度新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt抗壓強度_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗壓強度_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗壓強度_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid抗壓強度_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="抗壓強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Compression Strength(psi)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater抗壓強度" runat="server" OnItemDataBound="抗壓強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗壓強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗壓強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="抗壓強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗壓強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗壓強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="抗壓強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>


                                        <%-- 抗彎曲強度 --%>
                                        <div class="edit-form" id="Area抗彎曲強度Flexture" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Flexture Strength</strong>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Flexture：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗彎曲強度Flexture" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>psi  
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt抗彎曲強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 25℃、40℃、60℃、80℃、其他" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">

                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt抗彎曲強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel57" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div抗彎曲強度Add();" id="btn抗彎曲強度Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="抗彎曲強度新增後關閉" style="display: none" onserverclick="抗彎曲強度新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt抗彎曲強度_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗彎曲強度_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt抗彎曲強度_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid抗彎曲強度_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="抗彎曲強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Flexture(psi)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="10%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater抗彎曲強度" runat="server" OnItemDataBound="抗彎曲強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗彎曲強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="抗彎曲強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="抗彎曲強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗彎曲強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="抗彎曲強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="抗彎曲強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>

                                        </div>
                                        <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                        <br />
                                        <%-- 壓縮回彈率_施力_測試溫度 --%>
                                        <div class="edit-form" id="Area壓縮回彈率Recovery" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Compression recovery rate</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Recovery：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt壓縮回彈率Recovery" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>%
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">
                                                    Load：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt施力Load" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                        </li>
                                                        <li>Kg
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt壓縮回彈率_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 23℃ " />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Time</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt壓縮回彈率_測試時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="150px" ToolTip="常用: 22hrs" />
                                                        </li>
                                                        <li>hrs
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Test Date：
                                                </div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt壓縮回彈率_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                        <br />
                                        <%-- 剪切接著強度_測試溫度 --%>
                                        <div class="edit-form" id="Area剪切接著強度Lapshear" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Lap Shear Strength</strong>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Lap shear：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt剪切接著強度Lapshear" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>psi  
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt剪切接著強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Test Base Material：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk剪切接著強度_測試基材" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" OnChange="Chk剪切接著強度_測試基材('34');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt剪切接著強度_測試基材其他" CssClass="form-control" />
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt剪切接著強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel48" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div剪切接著強度測試Add();" id="btn剪切接著強度測試Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="剪切接著強度新增後關閉" style="display: none" onserverclick="剪切接著強度測試新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt剪切接著強度測試_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剪切接著強度測試_基材" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剪切接著強度測試_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剪切接著強度測試_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid剪切接著強度測試_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="剪切接著強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="20%">Base Material</th>
                                                                            <th align="center" width="10%">Lap Shear Strength(psi)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater剪切接著強度" runat="server" OnItemDataBound="剪切接著強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剪切接著強度_基材" runat="server" Text='<%# Eval("基材") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剪切接著強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剪切接著強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="剪切接著強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="剪切接著強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="剪切接著強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="剪切接著強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                        <%-- 剝離接著強度_測試溫度 --%>
                                        <div class="edit-form" id="Area剝離接著強度Peel" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Peel Strength</strong>
                                            </div>

                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Peel：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt剝離接著強度Peel" CssClass="form-control chknum" placeholder="#,###.##" MaxLength="8" Width="150px" />
                                                        </li>
                                                        <li>psi  
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt剝離接著強度_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" ToolTip="常用: 25℃、40℃、60℃、80℃" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Test Base Material：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk剝離接著強度_測試基材" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" OnChange="Chk剝離接著強度_測試基材('34');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt剝離接著強度_測試基材其他" CssClass="form-control" />
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt剝離接著強度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel49" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div剝離接著強度測試Add();" id="btn剝離接著強度測試Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="剝離接著強度新增後關閉" style="display: none" onserverclick="剝離接著強度測試新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt剝離接著強度測試_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剝離接著強度測試_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剝離接著強度測試_溫度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt剝離接著強度測試_基材" runat="server" />
                                                            <asp:HiddenField ID="hid剝離接著強度測試_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="剝離接著強度頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="20%">Base Material</th>
                                                                            <th align="center" width="10%">Peel Strength<br />
                                                                                (psi)</th>
                                                                            <th align="center" width="10%">Temperature<br />
                                                                                (℃)</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater剝離接著強度" runat="server" OnItemDataBound="剝離接著強度_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剝離接著強度_基材" runat="server" Text='<%# Eval("基材") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剝離接著強度_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="剝離接著強度_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="剝離接著強度_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="剝離接著強度修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="剝離接著強度修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="剝離接著強度新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                        <%-- 接著測試 --%>
                                        <div class="edit-form" id="Area接著測試Adhesive" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Adhesive test</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Adhesive：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl接著測試" AppendDataBoundItems="true" CssClass="selectpicker" Style="font-size: xx-large; font-weight: bold">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="⨉">⨉</asp:ListItem>
                                                                <asp:ListItem Value="〇">〇</asp:ListItem>
                                                                <asp:ListItem Value="⚫">⚫</asp:ListItem>
                                                                <asp:ListItem Value="NA">NA</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Base Material：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk接著測試_基材" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" OnChange="Chk接著測試_基材('24');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt接著測試_基材其他" CssClass="form-control" />
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt接著測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel50" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div接著測試Add();" id="btn接著測試Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="接著測試新增後關閉" style="display: none" onserverclick="接著測試新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt接著測試_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt接著測試_基材" runat="server" />
                                                            <asp:HiddenField ID="hidtxt接著測試" runat="server" />
                                                            <asp:HiddenField ID="hid接著測試_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="接著測試頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="20%">Base Material</th>
                                                                            <th align="center" width="10%">Adhesive test</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater接著測試" runat="server" OnItemDataBound="接著測試_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="接著測試_基材" runat="server" Text='<%# Eval("基材") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="接著測試" runat="server" Text='<%# Eval("接著測試") %>' CssClass="form-control"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="接著測試_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="接著測試修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="接著測試修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="接著測試新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                        <%-- 百格接著測試_測試溫度 --%>
                                        <div class="edit-form" id="Area百格接著測試100cuts" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">100 Cuts test</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    100 cuts：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt百格接著測試" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>/100) off   
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt百格接著測試_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Base Material：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:CheckBoxList runat="server" ID="chk百格接著測試_基材" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" OnChange="Chk百格接著測試_基材('24');">
                                                            </asp:CheckBoxList>
                                                            <asp:TextBox runat="server" ID="txt百格接著測試_基材其他" CssClass="form-control" />
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt百格接著測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel51" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div百格接著測試Add();" id="btn百格接著測試Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="百格接著測試新增後關閉" style="display: none" onserverclick="百格接著測試新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt百格接著測試_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt百格接著測試_基材" runat="server" />
                                                            <asp:HiddenField ID="hidtxt百格接著測試_百格接著" runat="server" />
                                                            <asp:HiddenField ID="hidtxt百格接著測試_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid百格接著測試_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="百格接著測試頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="15%">Base Material</th>
                                                                            <th align="center" width="5%">(###/100)off</th>
                                                                            <th align="center" width="5%">Temperature(℃)</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater百格接著測試" runat="server" OnItemDataBound="百格接著測試_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="百格接著測試_基材" runat="server" Text='<%# Eval("基材") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="百格接著測試" runat="server" Text='<%# Eval("百格接著測試") %>' CssClass="form-control wid_50px chknum" MaxLength="3"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="百格接著測試_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_50px chknum" Style="text-align: center"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="百格接著測試_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="百格接著測試修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="百格接著測試修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="百格接著測試新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                        <%-- 耐衝擊測試 --%>
                                        <div class="edit-form" id="Area耐衝擊測試IZOD" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Impact Strength：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>IZOD  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt耐衝擊測試IZOD" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" Width="150px" />
                                                        </li>
                                                        <li>J/cm    
                                                        </li>
                                                        <li>Test Date  
                                                        </li>
                                                        <li>
                                                            <div class="input-group date">
                                                                <asp:TextBox ID="txt耐衝擊測試IZOD_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                    <i class="icon-calendar-full"></i>
                                                                </div>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 球壓測試 --%>
                                        <div class="edit-form" id="Area球壓測試BPT" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Ball press test</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Strength：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt球壓測試BPT" CssClass="form-control chknum" placeholder="#.##" MaxLength="4" Width="150px" ToolTip="< 0.2mm 顯示Pass；<=0.2mm顯示NG" />
                                                        </li>
                                                        <li>mm
                                                        </li>
                                                        <li>
                                                            <asp:Label ID="lbl球壓測試BPT" runat="server" Text="" Font-Bold="true" Font-Size="XX-Large" />
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="td hd">Temperature</div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt球壓測試_測試溫度" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Test Date：</div>
                                                <div class="td pull-left">
                                                    <div class="input-group date">
                                                        <asp:TextBox ID="txt球壓測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                            <i class="icon-calendar-full"></i>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel53" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div球壓測試Add();" id="btn球壓測試Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="球壓測試新增後關閉" style="display: none" onserverclick="球壓測試新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt球壓測試_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt球壓測試_強度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt球壓測試_溫度" runat="server" />
                                                            <asp:HiddenField ID="hid球壓測試_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="球壓測試頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">Strength(mm)</th>
                                                                            <th align="center" width="10%">Temperature(℃)</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater球壓測試" runat="server" OnItemDataBound="球壓測試_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="球壓測試_強度" runat="server" Text='<%# Eval("強度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="球壓測試_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="球壓測試_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="球壓測試修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="球壓測試修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="球壓測試新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>

                                    </div>
                                </div>
                                <%-- tab013_Electronic --%>
                                <div id="tab013" class="tab-pane fade">
                                    <div class="edit-form">
                                        <%-- 介電強度 --%>
                                        <div class="tb-single-rwd" id="Area介電強度DS" runat="server">
                                            <div class="td hd">
                                                Dielectric Strength (D.S.)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt介電強度DS" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="150px" />
                                                    </li>
                                                    <li>KV/mm   
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Test Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt介電強度DS_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <%-- 體積阻抗 --%>
                                        <div class="tb-single-rwd" id="Area體積阻抗VR" runat="server">
                                            <div class="td hd">
                                                Volume Resistivity (V.R.)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt體積阻抗VR" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>*10^
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt體積阻抗VR次方" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" />
                                                    </li>
                                                    <li>Ω
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Test Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt體積阻抗VR_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <%-- 表面阻抗 --%>
                                        <div class="tb-single-rwd" id="Area表面阻抗SR" runat="server">
                                            <div class="td hd">
                                                Surface Resistivity (S.R.)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt表面阻抗" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>*10^
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt表面阻抗次方" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" />
                                                    </li>
                                                    <li>Ω
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Test Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt表面阻抗SR_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 絕緣阻抗 --%>
                                        <div class="edit-form" id="Area絕緣阻抗IR" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Insulation Resistance</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    I.R.：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt絕緣阻抗IR" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>sec</li>
                                                        <li>(Ohm)：
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt絕緣阻抗IR_測試阻抗" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl絕緣阻抗IR_測試阻抗單位" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="Ω">Ω</asp:ListItem>
                                                                <asp:ListItem Value="MΩ">MΩ</asp:ListItem>
                                                                <asp:ListItem Value="TΩ">TΩ</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>

                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Voltage 
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt絕緣阻抗IR_測試電壓起" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>~
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt絕緣阻抗IR_測試電壓迄" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                        </li>
                                                        <li>V
                                                        </li>
                                                        <li>Test Date
                                                        </li>
                                                        <li>
                                                            <div class="input-group date">
                                                                <asp:TextBox ID="txt絕緣阻抗IR測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                    <i class="icon-calendar-full"></i>
                                                                </div>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel13" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div絕緣阻抗Add();" id="btn絕緣阻抗Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="絕緣阻抗新增後關閉" style="display: none" onserverclick="絕緣阻抗新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt絕緣阻抗_絕緣阻抗" runat="server" />
                                                            <asp:HiddenField ID="hidtxt絕緣阻抗_測試阻抗" runat="server" />
                                                            <asp:HiddenField ID="hidtxt絕緣阻抗_阻抗單位" runat="server" />
                                                            <asp:HiddenField ID="hidtxt絕緣阻抗_測試電壓" runat="server" />
                                                            <asp:HiddenField ID="hidtxt絕緣阻抗_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hid絕緣阻抗_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="絕緣阻抗頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">I.R.(sec)</th>
                                                                            <th align="center" width="10%">Ohm</th>
                                                                            <th align="center" width="10%">Ohm Unit</th>
                                                                            <th align="center" width="10%">Voltage(V)</th>
                                                                            <th align="center" width="15%">Test Date</th>
                                                                            <th align="center" width="10%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater絕緣阻抗" runat="server" OnItemDataBound="絕緣阻抗_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="絕緣阻抗_絕緣阻抗" runat="server" Text='<%# Eval("絕緣阻抗") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="絕緣阻抗_測試阻抗" runat="server" Text='<%# Eval("測試阻抗") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="絕緣阻抗_阻抗單位" runat="server" Text='<%# Eval("阻抗單位") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="絕緣阻抗_測試電壓" runat="server" Text='<%# Eval("測試電壓") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="絕緣阻抗_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="絕緣阻抗修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="絕緣阻抗修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="絕緣阻抗新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>



                                        </div>

                                        <%-- D495電弧阻抗 --%>
                                        <div class="edit-form" id="Area電弧阻抗D495" runat="server">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Arc Resistivity (A.R.)：
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>Electric Conductive time</li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt電弧阻抗_導電通路時間" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>sec
                                                        </li>
                                                        <li>(Level)：
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl電弧阻抗_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="0">0</asp:ListItem>
                                                                <asp:ListItem Value="1">1</asp:ListItem>
                                                                <asp:ListItem Value="2">2</asp:ListItem>
                                                                <asp:ListItem Value="3">3</asp:ListItem>
                                                                <asp:ListItem Value="4">4</asp:ListItem>
                                                                <asp:ListItem Value="5">5</asp:ListItem>
                                                                <asp:ListItem Value="6">6</asp:ListItem>
                                                                <asp:ListItem Value="7">7</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                        <li>(Time)</li>
                                                        <li>
                                                            <div class="input-group date">
                                                                <asp:TextBox ID="txt電弧阻抗D495_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                    <i class="icon-calendar-full"></i>
                                                                </div>
                                                            </div>
                                                        </li>
                                                    </ul>
                                                </div>

                                            </div>
                                        </div>

                                        <%-- 介電常數與逸散因子 --%>
                                        <div class="edit-form" id="Area介電常數與逸散因子" runat="server">
                                            <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                                <strong style="font-weight: bolder">Dielectric Constant and Dissipation factor</strong>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>(D.C.)  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt介電常數與逸散因子_介電常數" CssClass="form-control chknum" placeholder="##.##" MaxLength="5" Width="100px" />
                                                        </li>
                                                        <li>(D.F.)  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt介電常數與逸散因子_逸散因子" CssClass="form-control chknum" placeholder="#.#####" MaxLength="7" data-width="60" />
                                                        </li>
                                                        <li>(Frequency)  
                                                        </li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt介電常數與逸散因子_測試頻率" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                        </li>
                                                        <li>
                                                            <asp:DropDownList runat="server" ID="ddl介電常數與逸散因子_頻率單位" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="Hz">Hz</asp:ListItem>
                                                                <asp:ListItem Value="KHz">KHz</asp:ListItem>
                                                                <asp:ListItem Value="MHz">MHz</asp:ListItem>
                                                                <asp:ListItem Value="GHz">GHz</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                </div>
                                                <div class="td">
                                                    <ul class="inline-block">
                                                        <li>(Date)</li>
                                                        <li>
                                                            <div class="input-group date">
                                                                <asp:TextBox ID="txt介電常數與逸散因子_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                                <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                    <i class="icon-calendar-full"></i>
                                                                </div>
                                                            </div>
                                                        </li>
                                                        <li>(Temp)</li>
                                                        <li>
                                                            <asp:TextBox runat="server" ID="txt介電常數與逸散因子_測試溫度" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                        </li>
                                                        <li>℃
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>

                                            <%-- 資料彙集區 --%>
                                            <asp:UpdatePanel ID="UpdatePanel52" runat="server" UpdateMode="Conditional">
                                                <ContentTemplate>
                                                    <div class="tb-single-rwd">
                                                        <div class="td hd">
                                                            <a class="btn btn-primary-line wid_100px" onclick="div介電常數與逸散因子Add();" id="btn介電常數與逸散因子Newadd">NewAdd</a>
                                                            <input type="button" runat="server" id="介電常數與逸散因子新增後關閉" style="display: none" onserverclick="介電常數與逸散因子新增後關閉_Trigger" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_測試日期" runat="server" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_測試溫度" runat="server" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_測試頻率" runat="server" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_頻率單位" runat="server" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_介電常數" runat="server" />
                                                            <asp:HiddenField ID="hidtxt介電常數與逸散因子_逸散因子" runat="server" />
                                                            <asp:HiddenField ID="hid介電常數與逸散因子_idx" runat="server" />
                                                        </div>
                                                        <div class="td">
                                                            <div class="table-responsive rim has-foot">
                                                                <table class="table table-bordered table-striped tb-multi" id="介電常數與逸散因子頁">
                                                                    <thead>
                                                                        <tr>
                                                                            <th align="center" width="10%">D.C.</th>
                                                                            <th align="center" width="10%">D.F.</th>
                                                                            <th align="center" width="5%">Frequency</th>
                                                                            <th align="center" width="5%">Unit</th>
                                                                            <th align="center" width="13%">Date</th>
                                                                            <th align="center" width="8%">Temp.(℃)</th>
                                                                            <th align="center" width="8%">Action</th>
                                                                        </tr>
                                                                    </thead>
                                                                    <asp:Repeater ID="Repeater介電常數與逸散因子" runat="server" OnItemDataBound="介電常數與逸散因子_ItemDataBound">
                                                                        <ItemTemplate>
                                                                            <tbody>
                                                                                <tr>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="介電常數與逸散因子_介電常數" runat="server" Text='<%# Eval("介電常數") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="介電常數與逸散因子_逸散因子" runat="server" Text='<%# Eval("逸散因子") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="介電常數與逸散因子_測試頻率" runat="server" Text='<%# Eval("測試頻率") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="介電常數與逸散因子_頻率單位" runat="server" Text='<%# Eval("頻率單位") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <div class="input-group date">
                                                                                            <asp:TextBox ID="介電常數與逸散因子_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                                <i class="icon-calendar-full"></i>
                                                                                            </div>
                                                                                        </div>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:TextBox ID="介電常數與逸散因子_測試溫度" runat="server" Text='<%# Eval("測試溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                    </td>
                                                                                    <td align="center">
                                                                                        <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" Style="width: 65px" CommandArgument='<%# Container.ItemIndex %>' OnCommand="介電常數與逸散因子修改刪除" />
                                                                                        <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" Style="width: 65px" CommandArgument='<%# Container.ItemIndex %>' OnCommand="介電常數與逸散因子修改刪除" />
                                                                                    </td>
                                                                                </tr>
                                                                            </tbody>
                                                                        </ItemTemplate>
                                                                    </asp:Repeater>
                                                                </table>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </ContentTemplate>
                                                <Triggers>
                                                    <asp:AsyncPostBackTrigger ControlID="介電常數與逸散因子新增後關閉" />
                                                </Triggers>
                                            </asp:UpdatePanel>
                                        </div>
                                    </div>
                                </div>
                                <%-- tab014_Thermal  --%>
                                <div id="tab014" class="tab-pane fade">
                                    <div class="edit-form" id="Area導熱率TCItem" runat="server">
                                        <%-- 導熱率 --%>
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Thermal Conductivity</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                TC Item：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl導熱率TC" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="A part">A part</asp:ListItem>
                                                            <asp:ListItem Value="B part">B part</asp:ListItem>
                                                            <asp:ListItem Value="Mixed">Mixed</asp:ListItem>
                                                            <asp:ListItem Value="Cured">Cured</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>

                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Thermal Conductivity(W/mK)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt導熱率K" CssClass="form-control chknum" placeholder="##.###" MaxLength="6" Width="100px" />
                                                    </li>

                                                </ul>
                                            </div>
                                            <div class="td hd">Probe：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl導熱率Probe" AppendDataBoundItems="true" CssClass="selectpicker" data-width="120">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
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
                                        <div class="tb-single-rwd">
                                            <div class="td hd">rho(℃-cm/W)</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt熱阻率rho" CssClass="form-control chknum" placeholder="###.##" MaxLength="6" Width="100px" />
                                                    </li>

                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt導熱率_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Temp(℃)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt導熱率_測試溫度" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Remark：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt導熱率_備註" CssClass="form-control" />
                                            </div>
                                        </div>


                                        <%-- 資料彙集區 --%>
                                        <asp:UpdatePanel ID="UpdatePanel14" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <a class="btn btn-primary-line wid_100px" onclick="div導熱率Add();" id="btn導熱率Newadd">NewAdd</a>
                                                <input type="button" runat="server" id="導熱率新增後關閉" style="display: none" onserverclick="導熱率新增後關閉_Trigger" />
                                                <asp:HiddenField ID="hidtxt導熱率_測試日期" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_導熱率" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_熱阻率" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_溫度" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_備註" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_探針" runat="server" />
                                                <asp:HiddenField ID="hidtxt導熱率_項目" runat="server" />
                                                <asp:HiddenField ID="hid導熱率_idx" runat="server" />
                                                <div class="tb-single-rwd">
                                                    <div class="td">
                                                        <div class="table-responsive rim has-foot">
                                                            <table class="table table-bordered table-striped tb-multi" id="導熱率頁">
                                                                <thead>
                                                                    <tr>
                                                                        <th align="center" width="8%">Thermal<p>
                                                                            Conductivity<p>
                                                                                (W/mK)</th>
                                                                        <th align="center" width="8%">Rho<p>
                                                                            (℃-cm/W)</th>
                                                                        <th align="center" width="8%">Temp.</th>
                                                                        <th align="center" width="5%">Probe</th>
                                                                        <th align="center" width="5%">Item</th>
                                                                        <th align="center" width="10%">Date</th>
                                                                        <th align="center" width="10%">Remark</th>
                                                                        <th align="center" width="5%">Action</th>
                                                                    </tr>
                                                                </thead>
                                                                <asp:Repeater ID="Repeater導熱率" runat="server" OnItemDataBound="導熱率_ItemDataBound">
                                                                    <ItemTemplate>
                                                                        <tbody>
                                                                            <tr>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_導熱率" runat="server" Text='<%# Eval("導熱率") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_熱阻率" runat="server" Text='<%# Eval("熱阻率") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_溫度" runat="server" Text='<%# Eval("溫度") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_探針" runat="server" Text='<%# Eval("探針") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_項目" runat="server" Text='<%# Eval("項目") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <div class="input-group date">
                                                                                        <asp:TextBox ID="導熱率_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                        <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                            <i class="icon-calendar-full"></i>
                                                                                        </div>
                                                                                    </div>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:TextBox ID="導熱率_備註" runat="server" Text='<%# Eval("備註") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                                </td>
                                                                                <td align="center">
                                                                                    <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" Style="width: 65px" CommandArgument='<%# Container.ItemIndex %>' OnCommand="導熱率修改刪除" />
                                                                                    <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" Style="width: 65px" CommandArgument='<%# Container.ItemIndex %>' OnCommand="導熱率修改刪除" />
                                                                                </td>
                                                                            </tr>
                                                                        </tbody>
                                                                    </ItemTemplate>
                                                                </asp:Repeater>
                                                            </table>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ContentTemplate>
                                            <Triggers>
                                                <asp:AsyncPostBackTrigger ControlID="導熱率新增後關閉" />
                                            </Triggers>
                                        </asp:UpdatePanel>
                                    </div>

                                    <%-- 熱變形溫度 --%>
                                    <div class="edit-form" id="Area熱變形溫度HDT" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Heat Deflection Temperature</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Heat Deflection Temperature(HDT)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt熱變形溫度HDT" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃   
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt熱變形溫度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 反應熱 --%>
                                    <div class="edit-form" id="Area反應熱DSC" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">DSC</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                DSC：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt反應熱DSC" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>mJ/mg   
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                DSC-Tg：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度DSCTg" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>
                                                    ℃
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Tm：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt反應熱熔點Tm" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃   
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Tc：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt反應熱結晶點Tc" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>
                                                    ℃
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt反應熱_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel11" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata反應熱DSC" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload反應熱DSC" runat="server" multiple="false" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile反應熱DSC" onserverclick="Uploadfile反應熱DSC_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile反應熱DSC" />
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
                                                                        <asp:Repeater ID="Repeater反應熱DSC" runat="server" OnItemCommand="Upload_ItemCommand反應熱DSC">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist反應熱DSC">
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
                                                                <asp:PostBackTrigger ControlID="Repeater反應熱DSC" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 玻璃轉化溫度DSCTg --%>
                                    <div id="Area玻璃轉化溫度DSCTg" runat="server"></div>
                                    <div id="Area線性熱膨脹係數CLTE1" runat="server"></div>
                                    <div id="Area線性熱膨脹係數CLTE2" runat="server"></div>
                                    <%-- 玻璃轉化溫度TMATg --%>
                                    <div class="edit-form" id="Area玻璃轉化溫度TMATg" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">TMA</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">TMA</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度TMATg" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>
                                        <%-- 線性熱膨脹係數CLTE1 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                CLTE-α1：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt線性熱膨脹係數CLTE1" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>ppm/℃  
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">CLTE-α2：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt線性熱膨脹係數CLTE2" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>ppm/℃
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Tm：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度熔點Tm" CssClass="form-control" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>℃   
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Tc：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度結晶點Tc" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" />
                                                    </li>
                                                    <li>
                                                    ℃
                                                </ul>
                                            </div>
                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt玻璃轉化溫度_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>

                                        </div>
                                        <%-- 線性熱膨脹係數CLTE2 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel15" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata玻璃轉化溫度TMATg" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload玻璃轉化溫度TMATg" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile玻璃轉化溫度TMATg" onserverclick="Uploadfile玻璃轉化溫度TMATg_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile玻璃轉化溫度TMATg" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel16" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel5" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater玻璃轉化溫度TMATg" runat="server" OnItemCommand="Upload_ItemCommand玻璃轉化溫度TMATg">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist玻璃轉化溫度TMATg">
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
                                                                <asp:PostBackTrigger ControlID="Repeater玻璃轉化溫度TMATg" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 玻璃轉化溫度DMA --%>
                                    <div class="edit-form" id="Area玻璃轉化溫度DMA" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">DMA</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">DMA-Tg：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                    <li>( Tm )：
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA_熔點" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">(Tc)：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA_結晶點" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                    <li>Young's Modulus：
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA_楊氏模量" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>
                                                        <div id="DMA楊氏模量單位Area">
                                                            <asp:DropDownList runat="server" ID="ddlDMA楊氏模量單位" AppendDataBoundItems="true" CssClass="selectpicker" onchange="" data-width="80">
                                                                <asp:ListItem Value="">Select</asp:ListItem>
                                                                <asp:ListItem Value="KPa">KPa</asp:ListItem>
                                                                <asp:ListItem Value="MPa">MPa</asp:ListItem>
                                                                <asp:ListItem Value="GPa">GPa</asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">DMA Test Results：</div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txtDMA測試結果" CssClass="form-control" Width="350px" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <%--<asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA測試日期" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />--%>
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt玻璃轉化溫度DMA測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata玻璃轉化溫度DMA" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload玻璃轉化溫度DMA" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile玻璃轉化溫度DMA" onserverclick="Uploadfile玻璃轉化溫度DMA_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile玻璃轉化溫度DMA" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel29" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel12" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater玻璃轉化溫度DMA" runat="server" OnItemCommand="Upload_ItemCommand玻璃轉化溫度DMA">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist玻璃轉化溫度DMA">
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
                                                                <asp:PostBackTrigger ControlID="Repeater玻璃轉化溫度DMA" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 測試溫度範圍TGA --%>
                                    <div class="edit-form" id="Area測試溫度範圍TGA" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">TGA</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Temp. Range：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt測試溫度範圍TGA起" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" ToolTip="常用RT ~ 850℃" />
                                                    </li>
                                                    <li>~
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt測試溫度範圍TGA訖" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" ToolTip="常用RT ~ 850℃" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Temp. Raise speed：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt測試溫度範圍TGA_升溫速度" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" ToolTip="常用 20℃/min" />
                                                    </li>
                                                    <li>℃/min
                                                    </li>
                                                    <li>Thermal Weight Loss(%)：
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt測試溫度範圍TGA_熱重損失" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>%
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">TGA Test Results：</div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txtTGA測試結果" CssClass="form-control" Width="350px" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <%--<asp:TextBox runat="server" ID="txt測試溫度範圍TGA測試日期" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />--%>
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt測試溫度範圍TGA測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel30" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata測試溫度範圍TGA" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload測試溫度範圍TGA" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile測試溫度範圍TGA" onserverclick="Uploadfile測試溫度範圍TGA_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile測試溫度範圍TGA" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel31" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel13" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater測試溫度範圍TGA" runat="server" OnItemCommand="Upload_ItemCommand測試溫度範圍TGA">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist測試溫度範圍TGA">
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
                                                                <asp:PostBackTrigger ControlID="Repeater測試溫度範圍TGA" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <%-- tab015_Durability  --%>
                                <div id="tab015" class="tab-pane fade">
                                    <%-- 高溫高濕 --%>
                                    <div class="edit-form" id="Area高溫高濕HTHH" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                High Temperature High Humidity (HTHH)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫高濕HTHH" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" ToolTip="常用: 85℃/RH85" />
                                                    </li>
                                                    <li>℃/RH
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫高濕HTHH_RH" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" ToolTip="常用: 85℃/RH85" />
                                                    </li>
                                                    <li>Time：

                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫高濕HTHH_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" ToolTip="常用: 168hrs、500hrs、1000hrs" />
                                                    </li>
                                                    <li>days
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫高濕HTHH_測試時間" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" ToolTip="常用: 168hrs、500hrs、1000hrs" />
                                                    </li>
                                                    <li>hrs
                                                    </li>
                                                    <li>&nbsp&nbsp&nbsp&nbsp&nbsp Date
                                                    </li>
                                                    <li>
                                                        <div class="input-group date">
                                                            <asp:TextBox ID="txt高溫高濕HTHH_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Results：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt高溫高濕HTHH結果" CssClass="form-control" Style="width: 500px" TextMode="MultiLine" Height="100" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel27" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata高溫高濕HTHH" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload高溫高濕HTHH" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile高溫高濕HTHH" onserverclick="Uploadfile高溫高濕HTHH_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile高溫高濕HTHH" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel28" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel11" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater高溫高濕HTHH" runat="server" OnItemCommand="Upload_ItemCommand高溫高濕HTHH">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist高溫高濕HTHH">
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
                                                                <asp:PostBackTrigger ControlID="Repeater高溫高濕HTHH" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- 冷熱衝擊 --%>
                                    <div class="edit-form" id="Area冷熱衝擊TS" runat="server">
                                        <asp:UpdatePanel ID="UpdatePanel2" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">
                                                        Thermal Shock (T.S.)：
                                                    </div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>
                                                                <%--<asp:DropDownList runat="server" ID="ddl冷熱衝擊TS" AppendDataBoundItems="true" CssClass="selectpicker" OnSelectedIndexChanged="ddl冷熱衝擊TS_SelectedIndexChanged" AutoPostBack="true" OnChange="ddl冷熱衝擊TS_OnChange();">
                                                                </asp:DropDownList>--%>
                                                                Low-High Step
                                                            </li>
                                                            <li>
                                                                <div>
                                                                    <asp:DropDownList runat="server" ID="ddl冷熱衝擊LowHighStep" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                                        <asp:ListItem Value="1 step">1 step</asp:ListItem>
                                                                        <asp:ListItem Value="2 step">2 step</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>Low Temp
                                                            </li>
                                                            <li>
                                                                <div>
                                                                    <asp:DropDownList runat="server" ID="ddl冷熱衝擊LowTemp1hr" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                                        <asp:ListItem Value="-50℃">-50℃</asp:ListItem>
                                                                        <asp:ListItem Value="-40℃">-40℃</asp:ListItem>
                                                                        <asp:ListItem Value="-30℃">-30℃</asp:ListItem>
                                                                        <asp:ListItem Value="-20℃">-20℃</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>
                                                            </li>
                                                            <li>*</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊LowTemp_hr" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>hr
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊LowTemp_min" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>min
                                                            </li>
                                                    </div>
                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>RT
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊RT_min" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>min
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd"></div>
                                                    <div class="td">
                                                        <ul class="inline-block">
                                                            <li>High Temp
                                                            </li>
                                                            <li>
                                                                <div>
                                                                    <asp:DropDownList runat="server" ID="ddl冷熱衝擊HighTemp1hr" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                        <asp:ListItem Value="">Select</asp:ListItem>
                                                                        <asp:ListItem Value="80℃">80℃</asp:ListItem>
                                                                        <asp:ListItem Value="100℃">100℃</asp:ListItem>
                                                                        <asp:ListItem Value="120℃">120℃</asp:ListItem>
                                                                        <asp:ListItem Value="130℃">130℃</asp:ListItem>
                                                                        <asp:ListItem Value="140℃">140℃</asp:ListItem>
                                                                        <asp:ListItem Value="150℃">150℃</asp:ListItem>
                                                                    </asp:DropDownList>
                                                                </div>
                                                            </li>
                                                            <li>*</li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊HighTemp_hr" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>hr
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊HighTemp_min" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>min
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>


                                                <div class="tb-single-rwd">
                                                    <div class="td hd">Others：</div>
                                                    <div class="td">
                                                        <%--<asp:TextBox runat="server" ID="txt冷熱衝擊TSOther" CssClass="form-control" Style="width: 400px" />--%>
                                                        <ul class="inline-block">
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl冷熱衝擊TSOther_TempNegative" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="-">-</asp:ListItem>
                                                                    <asp:ListItem Value="+">+</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊TSOther_LowTemp" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>℃*  
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊TSOther_LowTime" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>hrs/ 
                                                            </li>
                                                            <li>
                                                                <asp:DropDownList runat="server" ID="ddl冷熱衝擊TSOther_TempPostive" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                                    <asp:ListItem Value="+">+</asp:ListItem>
                                                                    <asp:ListItem Value="-">-</asp:ListItem>
                                                                </asp:DropDownList>
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊TSOther_HighTemp" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Style="width: 80px" />
                                                            </li>
                                                            <li>℃* 
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt冷熱衝擊TSOther_HighTime" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Style="width: 80px" />
                                                            </li>
                                                            <li>hrs
                                                            </li>
                                                            <li>&nbsp&nbsp&nbsp&nbsp&nbsp Cycle：
                                                            </li>
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txt測試循環次數Cycle" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="100px" ToolTip="常用: 10、50、100" />
                                                            </li>
                                                        </ul>
                                                    </div>

                                                </div>
                                                <div class="tb-single-rwd">
                                                    <div class="td hd">Date：</div>
                                                    <div class="td pull-left">
                                                        <%--<asp:TextBox runat="server" ID="txt測試溫度範圍TGA測試日期" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />--%>
                                                        <div class="input-group date">
                                                            <asp:TextBox ID="txt冷熱衝擊TS_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt冷熱衝擊TS結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel21" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata冷熱衝擊TS" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload冷熱衝擊TS" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile冷熱衝擊TS" onserverclick="Uploadfile冷熱衝擊TS_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile冷熱衝擊TS" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel22" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel8" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater冷熱衝擊TS" runat="server" OnItemCommand="Upload_ItemCommand冷熱衝擊TS">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist冷熱衝擊TS">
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
                                                                <asp:PostBackTrigger ControlID="Repeater冷熱衝擊TS" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>

                                    </div>
                                    <%-- 高溫測試 --%>
                                    <div class="edit-form" id="Area高溫測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">High Temperature Test</strong>
                                        </div>
                                        <%-- 溫度時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫測試_Temp" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                    <li>Time
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫測試_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" ToolTip="常用: 168hrs、500hrs、1000hrs" />
                                                    </li>
                                                    <li>days
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt高溫測試_Time" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                    <li>&nbsp&nbsp&nbsp&nbsp&nbsp Date： 
                                                    </li>
                                                    <li>
                                                        <div class="input-group date">
                                                            <asp:TextBox ID="txt高溫測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Results：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt高溫測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel32" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata高溫測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload高溫測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile高溫測試" onserverclick="Uploadfile高溫測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile高溫測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel33" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel14" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater高溫測試" runat="server" OnItemCommand="Upload_ItemCommand高溫測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist高溫測試">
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
                                                                <asp:PostBackTrigger ControlID="Repeater高溫測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 低溫測試 --%>
                                    <div class="edit-form" id="Area低溫測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Low Temperature Test</strong>
                                        </div>
                                        <%-- 溫度時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt低溫測試_Temp" CssClass="form-control" placeholder="##.#" MaxLength="4" Width="100px" onkeypress="ValidateNegtiveFloat(this,this.value)" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                    <li>Time</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt低溫測試_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" ToolTip="常用: 168hrs、500hrs、1000hrs" />
                                                    </li>
                                                    <li>days
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt低溫測試_Time" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                    <li>&nbsp&nbsp&nbsp&nbsp&nbsp Date： 
                                                    </li>
                                                    <li>
                                                        <div class="input-group date">
                                                            <asp:TextBox ID="txt低溫測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </li>

                                                </ul>
                                            </div>

                                        </div>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt低溫測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel34" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata低溫測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload低溫測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile低溫測試" onserverclick="Uploadfile低溫測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile低溫測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel35" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel15" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater低溫測試" runat="server" OnItemCommand="Upload_ItemCommand低溫測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist低溫測試">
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
                                                                <asp:PostBackTrigger ControlID="Repeater低溫測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 加嚴高濕測試 --%>
                                    <div class="edit-form" id="Area加嚴高濕測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Severe Humidity test</strong>
                                        </div>
                                        <%-- RH_時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                RH：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試_RH" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>

                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Date：
                                            </div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt加嚴高濕測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 高低溫度 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                High Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試_HighTemp" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                    <li>Time     
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試HighTemp_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試HighTemp_Time" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>

                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Low Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試_LowTemp" CssClass="form-control" placeholder="##.#" MaxLength="4" Width="100px" ToolTip="可填負值" />
                                                    </li>
                                                    <li>℃ 
                                                    </li>
                                                    <li>Time
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試LowTemp_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試LowTemp_Time" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                    <li>(Cycles)</li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt加嚴高濕測試Cycles" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                </ul>
                                            </div>

                                        </div>

                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt加嚴高濕測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel36" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata加嚴高濕測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload加嚴高濕測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>
                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile加嚴高濕測試" onserverclick="Uploadfile加嚴高濕測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile加嚴高濕測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel37" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel16" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater加嚴高濕測試" runat="server" OnItemCommand="Upload_ItemCommand加嚴高濕測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist加嚴高濕測試">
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
                                                                <asp:PostBackTrigger ControlID="Repeater加嚴高濕測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 耐黃變 --%>
                                    <div class="edit-form" id="Area耐黃變測試Yellowing" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Yellowing Test</strong>
                                        </div>
                                        <%-- 耐黃變測試-舊有需確認是否移除 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Yellowing：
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
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt耐黃變_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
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
                                        <%-- 色差級數 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐黃變_測試溫度" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" ToolTip="常用: 40℃、70℃" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Exposure Time</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐黃變_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐黃變_曝曬時間" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" ToolTip="常用: 24、48、72、96hrs" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Color Differential Level：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐黃變_色差級數起" CssClass="form-control chknum" placeholder="#" MaxLength="1" Width="100px" ToolTip="常用: 40℃、70℃" />
                                                    </li>
                                                    <li>-      
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐黃變_色差級數迄" CssClass="form-control chknum" placeholder="#" MaxLength="1" Width="100px" ToolTip="常用: 40℃、70℃" />
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐黃變_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel38" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata耐黃變" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload耐黃變" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile耐黃變" onserverclick="Uploadfile耐黃變_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile耐黃變" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel39" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel17" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater耐黃變" runat="server" OnItemCommand="Upload_ItemCommand耐黃變">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist耐黃變">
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
                                                                <asp:PostBackTrigger ControlID="Repeater耐黃變" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>


                                    <%-- UV測試 --%>
                                    <div class="edit-form" id="AreaUV測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">UV Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">UV Light Source</div>
                                            <div class="td">
                                                <asp:DropDownList runat="server" ID="ddlUV測試_燈源" AppendDataBoundItems="true" CssClass="selectpicker" data-width="100">
                                                    <asp:ListItem Value="">Select</asp:ListItem>
                                                    <asp:ListItem Value="QUV">QUV</asp:ListItem>
                                                    <asp:ListItem Value="SUNUV">SUNUV</asp:ListItem>
                                                    <asp:ListItem Value="Hg-365nm">Hg-365nm</asp:ListItem>
                                                </asp:DropDownList>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtUV測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 溫度濕度 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_測試溫度" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">(RH)</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_測試濕度" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 測試能量_曝光時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Test Engergy：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_測試能量" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>Ｗ      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Exposure Time</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_曝光Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_曝光時間" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 不曝光時間_循環次數 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Non-exposure Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_不曝光Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_不曝光時間" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>hrs      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">(Cycles)</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUV測試_循環次數" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txtUV測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel40" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdataUV測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUploadUV測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="UploadfileUV測試" onserverclick="UploadfileUV測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="UploadfileUV測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel41" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel18" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="RepeaterUV測試" runat="server" OnItemCommand="Upload_ItemCommandUV測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlistUV測試">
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
                                                                <asp:PostBackTrigger ControlID="RepeaterUV測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>

                                    <%-- 耐化性測試 --%>
                                    <div class="edit-form" id="Area耐化性測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Chemical Resistance Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Test Chemicals </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐化性測試_測試溶劑" CssClass="form-control" Width="250px" />
                                            </div>
                                            <div class="td hd">
                                                Date：
                                            </div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt耐化性測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 測試溫度時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                (Temp)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐化性測試_測試溫度" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">(Time)</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐化性測試_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐化性測試_測試時間" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>hrs 
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐化性測試_Result" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>

                                        <%-- 列表清單 --%>
                                        <asp:UpdatePanel ID="UpdatePanel44" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <div class="tb-single-rwd">
                                                    <a class="btn btn-primary-line wid_100px" onclick="div耐化性Add();" id="btnNewadd">NewAdd</a>
                                                    <input type="button" runat="server" id="耐化性測試新增後關閉" style="display: none" onserverclick="耐化性測試新增後關閉_Trigger" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試日期" runat="server" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試溶劑" runat="server" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試溫度" runat="server" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試Days" runat="server" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試時間" runat="server" />
                                                    <asp:HiddenField ID="hidtxt耐化性測試_測試結果" runat="server" />
                                                    <asp:HiddenField ID="hid耐化性測試_idx" runat="server" />

                                                    <div class="table-responsive rim has-foot">
                                                        <table class="table table-bordered table-striped tb-multi" id="耐化性頁">
                                                            <thead>
                                                                <tr>
                                                                    <th align="center" width="10%">Test Chemicals</th>
                                                                    <th align="center" width="5%">Temp(℃)</th>
                                                                    <th align="center" width="5%">Time(Days)</th>
                                                                    <th align="center" width="5%">Time(hrs)</th>
                                                                    <th align="center" width="10%">Result</th>
                                                                    <th align="center" width="10%">Date</th>
                                                                    <th align="center" width="10%">Action</th>
                                                                </tr>
                                                            </thead>
                                                            <asp:Repeater ID="Repeater耐化性" runat="server" OnItemDataBound="耐化性_ItemDataBound">
                                                                <ItemTemplate>
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="耐化性_測試溶劑" runat="server" Text='<%# Eval("測試溶劑") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="耐化性_測試溫度" runat="server" Text='<%# Eval("測試溫度") %>' CssClass="form-control wid_100px" MaxLength="3"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="耐化性_測試Days" runat="server" Text='<%# Eval("測試Days") %>' CssClass="form-control wid_100px" MaxLength="4"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="耐化性_測試時間" runat="server" Text='<%# Eval("測試時間") %>' CssClass="form-control wid_100px" MaxLength="5"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="耐化性_測試結果" runat="server" Text='<%# Eval("測試結果") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <div class="input-group date">
                                                                                    <asp:TextBox ID="耐化性_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                        <i class="icon-calendar-full"></i>
                                                                                    </div>
                                                                                </div>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="耐化性修改刪除" />
                                                                                <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="耐化性修改刪除" />
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </ItemTemplate>
                                                            </asp:Repeater>
                                                        </table>
                                                    </div>
                                                </div>
                                            </ContentTemplate>
                                            <Triggers>
                                                <asp:AsyncPostBackTrigger ControlID="耐化性測試新增後關閉" />
                                            </Triggers>
                                        </asp:UpdatePanel>
                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Test conclusion：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐化性測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel42" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata耐化性測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload耐化性測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile耐化性測試" onserverclick="Uploadfile耐化性測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile耐化性測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel43" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel19" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater耐化性測試" runat="server" OnItemCommand="Upload_ItemCommand耐化性測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist耐化性測試">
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
                                                                <asp:PostBackTrigger ControlID="Repeater耐化性測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- IP測試 --%>
                                    <div class="edit-form" id="AreaIP測試" runat="server">
                                        <div class="tb-single-rwd" style="background: #E2EAF2;">
                                            <strong style="font-weight: bolder;">IP Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">IP Level</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtIP測試_等級" CssClass="form-control chknum" placeholder="##" MaxLength="2" Width="100px" />
                                                    </li>
                                                    <li>&nbsp&nbsp&nbsp&nbsp&nbsp Time:</li>

                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtIP測試_Days" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtIP測試_Time" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" ToolTip="常用: 24、48、96、240、480、720" />
                                                    </li>
                                                    <li>hrs
                                                    </li>
                                                    <li>&nbsp&nbsp&nbsp&nbsp&nbsp Date：
                                                    </li>
                                                    <li>
                                                        <div class="input-group date">
                                                            <asp:TextBox ID="txtIP測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                            <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                <i class="icon-calendar-full"></i>
                                                            </div>
                                                        </div>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>

                                        <%-- 測試基材 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Test Materials：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:CheckBoxList runat="server" ID="chkIP測試_基材" AppendDataBoundItems="true" CssClass="checkbox" RepeatLayout="Flow" RepeatDirection="Horizontal" OnChange="ChkIP測試_基材('24');">
                                                        </asp:CheckBoxList>
                                                        <asp:TextBox runat="server" ID="txtIP測試_基材其他" CssClass="form-control" />
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Result：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txtIP測試_Result" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <asp:UpdatePanel ID="UpdatePanel47" runat="server" UpdateMode="Conditional">
                                            <ContentTemplate>
                                                <div class="tb-single-rwd">

                                                    <a class="btn btn-primary-line wid_100px" onclick="divIP測試Add();" id="btnIPNewadd">NewAdd</a>
                                                    <input type="button" runat="server" id="IP測試新增後關閉" style="display: none" onserverclick="IP測試新增後關閉_Trigger" />
                                                    <asp:HiddenField ID="hidtxtIP測試_測試日期" runat="server" />
                                                    <asp:HiddenField ID="hidtxtIP測試_基材" runat="server" />
                                                    <asp:HiddenField ID="hidtxtIP測試_等級" runat="server" />
                                                    <asp:HiddenField ID="hidtxtIP測試_測試結果" runat="server" />
                                                    <asp:HiddenField ID="hidtxtIP測試_測試Days" runat="server" />
                                                    <asp:HiddenField ID="hidtxtIP測試_測試時間" runat="server" />
                                                    <asp:HiddenField ID="hidIP測試_idx" runat="server" />

                                                    <div class="table-responsive rim has-foot">
                                                        <table class="table table-bordered table-striped tb-multi" id="IP測試頁">
                                                            <thead>
                                                                <tr>
                                                                    <th align="center" width="10%">Test Materials</th>
                                                                    <th align="center" width="10%">IP Level</th>
                                                                    <th align="center" width="10%">Result</th>
                                                                    <th align="center" width="5%">Time<br />
                                                                        (Days)</th>
                                                                    <th align="center" width="5%">Time<br />
                                                                        (hrs)</th>
                                                                    <th align="center" width="10%">Date</th>
                                                                    <th align="center" width="10%">Action</th>
                                                                </tr>
                                                            </thead>
                                                            <asp:Repeater ID="RepeaterIP" runat="server" OnItemDataBound="IP_ItemDataBound">
                                                                <ItemTemplate>
                                                                    <tbody>
                                                                        <tr>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="IP測試_基材" runat="server" Text='<%# Eval("基材") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="IP測試_等級" runat="server" Text='<%# Eval("等級") %>' CssClass="form-control wid_100px" MaxLength="2"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="IP測試_測試結果" runat="server" Text='<%# Eval("測試結果") %>' CssClass="form-control wid_100px"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="IP測試_測試Days" runat="server" Text='<%# Eval("測試Days") %>' CssClass="form-control wid_100px" MaxLength="4"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:TextBox ID="IP測試_測試時間" runat="server" Text='<%# Eval("測試時間") %>' CssClass="form-control wid_100px" MaxLength="5"></asp:TextBox>
                                                                            </td>
                                                                            <td align="center">
                                                                                <div class="input-group date">
                                                                                    <asp:TextBox ID="IP測試_測試日期" runat="server" Text='<%# Eval("測試日期") %>' CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd"></asp:TextBox>
                                                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                                                        <i class="icon-calendar-full"></i>
                                                                                    </div>
                                                                                </div>
                                                                            </td>
                                                                            <td align="center">
                                                                                <asp:Button ID="judbtnedit" runat="server" Text="Edit" CssClass="btn btn-primary-line" CommandName="edit" CommandArgument='<%# Container.ItemIndex %>' OnCommand="IP修改刪除" />
                                                                                <asp:Button ID="judbtndele" runat="server" Text="Delete" CssClass="btn btn-primary-line" CommandName="del" CommandArgument='<%# Container.ItemIndex %>' OnCommand="IP修改刪除" />
                                                                            </td>
                                                                        </tr>
                                                                    </tbody>
                                                                </ItemTemplate>
                                                            </asp:Repeater>
                                                        </table>
                                                    </div>

                                                </div>
                                            </ContentTemplate>
                                            <Triggers>
                                                <asp:AsyncPostBackTrigger ControlID="IP測試新增後關閉" />
                                            </Triggers>
                                        </asp:UpdatePanel>

                                        <%-- 結果 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Test conclusion：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txtIP測試_測試結果" CssClass="form-control" Style="width: 400px" />
                                            </div>
                                        </div>
                                        <%-- 上傳檔案或圖片 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel45" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdataIP測試" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUploadIP測試" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="UploadfileIP測試" onserverclick="UploadfileIP測試_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="UploadfileIP測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel46" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel20" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="RepeaterIP測試" runat="server" OnItemCommand="Upload_ItemCommandIP測試">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlistIP測試">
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
                                                                <asp:PostBackTrigger ControlID="RepeaterIP測試" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- 耐鹽水測試 --%>
                                    <div class="edit-form" id="Area耐鹽水測試" runat="server">
                                        <div class="tb-single-rwd" style="background: #E2EAF2;">
                                            <strong style="font-weight: bolder;">Salt Water Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Salt Water：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐鹽水測試" CssClass="form-control chknum" placeholder="#,###" MaxLength="5" Style="width: 100px" />
                                                    </li>
                                                    <li>%</li>
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddl耐鹽水測試" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="Fog">Fog</asp:ListItem>
                                                            <asp:ListItem Value="Dip">Dip</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt耐鹽水測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            <%--                                            <div class="td hd">
                                                結果：  
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt耐鹽水測試SaltWater結果" CssClass="form-control" />
                                            </div>--%>
                                        </div>


                                        <%-- 耐鹽水測試_溫度時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Salt Temp：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐鹽水測試SaltTemp" CssClass="form-control chknum" placeholder="##.#" MaxLength="4" ToolTip="常用: 35℃、47℃" />
                                                    </li>
                                                    <li>℃    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Salt Time</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐鹽水測試SaltDays" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>days 
                                                    </li>
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt耐鹽水測試SaltTime" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="150px" ToolTip="常用: 24、48、96、240、480、720" />
                                                    </li>
                                                    <li>hrs
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 耐鹽水測試_測試結果 --%>
                                        <div class="edit-form">
                                            <div class="tb-single-rwd">
                                                <div class="td hd">
                                                    Salt Water Results：
                                                </div>
                                                <div class="td">
                                                    <asp:TextBox runat="server" ID="txt耐鹽水測試Results" CssClass="form-control" />
                                                </div>
                                                <div class="td hd"></div>
                                                <div class="td">
                                                </div>
                                            </div>
                                            <div class="tb-single-rwd">
                                                <div class="td hd">Upload file / picture：</div>
                                                <div class="td">
                                                    <fieldset class="fieldset_setting">
                                                        <div style="width: 20%; float: left">
                                                            <asp:UpdatePanel ID="UpdatePanel23" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                                <ContentTemplate>
                                                                    <table id="UploadFormdata耐鹽水測試結果SaltWaterResults" class="table table-bordered tb-single result">
                                                                        <tr>
                                                                            <td>
                                                                                <label class="btn btn-primary-line">
                                                                                    Select file 
                                                                                <asp:FileUpload ID="FileUpload耐鹽水測試結果SaltWaterResults" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                                </label>
                                                                            </td>

                                                                            <td>
                                                                                <input type="button" runat="server" id="Uploadfile耐鹽水測試結果SaltWaterResults" onserverclick="Uploadfile耐鹽水測試結果SaltWaterResults_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </ContentTemplate>
                                                                <Triggers>
                                                                    <asp:PostBackTrigger ControlID="Uploadfile耐鹽水測試結果SaltWaterResults" />
                                                                </Triggers>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                        <div style="width: 75%; float: right">
                                                            <asp:UpdatePanel ID="UpdatePanel24" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                                <ContentTemplate>
                                                                    <asp:Panel ID="Panel9" Visible="true" runat="server">
                                                                        <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                            <tr>
                                                                                <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                                <th style="width: 30%; word-break: break-all">File Name</th>
                                                                                <th style="width: 20%; word-break: break-all">Action</th>
                                                                            </tr>
                                                                            <asp:Repeater ID="Repeater耐鹽水測試結果SaltWaterResults" runat="server" OnItemCommand="Upload_ItemCommand耐鹽水測試結果SaltWaterResults">
                                                                                <ItemTemplate>
                                                                                    <div id="uploadlist耐鹽水測試結果SaltWaterResults">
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
                                                                    <asp:PostBackTrigger ControlID="Repeater耐鹽水測試結果SaltWaterResults" />
                                                                </Triggers>
                                                            </asp:UpdatePanel>
                                                        </div>
                                                    </fieldset>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div style="border: 1px groove rgb(0, 0, 0); border-style: solid; text-align: center"></div>
                                    <br />
                                </div>
                                <%-- tab016_Analysis  --%>
                                <div id="tab016" class="tab-pane fade">
                                    <%-- 遠紅外線分析 --%>
                                    <div class="edit-form" id="Area遠紅外線分析IR" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                IR：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt遠紅外線分析" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel9" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata遠紅外線分析IR" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload遠紅外線分析IR" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>
                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile遠紅外線分析IR" onserverclick="Uploadfile遠紅外線分析IR_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile遠紅外線分析IR" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel10" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel2" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater遠紅外線分析IR" runat="server" OnItemCommand="Upload_ItemCommand遠紅外線分析IR">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist遠紅外線分析IR">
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
                                                                <asp:PostBackTrigger ControlID="Repeater遠紅外線分析IR" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>

                                    </div>
                                    <%-- 液相層析儀HPLC --%>
                                    <div class="edit-form" id="Area液相層析儀HPLC" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                HPLC：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt液相層析儀HPLC" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel6" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata液相層析儀HPLC" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload液相層析儀HPLC" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>
                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile液相層析儀HPLC" onserverclick="Uploadfile液相層析儀HPLC_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile液相層析儀HPLC" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel8" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="Panel1" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater液相層析儀HPLC" runat="server" OnItemCommand="Upload_ItemCommand液相層析儀HPLC">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist液相層析儀HPLC">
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
                                                                <asp:PostBackTrigger ControlID="Repeater液相層析儀HPLC" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                    <%-- 液相層析儀GPC --%>
                                    <div class="edit-form" id="Area液相層析儀GPC" runat="server">
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                GPC：
                                            </div>
                                            <div class="td">
                                                <asp:TextBox runat="server" ID="txt液相層析儀GPC" CssClass="form-control" />
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Upload file / picture：</div>
                                            <div class="td">
                                                <fieldset class="fieldset_setting">
                                                    <div style="width: 20%; float: left">
                                                        <asp:UpdatePanel ID="UpdatePanel5" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <table id="UploadFormdata液相層析儀GPC" class="table table-bordered tb-single result">
                                                                    <tr>
                                                                        <td>
                                                                            <label class="btn btn-primary-line">
                                                                                Select file 
                                                                            <asp:FileUpload ID="FileUpload液相層析儀GPC" runat="server" multiple="false" CssClass="btn btn-primary-line" Width="93px" />
                                                                            </label>
                                                                        </td>

                                                                        <td>
                                                                            <input type="button" runat="server" id="Uploadfile液相層析儀GPC" onserverclick="Uploadfile液相層析儀GPC_Click" value="Upload" class="btn btn-primary-line wid_100px">
                                                                        </td>
                                                                    </tr>
                                                                </table>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="Uploadfile液相層析儀GPC" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                    <div style="width: 75%; float: right">
                                                        <asp:UpdatePanel ID="UpdatePanel7" runat="server" UpdateMode="Conditional" ChildrenAsTriggers="true">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="UploadListData" Visible="true" runat="server">
                                                                    <table class="table table-bordered table-striped tb-multi" style="table-layout: fixed;">
                                                                        <tr>
                                                                            <%--<th style="width: 10%; word-break: break-all">項次</th>--%>
                                                                            <th style="width: 30%; word-break: break-all">File Name</th>
                                                                            <th style="width: 20%; word-break: break-all">Action</th>
                                                                        </tr>
                                                                        <asp:Repeater ID="Repeater液相層析儀GPC" runat="server" OnItemCommand="Upload_ItemCommand液相層析儀GPC">
                                                                            <ItemTemplate>
                                                                                <div id="uploadlist液相層析儀GPC">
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
                                                                <asp:PostBackTrigger ControlID="Repeater液相層析儀GPC" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </div>
                                                </fieldset>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <%-- tab017_UL--%>
                                <div id="tab017" class="tab-pane fade">
                                    <div class="edit-form" id="AreaUL耐燃測試V" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">UL-V Class Flame Resistance Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUL耐燃測試V_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtUL耐燃測試V_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 燃燒時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                First Burning Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUL耐燃測試V_燃燒秒數1" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>sec    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Sencond Burning Time</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUL耐燃測試V_燃燒秒數2" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" ToolTip="常用 1.6mm、2.0mm、3.0mm、3.5mm、5.0mm、其他" />
                                                    </li>
                                                    <li>sec
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <%-- 等級 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                (V-Level)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlUL耐燃測試V_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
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
                                    </div>

                                    <div class="edit-form" id="AreaUL耐燃測試HB" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">UL-HB Class Flame Resistance Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUL耐燃測試HB_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <%--<asp:TextBox runat="server" ID="txt玻璃轉化溫度DMA測試日期" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />--%>
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtUL耐燃測試HB_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 燃燒時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Burning Rate：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtUL耐燃測試HB_燃燒速率" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm/min    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                ( HB-Level)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlUL耐燃測試HB_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="OK">OK</asp:ListItem>
                                                            <asp:ListItem Value="NG">NG</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li style="color: blue"><strong>(Burning Rate< 40 mm/min = OK; >=40mm/min = NG)</strong></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="edit-form" id="AreaHWI" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">HWI</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHWI_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtHWI_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 燃燒時間 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Burning Time：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHWI_燃燒秒數" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>sec    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Class：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlHWI_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="0">0</asp:ListItem>
                                                            <asp:ListItem Value="1">1</asp:ListItem>
                                                            <asp:ListItem Value="2">2</asp:ListItem>
                                                            <asp:ListItem Value="3">3</asp:ListItem>
                                                            <asp:ListItem Value="4">4</asp:ListItem>
                                                            <asp:ListItem Value="5">5</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>

                                    </div>

                                    <div class="edit-form" id="AreaHAI" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">HAI</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHAI_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtHAI_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 測試數量 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                (Qty)：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHAI_測試數量" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Class：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlHAI_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="0">0</asp:ListItem>
                                                            <asp:ListItem Value="1">1</asp:ListItem>
                                                            <asp:ListItem Value="2">2</asp:ListItem>
                                                            <asp:ListItem Value="3">3</asp:ListItem>
                                                            <asp:ListItem Value="4">4</asp:ListItem>
                                                            <asp:ListItem Value="5">5</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="edit-form" id="AreaHVTR" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">HVTR</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHVTR_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtHVTR_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 測試速率 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Test Speed：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtHVTR_測試速率" CssClass="form-control chknum" placeholder="###.#" MaxLength="5" Width="100px" />
                                                    </li>
                                                    <li>mm/min</li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Class：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlHVTR_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="0">0</asp:ListItem>
                                                            <asp:ListItem Value="1">1</asp:ListItem>
                                                            <asp:ListItem Value="2">2</asp:ListItem>
                                                            <asp:ListItem Value="3">3</asp:ListItem>
                                                            <asp:ListItem Value="4">4</asp:ListItem>
                                                            <asp:ListItem Value="5">5</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="edit-form" id="AreaCTI" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">CTI</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtCTI_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txtCTI_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- 燃燒電壓 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                Burning Voltage：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txtCTI_燃燒電壓" CssClass="form-control chknum" placeholder="###" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>Volts</li>
                                                </ul>
                                            </div>
                                            <div class="td hd">
                                                Class：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:DropDownList runat="server" ID="ddlCTI_等級" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                                            <asp:ListItem Value="">Select</asp:ListItem>
                                                            <asp:ListItem Value="0">0</asp:ListItem>
                                                            <asp:ListItem Value="1">1</asp:ListItem>
                                                            <asp:ListItem Value="2">2</asp:ListItem>
                                                            <asp:ListItem Value="3">3</asp:ListItem>
                                                            <asp:ListItem Value="4">4</asp:ListItem>
                                                            <asp:ListItem Value="5">5</asp:ListItem>
                                                        </asp:DropDownList>
                                                    </li>
                                                    <li></li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="edit-form" id="Area灼熱絲測試" runat="server">
                                        <div class="tb-single-rwd pull-left" style="background: #E2EAF2">
                                            <strong style="font-weight: bolder">Glow Wire Burning Test</strong>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">Thickness：</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt灼熱絲測試_測試厚度" CssClass="form-control chknum" placeholder="##" MaxLength="3" Width="100px" />
                                                    </li>
                                                    <li>mm    
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">Date：</div>
                                            <div class="td pull-left">
                                                <div class="input-group date">
                                                    <asp:TextBox ID="txt灼熱絲測試_測試日期" runat="server" CssClass="datepicker form-control" data-date-format="yyyy/mm/dd" placeholder="yyyy/mm/dd" Width="250px"></asp:TextBox>
                                                    <div class="input-group-addon" onclick="$(this).prev().focus()">
                                                        <i class="icon-calendar-full"></i>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <%-- GWFI起燃溫度 --%>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                GWFI Ignition Temp.：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt灼熱絲測試_GWFI起燃溫度" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd">GWIT Ignition Temp.</div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt灼熱絲測試_GWIT起燃溫度" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                        <div class="tb-single-rwd">
                                            <div class="td hd">
                                                GWT Ignition Temp.：
                                            </div>
                                            <div class="td">
                                                <ul class="inline-block">
                                                    <li>
                                                        <asp:TextBox runat="server" ID="txt灼熱絲測試_GWT起燃溫度" CssClass="form-control chknum" placeholder="####" MaxLength="4" Width="100px" />
                                                    </li>
                                                    <li>℃      
                                                    </li>
                                                </ul>
                                            </div>
                                            <div class="td hd"></div>
                                            <div class="td">
                                            </div>
                                        </div>
                                    </div>

                                </div>
                                <%-- END  --%>
                                <div id="tab018" class="tab-pane fade">
                                    <div class="edit-form" id="Div1" runat="server">

                                        <div class="tb-single-rwd">
                                            <div class="td hd"><b>Quality：</b></div>
                                            <div class="td">
                                                <asp:RadioButtonList ID="rbQuality" runat="server" RepeatDirection="Horizontal">
                                                    <asp:ListItem class="radio radio-inline" Text="A" Value="A"></asp:ListItem>
                                                    <asp:ListItem class="radio radio-inline" Text="B" Value="B"></asp:ListItem>
                                                    <asp:ListItem class="radio radio-inline" Text="C" Value="C"></asp:ListItem>
                                                    <asp:ListItem class="radio radio-inline" Text="D" Value="D"></asp:ListItem>
                                                    <asp:ListItem class="radio radio-inline" Text="E" Value="E"></asp:ListItem>
                                                    <asp:ListItem class="radio radio-inline" Text="F" Value="F"></asp:ListItem>
                                                </asp:RadioButtonList>
                                            </div>
                                        </div>
                                        <asp:TextBox runat="server" ID="txtComment" CssClass="form-control" Height="500px" TextMode="MultiLine" />
                                    </div>
                                </div>
                            </div>

                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <!--按鍵區-->
        <div class="btn-area">
            <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-primary wid_100px" OnClick="cmdCancle_Click"></asp:Button>
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-primary wid_100px" OnClick="btnSaveData_Click" OnClientClick="return CheckInput();"></asp:Button>
            <%--<asp:Button ID="Button1" runat="server" Text="TEST" CssClass="btn btn-primary wid_100px" OnClick="cmdCopyCase_Click"></asp:Button>--%>
            <asp:Button ID="btnSaveNew" runat="server" Text="SaveNew" CssClass="btn btn-primary wid_100px" BackColor="#003399" OnClick="btnSaveNewData_Click" OnClientClick="return CheckInput();" Visible="false"></asp:Button>
        </div>


    </div>
<%--     <asp:HiddenField ID="hidCurrentTab" runat="server" Value="0"/>
    <asp:HiddenField ID="hidCurrentPage" runat="server" Value="0" />--%>
    <asp:HiddenField ID="hid主類別ChangeYN" runat="server" Value="" />
    <input id="hidCurrentTab" type="hidden" value="0" runat="server" />
    <input id="hidCurrentPage" type="hidden" value="0" runat="server" />
    <input type="button" runat="server" id="btTab" style="display: none" onserverclick="SetTab_Trigger" />
     <input type="button" runat="server" id="btPage" style="display: none" onserverclick="SetPage_Trigger" />

    <asp:Label runat="server" ID="lbl程式版本" Text="程式版本：1.0.0.1 0C14" Font-Bold="true" />
    <%-- 實驗區視窗 --%>
    <div class="modal fade modal-1" tabindex="-1" id="div實驗區" role="dialog">
        <div class="modal-dialog">
            <!-- Modal content-->
            <div class="modal-content">
                <div class="modal-header">
                    <button type="button" class="close" data-dismiss="modal">&times;</button>
                    <h4 class="modal-title">Edit Procedures of Experiment​</h4>
                </div>
                <div class="modal-body">
                    <div class="edit-form">
                        <div class="tb-single-rwd">
                            <div class="td hd">
                                <span class="star">＊</span>RM No.：
                            </div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_原料名稱" runat="server" CssClass="form-control" placeholder="Input"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">Ratio：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_比例" runat="server" CssClass="form-control chkmodal"></asp:TextBox>
                            </div>
                            <div class="td hd">Times：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_倍數" runat="server" CssClass="form-control chkmodal"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">Weight：</div>
                            <div class="td">
                                <ul class="inline-block">
                                    <li>
                                        <asp:TextBox ID="txt實驗區_重量" runat="server" CssClass="form-control chkmodal" MaxLength="13" Enabled="false"></asp:TextBox>
                                    </li>
                                    <li>
                                        <asp:DropDownList runat="server" ID="ddl實驗區_重量單位" AppendDataBoundItems="true" CssClass="selectpicker" data-width="80">
                                            <asp:ListItem Value="">Select</asp:ListItem>
                                            <asp:ListItem Value="g">g</asp:ListItem>
                                            <asp:ListItem Value="Kg">Kg</asp:ListItem>
                                        </asp:DropDownList>
                                    </li>
                                </ul>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">Lot No.：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_批號" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                        </div>
                        <div class="tb-single-rwd">
                            <div class="td hd">Experiment Parameter：</div>
                            <div class="td">
                                <asp:TextBox ID="txt實驗區_內容資料" runat="server" CssClass="form-control" TextMode="MultiLine" Height="100"></asp:TextBox>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <div class="btn-area">
                                <input type="button" runat="server" id="實驗區新增後關閉" style="display: none" onserverclick="實驗區新增後關閉_Trigger" />
                                <button type="button" class="btn btn-primary" onclick="實驗區新增流程();">Save & Close</button>
                                <button type="button" class="btn btn-primary" data-dismiss="modal">Close</button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

