<%@ Page Title="" Language="C#" MasterPageFile="~/SiteClient.Master" AutoEventWireup="true" CodeBehind="Contactus.aspx.cs" Inherits="BRRPayrollApplication.Contactus" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
	
    <section id="content">
	
      <div class="map">     
          <iframe width="100%" height="380" frameborder="0" style="border:0" src="https://www.google.com/maps/embed/v1/place?q=21.1876953,72.8133806&amp;key=AIzaSyDVzPbb02SzCAtPF3Q_6Mkul-HdNBOC3yA"></iframe>
      </div>
      <div class="container">
        <div class="row">
          <div class="col-md-8 col-md-offset-2">
            <h2>Contact us <small>get in touch with us by filling form below</small></h2>
            <hr class="colorgraph">
            <div id="sendmessage">Your message has been sent. Thank you!</div>
            <div id="errormessage"></div>
         
              <div class="form-group">                  
                  <asp:TextBox ID="txtName" runat="server"  class="form-control"  placeholder="Your Name" data-rule="minlen:4"
                  data-msg="Please enter at least 4 chars"></asp:TextBox>        
                <div class="validation"></div>
              </div>
                  <div class="form-group">
                  <asp:TextBox ID="txtMobileNo" runat="server" class="form-control" name="moblie"  placeholder="Your Mobile No" data-rule="mobile"
                  data-msg="Please enter a valid mobile"></asp:TextBox>
              
                <div class="validation"></div>
              </div>
              <div class="form-group">
                  <asp:TextBox ID="txteMail" runat="server" class="form-control" name="email"  placeholder="Your Email" data-rule="email"
                  data-msg="Please enter a valid email"></asp:TextBox>
              
                <div class="validation"></div>
              </div>
            
              <div class="form-group">
                  <asp:TextBox ID="txtMessage" runat="server" class="form-control" name="message" rows="5" data-rule="required" data-msg="Please write something for us"
                  placeholder="Message" TextMode="MultiLine"></asp:TextBox>
              
                <div class="validation"></div>
              </div>

              <div class="text-center">
              

                  <asp:Button ID="btnSave" runat="server" class="btn btn-theme btn-block btn-md" Text="Send Message"  OnClick="btnSave_Click"/>
              </div>
           
            <hr class="colorgraph">

          </div>
        </div>
      </div>
    </section>
    
	
	 <!-- javascript
    ================================================== -->
  <!-- Placed at the end of the document so the pages load faster -->
  <script src="CThemes/js/jquery.min.js"></script>
  <script src="CThemes/js/modernizr.custom.js"></script>
  <script src="CThemes/js/jquery.easing.1.3.js"></script>
  <script src="CThemes/js/bootstrap.min.js"></script>
  <script src="CThemes/js/jquery.appear.js"></script>
  <script src="CThemes/js/stellar.js"></script>
  <script src="CThemes/js/classie.js"></script>
  <script src="CThemes/js/uisearch.js"></script>
  <script src="CThemes/js/jquery.cubeportfolio.min.js"></script>
  <script src="CThemes/js/google-code-prettify/prettify.js"></script>
  <script src="CThemes/js/animate.js"></script>
  <script src="CThemes/js/custom.js"></script>

  <script src="CThemes/contactform/contactform.js"></script>
</asp:Content>
