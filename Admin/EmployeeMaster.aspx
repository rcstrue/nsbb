<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="EmployeeMaster.aspx.cs" Inherits="BRRPayrollApplication.Admin.EmployeeMaster"  EnableEventValidation="false" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Master  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Employee Master</h3>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>
                                            Client Name</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Department Name</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>First Name</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Middle Name</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtMiddleName" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Last Name</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>

                            </div>


                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Mobile No.</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtMobileNo" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Contact No.</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtContactNo" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Email ID.</label>
                                        <div class="controls">
                                            <asp:TextBox ID="txtEmailID" runat="server" CssClass="form-control"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>

                            </div>

                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>
                                            Emp. Department</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlEmpDepartment" runat="server" CssClass="form-control select2" DataTextField="Department" DataValueField="DepartCode"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label>Emp. Designation</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlEmpDesignation" runat="server" CssClass="form-control select2" DataTextField="Designation" DataValueField="DesigCode"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Route Name :</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlRouteName" runat="server" CssClass="form-control select2" DataTextField="RootName" DataValueField="RootCode" AutoPostBack="true" OnSelectedIndexChanged="ddlRouteName_SelectedIndexChanged"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Station Name :</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlStationName" runat="server" CssClass="form-control select2" DataTextField="StationName" DataValueField="StationCode" AutoPostBack="true" OnSelectedIndexChanged="ddlStationName_SelectedIndexChanged"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="form-group">
                                        <label>Shift Name :</label>
                                        <div class="controls">
                                            <asp:DropDownList ID="ddlShiftName" runat="server" CssClass="form-control select2" DataTextField="ShiftName" DataValueField="ShiftCode"></asp:DropDownList>
                                        </div>
                                    </div>
                                </div>

                            </div>

                            <div class="row">
                                <asp:Button ID="btnSave" runat="server" Text="Save Data" OnClick="btnSave_Click" CssClass="btn btn-lg btn-success" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear Data" CssClass="btn btn-lg btn-danger" />
                            </div>
                        </div>
                        <!-- /.col -->
                        </div>
                    <div class="row">
                                <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Employee Details</h3>

                </div>
                <!-- /.box-header -->
                <div class="box-body">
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
                                           <asp:Button ID="btnExport" runat="server" Text="Export To Excel" OnClick="btnExport_Click" CssClass="btn btn-md btn-primary" />
                                  </div>

                                  </div>
                            </div>
                       
                              <div class="row">
                            <div class="table-responsive">
                                <div class="scroll-area">
                                    <asp:GridView ID="gridEmployee" runat="server" OnSelectedIndexChanged="gridEmployee_SelectedIndexChanged" DataKeyNames="EmpCode" CssClass="table table-bordered table-hover" AllowPaging="true" AllowSorting="true" PageSize="10" OnPageIndexChanging="gridEmployee_PageIndexChanging">

                                        <Columns>
                                            <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>

                                        </Columns>
                                    </asp:GridView>
                                </div>
                            </div>
                        </div>
                            </div>
                        <!-- /.col -->
                    </div>
                    <!-- /.row -->
                </div>
                        </div>
                    
                </div>
            </div>



            <asp:HiddenField ID="hidEmpCode" runat="server" />
            <asp:HiddenField ID="hidCEmpCode" runat="server" />
            <asp:HiddenField ID="hidSCCode" runat="server" />
            <asp:HiddenField ID="hidAyCode" runat="server" />

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExport"   />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
