<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="LocationTrack.aspx.cs" Inherits="BRRPayrollApplication.Admin.LocationTrack" EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Employee Location Tracking   </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Employee Location Tracking</li>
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
                                    <h3 class="box-title">Employee Location Tracking
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="form-group col-md-3">
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <label>Date :</label>
                                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control"></asp:TextBox>
                                        <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtDate_CalendarExtender" TargetControlID="txtDate" ID="txtDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                    </div>
                                    <div class="form-group col-md-3">
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Data"  CssClass="btn btn-lg btn-info" />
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
                                      <asp:GridView ID="gridEmpData" runat="server" AutoGenerateColumns="False" DataKeyNames="EmpCode" DataSourceID="sdsEmpGrid" CssClass="table table-bordered table-hover">
                                          

                                          <PagerStyle HorizontalAlign="Center" CssClass="GridPager" />
                                          <Columns>
                                              <asp:BoundField DataField="EmpCode" HeaderText="Emp.ID." ReadOnly="True" SortExpression="EmpCode"></asp:BoundField>
                                              <asp:BoundField DataField="EmpName" HeaderText="Employee Name" ReadOnly="True" SortExpression="EmpName"></asp:BoundField>
                                              <asp:TemplateField>
                                                  <ItemTemplate>
                                                    <a href='LocationMap.aspx?EDate=<%#txtDate.Text %>&EmpCode=<%#Eval("EmpCode") %>&MapType=History'  target="_blank">History Location Show in Map</a>

                                                  </ItemTemplate>
                                              </asp:TemplateField>
                                                        
                                         <asp:TemplateField>
                                                  <ItemTemplate>
                                                    <a href='LocationMap.aspx?EDate=<%#txtDate.Text %>&EmpCode=<%#Eval("EmpCode") %>&MapType=Current'  target="_blank">Current Location Show in Map</a>

                                                  </ItemTemplate>
                                              </asp:TemplateField>
                                          </Columns>                                         
                                      </asp:GridView>



                                      <asp:SqlDataSource runat="server" ID="sdsEmpGrid" ConnectionString='<%$ ConnectionStrings:ConnStr%>' SelectCommand="SELECT EmpCode, EFirstName + ' ' + EMiddleName + ' ' + ELastName AS EmpName FROM Mast_Employee WHERE (SchoolCode = @SchoolCode ) AND (CenterCode = @CenterCode)">
                                          <SelectParameters>
                                              <asp:ControlParameter ControlID="ddlDeaprtName" PropertyName="SelectedValue" DefaultValue="0" Name="SchoolCode"></asp:ControlParameter>
                                              <asp:ControlParameter ControlID="ddlClientName" PropertyName="SelectedValue" DefaultValue="0" Name="CenterCode"></asp:ControlParameter>
                                          </SelectParameters>
                                      </asp:SqlDataSource>
                                  </div>

                                      </div>
                            </div>
                        </div>
                    </div>
                    

                    </div>
                </div>
            





            </ContentTemplate>
           </asp:UpdatePanel>

</asp:Content>
