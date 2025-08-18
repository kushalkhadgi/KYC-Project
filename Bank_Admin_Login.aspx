<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bank_Admin_Login.aspx.cs" Inherits="Trust_Project.Bank_Admin_Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
    <head runat="server">
        <title>Bank Admin Login</title>
        <link rel="stylesheet" href="Styles/Bank Admin Login Style.css"/>
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    </head>
    <body>
        <form id="form1" runat="server">
            <div class="container">
                <asp:ScriptManager runat="server" />
                <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                    <ContentTemplate>
                        <asp:Label ID="Ind_lblMessage" runat="server" CssClass="MessageUser"></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
    
                <div class="login-container">
                    <h2 class="form-header">Bank Admin Login</h2>
    
                    <!-- Username Input -->
                    <div class="mb-3">
                        <asp:Label runat="server"></asp:Label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="textbox-control" placeholder="Username"></asp:TextBox>
                    </div>
    
                    <!-- Password Input -->
                    <div class="mb-3" id="passwordContainer">
                        <asp:Label runat="server"></asp:Label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="textbox-control" TextMode="Password" placeholder="Password"></asp:TextBox>
                    </div>
    
                    <!-- OTP Input -->
                    <div class="mb-3" id="otpContainer" style="display: none;">
                        <asp:Label runat="server"></asp:Label>
                        <asp:TextBox ID="txtOTP" runat="server" CssClass="textbox-control" placeholder="OTP"></asp:TextBox>
                    </div>
    
                    <!-- Set Password Input -->
                    <div class="mb-3" id="setPasswordContainer" style="display: none;">
                        <asp:Label runat="server"></asp:Label>
                        <asp:TextBox ID="txtSetPassword" runat="server" CssClass="textbox-control" TextMode="Password" placeholder="Set Password"></asp:TextBox>
                    </div>
    
                    <!-- Conform Password Input -->
                    <div class="mb-3" id="verifyPasswordContainer" style="display: none;">
                        <asp:Label runat="server"></asp:Label>
                        <asp:TextBox ID="txtVerifyPassword" runat="server" CssClass="textbox-control" TextMode="Password" placeholder="Conform Password"></asp:TextBox>
                    </div>
    
                    <!-- Login Button -->
                    <asp:Button ID="btnLogin" runat="server" CssClass="bttn" Text="Login" OnClick="btnLogin_Click"/>
                    
                    <asp:UpdatePanel ID="UpdatePanel2" runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                            <asp:LinkButton ID="btnOTP" runat="server" CssClass="bttn" OnClick="btnOTP_Click">Send OTP</asp:LinkButton>
                        </ContentTemplate>
                    </asp:UpdatePanel>

    
                    <!-- Verify Password Button -->
                    <asp:Button ID="btnSetPassword" runat="server" CssClass="bttn" Text="Set Password" OnClick="btnSetPassword_Click"/>
    
                    <!-- Options at Bottom Left & Right -->
                    <div class="login-options">
                        <a href="#" id="registerUser" class="left-option">First Time Login?</a>
                        <a href="#" id="forgotPassword" class="right-option">Forget Password?</a>
                        <a href="#" id="backOption" class="back-option">Back</a>
                    </div>
    
                    <br /><br />
                </div>
            </div>
        </form>
    
        <script>
            $(document).ready(function () {

                //Hide Textboxes and Buttons Initially
                $("#otpContainer, #setPasswordContainer, #verifyPasswordContainer, #btnOTP, #btnSetPassword, #backOption").hide();

                // Forgot Password Click
                $("#forgotPassword").click(function () {
                    $("#passwordContainer, #btnLogin").hide();
                    $("#btnOTP, #backOption").show();
                    $("#registerUser, #forgotPassword").hide();
                });

                // Register Click (First time User)
                $("#registerUser").click(function () {
                    $("#passwordContainer, #btnLogin").hide();
                    $("#btnOTP, #backOption").show();
                    $("#registerUser, #forgotPassword").hide();
                });

                // Back Click
                $("#backOption").click(function () {
                    $("#passwordContainer, #btnLogin, #registerUser, #forgotPassword").show();
                    $("#otpContainer, #setPasswordContainer, #verifyPasswordContainer, #btnOTP, #btnSetPassword, #backOption").hide();
                });
            });

            //Alert for Empty UserName and Password
            document.addEventListener("DOMContentLoaded", function () {
                document.getElementById('<%= btnLogin.ClientID %>').addEventListener("click", function (event) {
                    var username = document.getElementById('<%= txtUsername.ClientID %>').value.trim();
                    var password = document.getElementById('<%= txtPassword.ClientID %>').value.trim();

                    if (username === "" || password === "") {
                        alert("Username and Password cannot be empty!");
                        event.preventDefault(); // Prevent form submission
                    }
                });

                document.getElementById('<%= btnOTP.ClientID %>').addEventListener("click", function (event) {
                    var username = document.getElementById('<%= txtUsername.ClientID %>').value.trim();
    
                    if (username === "") {
                        alert("Please Enter UserNAme.");
                        event.preventDefault(); // Prevent form submission
                        return;
                    }
                    else {
                        $("#otpContainer, #setPasswordContainer, #verifyPasswordContainer, #btnSetPassword").show();
                        $("#btnOTP").hide();
                    }
                });

                // Re-hide OTP button after every partial postback i.e. after script manager get updated
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    $("#btnOTP").hide(); 
                });
    
                document.getElementById('<%= btnSetPassword.ClientID %>').addEventListener("click", function (event) {
                    var username = document.getElementById('<%= txtUsername.ClientID %>').value.trim();
                    var OTP = document.getElementById('<%= txtOTP.ClientID %>').value.trim();
                    var newpassword = document.getElementById('<%= txtSetPassword.ClientID %>').value.trim();
                    var conformpassword = document.getElementById('<%= txtVerifyPassword.ClientID %>').value.trim();

                    if (username === "" || OTP === "" || newpassword === "" || conformpassword === "") {
                        alert("Please Enter All the required fields.");
                        event.preventDefault();
                        return;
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
