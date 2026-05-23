<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="SchoolMaster.aspx.cs" Inherits="BRRPayrollApplication.Admin.SchoolMaster" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">    
     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Department Master </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Department Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Department Master</h3>                 
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">                       
                        <div class="col-md-6">
                              <div class="form-group ">
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true" DataSourceID="SqlClientName"></asp:DropDownList>
                                         <asp:SqlDataSource runat="server" ID="SqlClientName" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand="Select CenterCode,CenterName from PayrollCenter"></asp:SqlDataSource>
                                    </div>
                            <div class="form-group">
                                <label>Department Name</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtDepartmentName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Status</label>
                                <div class="form-group">
                                    <asp:RadioButtonList ID="RadStatus" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem Text="Active" Value="1" Selected="True"></asp:ListItem> 
                                        <asp:ListItem Text="De-Active" Value="0"></asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                            </div>
                            <div class="form-group">
                                <label></label>
                                <div class="controls">
                                    <asp:Button ID="btnSave" runat="server" Text="Save"  OnClick="btnSave_Click" CssClass="btn btn-lg btn-success"/>
                                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-lg btn-danger"/>
                                    <asp:HiddenField ID="hidCenterCode" runat="server" />
                                </div>
                            </div>
                            
                     
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">
                                                     <asp:GridView ID="GridDepartmentMaster" runat="server"  AutoGenerateColumns="False" DataKeyNames="PYSchoolCode" OnSelectedIndexChanged="GridDepartmentMaster_SelectedIndexChanged" OnRowDeleting="GridDepartmentMaster_RowDeleting" CssClass="table table-bordered table-hover">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="PYSchoolCode" HeaderText="ID" ReadOnly="True" InsertVisible="False" SortExpression="PYSchoolCode"></asp:BoundField>
                                                <asp:BoundField DataField="PYSchoolName" HeaderText="Department Name" SortExpression="PYSchoolName"></asp:BoundField>
                                                  <asp:BoundField DataField="Status" HeaderText="Status" SortExpression="Status"></asp:BoundField>
                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="sdsDepartment" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>
                                </div>
                            </div>
                        </div>
                        <!-- /.col -->
                    </div>
                    <!-- /.row -->
         
                </div>
            </div>
            
        </ContentTemplate>
        <Triggers>
         <asp:AsyncPostBackTrigger ControlID="btnSave" EventName="Click" />
           
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
