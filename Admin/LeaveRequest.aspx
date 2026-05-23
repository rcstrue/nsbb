<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="LeaveRequest.aspx.cs" Inherits="BRRPayrollApplication.Admin.LeaveRequest" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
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
                    <div class="row">
                        <div class="table-responsive">
                            <div class="scroll-area">
                                <asp:GridView ID="GridMaster" runat="server" CssClass="table table-bordered table-hover" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting"  DataKeyNames="LeaveReqCode">
                                    <PagerStyle HorizontalAlign="Center" CssClass="GridPager " />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                         <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" /></asp:CommandField>
                                                <asp:BoundField DataField="RequestiD" HeaderText="UID" ReadOnly="True" InsertVisible="False" Visible="false" SortExpression="RequestiD"></asp:BoundField>
                                               
                                                </Columns>
                                </asp:GridView>
                            </div>
                        </div>



                    </div>
                </div>
            </div>

            <asp:HiddenField ID="hidREQID" runat="server" />
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
