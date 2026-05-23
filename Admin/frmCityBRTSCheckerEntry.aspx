<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="frmCityBRTSCheckerEntry.aspx.cs" Inherits="BRRPayrollApplication.Admin.frmCityBRTSCheckerEntry" EnableEventValidation="false"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>City Bus and BRTS Checker Entry</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">City Bus and BRTS Checker Entry</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
               <%--     <h3 class="box-title">Root Supervisor Added Employee Details</h3>--%>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
                   <div class="row">
                        <div class="col-md-4">
                                    <div class="form-group">
                                        <label>
                                            Client Name</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDepartment_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true" DataSourceID="SqlDataSource1"></asp:DropDownList>
                                            <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:AKARCSMS_DBPayroll %>' SelectCommand="SELECT [CenterCode], [CenterName] FROM [PayrollCenter] where [CenterCode] in (0,1,8,11)"></asp:SqlDataSource>
                                        </div>
                                    </div>
                                </div>
                        <div class="col-md-4">
                                    <div class="form-group">
                                        <label>From Date</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control"></asp:TextBox>
                                            <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtFromDate_CalendarExtender" TargetControlID="txtFromDate" ID="txtFromDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                        </div>
                                    </div>
                                </div>
                        <div class="col-md-4">
                                    <div class="form-group">
                                        <label>To Date</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control"></asp:TextBox>
                                            <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtToDate_CalendarExtender" TargetControlID="txtToDate" ID="txtToDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                        </div>
                                    </div>
                                </div>

                       </div>



                    <div class="row">
                           <div class="col-md-4">
                          <asp:Button ID="btnshow" runat="server" Text="Show Data"  CssClass="btn btn-md btn-success"  OnClick="btnshow_Click"/>
                              
                           <asp:Button ID="btnExport" runat="server" Text="Export (.xls)"  CssClass="btn btn-md btn-primary"  OnClick="btnExport_Click"/>

                               <asp:HiddenField ID="hidddlValue" runat="server" />
                               </div>
                    </div>
                    <div class="row">
                        <div class="col-md-12">
                        <div class="table-responsive">
                            <div class="scroll-area">
                                <asp:GridView ID="GridMaster" runat="server" CssClass="table table-bordered table-hover" RowStyle-Wrap="false">
                                </asp:GridView>
                            </div>
                        </div>
                            </div>


                    </div>
                </div>
            </div>

            <asp:HiddenField ID="hidREQID" runat="server" />
        </ContentTemplate>
          <Triggers>
              <asp:PostBackTrigger ControlID="btnExport" />
          </Triggers>
    </asp:UpdatePanel>
</asp:Content>
