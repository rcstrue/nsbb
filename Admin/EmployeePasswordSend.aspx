<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="EmployeePasswordSend.aspx.cs" Inherits="BRRPayrollApplication.Admin.EmployeePasswordSend" EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Send Password On MSG</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Send Password On MSG</li>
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
                                    <h3 class="box-title">Employee Send Password On MSG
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
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                    </div>                                  
                                    <div class="form-group col-md-3">
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Data"  CssClass="btn btn-md btn-info" OnClick="btnShowData_Click" />
                                            <asp:Button ID="btnExport" runat="server" Text="Export (.xls)"  CssClass="btn btn-md btn-primary" OnClick="btnExport_Click" />
                                    </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                    <div class="row">
                        <div class="col-md-12">
                               <div class="row">
                            <div class="col-md-6">                               
                                <div class="form-group">
                                    <label>Find Employee By Name :</label>
                                    <div class="controls">
                                        <asp:TextBox ID="txtFindEmpname" runat="server" CssClass="form-control"></asp:TextBox>
                                    </div>
                                </div>
                               </div>
                              <div class="col-md-6">
                                   <div class="form-group">
                                 
                                   <asp:Button ID="btnFind" runat="server" Text="Find Employee" OnClick="btnFind_Click" CssClass="btn btn-md btn-primary" />
                                          
                                  </div>

                                  </div>
                            </div>
                               <div class="row">
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title">     </h3>
                                </div>

                                  <div class="table-responsive">
                                       <div class="col-md-8">
                                      <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover" OnRowCommand="gridEmpData_RowCommand"    DataKeyNames="UserRegisterID" AutoGenerateColumns="false">
                                          <Columns>                                              
                                                      <asp:BoundField DataField="UserRegisterID" HeaderText="Id" />
                                                       <asp:BoundField DataField="EmpCode" HeaderText="EmpCode" />
                                                       <asp:BoundField DataField="EmpName" HeaderText="Name" />
                                                       <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" /> 
                                                     <%--   <asp:BoundField DataField="Password" HeaderText="Password" /> --%>
                                                       <asp:ButtonField ButtonType="Link" CommandName="SENDMSG" Text="Send MSG" />
                                                         <asp:ButtonField ButtonType="Link" CommandName="ResetLogin" Text="Reset Login" />
                                                      
                                          </Columns>
                                      </asp:GridView>
                                           <asp:HiddenField ID="hidUCode" runat="server" />
                                  </div>

                                      </div>
                            </div>
                        </div>
                    </div>
                    </div>

                    </div>
                </div>
            





            </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExport" />
        </Triggers>
           </asp:UpdatePanel>

</asp:Content>
