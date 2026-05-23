<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SalaryReports.aspx.cs" Inherits="BRRPayrollApplication.SalaryReports" %>

<%@ Register Assembly="CrystalDecisions.Web, Version=13.0.2000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" Namespace="CrystalDecisions.Web" TagPrefix="CR" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Salary Reports</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>       
                <CR:CrystalReportViewer ID="CRVSalesBillC" runat="server" AutoDataBind="true"  HasCrystalLogo="False" OnInit="CRVSalesBillC_Init" ToolPanelView="None"  />
        </div>
    </form>
</body>
</html>
