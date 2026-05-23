<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/SiteAdmin.Master" AutoEventWireup="true" CodeBehind="PUSHmsgMaster.aspx.cs" Inherits="BRRPayrollApplication.PUSHmsgMaster" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
      <style>
        .checkbox {
            display: block;
            margin-top: 10px;
            margin-bottom: 10px;
            label;

        {
            padding-left: 20px;
            margin-bottom: 0;
            font-weight: normal;
            cursor: pointer;
        }

        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>--%>
    <asp:UpdatePanel runat="server" ID="UpdatePanel">
        <ContentTemplate>
                  <section class="content-header">
                <h1>Push Notification   </h1>
                <ol class="breadcrumb">
                    <li><a href="#"><i class="fa fa-dashboard"></i>Home</a></li>
                    <li><a href="#">Pages</a></li>
                    <li class="active">Push Notification</li>
                </ol>
            </section>
                <div class="box box-default">
                <div class="box-header with-border">
                    <h3 class="box-title">Push Notification</h3>
                       <h5>Notification Display on Android Phone </h5>
                    <div class="box-tools pull-right">
                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                    </div>
                </div>
                <!-- /.box-header -->
                    <div class="box-body">
                        <div class="row">
                            
                            <div class="col-md-3">
                                <div class="form-group">
                                       <label class="control-label">Subject</label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtSubject" CssClass="form-control" runat="server" placeholder="Enter Subject Sub Title"></asp:TextBox>
                                            </div>
                                </div>

                                <div class="form-group">
                                        <label class="control-label">Message:</label>
                                            <div class="controls">
                                                <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" Height="200px" TextMode="MultiLine" placeholder="Say Something..."></asp:TextBox>
                                            </div>
                                    </div>

                                <div class="form-group">
                                    <div class="controls">
                                          <asp:Button ID="btnSend" runat="server" CssClass="btn btn-success" Text="Send" OnClick="Button1_Click" />
                                            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-danger" OnClick="btnClear_Click" />
                                        <asp:HiddenField ID="hidGID" runat="server" />
                                        <asp:HiddenField ID="hIDSenderID" runat="server" />
                                        </div>

                                </div>
                            </div>
                             <div class="col-md-9">
                                 <div class="row">
                                     <div class="col-md-10">
                                          <div class="col-md-5">
                                         <div class="form-group">
                                             <label class="control-label">Client Name :</label>
                                             <div class="controls">
                                                <asp:DropDownList ID="ddlClientName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlClientName_SelectedIndexChanged" DataTextField="CenterName" DataValueField="CenterCode" AutoPostBack="true"></asp:DropDownList>
                                             </div>
                                         </div>
                                              </div>
                                              <div class="col-md-5">
                                         <div class="form-group">
                                             <label class="control-label">Department Name :</label>
                                             <div class="controls">
                                                   <asp:DropDownList ID="ddlDeaprtName" runat="server" CssClass="form-control select2" OnSelectedIndexChanged="ddlDeaprtName_SelectedIndexChanged" DataTextField="PYSchoolName" DataValueField="PYSchoolCode" AutoPostBack="true"> </asp:DropDownList>
                                             </div>



                                         </div>
</div>

                                     </div>
                                         <h5 style="float:left;">Total No. of User: &nbsp;<asp:Label ID="lblcount" runat="server"  style="color:red; background-color:white; font-weight:bold;"></asp:Label></h5>
                                 </div>
                      
                                     
                                 <div class="row">
                                     <div class="table-responsive">
                                         <div class="scroll-area" >

                                             <asp:GridView ID="gridPushNotification" runat="server" AutoGenerateColumns="false" CssClass="table table-responsive" DataKeyNames="EmpCode" EmptyDataText="Your Data IS Empty" Width="80%">
                                                 <Columns>
                                                     <asp:TemplateField>
                                                         <HeaderTemplate>
                                                             <asp:HiddenField ID="hfid" Value='<%#Eval("EmpCode") %>' runat="server" />
                                                             <div class="ExtLeftDivGridVied">
                                                                 <asp:CheckBox ID="chkall" runat="server" OnCheckedChanged="chkall_CheckedChanged" TextAlign="Left" AutoPostBack="true" />&nbsp; Select All
                                                             </div>
                                                         </HeaderTemplate>

                                                         <ItemTemplate>
                                                             <div style="text-align: left;">
                                                                 <asp:CheckBox ID="cheitem" runat="server" Text='<%#Eval("EmpName") %>' TextAlign="Right"  />
                                                             </div>
                                                         </ItemTemplate>
                                                     </asp:TemplateField>

                                                     <asp:TemplateField>
                                                         <HeaderTemplate>
                                                             <div class="ExtCenterDivGridVied">
                                                                 Mobile No
                                                             </div>
                                                         </HeaderTemplate>
                                                         <ItemTemplate>
                                                             <div style="text-align: center;">
                                                                 <asp:Label ID="lblMobileno" Height="24px" runat="server" Text='<%#Eval("MObileNo") %>' Width="100px" BorderStyle="None"></asp:Label>
                                                             </div>
                                                         </ItemTemplate>
                                                     </asp:TemplateField>
                                                     
                                                       <asp:TemplateField>
                                                         <HeaderTemplate>
                                                             <div class="ExtCenterDivGridVied">
                                                               Route Name
                                                             </div>
                                                         </HeaderTemplate>
                                                         <ItemTemplate>
                                                             <div style="text-align: center;">
                                                                 <asp:Label ID="lblRootName" Height="24px" runat="server" Text='<%#Eval("RootName") %>' Width="100px" BorderStyle="None"></asp:Label>
                                                             </div>
                                                         </ItemTemplate>
                                                     </asp:TemplateField>

                                                       <asp:TemplateField>
                                                         <HeaderTemplate>
                                                             <div class="ExtCenterDivGridVied">
                                                            Station Name
                                                             </div>
                                                         </HeaderTemplate>
                                                         <ItemTemplate>
                                                             <div style="text-align: center;">
                                                                 <asp:Label ID="lblStation" Height="24px" runat="server" Text='<%#Eval("StationName") %>' Width="100px" BorderStyle="None"></asp:Label>
                                                             </div>
                                                         </ItemTemplate>
                                                     </asp:TemplateField>

                                                       <asp:TemplateField>
                                                         <HeaderTemplate>
                                                             <div class="ExtCenterDivGridVied">
                                                                Shift Name
                                                             </div>
                                                         </HeaderTemplate>
                                                         <ItemTemplate>
                                                             <div style="text-align: center;">
                                                                 <asp:Label ID="lblShiftName" Height="24px" runat="server" Text='<%#Eval("ShiftName") %>' Width="100px" BorderStyle="None"></asp:Label>
                                                             </div>
                                                         </ItemTemplate>
                                                     </asp:TemplateField>

                                                     <asp:TemplateField Visible="false">
                                                         <HeaderTemplate>
                                                         </HeaderTemplate>
                                                         <HeaderStyle HorizontalAlign="Left" />
                                                         <ItemTemplate>
                                                             <asp:CheckBox ID="cheite1" runat="server" />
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
            






         
            <asp:HiddenField ID="HIDSerResponce" runat="server" />
     
        </ContentTemplate>
        <Triggers>
            <asp:AsyncPostBackTrigger ControlID="btnSend" EventName="Click" />
            <asp:AsyncPostBackTrigger ControlID="btnClear" EventName="Click" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
