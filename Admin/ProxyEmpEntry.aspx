<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="ProxyEmpEntry.aspx.cs" Inherits="BRRPayrollApplication.Admin.ProxyEmpEntry"  EnableEventValidation="false"%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Proxy Employee Master </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Proxy Employee Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Proxy Employee Master</h3>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">


                        <div class="col-md-6">
                            <div class="form-group">
                                <label>
                                    Designation :</label>
                                <div class="controls">
                                    <asp:DropDownList ID="ddlEmpDesignation" runat="server" CssClass="form-control select2" DataTextField="Designation" DataValueField="DesigCode" DataSourceID="sdsDesignation" AutoPostBack="true" OnSelectedIndexChanged="ddlEmpDesignation_SelectedIndexChanged"></asp:DropDownList>
                                    <asp:SqlDataSource runat="server" ID="sdsDesignation" ConnectionString='<%$ ConnectionStrings:ConnStr %>' SelectCommand="SELECT DesigCode, Designation FROM Payroll_Designation WHERE (DesigCode IN (7, 10,0))"></asp:SqlDataSource>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>
                                    First Name :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Middle Name :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtMiddleName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Last Name :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Mobile No. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Email ID :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Adhar Card No. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtAdharno" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                    Pan Card No. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtPanNo" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">
                                <label>
                                    Voting Card No. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtVoterID" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn btn-md btn-success" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear" OnClick="btnClear_Click" CssClass="btn btn-md btn-danger" />
                                <asp:HiddenField ID="hidMachineID" runat="server" />
                                <asp:Button ID="btnExport" runat="server" Text="Export (.xls)" OnClick="btnExport_Click" CssClass="btn btn-md btn-primary" />

                            </div>
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">
                                    <asp:GridView ID="GridMaster" runat="server" AutoGenerateColumns="False" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" DataKeyNames="PEmpCode" OnRowDeleting="GridMaster_RowDeleting" CssClass="table table-bordered table-hover" PageSize="15" AllowPaging="true" AllowSorting="true" OnPageIndexChanging="GridMaster_PageIndexChanging">
                                        <Columns>
                                            <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>

                                            <asp:BoundField DataField="PEmpCode" HeaderText="PEmpCode" ReadOnly="True" SortExpression="PEmpCode"></asp:BoundField>
                                            <asp:BoundField DataField="EMPName" HeaderText="EmpName" ReadOnly="True" SortExpression="EMPName"></asp:BoundField>
                                            <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" ReadOnly="True" SortExpression="MobileNo"></asp:BoundField>
                                            <asp:BoundField DataField="AdhaarCard" HeaderText="AdharCard" ReadOnly="True" SortExpression="AdhaarCard"></asp:BoundField>
                                            <asp:BoundField DataField="Panno" HeaderText="PanNo" ReadOnly="True" SortExpression="Panno"></asp:BoundField>
                                            <asp:BoundField DataField="VoterID" HeaderText="Voting Card" ReadOnly="True" SortExpression="VoterID"></asp:BoundField>
                                        </Columns>
                                        <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />

                                    </asp:GridView>

                                    <asp:SqlDataSource runat="server" ID="sdsgrid" ConnectionString='<%$ ConnectionStrings:ConnStr %>' SelectCommand="">
                                        <SelectParameters>
                                            <asp:ControlParameter ControlID="ddlEmpDesignation" PropertyName="SelectedValue" DefaultValue="0" Name="DesignationCode"></asp:ControlParameter>
                                        </SelectParameters>
                                    </asp:SqlDataSource>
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
            <asp:PostBackTrigger ControlID="btnExport" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
