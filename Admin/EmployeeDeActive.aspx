<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="EmployeeDeActive.aspx.cs" Inherits="BRRPayrollApplication.Admin.EmployeeDeActive"  EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Deactivate Master  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Deactivate Master</li>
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
                                    <h3 class="box-title">Employee Deactivate Master </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="row">
                                    <div class="form-group col-md-4">
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                    </div>
                                   
                                        </div>
                                 <div  class="row">
                                        <div class="form-group col-md-4">
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Data"  CssClass="btn btn-md btn-info" OnClick="btnShowData_Click" />
                                          <asp:Button ID="btnDeactive" runat="server" Text="De-Active"  CssClass="btn btn-md btn-info" OnClick="btnDeactive_Click" />
                                    </div>
                                 </div>


                                    </div>
                                </div>
                            </div>
                        </div>

                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title">     </h3>
                                </div>

                                  <div class="table-responsive">
                                       <div class="col-md-10">
                                      <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover" DataKeyNames="EmpCode"   >
                                           <Columns>
                                       <asp:TemplateField>
            <ItemTemplate>
                <asp:CheckBox ID="chkRow" runat="server"  />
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
            





            </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnDeactive" />
        </Triggers>
           </asp:UpdatePanel>

</asp:Content>
