<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="frmRSAddedEmployeeList.aspx.cs" Inherits="BRRPayrollApplication.Admin.frmRSAddedEmployeeList" EnableEventValidation="false"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Root Supervisor Added Employee Details</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Root Supervisor Added Employee Details</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Root Supervisor Added Employee Details</h3>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
                   
                    <div class="row">
                           <asp:Button ID="btnExport" runat="server" Text="Export (.xls)"  CssClass="btn btn-md btn-primary"  OnClick="btnExport_Click"/>
                        <div class="table-responsive">
                            <div class="scroll-area">
                                <asp:GridView ID="GridMaster" runat="server" CssClass="table table-bordered table-hover" OnRowDeleting="GridMaster_RowDeleting"  DataKeyNames="EmpCode">
                                    <PagerStyle HorizontalAlign="Center" CssClass="GridPager " />
                                         
                                </asp:GridView>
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
