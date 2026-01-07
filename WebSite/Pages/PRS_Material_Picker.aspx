<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_Material_Picker.aspx.cs" Inherits="PRS_Material_Picker" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <script type="text/javascript">
        $(document).ready(function () {

            init();

            const urlParams = new URLSearchParams(window.location.search);
            const t = urlParams.get('t'); // 0:Formula No, 1:RM No.:  
            const RM = urlParams.get('RM'); //   
            if (t == 0) {
                $("#<%= lbltitle.ClientID%>").text("Formula Information");
                $("#<%= lblRawRM.ClientID%>").text("Formula No.：");
                $("#<%= lblRawRName.ClientID%>").text("Formula Name：");
            }
            else if (t == 1) {
                $("#<%= lbltitle.ClientID%>").text("Raw Materials Information");
                $("#<%= lblRawRM.ClientID%>").text("Raw Material Number：");
                $("#<%= lblRawRName.ClientID%>").text("Raw Material Name：");
            }
            if (RM != null && RM != "") {
                $("#<%= txt原料編號.ClientID%>").val(RM);
                doJdSearch();
            }

            $("#btnJdDoSearch").click(function () {
                var page_each = $("#Jdpage_each");
                $("#JdpageNo").val(page_each.val());
                $("#JdpageCur").val("0");
                doJdSearch();
            });
        });
        //---robbiewu 配合新RWD增加對應函式-------
        var JddocNo = "";

        function init() {
            $("#div_CreateJdTb").empty();
            $("#divJdFooter").hide();
            $("#div_jdtable_paginator").hide();
        }
        //變更 每頁筆數，更新
        function JdPageEach_Change() {
            var before_pageData = $("#JdpageNo");
            var After_pageData = $("#Jdpage_each");
            if (before_pageData.val() != After_pageData.val()) {
                //更新資料後重建，並自動到第一頁
                $("#JdpageNo").val(After_pageData.val());
                JdRefreshPageIdx();
                JdfirstPage();
            }
        }
        //重建更新PAGEINDEX
        function JdRefreshPageIdx() {
            var resultItemNo = parseInt(JddocNo);
            var resultsPage = Math.ceil(resultItemNo / parseInt($("#JdpageNo").val()));
            var sPageNo = "";
            for (var icount = 0; icount < resultsPage; icount++) {
                sPageNo += '<option value ="' + icount + '">' + (icount + 1) + '</option>';
            }
            $("#Jdpage_idx").empty();
            $("#Jdpage_idx").html(sPageNo);
            $("#Jdpage_idx").selectpicker("refresh");
        }

        function JdSetPageIdx() {
            var page_idx = $("#Jdpage_idx").val();
            $("#JdpageCur").val(page_idx);
            doJdSearch();
        }

        function JdfirstPage() {
            $("#JdpageCur").val("0");
            //自動連動
            $("#Jdpage_idx").val(0);
            $("#Jdpage_idx").selectpicker("refresh");
            doJdSearch();
        }

        function JdlastPage() {
            var resultItemNo = parseInt(JddocNo);
            var resultsPage = Math.ceil(resultItemNo / parseInt($("#JdpageNo").val()));
            var lastindex = resultsPage - 1;//get index from 0
            if (lastindex >= 0) {
                $("#JdpageCur").val(lastindex);

                $("#Jdpage_idx").val(lastindex);
                $("#Jdpage_idx").selectpicker("refresh");
                doJdSearch();
            }
        }

        function JdNextPage() {
            var gonext = parseInt($("#JdpageCur").val()) + 1
            $("#JdpageCur").val(gonext);

            $("#Jdpage_idx").val(gonext);
            $("#Jdpage_idx").selectpicker("refresh");
            doJdSearch();
        }

        function JdRevPage() {
            //check current
            var resultsPage = parseInt($("#JdpageCur").val());
            if ((resultsPage - 1) >= 0) {
                var gorev = resultsPage - 1;
                $("#JdpageCur").val(gorev);

                $("#Jdpage_idx").val(gorev);
                $("#Jdpage_idx").selectpicker("refresh");

                doJdSearch();
            }
        }
        //----------------
        function doJdSearch() {

            var sendData = {
                'Type': "1",
                'M_ID': $("#<%= txt原料編號.ClientID%>").val(),
                'M_NAME': $("#<%= txt原料名稱.ClientID%>").val(),
                'pageNo': $("#JdpageNo").val(),
                'pageCur': $("#JdpageCur").val()
            };

            $('.div_Jd查詢中').css('display', 'inline');
            //$(".PjResult").html("<img src='../Search/images/ajax-loading.gif'>&nbsp;&nbsp;查詢中，請稍候...");

            $.ajax({
                type: 'post',
                url: "../WebService/getMaterialData.ashx",
                data: sendData,
                success: function (data) { JdSerchResult(data); },
                error: function () {
                }
            });
        }
        function JdSerchResult(data) {
            $(".JdResult").html("");
            $("#div_CreateJdTb").empty().append(data);
            $("#divJdFooter").show();
            var count = $("#Jdfcount").text();
            var ItemNo = parseInt(count);
            JddocNo = count;

            var paginator = $("#div_jdtable_paginator");
            if (ItemNo > 10) {
                paginator.show();
            } else {
                paginator.hide();
            }
            var page_each = $("#Jdpage_each");
            $("#JdpageNo").val(page_each.val());
            //get total records and totalPages
            var resultItemNo = parseInt(JddocNo);
            var resultsPage = Math.ceil(resultItemNo / parseInt($("#JdpageNo").val()));
            $("#JdRecords").html(JddocNo);
            $("#JdTotalPages").html(resultsPage);

            //一開始重建清單
            if ($("#Jdpage_idx").val() == null && $("#JdpageCur").val() == "0") {
                JdRefreshPageIdx();
            }

            $('.div_Jd查詢中').css('display', 'none');

        }
        function JdFinish() {
            //新架構一對多不用再提示
            //var check_yn = confirm('是否重新指定裁處案件，並清除舊有指定？');
            //var check_yn = confirm('是否重新指定此裁處案件？');
            //if (check_yn) {
            var pids = [];
            $("#tb_JdSearch").find("input:checkbox:checked").each(function () {
                if (pids.indexOf($(this).val()) == -1)
                    pids.push($(this).val());
            });

            //都沒選跳出提示訊息
            if (pids.length == 0) {
                alert("Please Select One Record!!");
                return;
            }
            //component放一份，也可不放
            $("#<%= hid_JudgeMainID.ClientID%>").val(pids.join(""));
            //另外指定外部
            //$("#ctl00_ContentPlaceHolder1_txt適法之處分").val(pids.join(""));
            $("#<%=選取材料完畢後更新.ClientID %>").trigger("click");
            //}
        }

        function ClearJdAll() {
            $("#div_CreateJdTb").empty();
            $("#divJdFooter").hide();
        }
        function SelectOne(item) {
            $("#div_CreateJdTb").find(":input").not(item).prop("checked", false);
        }
        function JdDialogClose() {
            window.close();
        }
        function Return_WinClose(idx) {
            if (window.opener != undefined) {
                if (idx != undefined) {
                    if (idx == "0") {
                        window.opener.document.getElementById('MainContent_txt配方編號').value = $("#<%= hid_原料編號.ClientID%>").val();
                    }
                    else {
                        window.opener.document.getElementById('MainContent_txt原料名稱').value = $("#<%= hid_原料編號.ClientID%>").val();
                    }
                }
            }
            window.close();
        }

    </script>
    <div class="content">
        <h1 class="main-title"><span>
            <asp:Label ID="lbltitle" runat="server">Raw Materials Information</asp:Label>
        </span></h1>
        <%--<asp:Button runat="server" ID="btn新增材料" Text="新增材料" class="btn btn-primary" OnClick="cmdAddMaterial_Click" />--%>
        <div class="edit-form">

            <div class="tb-single-rwd">
                <div class="td hd">
                    <asp:Label ID="lblRawRM" runat="server">Raw Material Number：</asp:Label>
                </div>
                <div class="td">
                    <asp:TextBox ID="txt原料編號" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="td hd">
                    <asp:Label ID="lblRawRName" runat="server"> Raw Material Name：</asp:Label>
                </div>
                <div class="td">
                    <asp:TextBox ID="txt原料名稱" runat="server" CssClass="form-control"></asp:TextBox>
                </div>
            </div>
        </div>
        <div class="btn-area">
            <%-- <input type="button" id="btnJdClear" value="清除" class="btn btn-primary" style="width: 100px; margin-left: 100px" onclick="ClearJdAll();" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;--%>
            <input type="button" id="btnJdDoSearch" value="Search" class="btn btn-primary" style="width: 100px;" />
        </div>
        <div class="tb-single-rwd">
            <div class="td hd">
            </div>
            <div class="td">
                <div class="JdResult">
                    <div class="form">
                        <div class="div_Jd查詢中" style="display: none">
                            <div class="spinner-border text-primary" role="status"><span class="sr-only">Searching</span></div>
                            <span class="text-primary">Searching...Please wating..</span><br />
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <input type="hidden" id="JdpageCur" value="0" />
        <input type="hidden" id="JdpageNo" name="JdpageNo" value="10" />
        <div class="table-responsive rim has-foot">
            <div style="overflow-x: auto">
                <div id="div_CreateJdTb">
                </div>
            </div>

            <div class="paginator div-tb" id="div_jdtable_paginator">
                <div class="td wid_80px">
                    <div class="btn-group">
                        <button class="btn btn-sm" onclick="event.returnValue=false;JdfirstPage();"><i class="icon-first-page"></i></button>
                        <button class="btn btn-sm" onclick="event.returnValue=false;JdRevPage();"><i class=" icon-chevron-left"></i></button>
                    </div>
                </div>
                <div class="td ct">
                    <span class="hidden-xs">Page</span>
                    <select class="selectpicker" data-width="50px" id="Jdpage_idx" style="overflow: scroll" onchange="JdSetPageIdx();">
                    </select>
                    <span class="hidden-xs">/ </span><span class="p-info hidden-xs">
                        <label id="JdTotalPages"></label>
                    </span><span class="hidden-xs">，</span>
                    <select class="selectpicker hidden-xs" data-width="60px" id="Jdpage_each" onchange="JdPageEach_Change();">
                        <option>10</option>
                        <option>20</option>
                        <option>30</option>
                        <option>40</option>
                    </select>
                    <span class="hidden-xs">/page，Total
                        <label id="JdRecords"></label>
                    </span>
                    <asp:HiddenField ID="hid_jd筆數" runat="server" />
                </div>
                <div class="td rt wid_80px">
                    <div class="btn-group">
                        <button class="btn  btn-sm" onclick="event.returnValue=false;JdNextPage();"><i class="icon-chevron-right"></i></button>
                        <button class="btn  btn-sm" onclick="event.returnValue=false;JdlastPage();"><i class="icon-last-page"></i></button>
                    </div>
                </div>
            </div>
        </div>
        <div id="divJdFooter" style="text-align: center;">
            <hr />
            <input type="button" id="btnjdCancel" value="Cancel" style="width: 100px" class="btn btn-primary" onclick="JdDialogClose();" />
            <input type="button" id="btnjdCommit" value="Select" style="width: 100px" class="btn btn-primary" onclick="JdFinish();" />
        </div>
    </div>
    <input type="button" runat="server" id="選取材料完畢後更新" style="display: none" onserverclick="選取材料完畢後更新_Trigger" />
    <asp:HiddenField ID="hid_JudgeMainID" runat="server" />

    <asp:HiddenField ID="hid_原料名稱" runat="server" />
    <asp:HiddenField ID="hid_原料編號" runat="server" />
    <asp:HiddenField ID="hid_link" runat="server" />
</asp:Content>
