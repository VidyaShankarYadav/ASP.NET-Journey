<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CSDB_INSERT_EMP.aspx.cs" Inherits="FirstProject.CSDB_INSERT_EMP" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
        }
    </style>

    <!-- Custom styling -->
    <style type="text/css">
        body {
            margin: 0;
            padding: 40px 16px;
            background: linear-gradient(135deg, #e8eefc, #f6f8ff);
            font-family: "Segoe UI", Tahoma, Arial, sans-serif;
            color: #2b3445;
        }

        #form1 {
            max-width: 460px;
            margin: 0 auto;
            padding: 28px 32px 32px;
            background: #ffffff;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(30, 50, 100, 0.15);
        }

        #form1 h1 {
            margin: 0 0 8px;
            font-size: 26px;
            font-weight: 600;
            color: #1f3a8a;
            border-bottom: 3px solid #3b6ef5;
            display: inline-block;
            padding-bottom: 6px;
        }

        #form1 table {
            border-collapse: separate;
            border-spacing: 0 12px;
        }

        #form1 td {
            text-align: left;
            font-size: 15px;
        }

        #form1 td:first-child:not([colspan]) {
            width: 35%;
            font-weight: 600;
            color: #44506b;
        }

        #form1 td[colspan="2"] {
            text-align: center;
        }

        /* Textboxes */
        #form1 input[type="text"] {
            width: 100%;
            box-sizing: border-box;
            padding: 9px 12px;
            font-size: 14px;
            border: 1px solid #c5cde0;
            border-radius: 8px;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }

        #form1 input[type="text"]:focus {
            border-color: #3b6ef5;
            box-shadow: 0 0 0 3px rgba(59, 110, 245, 0.2);
        }

        #form1 input[type="text"][readonly] {
            background: #eef1f7;
            color: #6b7690;
            cursor: not-allowed;
        }

        /* Checkbox */
        #form1 input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #3b6ef5;
            cursor: pointer;
        }

        /* Buttons */
        #form1 input[type="submit"] {
            min-width: 90px;
            margin: 4px 3px;
            padding: 9px 18px;
            font-size: 14px;
            font-weight: 600;
            color: #ffffff;
            background: #3b6ef5;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s, box-shadow 0.2s;
        }

        #form1 input[type="submit"]:hover {
            background: #2754d6;
            box-shadow: 0 4px 10px rgba(59, 110, 245, 0.35);
        }

        #form1 input[type="submit"]:active {
            transform: translateY(1px);
        }

        #form1 input[type="submit"][disabled] {
            background: #b9c2d6;
            cursor: not-allowed;
            box-shadow: none;
        }

        /* Delete button (5th submit in the form) */
        #form1 input[id$="Button5"] {
            background: #e5484d;
        }
        #form1 input[id$="Button5"]:hover {
            background: #c53036;
            box-shadow: 0 4px 10px rgba(229, 72, 77, 0.35);
        }

        /* Close button */
        #form1 input[id$="Button6"] {
            background: #6b7690;
        }
        #form1 input[id$="Button6"]:hover {
            background: #525d75;
            box-shadow: 0 4px 10px rgba(107, 118, 144, 0.35);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" align="center">
        <h1>Employee Detail</h1>
        <br />
        <table class="auto-style1">
            <tr>
                <td>Eno</td>
                <td>
                    <asp:TextBox ID="txtEno" runat="server" ReadOnly="True"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Ename</td>
                <td>
                    <asp:TextBox ID="txtEname" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Job</td>
                <td>
                    <asp:TextBox ID="txtJob" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Salary</td>
                <td>
                    <asp:TextBox ID="txtSalary" runat="server"></asp:TextBox>
                </td>
            </tr>
            <tr>
                <td>Status</td>
                <td>
                    <asp:CheckBox ID="ChkStatus" runat="server" />
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:Button ID="btnNext" runat="server" Text="Next" OnClick="btnNext_Click" />
                    <asp:Button ID="btnNew" runat="server" Text="New" OnClick="btnNew_Click" />
                    <asp:Button ID="btnInsert" runat="server" Enabled="False" Text="Insert" OnClick="btnInsert_Click" />
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <asp:Button ID="btnUpdate" runat="server" Text="Update" />
                    <asp:Button ID="btnDelete" runat="server" Text="Delete" />
                    <asp:Button ID="btnClose" runat="server" Text="Close" />
                </td>
            </tr>
        </table>


    </form>
</body>
</html>