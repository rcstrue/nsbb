<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="ProxyAttandanceDetails.aspx.cs" Inherits="BRRPayrollApplication.Admin.ProxyAttandanceDetails" EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Proxy Employee Monthly Attandance  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Proxy Employee Monthly Attandance</li>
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
                                    <h3 class="box-title">Proxy Employee Monthly Attandance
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
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                    </div>
                                   <div class="form-group col-md-3">
                                        <label>Route Name :</label>
                                        <asp:DropDownList ID="ddlRoute" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlRoute_SelectedIndexChanged" DataTextField="RootName" DataValueField="RootCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                        <div class="form-group col-md-3">
                                        <label>Shift Name :</label>
                                        <asp:DropDownList ID="ddlShift" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlShift_SelectedIndexChanged" DataTextField="ShiftName" DataValueField="ShiftCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                      <div class="form-group col-md-3">
                                        <label>Proxy Emp. Name :</label>
                                        <asp:DropDownList ID="ddlProxyEmp" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlProxyEmp_SelectedIndexChanged" DataTextField="EmpName" DataValueField="EmpCode" AutoPostBack="true"></asp:DropDownList>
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
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title"> </h3>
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
