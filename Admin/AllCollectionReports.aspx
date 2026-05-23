<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="AllCollectionReports.aspx.cs" Inherits="BRRPayrollApplication.Admin.AllCollectionReports" EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Collection Details  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Collection Details</li>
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
                                    <h3 class="box-title">Employee Collection Details
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="col-md-12">
                                        <div class="row">
                                            <div class="form-group col-md-12">

                                                <asp:RadioButtonList ID="chkCollen" runat="server" RepeatDirection="Horizontal" OnSelectedIndexChanged="chkCollen_SelectedIndexChanged" AutoPostBack="true"> 
                                                    <asp:ListItem Text="" Value="1">  Day wise Collection &nbsp;&nbsp;  </asp:ListItem>
                                                    <asp:ListItem Text="" Value="2">  Monthly Collection & Deposite &nbsp;&nbsp; </asp:ListItem>
                                                    <asp:ListItem Text="" Value="3">  Monthly Collection &nbsp;&nbsp; </asp:ListItem>
                                                       <asp:ListItem Text="" Value="4">   Day wise Collection with ETM/POS No &nbsp;&nbsp; </asp:ListItem>
                                                </asp:RadioButtonList>



                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="form-group col-md-3">
                                                <label>Client Name :</label>
                                                <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>Department Name :</label>
                                                <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"></asp:DropDownList>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>From Date :</label>
                                                <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtFromDate_CalendarExtender" TargetControlID="txtFromDate" ID="txtFromDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                            </div>
                                            <div class="form-group col-md-3">
                                                <label>To Date :</label>
                                                <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtToDate_CalendarExtender" TargetControlID="txtToDate" ID="txtToDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                            </div>
                                        </div>


                                        <div class="row">
                                            <div class="form-group col-md-12">
                                                <asp:Button ID="btnShowData" runat="server" Text="Show Data " CssClass="btn btn-md btn-primary" OnClick="btnShowData_Click" />
                                                <asp:Button ID="btnExport" runat="server" Text="Export(.xls)" CssClass="btn btn-md btn-success" OnClick="btnExport_Click" />
                                            </div>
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
                                    <h3 class="box-title"></h3>
                                </div>

                                <div class="table-responsive">
                                    <div class="col-md-6">
                                        <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover">
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="sdsEmpGrid" ConnectionString='<%$ ConnectionStrings:ConnStr%>' SelectCommand=""></asp:SqlDataSource>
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
