<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="StationMaster.aspx.cs" Inherits="BRRPayrollApplication.Admin.StationMaster" EnableEventValidation="false"%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Station Master</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Station Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Station Master</h3>
                   
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                        
                        <div class="col-md-6">
                               <div class="form-group">
                                <label>
                                  Client Name :</label>
                                <div class="controls">
                                    <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                </div>
                            </div>
                               <div class="form-group">
                                <label>
                                  Department Name :</label>
                                <div class="controls">
                                       <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                </div>
                            </div>

                             <div class="form-group">
                                <label>
                                  Route Name :</label>
                                <div class="controls">
                                       <asp:DropDownList ID="ddlRoute" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlRoute_SelectedIndexChanged" DataTextField="RootName" DataValueField="RootCode" AutoPostBack="true"> </asp:DropDownList>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>
                                  Station Name :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtStationName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                               <div class="form-group">
                                <label>
                                  Longitude:</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtLongitude" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                               <div class="form-group">
                                <label>
                             Latitude</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtLatitude" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                               
                                <div class="controls">
                                   <asp:Button ID="btnSave" runat="server" Text="Save"  OnClick="btnSave_Click" CssClass="btn btn-lg btn-success"/>
                                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-lg btn-danger"/>
                                    <asp:HiddenField ID="hidRootCode" runat="server" />
                                </div>
                            </div>
                         
                         
                       
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">                                 
                                             <asp:GridView ID="GridMaster" runat="server"  AutoGenerateColumns="False" DataKeyNames="StationCode" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting" CssClass="table table-bordered table-hover">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="StationCode" HeaderText="ID" ReadOnly="True" InsertVisible="False" SortExpression="StationCode"></asp:BoundField>
                                                <asp:BoundField DataField="StationName" HeaderText="StationName" SortExpression="StationName"></asp:BoundField>
                                                 
                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="sdsGrid" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>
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
        
        </Triggers>
    </asp:UpdatePanel>

</asp:Content>
