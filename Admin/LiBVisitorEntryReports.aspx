<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="LiBVisitorEntryReports.aspx.cs" Inherits="BRRPayrollApplication.Admin.LiBVisitorEntryReports"  EnableEventValidation="false"%>
<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <!-- Your Custom Media Query -->
    <style type='text/css'>
        /* Your actual style */
        @media (max-width: 420px) {
            table.radio td {
                display: table;
            }
        }

        .B {
            background-color: #cdcdcd;
        }

        .completionList {
            border: solid 1px blue;
            margin: 0px;
            padding: 3px;
            height: 150px;
            overflow: auto;
            background-color: #ffffff;
            flex-direction: row;
        }

        .listItem {
            color: #000000;
            text-shadow: unset;
        }

        .itemHighlighted {
            background-color: #22584c;
            color: #ffffff
        }
    </style>
    <style type="text/css">
        .hiddencol {
            display: none;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server" >
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Library Visitor Entry Reports</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Library Visitor Entry Reports</li>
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
                                    <h3 class="box-title">Library Visitor Entry Reports
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="col-md-12">
                                          
                                        <div class="row">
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
                                        </div>
                                          <div class="row">
                                               <div class="col-md-6">
                                            <div class="form-group col-md-12">
                                                <label>Reports Type :</label>
                                                <asp:DropDownList ID="ddlDataType" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDataType_SelectedIndexChanged"  AutoPostBack="true">
                                                 <asp:ListItem Text="Select Reports Type" Value="0"></asp:ListItem>
                                                    <asp:ListItem Text="Library wise Visitor Entry" Value="1"></asp:ListItem>
                                                    <asp:ListItem Text="Employee wise Visitor Entry" Value="2"></asp:ListItem>
                                                      <asp:ListItem Text="Employee wise Monthly Visitor Reports" Value="3"></asp:ListItem>
                                                    <asp:ListItem Text="Library wise  Monthly Visitor Reports" Value="4"></asp:ListItem>
                                                         <asp:ListItem Text="Employee wise Monthly Visitor Entry Reports" Value="5"></asp:ListItem>
                                                </asp:DropDownList>
                                  
                                            </div>
                                                   </div>
                                              <div class="col-md-6">
                                                       <div class="form-group col-md-12">
                                                <label>
                                                    <asp:Label ID="lblEmpname" runat="server" Text="Serch Employee Name :"></asp:Label></label>   
                                                 <asp:DropDownList ID="ddlEmpList" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlEmpList_SelectedIndexChanged" DataTextField="EmpName" DataValueField="EmpCode" AutoPostBack="true"></asp:DropDownList>
                                                   <asp:HiddenField ID="hidEmpCode" runat="server" />  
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
                                        <asp:GridView ID="gridEmpData" runat="server" CssClass="table table-bordered table-hover" RowStyle-Wrap="false" HeaderStyle-Wrap="false">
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
            <asp:AsyncPostBackTrigger ControlID="ddlClientName" EventName="SelectedIndexChanged"/>
           
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
