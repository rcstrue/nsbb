<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="frmSalaryUpload.aspx.cs" Inherits="BRRPayrollApplication.Admin.frmSalaryUpload" %>
<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Monthly Salary Upload  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Monthly Salary Upload  </li>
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
                                    <h3 class="box-title">Employee Monthly Salary Upload  
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">                                
                                    <div class="form-group col-md-3">
                                        <label>Date :</label>
                                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control"></asp:TextBox>
                                        <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtDate_CalendarExtender" TargetControlID="txtDate" ID="txtDate_CalendarExtender" Format="MM/yyyy"></ajaxToolkit:CalendarExtender>
                                    </div>
                                        <div class="form-group col-md-3">
                                        <label>Import Type :</label>
                                            <asp:RadioButtonList ID="radimpType" runat="server"></asp:RadioButtonList>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Data"  CssClass="btn btn-md btn-info" OnClick="btnShowData_Click" />
                                                    <asp:Button ID="btnImport" runat="server" Text="Import (.xls)"  CssClass="btn btn-md btn-primary" OnClick="btnExport_Click" />                                           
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
                                       <div class="col-md-6">
                                      <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover">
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
            <asp:PostBackTrigger ControlID="btnExport" />
        </Triggers>
           </asp:UpdatePanel>

</asp:Content>
