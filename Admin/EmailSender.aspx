<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="EmailSender.aspx.cs" Inherits="BRRPayrollApplication.Admin.EmailSender"  EnableEventValidation = "false" %>
<%@ Register Assembly="CKEditor.NET" Namespace="CKEditor.NET" TagPrefix="CKEditor" %>
<%@ Register TagPrefix="asp" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <!-- Content Header (Page header) -->
    <section class="content-header">
        <h1>Mail Box  </h1>
        <ol class="breadcrumb">
            <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
            <li><a href="#">Pages</a></li>
            <li class="active">MailBox</li>
        </ol>
    </section>
            <!-- SELECT2 EXAMPLE -->
    <div class="box box-default">
        <div class="box-body">
            <!-- /.row -->
            <div class="row">
                <div class="col-md-6">
                    <div class="box box-info">
                        <div class="box-header">
                            <h3 class="box-title">Compose New Message </h3>

                        </div>
                        <div class="box-body">
                           <div class="form-group">
                                    <div class="controls">
                                        <asp:TextBox ID="txtWebsiteName" CssClass="form-control" runat="server"    placeholder="Enter Website Name" ></asp:TextBox>
                                    </div>
                                </div>
                              <div class="form-group">
                                    <div class="controls">
                                        <asp:TextBox ID="txtDisplayText" CssClass="form-control" runat="server"  placeholder="Mail Display Text" ></asp:TextBox>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="controls">

                                        <asp:TextBox ID="txtFEmailID" CssClass="form-control" runat="server"  placeholder="Sender Email ID"></asp:TextBox>
                                        <asp:TextBox ID="txtFPassword" CssClass="form-control" runat="server"  TextMode="Password" placeholder="Sender Email Password"></asp:TextBox>
                                    </div>
                                </div>
                              
                                <div class="form-group">
                                    <div class="controls">
                                        <asp:TextBox ID="txtSubject" CssClass="form-control" runat="server"  placeholder="Subject"></asp:TextBox>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="controls">
                                        <asp:TextBox ID="txtMessage" runat="server" Width="100%" Height="250px" />
                                        <asp:HtmlEditorExtender ID="HtmlEditorExtender1" runat="server" TargetControlID="txtMessage">
                                        </asp:HtmlEditorExtender>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label>Attachment :</label>
                                    <div class="controls">

                                        <asp:FileUpload ID="fileUploader" runat="server" />

                                    </div>
                                </div>
                                <div class="box-footer">
                                    <div class="pull-right">
                                      
                                        <asp:Button ID="btnSave" CssClass=" btn  btn-lg btn-primary" runat="server" Text="Send Mail" OnClick="btnSave_Click"></asp:Button>
                                        <asp:HiddenField ID="hidWebsiteName" runat="server" />
                                        <asp:HiddenField ID="hidDisplayText" runat="server" />
                                        <asp:HiddenField ID="hidFEmailID" runat="server" />
                                        <asp:HiddenField ID="hidFPassword" runat="server" />
                                        <asp:HiddenField ID="hidSubject" runat="server" />
                                              <asp:HiddenField ID="hidMessage" runat="server" />
                                    </div>
                                  
                                </div>
                          
                        </div>

                    </div>
                </div>
                  <div class="col-md-6">
                    <div class="box box-danger">
                        <div class="box-header">
                            <h3 class="box-title">Select Employee  </h3>
                        </div>
                        <div class="box-body">
                            <div class="col-md-12">
                                  <div class="form-group">
                                      <div class="col-md-6">
                                   <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged"></asp:DropDownList>
                                      <%--OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" --%>
                                    </div>
                          <div class="col-md-6">
                                   <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged"> </asp:DropDownList>
                                   <%--   OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" --%>
                                      </div>

                                </div>
                          

                                </div>

                                                         </div>
                            <div class="table-responsive">
                                <div class="col-md-12">
                                    <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover" DataKeyNames="EmpCode">
                                        <Columns>
                                            <asp:TemplateField>
                                                <HeaderTemplate>
                                                           <asp:CheckBox ID="chkheaderRow" runat="server" OnCheckedChanged="chkheaderRow_CheckedChanged" AutoPostBack="true" />

                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:CheckBox ID="chkRow" runat="server" />
                                                </ItemTemplate>
                                            </asp:TemplateField>
                                        </Columns>
                                    </asp:GridView>

                                </div>

                            </div>

                        </div>
                      </div>
            </div>
        </div>
    </div>
             
    
<script src="themes/bower_components/ckeditor/adapters/jquery.js"></script>
<script src="themes/bower_components/ckeditor/ckeditor.js"></script>
         <asp:HiddenField ID="hidimagepath" runat="server" />
           <asp:HiddenField ID="hidMailID" runat="server" />
    <script>
        CKEDITOR.replace('txtMessage', {
            height: 250,
            extraPlugins: 'colorbutton,colordialog'
        });
  </script>
</asp:Content>

