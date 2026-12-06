<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DBExample.aspx.cs" Inherits="FirstProject.DBExample" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        #form1 {
            height: 94px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Button ID="Button1" runat="server" Text="Connect with sql server using odbc driver" OnClick="Button1_Click" BackColor="#FF33CC" Height="70px" />
        <asp:Button ID="Button2" runat="server" Text="Connect with sql server using oledb provider" OnClick="Button2_Click" BackColor="#FF33CC" Height="69px" />
        <asp:Button ID="Button3" runat="server" Text="Connect with sql server using framework provider" OnClick="Button3_Click" BackColor="#FF33CC" Height="68px" Width="454px" />
        <asp:Button ID="Button4" runat="server" Text="Connect with msexcel using odbc driver" OnClick="Button4_Click" BorderColor="#FF33CC" Height="67px" Width="399px" />
        <asp:Button ID="Button5" runat="server" Text="Connect with msexcel using oledb provider" OnClick="Button5_Click" Height="75px" />
        <asp:Button ID="Button6" runat="server" Text="Connect with oracle using odbc driver" OnClick="Button6_Click" Height="76px" />
        <asp:Button ID="Button7" runat="server" Text="Connect with oracle using oledb provider" OnClick="Button7_Click" Height="75px" />
        <asp:Button ID="Button8" runat="server" Text="Connect with oracle using framework provider" OnClick="Button8_Click" Height="70px" />
    </form>
</body>
</html>
