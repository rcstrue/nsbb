<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="PenaltyReson.aspx.cs" Inherits="BRRPayrollApplication.Admin.PenaltyReson" EnableEventValidation="false"%>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Penalty Reson Master</h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Penalty Reson Master</li>
                </ol>
            </section>
            <!-- SELECT2 EXAMPLE -->
            <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Penalty Reson Master</h3>
                   
                </div>
                <!-- /.box-header -->
                <div class="box-body">
                    <div class="row">
                        
                        <div class="col-md-6">
                               <div class="form-group">
                                <label>
                                  Client Name :</label>
                                <div class="controls">
                                    <asp:DropDownList ID="ddlPenaltyType" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlPenaltyType_SelectedIndexChanged1" DataTextField="PenaltyType" DataValueField="PenaltyTypeCode" AutoPostBack="true"></asp:DropDownList>
                                </div>
                            </div>
            

                             <div class="form-group">
                                <label>Penalty Reson :</label>
                                <div class="controls">
                                    <asp:TextBox ID="txtPenaltyReson" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                          
                            <div class="form-group">
                               
                                <div class="controls">
                                   <asp:Button ID="btnSave" runat="server" Text="Save"  OnClick="btnSave_Click" CssClass="btn btn-lg btn-success"/>
                                        <asp:Button ID="btnClear" runat="server" Text="Clear"  OnClick="btnClear_Click" CssClass="btn btn-lg btn-danger"/>
                                    <asp:HiddenField ID="hidPenaltyResonCode" runat="server" />
                                </div>
                            </div>
                         
                         
                       
                        </div>
                        <!-- /.col -->
                        <div class="col-md-6">
                            <div class="table-responsive">
                                <div class="scroll-area">                                 
                                             <asp:GridView ID="GridMaster" runat="server"  AutoGenerateColumns="False" DataKeyNames="PResonCode" OnSelectedIndexChanged="GridMaster_SelectedIndexChanged" OnRowDeleting="GridMaster_RowDeleting" CssClass="table table-bordered table-hover">
                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                            <Columns>
                                                      <asp:CommandField ShowSelectButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" SelectImageUrl="~/Admin/themes/SiteImage/edit.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                                <asp:BoundField DataField="PResonCode" HeaderText="ID" ReadOnly="True" InsertVisible="False" SortExpression="PResonCode"></asp:BoundField>
                                                <asp:BoundField DataField="PReson" HeaderText="PReson" SortExpression="PReson"></asp:BoundField>
                                                 
                                                 <asp:CommandField ShowDeleteButton="true" ButtonType="Image" HeaderText="" ControlStyle-Height="20px" ControlStyle-Width="20px" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png">
                                                <ControlStyle Height="20px" Width="20px" />
                                            </asp:CommandField>
                                            </Columns>
                                        </asp:GridView>

                                    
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
        
        </Triggers>
    </asp:UpdatePanel>

</asp:Content>
