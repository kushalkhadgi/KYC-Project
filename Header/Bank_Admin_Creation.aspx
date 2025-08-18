<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Bank_Admin_Creation.aspx.cs" Inherits="Trust_Project.Header.Bank_Admin_Creation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


    <link rel="stylesheet" href="../Styles/Bank Admin Creation Style.css"/>

    
    <asp:Label ID="Ind_lblMessage" runat="server" CssClass="MessageUser"></asp:Label>
    <div style="max-width: 40%; margin: auto; padding: 20px; border: 1px solid #ddd; border-radius: 10px;  background: #f9f9f9;" class="display-box">
        
        <div class="form-header">Bank Admin Creation</div>

            <%-- Client List Dropdown and Textbox --%>
            <div class="form-group">
                <label for="ddlClientList">Client List<span class="required">*</span> :</label>
                <div class="input-group">
                    <asp:DropDownList ID="ddlClientList" runat="server" CssClass="form-control"></asp:DropDownList>
                    <asp:Button ID="btnSelectClient" runat="server" Text="Show User" CssClass="bttn" />
                </div>
            </div>
    
            <%-- Email ID Textbox --%>
            <div class="form-group">
                <label for="txtEmail">Email Id<span class="required">*</span> :</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter Email Id"></asp:TextBox>
            </div>
    
            <%-- USerNAme Textbox --%>
            <div class="form-group">
                <label for="txtUsername">User Name<span class="required">*</span> :</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Enter User Name"></asp:TextBox>
            </div>
    
            <%-- Button SAve, Clear --%>
            <div class="form-buttons">
                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="bttn" OnClick="btnSubmit_Click"/>
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="bttn" OnClick="btnClear_Click"/>
            </div>
    </div>
    
    <script type="text/javascript">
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

</asp:Content>
