<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="LeaveRequestDetails.aspx.cs" Inherits="BRRPayrollApplication.Admin.LeaveRequestDetails" EnableEventValidation="false" %>
<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<%--    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>--%>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Leave Request</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Leave Request</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Employee Leave Request</h3>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div  class="row">
                           <div class="form-group col-md-4">
                                                <label>From Date :</label>
                                                <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtFromDate_CalendarExtender" TargetControlID="txtFromDate" ID="txtFromDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                            </div>
                                            <div class="form-group col-md-4">
                                                <label>To Date :</label>
                                                <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtToDate_CalendarExtender" TargetControlID="txtToDate" ID="txtToDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                            </div>
                           <div class="form-group col-md-4">
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Data"  CssClass="btn btn-md btn-info"  OnClick="btnShowData_Click"/>
                                        <asp:Button ID="btnExport" runat="server" Text="Export (.xls)"  CssClass="btn btn-md btn-primary"  OnClick="btnExport_Click"/>
                                    </div>

                    </div>
                    <div class="row">
                        <div class="table-responsive">
                            <div class="scroll-area">
                                <asp:GridView ID="GridMaster" runat="server" CssClass="table table-bordered table-hover" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting"  DataKeyNames="LeaveReqCode">
                                    <PagerStyle HorizontalAlign="Center" CssClass="GridPager " />
                                         
                                </asp:GridView>
                            </div>
                        </div>



                    </div>
                </div>
            </div>

            <asp:HiddenField ID="hidREQID" runat="server" />
        <%--</ContentTemplate>
    <Triggers>
          <asp:PostBackTrigger ControlID="btnExport"   />
    </Triggers>
    </asp:UpdatePanel>--%>

</asp:Content>
