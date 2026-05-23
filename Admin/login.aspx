<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="BRRPayrollApplication.login" %>



<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

  <title>Log in</title>
  <!-- Tell the browser to be responsive to screen width -->
  <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
  <!-- Bootstrap 3.3.7 -->
  <link rel="stylesheet" href="themes/bower_components/bootstrap/dist/css/bootstrap.min.css">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="themes/bower_components/font-awesome/css/font-awesome.min.css">
  <!-- Ionicons -->
  <link rel="stylesheet" href="themes/bower_components/Ionicons/css/ionicons.min.css">
  <!-- Theme style -->
  <link rel="stylesheet" href="themes/dist/css/AdminLTE.min.css">
  <!-- iCheck -->
  <link rel="stylesheet" href="themes/plugins/iCheck/square/blue.css">

  <!-- Google Font -->
  <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Source+Sans+Pro:300,400,600,700,300italic,400italic,600italic">

    <style type="text/css">
     body{

 background: rgb(104,104,190);
background: linear-gradient(135deg, rgba(104,104,190,1) 24%, rgba(240,240,240,1) 41%, rgba(104,104,190,1) 56%, rgba(226,226,235,1) 83%);
}
    </style>
</head>
<body >
    <form id="form1" runat="server">
   <div class="login-box">
  <div class="login-logo">
           <a href="">
      <img src="themes/SiteImage/logo.png"  height=150px width=350px/></a>
    <%--<a href="">
         <img src="themes/SiteImage/logo-sub.png" /> 
      </a>--%>
     
  </div>
  <!-- /.login-logo -->
  <div class="login-box-body">
    <p class="login-box-msg">Sign in to start your session</p>

      <div class="form-group has-feedback">   
           <asp:TextBox ID="txtUserName" runat="server" placeholder="Enter User Name" CssClass="form-control"></asp:TextBox>
        <span class="glyphicon glyphicon-envelope form-control-feedback"></span>
      </div>
      <div class="form-group has-feedback">
      <asp:TextBox ID="txtPassword" runat="server" placeholder="Enter Password" CssClass="form-control" TextMode="Password"></asp:TextBox>
        <span class="glyphicon glyphicon-lock form-control-feedback"></span>
      </div>
      <div class="row">
        <div class="col-xs-8">
          <div class="checkbox icheck">
            <label>
          <asp:CheckBox ID="chkRemember" runat="server" CssClass="checkbox" Text="Remember Me "/>             
            </label>
          </div>
        </div>
        <!-- /.col -->
        <div class="col-xs-4">      
            <asp:Button ID="btnSubmit" runat="server" CssClass="btn btn-primary btn-block btn-flat" Text="Sign In" OnClick="btnSubmit_Click" />
        </div>
           <div class="col-xs-12">
              <asp:Label ID="lblerrorlog" runat="server" Text=""></asp:Label>
               </div>
        <!-- /.col -->
      </div>
  

  </div>
  <!-- /.login-box-body -->
</div>
<!-- /.login-box -->

<!-- jQuery 3 -->
<script src="../../bower_components/jquery/dist/jquery.min.js"></script>
<!-- Bootstrap 3.3.7 -->
<script src="../../bower_components/bootstrap/dist/js/bootstrap.min.js"></script>
<!-- iCheck -->
<script src="../../plugins/iCheck/icheck.min.js"></script>
<script>
  $(function () {
    $('input').iCheck({
      checkboxClass: 'icheckbox_square-blue',
      radioClass: 'iradio_square-blue',
      increaseArea: '20%' /* optional */
    });
  });
</script>
    </form>
</body>
</html>
