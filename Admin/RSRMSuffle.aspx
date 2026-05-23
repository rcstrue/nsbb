<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="RSRMSuffle.aspx.cs" Inherits="BRRPayrollApplication.Admin.RSRMSuffle" EnableEventValidation="false" %>
<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Route Change / Update  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Route Change / Update</li>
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
                                    <h3 class="box-title">Employee Route Change / Update 
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="form-group col-md-3">
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                   
                                    <div class="form-group col-md-3">
                                        <asp:Button ID="btnShowData" runat="server" Text="Save Data" CssClass="btn btn-lg btn-info" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title"></h3>
                                </div>

                                <div class="table-responsive">
                                    <asp:GridView ID="gridMaster" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered table-hover">
                                        <Columns>
                                            <asp:TemplateField>
                                                <HeaderTemplate>
                                                    EmpCode
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                    <asp:Label ID="txtEmpCode" runat="server" Text='<%#Eval("EmpCode") %>'   ReadOnly="true" Width="60"></asp:Label>
                                                </ItemTemplate>

                                            </asp:TemplateField >
                                                <asp:TemplateField Visible="false">
                                                <HeaderTemplate>
                                                  
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                      <asp:TextBox ID="txtCEmpCode" runat="server" CssClass="form-control" Text='<%#Eval("CEmpCode") %>'  Visible="false"></asp:TextBox>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                                <asp:TemplateField>
                                                <HeaderTemplate>
                                                    Employee Name
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                     <label> <%#Eval("EmpName") %></label>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                                <asp:TemplateField Visible="false">
                                                <HeaderTemplate>
                                                    RootCode
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                      <asp:TextBox ID="txtRootCode" runat="server" CssClass="form-control" Text='<%#Eval("RootCode") %>' ></asp:TextBox>
                                                </ItemTemplate>

                                            </asp:TemplateField>
                                                <asp:TemplateField>
                                                <HeaderTemplate>
                                                    RootName
                                                </HeaderTemplate>
                                                <ItemTemplate>
                                                        <asp:TextBox ID="txtRootName" runat="server" CssClass="form-control" Text='<%#Eval("RootName") %>' ></asp:TextBox>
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

        </ContentTemplate>
        <Triggers>
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
