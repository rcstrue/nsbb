<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="ContactUs.aspx.cs" Inherits="BRRPayrollApplication.Admin.ContactUs" EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Contact Us   </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Contact Us</li>
                </ol>
            </section>
        <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Home Page Banner</h3>
                    <div class="box-tools pull-right">
                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                    </div>
                </div>
                <!-- /.box-header -->
            <div class="box-body">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label>Company Name :</label>
                            <div class="controls">
                                <asp:TextBox ID="txtCompanyName" CssClass="form-control" runat="server" placeholder="Company Name"></asp:TextBox>
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Address :</label>
                            <div class="controls">
                                <asp:TextBox ID="txtAddress" CssClass="form-control" runat="server" TextMode="MultiLine" placeholder="Company Address"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Longitude</label>
                            <div class="controls">
                                <asp:TextBox ID="txtlongitude" CssClass="form-control" runat="server" placeholder="Longitude"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Latitude</label>
                            <div class="controls">
                                <asp:TextBox ID="txtlatitude" CssClass="form-control" runat="server" placeholder="latitude"></asp:TextBox>
                            </div>
                        </div>
                        <div class="form-group">
                            <label></label>
                            <div class="controls">
                                <asp:Button ID="btnSave" CssClass=" btn btn-lg btn-success" runat="server" Text="Save Data" OnClick="btnSave_Click"></asp:Button>
                            </div>
                        </div>

                    </div>

                    <div class="col-md-6">
                                   <div class="table-responsive">
                                        <asp:GridView ID="gridContactUS" runat="server"  AutoGenerateColumns="False" DataKeyNames="CotactusCode" OnSelectedIndexChanged="gridContactUS_SelectedIndexChanged" OnRowDeleting="gridContactUS_RowDeleting" CssClass="table table-bordered table-hover">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="CotactusCode" HeaderText="ID" ReadOnly="True" InsertVisible="False" SortExpression="CotactusCode"></asp:BoundField>
                                                <asp:BoundField DataField="CompanyName" HeaderText="Company Name" SortExpression="CompanyName"></asp:BoundField>
                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="sdsContact" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>
                                       <asp:HiddenField ID="hidimagepath" runat="server" />
                                    </div>
                        </div>
                    </div>
                </div>
            </div>
         
            
                    </ContentTemplate>
                    </asp:UpdatePanel>


</asp:Content>
