<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="BRRPayrollApplication.Admin.Home" EnableEventValidation="false"%>

<%--<%@ Register Assembly="CKEditor.NET" Namespace="CKEditor.NET" TagPrefix="CKEditor" %>--%>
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
                <div class="box-header with-border">
                    <h3 class="box-title">Home Page Banner</h3>
                    <div class="box-tools pull-right">
                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                    </div>
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                        <div class="alert alert-warning">
                            <strong>IMAGE SIZE!</strong> Must be in Width <b>1024px</b> Hight:<b>400px</b>
                        </div>
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>
                                    Image Name</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtName" CssClass="form-control" runat="server" placeholder="Image Name" Style="text-transform: capitalize;"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Display Order</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtDisplayNum" CssClass="form-control" runat="server" placeholder="Display No." MaxLength="2" onkeydown="return (!(event.keyCode>64 && event.keyCode<91) && event.keyCode !=32);"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>Upload Image</label>
                                <div class="form-group">
                                    <asp:FileUpload ID="fluimage" runat="server" />
                                    <asp:ImageButton ID="btnUpload" runat="server" ImageUrl="~/Admin/themes/SiteImage/edisk-cloud.png" Height="42px" OnClick="btnUpload_Click" Width="45px" />
                                </div>
                            </div>
                            <div class="form-group">
                                <div class="controls">
                                    <asp:Image ID="imgViewFile" CssClass="img-rounded" runat="server" Height="150px" Width="300px" />
                                </div>
                            </div>
                            <div class="form-group">
                                <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn-lg btn-success" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn-lg btn-danger" />
                            </div>
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">
                                    <asp:GridView ID="gridCategory" runat="server" AutoGenerateColumns="False" EmptyDataText="Your Data IS Empty" ShowHeaderWhenEmpty="True" Width="100%" DataKeyNames="HiCode" AllowPaging="True" PageSize="4" CellPadding="4" GridLines="None" OnSelectedIndexChanged="gridCategory_SelectedIndexChanged"  OnRowDeleting="gridCategory_RowDeleting" CssClass="table table-bordered table-hover">
                   <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                        <Columns>
                                            <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="30px" ControlStyle-Width="30px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="30px" Width="30px" />
                                            </asp:CommandField>
                                            <asp:TemplateField>
                                                <HeaderTemplate>
                                                    <div>Banner Name </div>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <div><%#Eval("HiName") %> </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                            <asp:TemplateField>
                                                <HeaderTemplate>
                                                    <div>Banner Images </div>
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <div>
                                                        <asp:Image ID="imaview" CssClass="img-rounded" runat="server" ToolTip="Home Pic!" Height="140px" Width="250px" ImageUrl='<%#"~/Admin/themes/Images/800_1100/" + Eval("HiImagePath") %>' />
                                                    </div>
                                                </ItemTemplate>
                                            </asp:TemplateField>

                                            <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="30px" ControlStyle-Width="30px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="30px" Width="30px" />
                                            </asp:CommandField>
                                        </Columns>
                                    </asp:GridView>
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
            <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
            <asp:PostBackTrigger ControlID="btnUpload" />
        </Triggers>
    </asp:UpdatePanel>
    
<script src="themes/bower_components/ckeditor/adapters/jquery.js"></script>
<script src="themes/bower_components/ckeditor/ckeditor.js"></script>
         <asp:HiddenField ID="hidimagepath" runat="server" />
    <asp:HiddenField ID="hidID" runat="server" />
    <script>
       CKEDITOR.replace('CKEditor1', {
      height: 250,
      extraPlugins: 'colorbutton,colordialog'
    });
  </script>
</asp:Content>
