<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LocationMap.aspx.cs" Inherits="BRRPayrollApplication.LocationMap" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <meta http-equiv="Content-Security-Policy" content="default-src *; script-src 'self' 'unsafe-inline' 'unsafe-eval' *; style-src 'self' 'unsafe-inline' *; img-src * data:'unsafe-inline'">
      <script src = "https://maps.googleapis.com/maps/api/js?language=zh-Hans"></script>
     <script src = "https://maps.googleapis.com/maps/api/js"></script>
    <style type="text/css">
html { height: 100% }
body { height: 100%; margin: 0; padding: 0 }
#map_canvas { height: 100% }
</style>
<script type="text/javascript" src = "https://maps.googleapis.com/maps/api/js?key=AIzaSyDVzPbb02SzCAtPF3Q_6Mkul-HdNBOC3yA&sensor=false">
</script>
<script type="text/javascript">
    function initialize() {
        var markers = JSON.parse('<%=ConvertDataTabletoString() %>');
    var mapOptions = {
        center: new google.maps.LatLng(markers[0].lat, markers[0].lng),
        zoom: 11,
    mapTypeId: google.maps.MapTypeId.HYBRID
       // mapTypeId:google.maps.Animation.Drop
        //  marker:true             
    };
    var infoWindow = new google.maps.InfoWindow();
    var map = new google.maps.Map(document.getElementById("map_canvas"), mapOptions);
    for (i = 0; i < markers.length; i++) {
        var data = markers[i]
        var myLatlng = new google.maps.LatLng(data.lat, data.lng);
        var marker = new google.maps.Marker({
            position: myLatlng,
            map: map,
            title: data.description
        });
        (function(marker, data) {

            // Attaching a click event to the current marker
            google.maps.event.addListener(marker, "click", function(e) {
                infoWindow.setContent(data.description);
                infoWindow.open(map, marker);
            });
        })(marker, data);
    }
}
</script>
</head>
<body onload="initialize()">  
    <form id="form1" runat="server">
 <div id="map_canvas" style="width: 100%; height: 768px"></div>  
        <asp:HiddenField ID="hidDate" runat="server" />
        <asp:HiddenField ID="hidEmpCode" runat="server" />          
          <asp:HiddenField ID="hidMapType" runat="server" />          
    </form>       
</body>
</html>
