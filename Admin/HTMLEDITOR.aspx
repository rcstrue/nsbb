<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="HTMLEDITOR.aspx.cs" Inherits="BRRPayrollApplication.Admin.HTMLEDITOR" %>
  <%@ Register Assembly="CKEditor.NET" Namespace="CKEditor.NET" TagPrefix="CKEditor" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   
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
                                       <CKEditor:CKEditorControl id="CKEditer1" BasePath="~/bower_components/ckeditor/" runat="server">
                                    </CKEditor:CKEditorControl>
                                    
                                  
                                </div>
                            
                            </div>
                            <!-- /.box -->



                        </div>


                     
                    </div>
                    <!-- /.col-->
                </div>
            </div>
            

    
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
