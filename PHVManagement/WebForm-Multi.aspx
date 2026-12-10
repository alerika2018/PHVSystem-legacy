<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm-Multi.aspx.cs" Inherits="PHVManagement.WebForm_Multi" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

    
   
   
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <link href="Content/Bootstrap.css" rel="stylesheet" />
 <link href="Content/bootstrap-select.css" rel="stylesheet" />
    

        <script src="Scripts/jquery-3.3.1.js"></script>                
        <%--<script src="Scripts/popper.min.js"></script>--%>
         <script src="https://getbootstrap.com/docs/4.1/assets/js/vendor/popper.min.js"></script>
        <script src="Scripts/bootstrap-select.min.js"></script>
<script src="Scripts/bootstrap.min.js"></script>

    <select class="selectpicker" data-live-search="true">
  <option data-tokens="ketchup mustard">Hot Dog, Fries and a Soda</option>
  <option data-tokens="mustard">Burger, Shake and a Smile</option>
  <option data-tokens="frosting">Sugar, Spice and all things nice</option>
</select>


        <select class="selectpicker"  multiple="" data-live-search="true" data-live-search-placeholder="Search" tabindex="-98">
            <optgroup label="Driver Groups">
              <option>BEC</option>
              <option>VMA</option>

            </optgroup>
            <optgroup label="Drivers">
              <option>Stan</option>
              <option>Fanny</option>
              <option>Rudy</option>
              <option>Ahmed</option>
            </optgroup>
           
          </select>

        </div>
    </form>
</body>
</html>
