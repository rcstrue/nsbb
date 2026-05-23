<%@ Page Title="" Language="C#" MasterPageFile="~/SiteClient.Master" AutoEventWireup="true" CodeBehind="frmReports.aspx.cs" Inherits="BRRPayrollApplication.WebForm1" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.2000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" GroupTreeImagesFolderUrl="" Height="1202px" ReportSourceID="CrystalReportSource1" ToolbarImagesFolderUrl="" ToolPanelWidth="200px" Width="1104px" />
    <CR:CrystalReportSource runat="server" ID="CrystalReportSource1">
        <Report FileName="CrystalReport1.rpt"></Report>
    </CR:CrystalReportSource>
</asp:Content>
