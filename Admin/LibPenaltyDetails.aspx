<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="LibPenaltyDetails.aspx.cs" Inherits="BRRPayrollApplication.Admin.LibPenaltyDetails" EnableEventValidation="false" %>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>--%>
    <!-- Content Header (Page header) -->
    <section class="content-header">
        <h1>Employee Library Penalty Details</h1>
        <ol class="breadcrumb">
            <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
            <li><a href="#">Pages</a></li>
            <li class="active">Employee Library Penalty Details</li>
        </ol>
    </section>
    <!-- SELECT2 EXAMPLE -->
    <div class="box box-default">
        <div class="box-header with-border">
            <h3 class="box-title">Employee Library Penalty Details</h3>

        </div>
        <!-- /.box-header -->
        <div class="box-body">
            <div class="row">
                <div class="form-group col-md-4">
                    <label>From Date :</label>
                    <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control"  ></asp:TextBox>
                    <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtFromDate_CalendarExtender" TargetControlID="txtFromDate" ID="txtFromDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                </div>
                <div class="form-group col-md-4">
                    <label>To Date :</label>
                    <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control" ></asp:TextBox>
                    <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtToDate_CalendarExtender" TargetControlID="txtToDate" ID="txtToDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                </div>
                <div class="form-group col-md-4">
                    <br />
                    <asp:Button ID="btnShowData" runat="server" Text="Show Data" CssClass="btn btn-md btn-info" OnClick="btnShowData_Click" />
                    <asp:Button ID="btnExport" runat="server" Text="Export (.xls)" CssClass="btn btn-md btn-primary" OnClick="btnExport_Click" />
                </div>

            </div>
            <div class="row">
                <div class="table-responsive">
                    <div class="scroll-area">
                        <asp:GridView ID="GridMaster" runat="server" CssClass="table table-bordered table-hover" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting" DataKeyNames="PenaltyCode"    DataSourceID="SqlDataSource1">
                            <Columns>
                                <asp:CommandField ShowDeleteButton="True"></asp:CommandField>
                                  
                                
                            </Columns>

                            <PagerStyle HorizontalAlign="Center" CssClass="GridPager " />


                        </asp:GridView>
                        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:AKARCSMS_DBPayroll %>' DeleteCommand="delete  from Mast_PenaltyEntry where PenaltyCode=@PenaltyCode" SelectCommand="">
                            <DeleteParameters>
                                <asp:Parameter Name="PenaltyCode"></asp:Parameter>
                            </DeleteParameters>
                        </asp:SqlDataSource>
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
