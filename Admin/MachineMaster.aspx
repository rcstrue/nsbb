<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="MachineMaster.aspx.cs" Inherits="BRRPayrollApplication.Admin.MachineMaster"  EnableEventValidation="false"%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>ETM Machine Master </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">ETM Machine Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">ETM Machine Master</h3>
                  
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                     
                        <div class="col-md-6">
                            <div class="form-group">
                                <label>
                                   Machine ID. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtMachineID" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                 Maker Name :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtMaker" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                  Model :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtModel" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                 Serial No. :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtSerial" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                  GSM Sim Card :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtGSMsim" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                                EQU ID :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtEQU" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <label>
                               TID :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtTID" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                            <div class="form-group">   
                                <div class="controls">
                                    <asp:CheckBox ID="chkETMCharger" runat="server" Text="ETM Charger" Checked="true" />
                                       <asp:CheckBox ID="chkSDCard" runat="server" Text="SD Card" Checked="true"/>
                                       <asp:CheckBox ID="chkETMBag" runat="server" Text="ETM Bag" Checked="true"/>

                                </div>
                            </div>
                            <div class="form-group">
                                <asp:Button ID="btnSave" runat="server" Text="Save" OnClick="btnSave_Click" CssClass="btn btn-md btn-success" />
                                <asp:Button ID="btnClear" runat="server" Text="Clear"  OnClick="btnClear_Click" CssClass="btn btn-md btn-danger" />
                                <asp:HiddenField ID="hidMachineID" runat="server" />
                                <asp:Button ID="btnExport" runat="server" Text="Export (.xls)" OnClick="btnExport_Click" CssClass="btn btn-md btn-primary" />

                            </div>
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">
                                           <asp:GridView ID="GridMaster" runat="server"  AutoGenerateColumns="False" DataKeyNames="MachinID" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting" CssClass="table table-bordered table-hover" PageSize="15" AllowPaging="true" AllowSorting="true" OnPageIndexChanging="GridMaster_PageIndexChanging">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="MachinID" HeaderText="ID" ReadOnly="True" InsertVisible="False" Visible="false" SortExpression="MachinID"></asp:BoundField>
                                                   <asp:BoundField DataField="CompMachineID" HeaderText="Machine ID" ReadOnly="True"  SortExpression="CompMachineID"></asp:BoundField>
                                                <asp:BoundField DataField="Make" HeaderText="Make" ReadOnly="True"  SortExpression="Make" Visible="false" ></asp:BoundField>
                                                <asp:BoundField DataField="Model" HeaderText="Model" ReadOnly="True"  SortExpression="Model" Visible="false" ></asp:BoundField>
                                                <asp:BoundField DataField="SerialNo" HeaderText="Serial No" ReadOnly="True"  SortExpression="SerialNo"></asp:BoundField>
                                               <asp:BoundField DataField="Gsmsimcard" HeaderText="Sim Card" ReadOnly="True"  SortExpression="Gsmsimcard" Visible="false" ></asp:BoundField>
                                                <asp:BoundField DataField="EQUID" HeaderText="EQU ID" ReadOnly="True"  SortExpression="EQUID"></asp:BoundField>
                                                <asp:BoundField DataField="TID" HeaderText="TID" ReadOnly="True"  SortExpression="TID"></asp:BoundField>

                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                        <asp:SqlDataSource runat="server" ID="sdsgrid" ConnectionString="<%$ ConnectionStrings:ConnStr %>" ProviderName="System.Data.SqlClient" SelectCommand=""></asp:SqlDataSource>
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
