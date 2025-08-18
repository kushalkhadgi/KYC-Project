<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Branch_Creation.aspx.cs" Inherits="Trust_Project.Header.Branch_Creation" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <link rel="stylesheet" href="../Styles/Branch Creation Style.css"/>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>


    <div id="form1" runat="server">

        <div class="container form-container">

            <%-- Row 1: Branch Creation Header, Branch ID --%>
            <div class="row">
                <h3>Branch Creation</h3>
                <asp:HiddenField ID="hdnBranchID" runat="server"/>
            </div>

            <%-- Row 2: Branch NAme  --%>
            <div class="row">

                <%-- Branch NAme --%>
                <div class="col-md-6 form-group">
                    <label>Branch Name<span class="required">*</span></label>
                    <asp:TextBox ID="txtBranchName" runat="server" CssClass="form-control" required></asp:TextBox>
                </div>
            </div>

            <%-- Row 3: Address 1, address 2, Address 3 --%>
            <div class="row">

                <%-- Address 1 --%>
                <div class="col-md-4 form-group">
                    <label>Address 1<span class="required">*</span></label>
                    <asp:TextBox ID="txtAddress1" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <%-- Address 2 --%>
                <div class="col-md-4 form-group">
                    <label>Address 2<span class="required">*</span></label>
                    <asp:TextBox ID="txtAddress2" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                 <%-- Address 3 --%>
                <div class="col-md-4 form-group">
                    <label>Address 3</label>
                    <asp:TextBox ID="txtAddress3" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

            </div>

            <%-- Row 4: Country, State, City, Pincode --%>
            <asp:UpdatePanel runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">

                    <%-- Country --%>
                    <div class="col-md-3 form-group">
                        <label>Country<span class="required">*</span></label>
                        <asp:DropDownList ID="ddlCountry" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged" CssClass="form-control" ClientIDMode="Static"></asp:DropDownList>
                    </div>

                    <%-- State --%>
                    <div class="col-md-3 form-group">
                        <label>State<span class="required">*</span></label>
                        <asp:DropDownList ID="ddlState" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlState_SelectedIndexChanged" CssClass="form-control" ClientIDMode="Static"></asp:DropDownList>
                    </div>

                    <%-- District --%>
                    <div class="col-md-3 form-group">
                        <label>District<span class="required">*</span></label>
                        <asp:DropDownList ID="ddlDistrict" runat="server" CssClass="form-control" ClientIDMode="Static"></asp:DropDownList>
                    </div>

                    <%-- Pincode --%>
                    <div class="col-md-3 form-group">
                        <label for="txtPincode">Pincode<span class="required">*</span></label>
                        <asp:TextBox ID="txtPincode" runat="server" MaxLength="6" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
                    

            <%-- Buttons --%>
            <div class="form-group mt-3 d-flex justify-content-center">

                <%-- Save Button --%>
                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="bttn mx-2" OnClientClick="validateForm();" OnClick="btnSave_Click"/>

                <%-- Update Button --%>
                <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="bttn mx-2" OnClientClick="validateForm();" OnClick="btnUpdate_Click"/>

                <%-- Delete Button --%>
                <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="bttn mx-2" OnClientClick="validateForm();" OnClick="btnDelete_Click"/>

                <%-- Clear Button --%>
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="bttn mx-2" OnClick="btnClear_Click"/>
            </div>
        </div>

        <%-- Display User Details Table --%>
        <table class="documentTable">

            <%-- Table Header --%>
            <thead>
                <tr>
                    <th style="width: 5%;"></th>
                    <th style="width: 5%;">Branch ID</th>
                    <th style="width: 12%;">Branch Name</th>
                    <th style="width: 12%;">Address 1</th>
                    <th style="width: 12%;">Address 2</th>
                    <th style="width: 12%;">Address 3</th>
                    <th style="width: 10%;">Country</th>
                    <th style="width: 10%;">State</th>
                    <th style="width: 10%;">District</th>
                    <th style="width: 10%;">Pincode</th>
                </tr>
            </thead>

            <%-- Table Body --%>
            <tbody>

                <%-- Table Fetch Data from DB --%>
                <asp:Repeater ID="rptBranchCreation" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td>
                                <i class="fas fa-arrow-right selectRow" 
                                    data-branchid='<%# Eval("BranchID") %>'
                                    data-branchname='<%# Eval("BranchName") %>'
                                    data-address1='<%# Eval("Address1") %>'
                                    data-address2='<%# Eval("Address2") %>'
                                    data-address3='<%# Eval("Address3") %>'
                                    data-country='<%# Eval("CountryName") %>'    <%--Used CountryNAme column of ddlCountryTable of NewUserData DB--%>
                                    data-state='<%# Eval("StateName") %>'          <%--Used StateName column of ddlStateTable of NewUserData DB--%>
                                    data-district='<%# Eval("DistrictName") %>'      <%--Used DistrictNAme column of ddlDistrictTable of NewUserData DB--%>
                                    data-pincode='<%# Eval("Pincode") %>' 
                                    style="cursor: pointer; color: blue; font-size: 20px;"></i>
                            </td>
                            <td><%# Eval("BranchID") %></td>
                            <td><%# Eval("BranchName") %></td>
                            <td><%# Eval("Address1") %></td>
                            <td><%# Eval("Address2") %></td>
                            <td><%# Eval("Address3") %></td>
                            <td><%# Eval("CountryName") %></td>       <%--Used another country table to show country name insted of index in table--%>
                            <td><%# Eval("StateName") %></td>         <%--Used another state table to show state name insted of index in table--%>
                            <td><%# Eval("DistrictName") %></td>        <%--Used another district table to show district name insted of index in table--%>
                            <td><%# Eval("Pincode") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>


    <script>

        //Fill Full Form after taping on Right Arrow Icon
        document.addEventListener("DOMContentLoaded", function () {

            document.getElementById('<%= btnDelete.ClientID %>').style.display = "none";
            document.getElementById('<%= btnUpdate.ClientID %>').style.display = "none";

            document.querySelectorAll(".selectRow").forEach(icon => {
                icon.addEventListener("click", function () {
                    // Fill text fields
                    document.getElementById('<%= hdnBranchID.ClientID %>').value = this.getAttribute("data-branchid");
                    document.getElementById('<%= txtBranchName.ClientID %>').value = this.getAttribute("data-branchname");
                    document.getElementById('<%= txtAddress1.ClientID %>').value = this.getAttribute("data-address1");
                    document.getElementById('<%= txtAddress2.ClientID %>').value = this.getAttribute("data-address2");
                    document.getElementById('<%= txtAddress3.ClientID %>').value = this.getAttribute("data-address3");
                    document.getElementById('<%= txtPincode.ClientID %>').value = this.getAttribute("data-pincode");

                    setDropdownValue('<%= ddlCountry.ClientID %>', this.getAttribute("data-country"));
                    setDropdownValue('<%= ddlState.ClientID %>', this.getAttribute("data-state"));
                    setDropdownValue('<%= ddlDistrict.ClientID %>', this.getAttribute("data-district"));

                    // Hide specific buttons as per requirement
                    document.getElementById('<%= btnSave.ClientID %>').style.display = "none";
                    document.getElementById('<%= btnDelete.ClientID %>').style.display = "block";
                    document.getElementById('<%= btnUpdate.ClientID %>').style.display = "block";
                });
            });
        });

        // Function to safely set the dropdown value
        function setDropdownValue(dropdownId, value) {
            var dropdown = document.getElementById(dropdownId);
            for (var i = 0; i < dropdown.options.length; i++) {
                if (dropdown.options[i].text === value || dropdown.options[i].value === value) {
                    dropdown.selectedIndex = i;
                    break;
                }
            }
        }



        function validateForm(event) {
            let branchName = document.getElementById('<%= txtBranchName.ClientID %>').value.trim();
            let address1 = document.getElementById('<%= txtAddress1.ClientID %>').value.trim();
            let address2 = document.getElementById('<%= txtAddress2.ClientID %>').value.trim();
            let country = document.getElementById('<%= ddlCountry.ClientID %>').value;
            let state = document.getElementById('<%= ddlState.ClientID %>').value;
            let district = document.getElementById('<%= ddlDistrict.ClientID %>').value;
            let pincode = document.getElementById('<%= txtPincode.ClientID %>').value.trim();

            if (branchName === "" || address1 === "" || address2 === "" || country === "" || state === "" || district === "" || pincode === "") {
                alert("All required fields must be filled!");
                event.preventDefault();
                return false;
            }

            // Validate pincode (only numbers, 6 digits)
            if (!/^\d{6}$/.test(pincode)) {
                alert("Invalid Pincode! It should be a 6-digit number.");
                event.preventDefault();
                return false;
            }
            return true;
        }


    </script>

</asp:Content>
