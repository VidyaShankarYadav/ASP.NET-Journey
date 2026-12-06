<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Calculator3.aspx.cs" Inherits="FirstProject.Calculator3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 35%;
        }
        .auto-style2 {
            width: 633px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
       
        <table align="center">
            <tr align="center">
                
                <td class="auto-style2">Enter The First Number:</td>
                <td>
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr align="center">
                <td class="auto-style2">Enter The Second Number:</td>
                <td>
                    <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr align="center">
                <td class="auto-style2">Result</td>
                <td>
                    <asp:TextBox ID="TextBox3" runat="server" Width="192px"></asp:TextBox>
                </td>
            </tr>
            <tr align="center">
                <td colspan="2" align="center" class="auto-style3" >
                    <asp:Button ID="btnAdd" runat="server" Text="Add" CommandName="+" OnCommand="Buttons_Command" />
                    <asp:Button ID="btnSub" runat="server" Text="Substract" CommandName="-" OnCommand="Buttons_Command"/>
                    <asp:Button ID="btnMul" runat="server" Text="Multiply" CommandName="*" OnCommand="Buttons_Command"/>
                    <asp:Button ID="btnDiv" runat="server" Text="Divide" CommandName="/" OnCommand="Buttons_Command"/>
                    <asp:Button ID="btnReset" runat="server" Text="Reset" />
                </td>
            </tr>
        </table>
       
    </form>
</body>
</html>
