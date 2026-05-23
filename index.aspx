<%@ Page Title="" Language="C#" MasterPageFile="~/SiteClient.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="BRRPayrollApplication.index" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    	<section id="featured" class="bg">
			<!-- start slider -->
			<!-- start slider -->
			<div class="container">
				<div class="row">
					<div class="col-lg-12">
						<!-- Slider -->
						<div id="main-slider" class="main-slider flexslider">
							<ul class="slides">
							
							<%=HBanner%>
							
							</ul>
						</div>
						<!-- end slider -->
					</div>
				</div>
			</div>
		</section>
<section class="callaction">
			<div class="container">
				<div class="row">
					<div class="col-lg-12">
						<div class="cta-text">
						
							<p> 	<%=HBtext%></p>
						</div>
					</div>
					
				</div>
			</div>
		</section>

	
</asp:Content>
