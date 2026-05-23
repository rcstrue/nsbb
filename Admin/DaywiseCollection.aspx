<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="DaywiseCollection.aspx.cs" Inherits="BRRPayrollApplication.Admin.DaywiseCollection"  EnableEventValidation="false"%>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <!-- Content Header (Page header) -->
            <section class="content-header">
                <h1>Day wise Station Collection Repots  </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Day wise Station Collection Repots</li>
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
                                    <h3 class="box-title">Day wise Station Collection Repots
                                    </h3>

                                </div>
                                <!-- /.box-header -->
                                <div class="box-body pad">
                                    <div class="form-group col-md-4">
                                        <label>Date :</label>
                                        <asp:TextBox ID="txtDate" runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="txtDate_TextChanged"></asp:TextBox>
                                        <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtDate_CalendarExtender" TargetControlID="txtDate" ID="txtDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                    </div>
                                      <div class="form-group col-md-4">
                                        <label>Shift Name :</label>
                                        <asp:DropDownList ID="ddlShift" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlShift_SelectedIndexChanged" DataTextField="ShiftName" DataValueField="ShiftCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <label>Client Name :</label>
                                        <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <label>Department Name :</label>
                                        <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                        <div class="form-group col-md-4">
                                        <label>Route Name :</label>
                                        <asp:DropDownList ID="ddlRoute" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlRoute_SelectedIndexChanged" DataTextField="RootName" DataValueField="RootCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                    

                                    <div class="form-group col-md-3 ">
                                        <br />
                                        <asp:Button ID="btnShowData" runat="server" Text="Show Collection Details" OnClick="btnShowData_Click" CssClass="btn btn-lg btn-primary" />
                                      
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="row">
                               <div class="col-md-6">
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title"> Station wise Collection Details         </h3>

                                </div>

                                   <div class="box-body pad">
                                          <div class="form-group col-md-6">
                                        <label>Pay Date :</label>
                                        <asp:TextBox ID="txtPayDate" runat="server" CssClass="form-control" OnTextChanged="txtPayDate_TextChanged"></asp:TextBox>
                                              <ajaxToolkit:CalendarExtender runat="server" BehaviorID="txtPayDate_CalendarExtender" TargetControlID="txtPayDate" ID="txtPayDate_CalendarExtender" Format="dd/MM/yyyy"></ajaxToolkit:CalendarExtender>
                                          </div>
                                    <div class="form-group col-md-6">
                                        <label>Station Name : </label>
                                       <asp:DropDownList ID="ddlStationName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlStationName_SelectedIndexChanged" DataTextField="StationName" DataValueField="StationCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>

                                </div>
                                     <div class="box-body pad">
                                  <div class="form-group col-md-12">
                                        <label>Employee Name : </label>
                                       <asp:DropDownList ID="ddlEmployee" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlEmployee_SelectedIndexChanged" DataTextField="EmpName" DataValueField="EmpCode" AutoPostBack="true"></asp:DropDownList>
                                    </div>
                                </div>
                                 <div class="box-body pad">
                                  <div class="form-group col-md-12">
                                      <div class="col-sm-3 text-center" >
                                        <label>2000 </label>
                                          <asp:TextBox ID="txtS2000" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca" ></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >500 </label>
                                          <asp:TextBox ID="txtS500" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >200 </label>
                                          <asp:TextBox ID="txtS200" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >100 </label>
                                          <asp:TextBox ID="txtS100" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >50 </label>
                                          <asp:TextBox ID="txtS50" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >20 </label>
                                          <asp:TextBox ID="txtS20" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >10 </label>
                                          <asp:TextBox ID="txtS10" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >5 </label>
                                          <asp:TextBox ID="txtS5" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >2 </label>
                                          <asp:TextBox ID="txtS2" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >1 </label>
                                          <asp:TextBox ID="txtS1" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >C10 </label>
                                          <asp:TextBox ID="txtC10" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label  c>C5 </label>
                                          <asp:TextBox ID="txtC5" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >C2 </label>
                                          <asp:TextBox ID="txtC2" runat="server" CssClass="form-control text-center" AutoPostBack="True" OnTextChanged="noca"></asp:TextBox>
                                   </div>
                                      <div class="col-sm-3  text-center">
                                        <label >C1 </label>
                                          <asp:TextBox ID="txtC1" runat="server" CssClass="form-control text-center"></asp:TextBox>
                                   </div>
                                         <div class="col-sm-6 text-center">
                                        <label >Total Amount</label>
                                          <asp:TextBox ID="txtTotalAmt" runat="server" CssClass="form-control text-center"></asp:TextBox>
                                   </div>
                                    </div>
                                </div>
                                <div class="box-body pad">
                                  <div class="form-group col-md-6">
                                            <label>ETM1 / POS No.: </label>
                                        <asp:TextBox ID="txtETM1" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                       <div class="form-group col-md-6">
                                              <label>ETM1 / POS Rs.: </label>
                                        <asp:TextBox ID="txtETM1Rs" runat="server" CssClass="form-control"></asp:TextBox>

                                      </div>
                                      </div>

                                  <div class="box-body pad">
                                  <div class="form-group col-md-6">
                                            <label>ETM2 No.: </label>
                                        <asp:TextBox ID="txtETM2" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                       <div class="form-group col-md-6">
                                              <label>ETM2 Rs.: </label>
                                        <asp:TextBox ID="txtETM2Rs" runat="server" CssClass="form-control"></asp:TextBox>

                                      </div>
                                      </div>

                                 <div class="box-body pad">
                                  <div class="form-group col-md-6">
                                            <label>ETM3 No.: </label>
                                        <asp:TextBox ID="txtETM3" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                       <div class="form-group col-md-6">
                                              <label>ETM3 Rs.: </label>
                                        <asp:TextBox ID="txtETM3Rs" runat="server" CssClass="form-control"></asp:TextBox>

                                      </div>
                                      </div>
                                 <div class="box-body pad">
                                  <div class="form-group col-md-6">
                                            <label>ETM4 No.: </label>
                                        <asp:TextBox ID="txtETM4" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                       <div class="form-group col-md-6">
                                              <label>ETM4 Rs.: </label>
                                        <asp:TextBox ID="txtETM4Rs" runat="server" CssClass="form-control"></asp:TextBox>

                                      </div>
                                      </div>
                                     <div class="box-body pad">
                                  <div class="form-group col-md-6">
                                            <label>Top Up: </label>
                                        <asp:TextBox ID="txtTopup" runat="server" CssClass="form-control"></asp:TextBox>
                                      </div>
                                       <div class="form-group col-md-6">
                                              <label>Penalty: </label>
                                        <asp:TextBox ID="txtPenalty" runat="server" CssClass="form-control"></asp:TextBox>

                                      </div>
                                      </div>

                                   <div class="box-body pad">
                                  <div class="form-group col-md-12">
                                       <asp:Button ID="btnSave" runat="server" Text="Save Data " CssClass="btn btn-lg btn-primary" OnClick="btnSave_Click"  />
                                          <asp:Button ID="btnClear" runat="server" Text="Clear Data " CssClass="btn btn-lg btn-danger" OnClick="btnClear_Click"  />

                                      <asp:HiddenField ID="hidPayCode" runat="server" />
                                      <asp:HiddenField ID="HiddenField2" runat="server" />
                                      <asp:HiddenField ID="HiddenField3" runat="server" />
                                      <asp:HiddenField ID="HiddenField4" runat="server" />
                                      <asp:HiddenField ID="HiddenField5" runat="server" />

                                      </div>
                                       </div>



                                   </div>
                                   </div>
                          <div class="col-md-6">
                            <div class="box box-danger">
                                <div class="box-header">
                                    <h3 class="box-title">          </h3>

                                </div>
                                <!-- /.box-header -->
                        
                                <div class="table-responsive">
                                      <%--    <asp:Button ID="btnExport" runat="server" Text="Export (.xls)" OnClick="btnExport_Click" CssClass="btn btn-lg btn-primary" />
                                    <br />--%>
                                    <asp:GridView ID="gridcollection" runat="server" DataKeyNames="PayCode" OnRowDataBound="gridcollection_RowDataBound" OnSelectedIndexChanged="gridcollection_SelectedIndexChanged" CssClass="table table-bordered table-hover" AutoGenerateColumns="False" OnRowDeleting="gridcollection_RowDeleting" DAllowSorting="True">

                                        <Columns>
                                            <asp:CommandField ShowSelectButton="true"  ButtonType="Image"  EditText="" SelectImageUrl="~/Admin/themes/SiteImage/edit.png" ControlStyle-Height="20px" ControlStyle-Width="20px"> </asp:CommandField>
                                            <asp:BoundField DataField="PayCode" HeaderText="PayCode" ReadOnly="True" Visible="false"  SortExpression="PayCode"></asp:BoundField>
                                            <asp:BoundField DataField="PayDate" HeaderText="PayDate" ReadOnly="True" Visible="false"  SortExpression="PayDate"></asp:BoundField>
                                            <asp:BoundField DataField="StationName" HeaderText="StationName" SortExpression="StationName"></asp:BoundField>
                                            <asp:BoundField DataField="EmpCode" HeaderText="EmpCode" Visible="false" SortExpression="EmpCode"></asp:BoundField>
                                            <asp:BoundField DataField="EmpName" HeaderText="EmpName" ReadOnly="True" SortExpression="EmpName"></asp:BoundField>
                                            <asp:BoundField DataField="StationCode" HeaderText="StationCode" Visible="false" SortExpression="StationCode"></asp:BoundField>
                                            <asp:BoundField DataField="SiftCode" HeaderText="SiftCode" Visible="false" SortExpression="SiftCode"></asp:BoundField>
                                            <asp:BoundField DataField="RootCode" HeaderText="RootCode" Visible="false" SortExpression="RootCode"></asp:BoundField>
                                            <asp:BoundField DataField="Mach1" HeaderText="Mach1" SortExpression="Mach1"></asp:BoundField>
                                            <asp:BoundField DataField="Mach1Rs" HeaderText="Mach1Rs" SortExpression="Mach1Rs"></asp:BoundField>
                                            <asp:BoundField DataField="Mach2" HeaderText="Mach2" SortExpression="Mach2"></asp:BoundField>
                                            <asp:BoundField DataField="Mach2Rs" HeaderText="Mach2Rs" SortExpression="Mach2Rs"></asp:BoundField>
                                            <asp:BoundField DataField="Mach3" HeaderText="Mach3" SortExpression="Mach3"></asp:BoundField>
                                            <asp:BoundField DataField="Mach3Rs" HeaderText="Mach3Rs" SortExpression="Mach3Rs"></asp:BoundField>
                                            <asp:BoundField DataField="Mach4" HeaderText="Mach4" SortExpression="Mach4"></asp:BoundField>
                                            <asp:BoundField DataField="Mach4Rs" HeaderText="Mach4Rs" SortExpression="Mach4Rs"></asp:BoundField>
                                            <asp:CommandField ShowDeleteButton="True" ButtonType="Image" DeleteImageUrl="~/Admin/themes/SiteImage/remove.png" ControlStyle-Height="20px" ControlStyle-Width="20px"></asp:CommandField>
                                        </Columns>
                                        
                                    </asp:GridView>


                                </div>
                                </div>
                              </div>
                        

                  
            </div>
            </div>
                </div>

        </ContentTemplate>
        <Triggers>
         <%--   <asp:PostBackTrigger ControlID="btnExport" />--%>
        </Triggers>
    </asp:UpdatePanel>
                   
</asp:Content>
