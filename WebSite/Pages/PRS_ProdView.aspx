<%@ Page Title="" Language="C#" MasterPageFile="~/Pages/Main.Master"
    AutoEventWireup="true" CodeFile="PRS_ProdView.aspx.cs" Inherits="PRS_ProdView" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="Server">
    <script type="text/javascript">
        $(document).ready(function () {

            init();
            doJdSearch();
        });

        function init() {
            $("#div_CreateJdTb").empty();
            $("#divJdFooter").hide();
            $("#div_jdtable_paginator").hide();
        }

        //----------------
        function getUrlVars() {
            var vars = [], hash;
            var hashes = window.location.href.slice(window.location.href.indexOf('?') + 1).split('&');
            for (var i = 0; i < hashes.length; i++) {
                hash = hashes[i].split('=');
                vars.push(hash[0]);
                vars[hash[0]] = hash[1];
            }
            return vars;
        }

        function doJdSearch() {
            var t = getUrlVars()["t"];
            var sendData = {
                'Type': t
            };

            $.ajax({
                type: 'post',
                url: "../WebService/getViewData.ashx",
                data: sendData,
                success: function (data) { JdSerchResult(data); },
                error: function () {
                }
            });
        }
        function JdSerchResult(data) {
            $(".JdResult").html("");
            $("#div_CreateJdTb").empty().append(data);

        }

    </script>
    <div class="content">
        <%--<div class="table-responsive rim has-foot table table-bordered tb-single result table-striped">--%>
            <div style="overflow-x: auto">
                    <div id="div_CreateJdTb" class="table table-bordered tb-single result">
                    </div>
            </div>
        <%--</div>--%>
    </div>
</asp:Content>
