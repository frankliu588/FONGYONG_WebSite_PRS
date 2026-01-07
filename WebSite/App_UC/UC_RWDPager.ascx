<%@ Control Language="C#" AutoEventWireup="true" CodeFile="UC_RWDPager.ascx.cs" Inherits="App_UC_UC_RWDPager" %>
<asp:HiddenField runat="server" ID="hidPageSize" Value="0" />
<asp:HiddenField runat="server" ID="hidPageIndex" Value="0" />
<asp:HiddenField runat="server" ID="hidItemTotal" Value="0" />
<asp:HiddenField runat="server" ID="hidPageCnt" Value="0" />

<div class="paginator div-tb" style="width: 100%; box-sizing: border-box; -moz-box-sizing: border-box">
    <div class="td wid_80px">
        <div class="td btn-group">
            <asp:LinkButton CssClass="btn btn-sm" runat="server" ID="lbtFirst" OnCommand="PageIndexChanged" CommandName="Page" CommandArgument="First" ToolTip="首頁"><i class="icon-first-page"></i></asp:LinkButton>
            <asp:LinkButton CssClass="btn btn-sm" runat="server" ID="lbtPrev" OnCommand="PageIndexChanged" CommandName="Page" CommandArgument="Prev" ToolTip="前頁"><i class=" icon-chevron-left"></i></asp:LinkButton>
        </div>
    </div>
    <div class="td ct">
        Page
        <asp:DropDownList runat="server" ID="dlPageIndex" data-width="60px" AppendDataBoundItems="true" AutoPostBack="True" OnSelectedIndexChanged="dlPageIndex_SelectedIndexChanged" CssClass="selectpicker" data-container="body"></asp:DropDownList>
        <%--<%= hidPageCnt.Value %>--%>
        ，
        <asp:DropDownList runat="server" ID="dlPageSize" data-width="60px" AppendDataBoundItems="true" AutoPostBack="True" OnSelectedIndexChanged="dlPageSize_SelectedIndexChanged" CssClass="selectpicker" data-container="body"></asp:DropDownList>
        /page，Total <%= hidItemTotal.Value %>
    </div>
    <div class="td rt wid_80px">
        <div class="btn-group">
            <asp:LinkButton CssClass="btn  btn-sm" runat="server" ID="lbtNext" CommandName="Page" CommandArgument="Next" OnCommand="PageIndexChanged" ToolTip="次頁"><i class="icon-chevron-right"></i></asp:LinkButton>
            <asp:LinkButton CssClass="btn  btn-sm" runat="server" ID="lbtLast" CommandName="Page" CommandArgument="Last" OnCommand="PageIndexChanged" ToolTip="末頁"><i class="icon-last-page"></i></asp:LinkButton>
        </div>
    </div>
</div>
