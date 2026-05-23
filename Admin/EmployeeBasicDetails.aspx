<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="EmployeeBasicDetails.aspx.cs" Inherits="BRRPayrollApplication.Admin.EmployeeBasicDetails" EnableEventValidation="false" %>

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
                        <div class="col-md-6">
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




                        </div>
                        <!-- /.col -->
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
                                        <br />
                                        <asp:Button ID="btnFind" runat="server" Text="Find Employee" OnClick="btnFind_Click" CssClass="btn btn-md btn-primary" />
                                        <asp:Button ID="btnExport" runat="server" Text="Export To Excel" OnClick="btnExport_Click" CssClass="btn btn-md btn-primary" />
                                    </div>

                                </div>
                            </div>

                            <div class="row">
                                <div class="table-responsive">
                                    <div class="scroll-area">
                                        <asp:GridView ID="gridEmployee" runat="server" OnSelectedIndexChanged="gridEmployee_SelectedIndexChanged" DataKeyNames="EmpCode" CssClass="table table-bordered table-hover" AllowPaging="true" AllowSorting="true" PageSize="10" OnPageIndexChanging="gridEmployee_PageIndexChanging" RowStyle-Wrap="false" AutoGenerateColumns="false">

                                            <Columns>
                                                <asp:BoundField DataField="EmpCode" HeaderText="ID" ReadOnly="True" SortExpression="EmpCode" InsertVisible="False" Visible="false"></asp:BoundField>
                                                <asp:BoundField DataField="StateName" HeaderText="StateName" ReadOnly="True" SortExpression="StateName"></asp:BoundField>
                                                <asp:BoundField DataField="CityName" HeaderText="CityName" ReadOnly="True" SortExpression="CityName"></asp:BoundField>
                                                <asp:BoundField DataField="ClientName" HeaderText="ClientName" ReadOnly="True" SortExpression="ClientName"></asp:BoundField>
                                                <asp:BoundField DataField="Department" HeaderText="Department" ReadOnly="True" SortExpression="Department"></asp:BoundField>
                                                <asp:BoundField DataField="ShiftName" HeaderText="ShiftName" ReadOnly="True" SortExpression="ShiftName"></asp:BoundField>
                                                <asp:BoundField DataField="Designation" HeaderText="Designation" ReadOnly="True" SortExpression="Designation"></asp:BoundField>
                                                <asp:BoundField DataField="EmpName" HeaderText="EmpName" ReadOnly="True" SortExpression="EmpName"></asp:BoundField>
                                                <asp:BoundField DataField="DOB" HeaderText="DOB" ReadOnly="True" SortExpression="DOB"></asp:BoundField>
                                                <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" ReadOnly="True" SortExpression="MobileNo"></asp:BoundField>
                                                <asp:BoundField DataField="ContactNo" HeaderText="ContactNo" ReadOnly="True" SortExpression="ContactNo"></asp:BoundField>
                                                <asp:BoundField DataField="EmailID" HeaderText="EmailID" ReadOnly="True" SortExpression="EmailID"></asp:BoundField>
                                                <asp:BoundField DataField="Address" HeaderText="Address" ReadOnly="True" SortExpression="Address"></asp:BoundField>
                                                <asp:BoundField DataField="AdhaarCard" HeaderText="AdhaarCard" ReadOnly="True" SortExpression="AdhaarCard"></asp:BoundField>
                                                <asp:BoundField DataField="Panno" HeaderText="Panno" ReadOnly="True" SortExpression="Panno"></asp:BoundField>
                                                <asp:BoundField DataField="SpouseName" HeaderText="SpouseName" ReadOnly="True" SortExpression="SpouseName"></asp:BoundField>
                                                <asp:BoundField DataField="Gender" HeaderText="Gender" ReadOnly="True" SortExpression="Gender"></asp:BoundField>
                                                <asp:BoundField DataField="NomineeName" HeaderText="NomineeName" ReadOnly="True" SortExpression="NomineeName"></asp:BoundField>
                                                <asp:BoundField DataField="RelewNominee" HeaderText="RelewNominee" ReadOnly="True" SortExpression="RelewNominee"></asp:BoundField>
                                                <asp:BoundField DataField="Mritalstatus" HeaderText="Mritalstatus" ReadOnly="True" SortExpression="Mritalstatus"></asp:BoundField>
                                                <asp:BoundField DataField="BGName" HeaderText="BGName" ReadOnly="True" SortExpression="BGName"></asp:BoundField>
                                                <asp:BoundField DataField="NameasAdharCard" HeaderText="NameasAdharCard" ReadOnly="True" SortExpression="NameasAdharCard"></asp:BoundField>
                                                <asp:BoundField DataField="BankName" HeaderText="BankName" ReadOnly="True" SortExpression="BankName"></asp:BoundField>
                                                <asp:BoundField DataField="BankAcNo" HeaderText="BankAcNo" ReadOnly="True" SortExpression="BankAcNo"></asp:BoundField>
                                                <asp:BoundField DataField="IFSCNo" HeaderText="IFSCNo" ReadOnly="True" SortExpression="IFSCNo"></asp:BoundField>
                                                <asp:BoundField DataField="PFNO" HeaderText="PFNO" ReadOnly="True" SortExpression="PFNO"></asp:BoundField>
                                                <asp:BoundField DataField="UANNO" HeaderText="UANNO" ReadOnly="True" SortExpression="UANNO"></asp:BoundField>
                                                <asp:BoundField DataField="ESICNo" HeaderText="ESICNo" ReadOnly="True" SortExpression="ESICNo"></asp:BoundField>

                                                <asp:TemplateField HeaderText="EMPIMG" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <asp:Image ImageUrl='<%# "~/EMPIMG/" + (Eval("EMPIMG").ToString() != "" ? Eval("EMPIMG").ToString() : "") %>' runat="server" Height="100" Width="100" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="EMPDocument1" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <asp:Image ImageUrl='<%# "~/EMPDOC/" + (Eval("EMPDocument1").ToString() != "" ? Eval("EMPDocument1").ToString() : "") %>' runat="server" Height="100" Width="100" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="EMPDocument2" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <asp:Image ImageUrl='<%# "~/EMPDOC/" + (Eval("EMPDocument2").ToString() != "" ? Eval("EMPDocument2").ToString() : "") %>' runat="server" Height="100" Width="100" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="EMPPV" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <asp:Image ImageUrl='<%# "~/EMPDOC/" + (Eval("EMPPV").ToString() != "" ? Eval("EMPPV").ToString() : "") %>' runat="server" Height="100" Width="100" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="EMPPassBook" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <asp:Image ImageUrl='<%# "~/EMPDOC/" + (Eval("EMPPassBook").ToString() != "" ? Eval("EMPPassBook").ToString() : "") %>' runat="server" Height="100" Width="100" />
                                                    </ItemTemplate>
                                                </asp:TemplateField>
                                                <asp:TemplateField HeaderText="PdfDocument" ItemStyle-Width="100">
                                                    <ItemTemplate>
                                                        <a href='<%# "~/EmpPDFDoc/" + (Eval("PdfDocument").ToString() != "" ? Eval("PdfDocument").ToString() : "") %>' runat="server"   ></a>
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



            <asp:HiddenField ID="hidEmpCode" runat="server" />
            <asp:HiddenField ID="hidCEmpCode" runat="server" />
            <asp:HiddenField ID="hidSCCode" runat="server" />
            <asp:HiddenField ID="hidAyCode" runat="server" />

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="btnExport" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
