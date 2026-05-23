<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="UserRights.aspx.cs" Inherits="BRRPayrollApplication.Admin.UserRights" EnableEventValidation="false"  %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
    <section class="content-header">
        <h1>User Rights </h1>
        <br />
        <ol class="breadcrumb">
            <li><a href="#"><i class="fa fa-pagelines"></i>Home</a></li>
            <li class="active">User Rights</li>
        </ol>
    </section>
    <section class="content">
        <div class="row">
            <div class="col-md-6">
                <div class="box box-info">
                    <div class="box-header with-border">
                        <!--  <h3 class="box-title">Main Course Master</h3>-->
                    </div>
                    <!-- /.box-header -->
                    <div class="box-body">
                        <div role="form">
                            <div class="form-group">
                                <label>UserType :</label>
                                <asp:DropDownList ID="ddluserType" runat="server" CssClass="form-control select2-dropdown"
                                    AutoPostBack="true" DataSourceID="sdsuserType" DataTextField="Designation"
                                    DataValueField="DesigCode" OnSelectedIndexChanged="ddluserType_SelectedIndexChanged" >
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="sdsuserType" runat="server" ConnectionString="<%$ ConnectionStrings:ConnStr %>" SelectCommand="SELECT DesigCode, Designation FROM Payroll_Designation  where DesigCode<7"></asp:SqlDataSource>
                            </div>
                            <div class="form-group">
                                <asp:Button ID="btnupdate" runat="server" Text="Update All" OnClick="btnupdate_Click" CssClass="btn-lg btn-primary" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="box box-info">
                    <div class="box-header with-border">
                        <!--  <h3 class="box-title">Main Cource Master</h3>-->
                    </div>
                    <!-- /.box-header -->
                    <div class="box-body">

                        <div class="table-responsive">
                            <asp:GridView ID="gridUserRights" runat="server" AutoGenerateColumns="False" DataSourceID="sdsgridUserrights" DataKeyNames="UserGroupCode" GridLines="None" CssClass="table table-bordered table-hover">

                                <Columns>
                                    <asp:TemplateField>
                                        <HeaderTemplate>ID</HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="lblUserGroupCode" runat="server" Text='<%#Eval("UserGroupCode") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <HeaderTemplate>FormName</HeaderTemplate>
                                        <ItemTemplate><%#Eval("FormName") %></ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField>
                                        <HeaderTemplate>
                                            <asp:CheckBox ID="chkboxSelectAll" runat="server" OnCheckedChanged="chkboxSelectAll_CheckedChanged" AutoPostBack="true" Checked="true" />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <asp:CheckBox ID="cheAccesible1" runat="server" Checked='<%#Eval("Accesible") %>' />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>

                            </asp:GridView>

                            <asp:SqlDataSource ID="sdsgridUserrights" runat="server" ConnectionString="<%$ ConnectionStrings:ConnStr %>"  SelectCommand="">
                                <SelectParameters>
                                    <asp:ControlParameter ControlID="ddluserType" DefaultValue="0"
                                        Name="usertypeCode" PropertyName="SelectedValue" />
                                </SelectParameters>
                            </asp:SqlDataSource>

                        </div>

                    </div>

                </div>




            </div>
  </div>
    </section>
            </ContentTemplate>
        <Triggers>

        </Triggers>
            </asp:UpdatePanel>
</asp:Content>
