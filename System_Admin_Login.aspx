<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="System_Admin_Login.aspx.cs" Inherits="Trust_Project.System_Admin_Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link rel="stylesheet" href="Styles/System Admin Login Style.css" />
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <title>System Admin Login</title>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <asp:Label ID="Ind_lblMessage" runat="server" CssClass="MessageUser"></asp:Label>
    
            <div class="login-container">
                <h2 class="form-header">System Admin Login</h2>
    
                <!-- Username Input -->
                <div class="mb-3">
                    <asp:Label runat="server"></asp:Label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox-control" placeholder="Username"></asp:TextBox>
                </div>
    
                <!-- Password Input -->
                <div class="mb-3">
                    <asp:Label runat="server"></asp:Label>
                    <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                </div>
    
                <!-- Login Button -->
                <asp:Button ID="btnLogin" runat="server" CssClass="bttn" Text="Login" OnClick="btnLogin_Click" />
    
                <br /><br />
            </div>
        </div>
    </form>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            document.getElementById('<%= btnLogin.ClientID %>').addEventListener("click", function (event) {
                var username = document.getElementById('<%= txtUsername.ClientID %>').value.trim();
                var password = document.getElementById('<%= txtPassword.ClientID %>').value.trim();

                if (username === "" || password === "") {
                    alert("Username and Password cannot be empty!");
                    event.preventDefault(); // Prevent form submission
                }
            });
        });

        window.onload = function () {
            setTimeout(function () {
                var Ind_lblMessage = document.getElementById('<%= Ind_lblMessage.ClientID %>');
                if (Ind_lblMessage) {
                    Ind_lblMessage.innerHTML = '';
                    Ind_lblMessage.style.backgroundColor = 'transparent';
                    Ind_lblMessage.style.border = 'none';
                    Ind_lblMessage.style.visibility = 'hidden';
                }
            }, 3000);
        };
    </script>
</body>
</html>
