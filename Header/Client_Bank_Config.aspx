<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Client_Bank_Config.aspx.cs" Inherits="Trust_Project.Header.Client_Bank_Config" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link rel="stylesheet" href="../Styles/Client Bank Config Style.css"/>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />


    
    <div id="form1" runat="server">

        <asp:Label ID="Ind_lblMessage" runat="server" CssClass="MessageUser"></asp:Label>
        <div class="container form-container">

            <%-- Row 1: Client NAme, Client Address, Valid From & Valid To --%>
            <div class="row">

                <%-- Client Name --%>
                <div class="col-md-3 form-group">
                    <label>Client Name:</label>
                    <asp:TextBox ID="txtClientName" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <%-- Client Address --%>
                <div class="col-md-3 form-group">
                    <label>Client Address:</label>
                    <asp:TextBox ID="txtClientAddress" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <%-- Valid From --%>
                <div class="col-md-3 form-group">
                    <label>Valid From:</label>
                    <asp:TextBox ID="txtValidFrom" runat="server" CssClass="form-control" TextMode="Date" required></asp:TextBox>
                </div>

                <%-- Valid To --%>
                <div class="col-md-3 form-group">
                    <label>Valid To:</label>
                    <asp:TextBox ID="txtValidTo" runat="server" CssClass="form-control" TextMode="Date" required></asp:TextBox>
                </div>

                <%-- Label For Error --%>
                <asp:Label ID="lblError" runat="server" ForeColor="Red" Visible="false"></asp:Label>
            </div>

            <%-- Row 2: DB User ID, Password, Source, Catlog --%>
            <div class="row">

                <%-- Database User ID --%>
                <div class="col-md-3 form-group">
                    <label>Database User ID:</label>
                    <asp:TextBox ID="txtDbUserID" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <%-- Database Password --%>
                <div class="col-md-3 form-group">
                    <label>Database Password:</label>
                    <asp:TextBox ID="txtDbPassword" runat="server" CssClass="form-control" TextMode="Password" required></asp:TextBox>
                </div>
                <div class="col-md-3 form-group">
                    <label>Database Source:</label>
                    <asp:TextBox ID="txtDbSource" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>

                <%-- Database Catlog --%>
                <div class="col-md-3 form-group">
                    <label>Database Catalog:</label>
                    <asp:TextBox ID="txtDbCatalog" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>
            </div>

            <%-- Row 3: Client GUID --%>
            <div class="row">

                <%-- Client GUID --%>
                <div class="col-md-6 form-group">
                    <label>Client GUID:</label>
                    <asp:TextBox ID="txtClientGUID" runat="server" CssClass="form-control" Disabled="true"></asp:TextBox>
                    <asp:HiddenField ID="hdnClientGUID" runat="server" />
                </div>
            </div>

            <%-- Row 4: Bank Logo Upload, Preview Image --%>
            <div class="row">

                <%-- Bank Logo Upload --%>
                <div class="col-md-6 form-group">
                    <label>Bank Logo:</label>
                    <%--<asp:FileUpload ID="fileUploadBankLogo" runat="server" CssClass="form-control-file" onchange="previewImage(this, '<%= imgBankLogo.ClientID %>', );" ClientIDMode="Static" />--%>
                    <asp:FileUpload ID="fileUploadBankLogo" runat="server" CssClass="form-control-file" onchange="previewImage(this, 'imgBankLogo');" ClientIDMode="Static" />
                </div>

                <%-- Preview Image --%>
                <div class="col-md-6 form-group">
                    <asp:Image ID="imgBankLogo" runat="server" CssClass="img-fluid" Style="display:none;" ClientIDMode="Static"/>
                </div>
            </div>

            <%-- Document Identification Table --%>
            <div>
                <spam>Please check the specific Document Checkbox To provide that service:</spam>
                <table class="documentTable" class="table table-bordered">

                    <%-- Table Header --%>
                    <thead>
                        <tr>
                            <th style="width: auto; text-align: center;"></th>
                            <th>Idetification Documents Name</th>
                        </tr>
                    </thead>

                    <%-- Table Body --%>
                    <tbody>

                        <%-- Aadhar Card Checkbox Row --%>
                        <tr>
                            <td class="checkbox-center">
                                <asp:CheckBox ID="chkAadhar" runat="server" />
                            </td>
                            <td>Aadhar Card</td>
                        </tr>

                        <%-- PAN Card checkbox Row --%>
                        <tr>
                            <td class="checkbox-center">
                                <asp:CheckBox ID="chkPAN" runat="server" />
                            </td>
                            <td>PAN Card</td>
                        </tr>

                        <%-- Driving License Checkbox Row --%>
                        <tr>
                            <td class="checkbox-center">
                                <asp:CheckBox ID="chkDrivingLicense" runat="server" />
                            </td>
                            <td>Driving License</td>
                        </tr>

                        <%-- Voter ID Checkbox Row --%>
                        <tr>
                            <td class="checkbox-center">
                                <asp:CheckBox ID="chkVoter" runat="server" />
                            </td>
                            <td>Voter Card</td>
                        </tr>

                        <%-- Passport Checkbox Row --%>
                        <tr>
                            <td class="checkbox-center">
                                <asp:CheckBox ID="chkPassport" runat="server" />
                            </td>
                            <td>Passport</td>
                        </tr>
                    </tbody>
                </table>
            </div>


            <%-- Buttons --%>
            <div class="form-group mt-3 d-flex justify-content-center">

                <%-- Save Button --%>
                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="bttn mx-2" OnClick="btnSubmit_Click"/>

                <%-- Update Button --%>
                <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="bttn mx-2" OnClick="btnUpdate_Click"/>

                <%-- Delete Button --%>
                <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="bttn mx-2" OnClick="btnDelete_Click"/>

                <%-- Clear Button --%>
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="bttn mx-2" OnClick="btnClear_Click"/>
            </div>
            

        </div>

        <%-- Display User Details Table --%>
        <table class="documentTable" class="table table-bordered">

            <%-- Table Header --%>
            <thead>
                <tr>
                    <th style="width: 5%;"></th>
                    <th style="width: 10%;">Client Name</th>
                    <th style="width: 10%;">Client Address</th>
                    <th style="width: 10%;">Valid From</th>
                    <th style="width: 10%;">Valid To</th>
                    <th style="width: 10%;">DB UserID</th>
                    <th style="width: 10%;">DB Password</th>
                    <th style="width: 10%;">DB Source</th>
                    <th style="width: 10%;">DB Catalog</th>
                </tr>
            </thead>

            <%-- Table Body --%>
            <tbody>

                <%-- Table Fetch Data from DB --%>
                <asp:Repeater ID="rptClientBankDetails" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td class="text-center">
                                <i class="fas fa-arrow-right selectRow" 
                                    data-clientname='<%# Eval("ClientName") %>'
                                    data-clientaddress='<%# Eval("ClientAddress") %>'
                                    data-validfrom='<%# Eval("ValidFrom", "{0:yyyy-MM-dd}") %>'
                                    data-validto='<%# Eval("ValidTo", "{0:yyyy-MM-dd}") %>'
                                    data-dbuserid='<%# Eval("DbUserID") %>'
                                    data-dbpassword='<%# Eval("DbPassword") %>'
                                    data-dbsource='<%# Eval("DbSource") %>'
                                    data-dbcatalog='<%# Eval("DbCatalog") %>'
                                    data-clientguid='<%# Eval("ClientGUID") == DBNull.Value ? "" : Eval("ClientGUID").ToString() %>'
                                    data-banklogo='<%# Convert.ToBase64String((byte[])Eval("BankLogo")) %>'
                                    data-aadhar='<%# Convert.ToInt32(Eval("AadharCard")) %>' 
                                    data-pan='<%# Convert.ToInt32(Eval("PANCard")) %>' 
                                    data-drivinglicense='<%# Convert.ToInt32(Eval("DrivingLicense")) %>' 
                                    data-voter='<%# Convert.ToInt32(Eval("VoterCard")) %>' 
                                    data-passport='<%# Convert.ToInt32(Eval("Passport")) %>' 
                                    style="cursor: pointer; color: blue; font-size: 20px;"></i>
                            </td>
                            <td><%# Eval("ClientName") %></td>
                            <td><%# Eval("ClientAddress") %></td>
                            <td><%# Eval("ValidFrom", "{0:yyyy-MM-dd}") %></td>
                            <td><%# Eval("ValidTo", "{0:yyyy-MM-dd}") %></td>
                            <td><%# Eval("DbUserID") %></td>
                            <td>********</td> <!-- Mask Password -->
                            <td><%# Eval("DbSource") %></td>
                            <td><%# Eval("DbCatalog") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>



    <script>

        //Set Calander Date Maximum to Today (User cannot select Future Date)
        document.addEventListener("DOMContentLoaded", function () {

            // Hide specific buttons as per requirement
            document.getElementById('<%= btnDelete.ClientID %>').style.display = "none";
            document.getElementById('<%= btnUpdate.ClientID %>').style.display = "none";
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

        //Fill Full Form after taping on Right Arrow Icon
        document.addEventListener("DOMContentLoaded", function () {
            document.querySelectorAll(".selectRow").forEach(icon => {
                icon.addEventListener("click", function () {
                    // Fill text fields
                    document.getElementById('<%= txtClientName.ClientID %>').value = this.getAttribute("data-clientname");
                    document.getElementById('<%= txtClientAddress.ClientID %>').value = this.getAttribute("data-clientaddress");
                    document.getElementById('<%= txtValidFrom.ClientID %>').value = this.getAttribute("data-validfrom");
                    document.getElementById('<%= txtValidTo.ClientID %>').value = this.getAttribute("data-validto");
                    document.getElementById('<%= txtDbUserID.ClientID %>').value = this.getAttribute("data-dbuserid");
                    document.getElementById('<%= txtDbPassword.ClientID %>').value = this.getAttribute("data-dbpassword");
                    document.getElementById('<%= txtDbSource.ClientID %>').value = this.getAttribute("data-dbsource");
                    document.getElementById('<%= txtDbCatalog.ClientID %>').value = this.getAttribute("data-dbcatalog");
                    document.getElementById('<%= txtClientGUID.ClientID %>').value = this.getAttribute("data-clientguid");
                    document.getElementById('<%= hdnClientGUID.ClientID %>').value = this.getAttribute("data-clientguid");

                    // Handle Bank Logo Preview
                    var imgBankLogo = document.getElementById('<%= imgBankLogo.ClientID %>');
                    var bankLogoData = this.getAttribute("data-banklogo");
                    if (bankLogoData) {
                        imgBankLogo.src = "data:image/png;base64," + bankLogoData;
                        imgBankLogo.style.display = "block";
                    } else {
                        imgBankLogo.style.display = "none";
                    }

                    // Handle Checkboxes
                    document.getElementById('<%= chkAadhar.ClientID %>').checked = this.getAttribute("data-aadhar") === "1";
                    document.getElementById('<%= chkPAN.ClientID %>').checked = this.getAttribute("data-pan") === "1";
                    document.getElementById('<%= chkDrivingLicense.ClientID %>').checked = this.getAttribute("data-drivinglicense") === "1";
                    document.getElementById('<%= chkVoter.ClientID %>').checked = this.getAttribute("data-voter") === "1";
                    document.getElementById('<%= chkPassport.ClientID %>').checked = this.getAttribute("data-passport") === "1";

                    // Hide specific buttons as per requirement
                    document.getElementById('<%= btnSave.ClientID %>').style.display = "none";
                    document.getElementById('<%= btnDelete.ClientID %>').style.display = "block";
                    document.getElementById('<%= btnUpdate.ClientID %>').style.display = "block";
                });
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
</asp:Content>
