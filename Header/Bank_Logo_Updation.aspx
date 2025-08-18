<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Bank_Logo_Updation.aspx.cs" Inherits="Trust_Project.Header.Bank_Logo_Updation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <link rel="stylesheet" href="../Styles/Bank Logo Updation Style.css"/>


    <div id="form1" runat="server">
        <asp:Label ID="Ind_lblMessage" runat="server" CssClass="MessageUser"></asp:Label>

        <div class="row">
            <h3>Banklogo Updation</h3>
            <asp:HiddenField ID="hdnBankID" runat="server"/>
        </div>

        <div class="container form-container">

             <%-- Row 1: Branch NAme, Upoad logo  --%>
            <div class="row">

                <%-- Branch NAme --%>
                <div class="col-md-6 form-group">
                    <label>Bank Name<span class="required">*</span></label>
                    <asp:TextBox ID="txtBankName" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <%-- Bank Logo Upload --%>
                <div class="col-md-6 form-group">
                    <label>Bank Logo<span class="required">*</span></label>
                    <asp:FileUpload ID="fileUploadBankLogo" runat="server" CssClass="form-control-file" onchange="previewImage(this, 'imgBankLogo');" ClientIDMode="Static" />
                    <asp:Image ID="imgBankLogo" runat="server" CssClass="img-fluid" Style="display:none;" ClientIDMode="Static"/>
                </div>

            </div>
        </div>

        <div class="form-group mt-3 d-flex justify-content-center">

            <%-- Save Button --%>
            <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="bttn mx-2" OnClick="btnSave_Click"/>

            <%-- Update Button --%>
            <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="bttn mx-2" OnClick="btnUpdate_Click"/>

            <%-- Clear Button --%>
            <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="bttn mx-2" OnClick="btnClear_Click"/>
        </div>

        <%-- Display Logo Details Table --%>
        <table class="documentTable">

            <%-- Table Header --%>
            <thead>
                <tr>
                    <th style="width: 5%;"></th>
                    <th style="width: 20%;">Branch Name</th>
                    <th style="width: 20%;">Original Address</th>
                </tr>
            </thead>

            <%-- Table Body --%>
            <tbody>

                <%-- Table Fetch Data from DB --%>
                <asp:Repeater ID="rptBanklogoDetails" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td class="text-center">
                                <i class="fas fa-arrow-right selectRow" 
                                   data-bankid='<%# Eval("BankLogoID") == DBNull.Value ? "" : Eval("BankLogoID").ToString() %>'
                                   data-bankname='<%# Eval("BankName") %>'
                                   data-originaladdress='<%# Eval("OriginalName") %>'
                                   data-banklogo='<%# Eval("BankLogo") != DBNull.Value ? Convert.ToBase64String((byte[])Eval("BankLogo")) : "" %>'
                                   style="cursor: pointer; color: blue; font-size: 20px;"></i>
                            </td>
                            <td><%# Eval("BankName") %></td> <!-- Bank Name -->
                            <td><%# Eval("OriginalName") %></td> <!-- Original Name (Address1) -->
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>

    <script>

        document.addEventListener("DOMContentLoaded", function () {
            document.getElementById('<%= btnUpdate.ClientID %>').style.display = "none";

            document.querySelectorAll(".selectRow").forEach(icon => {
                icon.addEventListener("click", function () {
                    // Store BranchID in Hidden Field
                    document.getElementById('<%= hdnBankID.ClientID %>').value = this.getAttribute("data-bankid");
                    document.getElementById('<%= txtBankName.ClientID %>').value = this.getAttribute("data-bankname");

                    // Display Image in #imgBankLogo
                    var imgBankLogo = document.getElementById('<%= imgBankLogo.ClientID %>');
                    var bankLogoData = this.getAttribute("data-banklogo");

                    if (bankLogoData && bankLogoData.trim() !== "") {
                        imgBankLogo.src = "data:image/png;base64," + bankLogoData;
                        imgBankLogo.style.display = "block";
                    } else {
                        imgBankLogo.style.display = "none";
                    }

                    document.getElementById('<%= btnSave.ClientID %>').style.display = "none";
                    document.getElementById('<%= btnUpdate.ClientID %>').style.display = "block";
                });
            });
        });

        document.addEventListener("DOMContentLoaded", function () {
            function previewImage(input, imageId) {
                var file = input.files[0];
                var previewImageElement = document.getElementById(imageId);

                // Reset preview and error message
                previewImageElement.style.display = "none";
                previewImageElement.src = "";

                if (!file) return;

                var fileExt = file.name.split('.').pop().toLowerCase();

                // Validate file type
                if (fileExt !== "jpg" && fileExt !== "jpeg" && fileExt !== "png") {
                    errorLabel.innerText = "Only JPG, JPEG, and PNG files are allowed.";
                    errorLabel.style.color = "red";
                    input.value = "";
                    return;
                }


                // Read and preview image
                var reader = new FileReader();
                reader.onload = function (e) {
                    previewImageElement.src = e.target.result;
                    previewImageElement.style.display = "block";
                };
                reader.readAsDataURL(file);
            }

            // Make the function globally available
            window.previewImage = previewImage;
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

</asp:Content>
