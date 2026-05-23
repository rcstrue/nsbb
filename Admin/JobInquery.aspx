<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="JobInquery.aspx.cs" Inherits="BRRPayrollApplication.Admin.JobInquery" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
       <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Job Inquiry Details   </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Job Inquiry  Details</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Job Inquiry  Details</h3>
                    <div class="box-tools pull-right">
                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                    </div>
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="col-md-12">
                    <div class="row">
                        <div class="table table-responsive">
                            <asp:GridView ID="gridFeedBack" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="ContactID" CssClass="table table-bordered table-hover"  OnRowDeleting="gridFeedBack_RowDeleting" OnPageIndexChanging="gridFeedBack_PageIndexChanging"
                                >
                   <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                <Columns>
                                    <asp:BoundField DataField="ContactID" HeaderText="ContactID" InsertVisible="False" ReadOnly="True" SortExpression="ContactID" />
                                    <asp:BoundField DataField="ContactName" HeaderText="Name" SortExpression="ContactName" />
                                    <asp:BoundField DataField="ContactEmail" HeaderText="Email ID" SortExpression="ContactEmail" />
                                    <asp:BoundField DataField="ContactPhone" HeaderText="Mobile No" SortExpression="ContactPhone" />
                                    <asp:BoundField DataField="ContactMessage" HeaderText="Message" SortExpression="ContactMessage" />
                                         <asp:BoundField DataField="Attachment" HeaderText="Attachment" SortExpression="Attachment" />                                    
                                    <asp:BoundField DataField="TodDateTime" HeaderText="Date" SortExpression="TodDateTime" />
                                       <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="30px" ControlStyle-Width="30px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="30px" Width="30px" />
                                            </asp:CommandField>
                                </Columns>
                            </asp:GridView>


                            <asp:SqlDataSource ID="SdsFeedback" runat="server" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>

                            <asp:HiddenField ID="hidFeedCode" runat="server" />
                        </div>


                        </div>
                    </div>
                </div>

            </div>
            
                        </ContentTemplate>
                        </asp:UpdatePanel>
                        
</asp:Content>
