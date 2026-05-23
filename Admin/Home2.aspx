<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="Home2.aspx.cs" Inherits="BRRPayrollApplication.Admin.Home2" EnableEventValidation="false" ValidateRequest="false"%>

<%@ Register Assembly="CKEditor.NET" Namespace="CKEditor.NET" TagPrefix="CKEditor" %>
<%@ Register TagPrefix="asp" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Home Page <small>Details</small>   </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Home Page</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                
                <div class="box-body">
                    <!-- /.row -->
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-info">
                                <div class="box-header">
                                    <h3 class="box-title">Home Page Details Content    
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <asp:TextBox ID="txthead" runat="server" CssClass="form-control" />
                                    <br />
                                    <asp:TextBox ID="TxtEditor" runat="server" Width="100%" Height="500px" />



                                  <%--  <asp:HtmlEditorExtender runat="server" BehaviorID="TxtEditor_HtmlEditorExtender" TargetControlID="TxtEditor" ID="TxtEditor_HtmlEditorExtender"></asp:HtmlEditorExtender>--%>
                                </div>
                                <div class="form-group">
                                    <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn-lg btn-success" />
                                    <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn-lg btn-danger" />
                                </div>
                            </div>
                            <!-- /.box -->



                        </div>


                        <div class="col-md-12">

                            <div class="box box-info">
                                <div class="box-header">
                                    <h3 class="box-title">Home Page Details Content    
                                    </h3>

                                    <div class="table-responsive">
                                        <asp:GridView ID="GridHomeDetails" runat="server"  AutoGenerateColumns="False" DataKeyNames="HiDCode" OnSelectedIndexChanged="GridHomeDetails_SelectedIndexChanged" OnRowDeleting="GridHomeDetails_RowDeleting" CssClass="table table-bordered table-hover">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="HiDCode" HeaderText="ID" ReadOnly="True" InsertVisible="False" SortExpression="HiDCode"></asp:BoundField>
                                                <asp:BoundField DataField="HoHead" HeaderText="Home Head" SortExpression="HoHead"></asp:BoundField>
                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>
                                    </div>

                                </div>
                                <!-- /.box-header -->
                            </div>
                        </div>
                    </div>
                    <!-- /.col-->
                </div>
            </div>
            



       
        </ContentTemplate>
        <Triggers>
            <asp:AsyncPostBackTrigger ControlID="btnSave" EventName="Click" />
            <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
         
        </Triggers>
    </asp:UpdatePanel>
    
<script src="themes/bower_components/ckeditor/adapters/jquery.js"></script>
<script src="themes/bower_components/ckeditor/ckeditor.js"></script>
         <asp:HiddenField ID="hidimagepath" runat="server" />
    <script>
        CKEDITOR.replace('TxtEditor', {
      height: 250,
      extraPlugins: 'colorbutton,colordialog'
    });
  </script>
</asp:Content>
