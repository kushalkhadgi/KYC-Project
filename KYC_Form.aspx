<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="KYC_Form.aspx.cs" Inherits="Trust_Project.KYC_Form" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title>KYC Verification Form</title>
    
    <%-- CSS File Source --%>
    <link rel="stylesheet" href="Styles/KYC Form Style.css"/>

</head>

<body onload="showStep(1)">

    <%-- Navbar --%>
    <div class="navbar">

        <%-- Navbar Image --%>
        <div class="navbar-left">
            <%--<img src="Uploads/trust.png" alt="Trust Bank Logo" />
            <span class="navbar-title">Trust Bank</span>--%>

            <asp:Image ID="imgNavbarLogo" runat="server" CssClass="header-logo" />
            <asp:Label ID="lblNavbarTitle" runat="server" CssClass="header-title"></asp:Label>
        </div>

        <%-- Right Navbar Content --%>
        <div class="navbar-right">
            <a href="#">View/Track Submitted Application</a>
        </div>
    </div>

    <%-- Main Form  --%>
    <form id="form1" runat="server">
        <!-- Horizontal Steps (Tablet Only) -->
        <ul class="step-indicator-horizontal">
            <li class="active">Personal Details</li>
            <li>Alternate Details</li>
            <li>Nominee Details</li>
            <li>Upload Files</li>
        </ul>

        <div class="container">
            <!-- Vertical Step Indicator (Desktp ONly) -->
            <div class="step-indicator-vertical-container">
                <ul class="step-indicator-vertical">
                    <li class="active">Personal Details</li>
                    <li>Alternate Details</li>
                    <li>Nominee Details</li>
                    <li>Upload Files</li>
                </ul>
            </div>

            <%-- Middle Line Vertical --%>
            <div class="separator"></div>

            <%-- All 4 Steps --%>
            <div class="form-container">

                <%-- Form Heading Main --%>
                <div class="form-header">KYC Verification Form</div>

                <!---------------------------------------------------------- Step 1: Personal Details ---------------------------------------------------------->
                <div class="form-step active" id="step1">
                    <h2>Step 1: Personal Details</h2>

                    <%-- For Alert Box --%>
                    <div id="successMessage" style="color: green; display: none;"></div>

                    <!-- Row 1: URL Link, Account Type, Mobile Number, Email -->
                    <div class="form-row">

                        <!-- Send URL Link -->
                        <asp:HyperLink ID="KycLink" runat="server" Visible="false" />

                        <!-- Account Type -->
                        <div class="form-group">
                            <label for="Ind_ddlAccountType">Account Type<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlAccountType" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Mobile Number -->
                        <div class="form-group">
                            <label for="Ind_txtMobileNumber">Mobile Number<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtMobileNumber" runat="server" CssClass="input-field" MaxLength="10"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator2"
                                runat="server"
                                ControlToValidate="Ind_txtMobileNumber"
                                ValidationExpression="^[789]\d{9}$"
                                ErrorMessage="Mobile number must start with 7, 8, or 9 and be exactly 10 digits."
                                ForeColor="Red" />
                            <asp:Label ID="lblMobileNumber" runat="server" ForeColor="Red"></asp:Label>
                        </div>
                       
                        <!-- Email ID -->
                        <div class="form-group">
                            <label for="Ind_txtEmail">Email ID<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtEmail" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator3"
                                runat="server"
                                ControlToValidate="Ind_txtEmail"
                                ValidationExpression="^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
                                ErrorMessage="Please enter a valid email address."
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Row 2: Aadhaar Number & OTP -->
                    <div class="form-row">
                    
                        <!-- Aadhaar Number -->
                        <div class="form-group">
                            <label for="Ind_txtAadhar">Aadhar Number<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtAadhar" runat="server" MaxLength="12" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator1"
                                runat="server"
                                ControlToValidate="Ind_txtAadhar"
                                ValidationExpression="^\d{12}$"
                                ErrorMessage="Aadhaar Number must be in XXXX XXXX 4562 format"
                                ForeColor="Red" />
                        </div>
                    
                        <!-- OTP -->
                        <div class="form-group">
                            <label for="Ind_txtOTP">OTP<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtOTP" runat="server" MaxLength="6" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="OTPValidator"
                                runat="server"
                                ControlToValidate="Ind_txtOTP"
                                ValidationExpression="^\d{6}$"
                                ErrorMessage="Please enter a valid 6-digit OTP."
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Row 3: Generate OTP & Verify Button -->
                    <div class="button-container">
                        <asp:Button ID="Ind_btnOTP" runat="server" CssClass="otp-verify-button" Text="Generate OTP"/>
                        <asp:Button ID="Ind_btnVerify" runat="server" CssClass="verify-aadhar-button" Text="Verify" OnClientClick="verifyAadhaarData(); return false;" />
                    </div>

                    <!-- Row 4: Aadhaar Number, Full Name & Gender -->
                    <div class="form-row">
                    
                        <!-- Aadhar Number -->
                        <div class="form-group">
                            <label for="Ind_txtAadharNo">Aadhar Number<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtAadharNo" runat="server" MaxLength="12" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="AadharValidator"
                                runat="server"
                                ControlToValidate="Ind_txtAadharNo"
                                ValidationExpression="^\d{12}$"
                                ErrorMessage="Please enter a valid 12-digit Aadhar number."
                                ForeColor="Red" />
                        </div>
                    
                        <!-- Full Name -->
                        <div class="form-group">
                            <label for="Ind_txtFullName">Full Name<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtFullName" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="FullNameValidator"
                                runat="server"
                                ControlToValidate="Ind_txtFullName"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    
                        <!-- Gender -->
                        <div class="form-group">
                            <label for="Ind_ddlGender">Gender<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlGender" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    </div>

                    <!-- Row 5: DOB, Father's Name, Mother's Name -->
                    <div class="form-row">
                    
                        <!-- DOB -->
                        <div class="form-group">
                            <label for="Ind_txtDOB">Date of Birth<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtDOB" runat="server" TextMode="Date" ClientIDMode="Static" CssClass="input-field"></asp:TextBox>
                            <asp:CustomValidator ID="CustomValidatorDOB" runat="server" ControlToValidate="Ind_txtDOB"
                                ErrorMessage="Please select a valid date of birth."
                                ForeColor="Red"
                                OnServerValidate="ValidateDOB"
                                Display="Dynamic"
                                SetFocusOnError="true"
                                ClientValidationFunction="validateDOBClient"></asp:CustomValidator>
                        </div>
                    
                        <!-- Father's Name -->
                        <div class="form-group">
                            <label for="Ind_txtFatherName">Father's Name<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtFatherName" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="FatherNameValidator"
                                runat="server"
                                ControlToValidate="Ind_txtFatherName"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    
                        <!-- Mother's Name -->
                        <div class="form-group">
                            <label for="Ind_txtMotherName">Mother's Name<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtMotherName" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="MotherNameValidator"
                                runat="server"
                                ControlToValidate="Ind_txtMotherName"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Heading for Describing User to fill Personal Address -->
                    <div>
                        <h3>Personal Address</h3>
                    </div>

                    <!-- Row 6: Presonal C/O, Street, Location, P.O -->
                    <div class="form-row">
                    
                        <!--Personal C/O -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalCo">C/O<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalCo" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="COValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalCo"
                                ValidationExpression="^[a-zA-Z0-9\s./-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal Street -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalStreet">Street<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalStreet" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="StreetValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalStreet"
                                ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal Location -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalLocation">Location<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalLocation" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="LocationValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalLocation"
                                ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal P.O. -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalPO">P.O<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalPO" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="POValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalPO"
                                ValidationExpression="^[a-zA-Z0-9\s.-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Row 7: Personal Country, State, District, Pincode -->
                    <div class="form-row">
                    
                        <!--Personal Country -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalCountry">Country<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalCountry" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator17"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalCountry"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal State -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalState">State<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalState" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator16"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalState"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal District -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalDistrict">District<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalDistrict" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator15"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalDistrict"
                                ValidationExpression="^[a-zA-Z\s]+$"
                                ErrorMessage="Please enter a valid name (letters and spaces only)."
                                ForeColor="Red" />
                        </div>
                    
                        <!--Personal Pincode -->
                        <div class="form-group">
                            <label for="Ind_txtPersonalPincode">Pincode<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPersonalPincode" runat="server" MaxLength="6" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="PincodeValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPersonalPincode"
                                ValidationExpression="^\d{6}$"
                                ErrorMessage="Please enter a valid 6-digit Pincode."
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Row 8: Preferred Branch, PAN Number, PAN Holder Name -->
                    <div class="form-row">
                    
                        <!-- Preferred Branch -->
                        <div class="form-group">
                            <label for="Ind_ddlPreferredBranch">Preferred Branch<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlPreferredBranch" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Pan Number -->
                        <div class="form-group">
                            <label for="Ind_txtPanNumber">Pan Number<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPanNumber" runat="server" MaxLength="10" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="PanValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPanNumber"
                                ValidationExpression="^[A-Z]{5}[0-9]{4}[A-Z]$"
                                ErrorMessage="Please enter a valid PAN Number (e.g., ABCDE1234F)."
                                ForeColor="Red" />
                        </div>
                    
                        <!-- Pan Holder Name -->
                        <div class="form-group">
                            <label for="Ind_txtPanHolderName">Pan Holder Name<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPanHolderName" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="NameValidator"
                                runat="server"
                                ControlToValidate="Ind_txtPanHolderName"
                                ValidationExpression="^[A-Za-z\s.'-]+$"
                                ErrorMessage="Please enter a valid name (letters, spaces, dots, apostrophes, and hyphens allowed)."
                                ForeColor="Red" />
                        </div>
                    </div>


                    <%-- Next Button --%>
                    <div class="step-button-container">
                        <asp:Button ID="btnFirstStepToStecondStep" CssClass="step-button" runat="server" Text="Next" OnClientClick="nextStep(); return false;" />
                    </div>
                </div>

                <!---------------------------------------------------------- Step 2: Alternate Details ---------------------------------------------------------->
                <div class="form-step" id="step2">
                    <h2>Step 2: Alternate Details</h2>

                    <div>
                        <h3>Communication Address</h3>
                    </div>

                    <%-- Checkbox to Copy Personal Address to Communication Address --%>
                    <div class="checkbox-container">
                        <label class="checkbox-box">
                            <asp:CheckBox ID="ckkCopyPersonaltoCommunicationAddress" runat="server" onclick="copyAddress()"/>
                            <span>Same as Personal Address</span>
                        </label>
                    </div>


                    <!-- Row 1: Communication C/O, Street, Locality, P.O. -->
                    <div class="form-row">
                    
                        <!--Communication C/O -->
                        <div class="form-group">
                            <label for="Ind_txtCommunicationCO">C/O<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtCommunicationCO" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator12"
                                runat="server"
                                ControlToValidate="Ind_txtCommunicationCO"
                                ValidationExpression="^[a-zA-Z0-9\s./-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    
                        <!--Communication House Number -->
                        <div class="form-group">
                            <label for="Ind_txtCommunicationHouseNumber">House No./Street<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtCommunicationHouseNumber" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="HouseNoValidator"
                                runat="server"
                                ControlToValidate="Ind_txtCommunicationHouseNumber"
                                ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                ErrorMessage=""
                                ForeColor="Red"
                                Display="Dynamic" />
                        </div>
                    
                        <!--Communication Area -->
                        <div class="form-group">
                            <label for="Ind_txtCommunicationArea">Area/Locality<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtCommunicationArea" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="AreaValidator"
                                runat="server"
                                ControlToValidate="Ind_txtCommunicationArea"
                                ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                ErrorMessage=""
                                ForeColor="Red"
                                Display="Dynamic" />
                        </div>
                    
                        <!--Communication P.O -->
                        <div class="form-group">
                            <label for="Ind_txtCommunicationPO">P.O<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtCommunicationPO" runat="server" CssClass="input-field"></asp:TextBox>
                            <asp:RegularExpressionValidator
                                ID="RegularExpressionValidator14"
                                runat="server"
                                ControlToValidate="Ind_txtCommunicationPO"
                                ValidationExpression="^[a-zA-Z0-9\s.-]+$"
                                ErrorMessage=""
                                ForeColor="Red" />
                        </div>
                    </div>

                    <!-- Row 2: Communication Country, State, District, Pincode -->
                    <asp:ScriptManager runat="server"></asp:ScriptManager>
                    <asp:UpdatePanel runat="server" UpdateMode="Conditional">
                        <ContentTemplate>
                    
                            <div class="form-row">

                                <!--Communication Country -->
                                <div class="form-group">
                                    <label for="Ind_ddlCommunicationCountry">Country<span class="required">*</span></label>
                                    <asp:DropDownList ID="Ind_ddlCommunicationCountry" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged" CssClass="input-field"></asp:DropDownList>
                                </div>
                                
                                <!--Communication State -->
                                <div class="form-group">
                                    <label for="Ind_ddlCommunicationState">State<span class="required">*</span></label>
                                    <asp:DropDownList ID="Ind_ddlCommunicationState" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlState_SelectedIndexChanged" CssClass="input-field"></asp:DropDownList>
                                </div>
                                
                                <!--Communication District -->
                                <div class="form-group">
                                    <label for="Ind_ddlCommunicationDistrict">District<span class="required">*</span></label>
                                    <asp:DropDownList ID="Ind_ddlCommunicationDistrict" runat="server" CssClass="input-field"></asp:DropDownList>
                                </div>
                                
                                <!--Communication Pincode -->
                                <div class="form-group">
                                    <label for="Ind_txtCommunicationPincode">Pincode<span class="required">*</span></label>
                                    <asp:TextBox ID="Ind_txtCommunicationPincode" runat="server" MaxLength="6" CssClass="input-field"></asp:TextBox>
                                    <asp:RegularExpressionValidator
                                        ID="RegularExpressionValidator4"
                                        runat="server"
                                        ControlToValidate="Ind_txtCommunicationPincode"
                                        ValidationExpression="^\d{6}$"
                                        ErrorMessage="Please enter a valid 6-digit Pincode."
                                        ForeColor="Red"
                                        Display="Dynamic" />
                                </div>
                            </div>
                    
                        </ContentTemplate>
                    </asp:UpdatePanel>

                    <%-- Heading for other deatils --%>
                    <div>
                        <h3>Other Details</h3>
                    </div>

                    <!-- Row 3: Occupation, Religion, Caste -->
                    <div class="form-row">

                        <!-- Occupation -->
                        <div class="form-group">
                            <label for="Ind_ddlOccupation">Occupation<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlOccupation" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Religion -->
                        <div class="form-group">
                            <label for="Ind_ddlReligion">Religion<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlReligion" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Caste -->
                        <div class="form-group">
                            <label for="Ind_ddlCaste">Caste<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlCaste" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    </div>

                    <!-- Row 4: Annual Income, Source of Income, Net Worth -->
                    <div class="form-row">
                    
                        <!-- Annual Income -->
                        <div class="form-group">
                            <label for="Ind_ddlAnnualIncome">Annual Income<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlAnnualIncome" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Source of Income -->
                        <div class="form-group">
                            <label for="Ind_ddlSourceIncome">Source of Income<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlSourceIncome" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    
                        <!-- Net Worth -->
                        <div class="form-group">
                            <label for="Ind_ddlNetWorth">Net Worth<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlNetWorth" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                    </div>

                    <!-- Row 5: Place of Birth, Country of Birth, Marital Status -->
                    <div class="form-row">
                    
                        <!-- Place of Birth -->
                        <div class="form-group">
                            <label for="Ind_txtPOB">Place of Birth<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtPOB" runat="server" CssClass="input-field"></asp:TextBox>
                        </div>
                    
                        <!-- Country of Birth -->
                        <div class="form-group">
                            <label for="Ind_ddlCOB">Country of Birth<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlCOB" runat="server" CssClass="input-field"></asp:DropDownList>
                        </div>
                                   
                        <!-- Maratial Status -->
                        <div class="form-group">
                            <label for="Ind_ddlMaritalStatus">Marital Status<span class="required">*</span></label>
                            <asp:DropDownList ID="Ind_ddlMaritalStatus" runat="server" AutoPostBack="False" onchange="showSpouseName(this)" CssClass="input-field"></asp:DropDownList>
                        </div>

                        <%-- Automatically Show Spouse NAme Textbox --%>
                        <div id="SpouseNameDiv" class="form-group" style="display: none;">
                            <label for="Ind_txtSpouseName">Spouse Name<span class="required">*</span></label>
                            <asp:TextBox ID="Ind_txtSpouseName" runat="server" CssClass="input-field"></asp:TextBox>
                        </div>
                    </div>



                    <%-- Previous & Next Button --%>
                    <div class="step-button-container">
                        <asp:Button ID="btnSecondStepToFirstStep" CssClass="step-button" runat="server" Text="Previous" OnClientClick="prevStep(); return false;" />
                        <asp:Button ID="btnSecondStepToThirdStep" CssClass="step-button" runat="server" Text="Next" OnClientClick="nextStep(); return false;" />
                    </div>
                </div>

                <!---------------------------------------------------------- Step 3: Nominee Details ---------------------------------------------------------->
                <div class="form-step" id="step3">
                    <h2>Step 3: Nominee Details</h2>


                    <!-- Nominee Required -->
                    <div class="form-row">
                        <label for="NomineeRequired">Do you want to add a nominee<span class="required">*</span></label>
                        <div>
                            <asp:RadioButtonList ID="NomineeRequired" runat="server" RepeatDirection="Horizontal"  ClientIDMode="Static" CssClass="radio-button">
                                <asp:ListItem class="radio1" ID="rbNomineeYes" Text="Yes" Value="Yes"  ></asp:ListItem>
                                <asp:ListItem class="radio1" ID="rbNomineeNO" Text="No" Value="No" ></asp:ListItem>
                            </asp:RadioButtonList>
                        </div>
                    </div>

                    <!-- Nominee Details -->
                    <div id="nomineeDetails" style="display:none;">
                    
                        <!-- Row 1: Nominee Name, Relation -->
                        <div class="form-row">
                    
                            <!-- Nominee Name -->
                            <div class="form-group" >
                                <label for="Ind_txtNomineeName">Nominee Name<span class="required">*</span></label>
                                    <asp:TextBox ID="Ind_txtNomineeName" runat="server" CssClass="input-field"></asp:TextBox>
                                    <asp:RegularExpressionValidator
                                        ID="RegularExpressionValidator8"
                                        runat="server"
                                        ControlToValidate="Ind_txtNomineeName"
                                        ValidationExpression="^[a-zA-Z\s]+$"
                                        ErrorMessage="Please enter a valid name (letters and spaces only)."
                                        ForeColor="Red" />
                            </div>
                    
                            <!-- Nominee Relation -->
                            <div class="form-group">
                                <label for="Ind_ddlNomineeRelation">Nominee Relation<span class="required">*</span></label>
                                    <asp:DropDownList ID="Ind_ddlNomineeRelation" runat="server" CssClass="input-field"></asp:DropDownList>
                            </div>
                        </div>
                    
                        <div><h3>Nominee Address</h3></div>
                        <!-- Nominee Address Checkbox -->
                        <div class="checkbox-container">
                            <label class="checkbox-box">
                                <asp:CheckBox ID="ckkCopyPersonaltoNomineeAddress" runat="server" onclick="copyAddressFrom('permanent')"/>
                                <span>Same as Personal Address</span>
                            </label>
                            <label class="checkbox-box">
                                <asp:CheckBox ID="ckkCopyCommunicationtoNomineeAddress" runat="server" onclick="copyAddressFrom('alternate')"/>
                                <span>Same as Communication Address</span>
                            </label>
                        </div>
                    
                        <!-- Row 2: Nominee C/O, Street, Area, P.O. -->
                        <div class="form-row">
                    
                            <!-- Nominee C/O -->
                            <div class="form-group">
                                <label for="Ind_txtNomineeCO">C/O<span class="required">*</span></label>
                                <asp:TextBox ID="Ind_txtNomineeCO" runat="server" CssClass="input-field"></asp:TextBox>
                                <asp:RegularExpressionValidator
                                    ID="RegularExpressionValidator5"
                                    runat="server"
                                    ControlToValidate="Ind_txtNomineeCO"
                                    ValidationExpression="^[a-zA-Z0-9\s./-]+$"
                                    ErrorMessage=""
                                    ForeColor="Red" />
                            </div>
                    
                            <!-- Nominee House Number -->
                            <div class="form-group">
                                <label for="Ind_txtNomineeStreet">House No./Street<span class="required">*</span></label>
                                <asp:TextBox ID="Ind_txtNomineeStreet" runat="server" CssClass="input-field"></asp:TextBox>
                                <asp:RegularExpressionValidator
                                    ID="RegularExpressionValidator9"
                                    runat="server"
                                    ControlToValidate="Ind_txtNomineeStreet"
                                    ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                    ErrorMessage="Please enter a valid House No./Street Name (letters, digits, and certain special characters allowed)."
                                    ForeColor="Red"
                                    Display="Dynamic" />
                            </div>
                    
                            <!-- Nominee Area -->
                            <div class="form-group">
                                <label for="Ind_txtNomineeArea">Area/Locality<span class="required">*</span></label>
                                <asp:TextBox ID="Ind_txtNomineeArea" runat="server" CssClass="input-field"></asp:TextBox>
                                <asp:RegularExpressionValidator
                                    ID="RegularExpressionValidator6"
                                    runat="server"
                                    ControlToValidate="Ind_txtNomineeArea"
                                    ValidationExpression="^[a-zA-Z0-9\s.,/-]+$"
                                    ErrorMessage=""
                                    ForeColor="Red"
                                    Display="Dynamic" />
                            </div>
                    
                            <!-- Nominee P.O -->
                            <div class="form-group">
                                <label for="Ind_txtNomineePO">P.O<span class="required">*</span></label>
                                <asp:TextBox ID="Ind_txtNomineePO" runat="server" CssClass="input-field"></asp:TextBox>
                                <asp:RegularExpressionValidator
                                    ID="RegularExpressionValidator7"
                                    runat="server"
                                    ControlToValidate="Ind_txtNomineePO"
                                    ValidationExpression="^[a-zA-Z0-9\s.-]+$"
                                    ErrorMessage=""
                                    ForeColor="Red" />
                            </div>
                        </div>
                    
                        <!-- Row 3: Nominee Country, State, District, Pincode -->
                        <asp:UpdatePanel runat="server" UpdateMode="Conditional">
                            <ContentTemplate>
                        
                                <div class="form-row">

                                    <%-- Nominee Country --%>
                                    <div class="form-group">
                                        <label>Country</label>
                                        <asp:DropDownList ID="Ind_ddlNomineeCountry" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlCountry_SelectedIndexChanged"></asp:DropDownList>
                                    </div>
                        
                                    <%-- Nominee State --%>
                                    <div class="form-group">
                                        <label>State</label>
                                        <asp:DropDownList ID="Ind_ddlNomineeState" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlState_SelectedIndexChanged"></asp:DropDownList>
                                    </div>
                        
                                    <%-- Nominee District --%>
                                    <div class="form-group">
                                        <label>District</label>
                                        <asp:DropDownList ID="Ind_ddlNomineeDistrict" runat="server"></asp:DropDownList>
                                    </div>
                        
                                    <%-- Nominee Pincode --%>
                                    <div class="form-group">
                                        <label for="Ind_txtNomineePincode">Pincode<span class="required">*</span></label>
                                        <asp:TextBox ID="Ind_txtNomineePincode" runat="server" MaxLength="6"></asp:TextBox>
                                        <asp:RegularExpressionValidator
                                            ID="RegularExpressionValidator11"
                                            runat="server"
                                            ControlToValidate="Ind_txtNomineePincode"
                                            ValidationExpression="^\d{6}$"
                                            ErrorMessage="Please enter a valid 6-digit Pincode."
                                            ForeColor="Red"
                                            Display="Dynamic" />
                                    </div>
                                </div>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    
                        <!-- Is Nominee Minor -->
                        <div class="form-row">
                            <label for="IsNomineeMinor">Is Nominee a Minor?<span class="required">*</span></label>
                            <div class="radio-inline">
                                <asp:RadioButtonList ID="IsNomineeMinor" runat="server" RepeatDirection="Horizontal" ClientIDMode="Static">
                                    <asp:ListItem class="radio1" ID="rbMinorYes" Text ="Yes" Value="Yes"></asp:ListItem>
                                    <asp:ListItem class="radio1" ID="rbMinorNo"  Text ="No" Value="No"></asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>
                    
                        <!-- Row 4: Minor Nominee Checkbox, Nominee DOB, Guardian Name -->
                        <div id="minorDetails" style="display:none;">
                            <div class="form-row">
                                <label for="IsNomineeMinor">As Nominee is Minor please fill details below</label>
                            </div>
                            <div class="form-row">
                    
                                <!-- Nominee DOB -->
                                <div class="form-group">
                                    <label for="Ind_txtNomineeDOB">Date of Birth <span class="required">*</span></label>
                                    <asp:TextBox ID="Ind_txtNomineeDOB" runat="server" TextMode="Date" ClientIDMode="Static" CssClass="input-field"></asp:TextBox>
                                </div>
                    
                                <!-- Nominee Gurdian Name -->
                                <div class="form-group">
                                    <label for="Ind_txtNomineeGuardian">Guardian Name <span class="required">*</span></label>
                                    <asp:TextBox ID="Ind_txtNomineeGuardian" runat="server" ClientIDMode="Static" CssClass="input-field"></asp:TextBox>
                                    <asp:RegularExpressionValidator
                                        ID="RegularExpressionValidator10"
                                        runat="server"
                                        ControlToValidate="Ind_txtNomineeGuardian"
                                        ValidationExpression="^[a-zA-Z\s]+$"
                                        ErrorMessage="Please enter a valid name (letters and spaces only)."
                                        ForeColor="Red" />
                                </div>
                                <div class="form-group"></div>
                            </div>
                        </div>
                    
                        <!-- Whether nominee name printed on Passbook -->
                        <div class="form-row">
                            <label for="Ind_NomineeOnPassbook">Whether name of the nominee to be printed on Passbook? <span class="required">*</span></label>
                                <div class="radio-inline-c">
                                    <asp:RadioButtonList ID="Ind_NomineeOnPassbook" runat="server" RepeatDirection="Horizontal">
                                        <asp:ListItem class="radio1" Text="Yes" Value="Yes"></asp:ListItem>
                                        <asp:ListItem class="radio1" Text="No" Value="No"></asp:ListItem>
                                    </asp:RadioButtonList>
                                </div>
                        </div>
                    </div>

                    <!-- Other Facilities (When No Nominee is There) -->
                    <div id="otherFacilities">

                        <div><h3>Other Facilities</h3></div>
                    
                        <!-- Checkbox ATM, Mobile Banking -->
                        <div class="checkbox-container">
                            <label class="checkbox-box">
                                <asp:CheckBox ID="Ind_ckkATMCard" runat="server" />
                                <span>ATM (Debit Card)</span>
                            </label>
                            <label class="checkbox-box">
                                <asp:CheckBox ID="Ind_ckkMobileBanking" runat="server" />
                                <span>Mobile Banking</span>
                            </label>
                        </div>
                    
                        <!-- Checkbox SMS Banking, Chequebook -->
                        <div class="checkbox-container">
                            <label class="checkbox-box">
                                <asp:CheckBox ID="Ind_ckkSMSBanking" runat="server" />
                                <span>SMS Banking</span>
                            </label>
                            <label class="checkbox-box">
                                <asp:CheckBox ID="Ind_ckkChequeBook" runat="server" />
                                <span>Cheque Book</span>
                            </label>
                        </div>
                    </div>

                    <%-- Previous & Next Button --%>
                    <div class="step-button-container">
                        <asp:Button ID="btnThirdStepToSecondStep" CssClass="step-button" runat="server" Text="Previous" OnClientClick="prevStep(); return false;" />
                        <asp:Button ID="btnThirdStepToFourthStep" CssClass="step-button" runat="server" Text="Next" OnClientClick="nextStep(); return false;" />
                    </div>
                </div>

                <!---------------------------------------------------------- Step 4: Success Details ---------------------------------------------------------->
                <div class="form-step" id="step4">
                    <h2>Step 4: Upload Files</h2>

                    <!-- Customer Photo Upload -->
                    <div class="form-row">
                        <label for="Ind_gwgCustomerPhoto">Customer Photo<span class="required">*</span><br />
                            (Size between 20KB to 50KB)
                        </label>
                        <asp:FileUpload ID="Ind_CustomerPhoto" runat="server" onchange="previewImage(this, 'imgInd_CustomerPhoto', 'lblInd_CustomerPhoto')" />
                        <span id="lblInd_CustomerPhoto" style="color:red;"></span>
                        <img id="imgInd_CustomerPhoto" src="#" alt="Customer Photo Preview" style="max-width: 300px; height:150px; display: none;" />
                    </div><br /><br /><br /><br />

                    <!-- Customer Signature Upload -->
                    <div class="form-row">
                        <label for="Ind_CustomerSignature">Customer Signature<span class="required">*</span><br />
                            (Size between 20kb to 50kb)
                        </label>
                        <asp:FileUpload ID="Ind_CustomerSignature" runat="server" onchange="previewImage(this, 'Ind_imgCustomerSignature', 'Ind_lblCustomerSignature')" />
                        <span id="Ind_lblCustomerSignature" style="color:red;"></span>
                        <img id="Ind_imgCustomerSignature" src="#" alt="Customer Signature Preview" style="max-width: 300px;height:150px; display: none;" />
                    </div><br /><br /><br /><br />

                    <!-- Customer Aadhaar Card Image Upload -->
                    <div class="form-row">
                        <label for="Ind_AadhaarCard">Aadhaar Card Image<span class="required">*</span><br />
                            (Size between 20kb to 100kb)
                        </label>
                        <asp:FileUpload ID="Ind_AadhaarCard" runat="server" onchange="previewImage(this, 'Ind_imgAadhaarCard', 'Ind_lblAadhaarCard')" ClientIDMode="Static" />
                        <asp:Label ID="Ind_lblAadhaarCard" runat="server" ForeColor="Red" ClientIDMode="Static" ></asp:Label>
                        <asp:Image ID="Ind_imgAadhaarCard" runat="server" ClientIDMode="Static" Style="display: none; max-width: 300px; height: 150px;"/>
                    </div>

                    <!-- Customer Address Proof -->
                    <div class="form-row">
                        <label for="Ind_ddlAddressProof">Address Proof<span class="required">*</span></label>
                        <asp:DropDownList ID="Ind_ddlAddressProof" runat="server" CssClass="form-group"></asp:DropDownList>
                        <div class="form-group"></div>
                        <div class="form-group"></div>
                    </div>

                    <!-- Customer Communication Address Proof Upload -->
                    <div class="form-row">
                        <label for="Ind_CommAddressProof">Communication Address Proof<span class="required">*</span><br />
                            (Size between 20kb to 100kb)
                        </label>
                        <asp:FileUpload ID="Ind_CommAddressProof" runat="server" onchange="previewImage(this, 'Ind_imgCommAddressProof', 'Ind_lblCommAddressProof')" />
                        <span id="Ind_lblCommAddressProof" style="color:red;"></span>
                        <img id="Ind_imgCommAddressProof" src="#" alt="Communication Address Proof Preview" style="max-width: 300px;height:150px; display: none;" />
                    </div><br /><br /><br /><br />

                    <%-- Previous & Submit Button --%>
                    <div class="step-button-container">
                        <asp:Button ID="btnFourthStepToThirdStep" CssClass="step-button" runat="server" Text="Previous" OnClientClick="prevStep(); return false;" />
                        <asp:Button ID="btnSave" runat="server" Text="Submit" Onclick="btnSave_Click" CssClass="step-button"/>
                    </div>

                    <!-- Message Label -->
                    <asp:Label ID="Ind_lblMessage" runat="server" Text="" />

                    <!-- UID Label -->
                    <div class="form-group">
                        <asp:Label ID="lblUniqueID" runat="server" CssClass="form-control text-primary font-weight-bold"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </form>

    <%-- Javascript File Source --%>
    <script>

        //Necessary Variables to set boundaries and show load first Step
        let currentStep = 1;
        const totalSteps = 4;

        //Method Which Change the Step
        function showStep(step) {

            //Change Step Hide and Unhide Step Accordingly
            document.querySelectorAll('.form-step').forEach((el, index) => {
                el.classList.toggle('active', index === step - 1);
            });

            //Change the Color of Circle in desktopmode when Step is chaanged
            document.querySelectorAll('.step-indicator-vertical li').forEach((li, index) => {
                li.classList.toggle('active', index === step - 1);
            });

            //Change the color of text in Tablet mode when Step is changed
            document.querySelectorAll('.step-indicator-horizontal li').forEach((li, index) => {
                li.classList.toggle('active', index === step - 1);
            });
        }

        //Next Button Function to Move on Next Step
        function nextStep() {
            if (currentStep < totalSteps) {
                currentStep++;
                showStep(currentStep);
            }
        }

        //function nextStep() {
        //    let isValid = false;

        //    switch (currentStep) {
        //        case 1:
        //            isValid = ValidatePersonalDetails();
        //            break;
        //        case 2:
        //            isValid = ValidateAlternateDetails();
        //            break;
        //        case 3:
        //            isValid = ValidateNomineeDetails();
        //            break;
        //        case 4:
        //            isValid = ValidateDocumentDetails();
        //            break;
        //    }

        //    // Check if validation passed before moving to the next step
        //    if (isValid && currentStep < totalSteps) {
        //        currentStep++; // Increment step count
        //        showStep(currentStep); // Show next step
        //    }
        //}

        //Previous Button Function to Move on Previous Step
        function prevStep() {
            if (currentStep > 1) {
                currentStep--;
                showStep(currentStep);
            }
        }

        //Automatically show First Step when Page is Loaded
        document.addEventListener("DOMContentLoaded", function () {
            showStep(currentStep);
        });

        //Automatically Highlight the label with selected Textbox
        document.addEventListener("DOMContentLoaded", function () {
            let inputs = document.querySelectorAll(".input-field");

            inputs.forEach(input => {
                let label = input.previousElementSibling;

                input.addEventListener("focus", function () {
                    label.classList.add("active"); // Bold & highlight label
                });

                input.addEventListener("blur", function () {
                    if (this.value.trim() === "") {
                        label.classList.remove("active"); // Revert if empty
                    }
                });
            });
        });


        // Copy Personal Address to Communication Address
        function copyAddress(event) {
            if (event) {
                event.preventDefault();
            }

            var sameAddressCheckbox = document.getElementById("<%= ckkCopyPersonaltoCommunicationAddress.ClientID %>");
            if (sameAddressCheckbox.checked) {
                document.getElementById("<%= Ind_txtCommunicationCO.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalCo.ClientID %>").value;
                document.getElementById("<%= Ind_txtCommunicationHouseNumber.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalStreet.ClientID %>").value;
                document.getElementById("<%= Ind_txtCommunicationArea.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalLocation.ClientID %>").value;
                document.getElementById("<%= Ind_txtCommunicationPO.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalPO.ClientID %>").value;
                document.getElementById("<%= Ind_txtCommunicationPincode.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalPincode.ClientID %>").value;

                // Copy and set country value
                var countryValue = document.getElementById("<%= Ind_txtPersonalCountry.ClientID %>").value;
                setDropdownValue("<%= Ind_ddlCommunicationCountry.ClientID %>", countryValue);
                document.getElementById("<%= Ind_ddlCommunicationCountry.ClientID %>").dispatchEvent(new Event('change'));

                // Wait for country dropdown to update before setting state
                setTimeout(function () {
                    var stateValue = document.getElementById("<%= Ind_txtPersonalState.ClientID %>").value;
                    setDropdownValue("<%= Ind_ddlCommunicationState.ClientID %>", stateValue);
                    document.getElementById("<%= Ind_ddlCommunicationState.ClientID %>").dispatchEvent(new Event('change'));
            
                    // Wait for state dropdown to populate districts before setting district
                    setTimeout(function () {
                        var districtValue = document.getElementById("<%= Ind_txtPersonalDistrict.ClientID %>").value;
                        setDropdownValue("<%= Ind_ddlCommunicationDistrict.ClientID %>", districtValue);
                    }, 200); // Adjust delay if needed
            
                }, 200); // Adjust delay if needed
            
            } else {
                // Clear values when unchecked
                document.getElementById("<%= Ind_txtCommunicationCO.ClientID %>").value = "";
                document.getElementById("<%= Ind_txtCommunicationHouseNumber.ClientID %>").value = "";
                document.getElementById("<%= Ind_txtCommunicationArea.ClientID %>").value = "";
                document.getElementById("<%= Ind_txtCommunicationPO.ClientID %>").value = "";
                document.getElementById("<%= Ind_txtCommunicationPincode.ClientID %>").value = "";
            
                document.getElementById("<%= Ind_ddlCommunicationCountry.ClientID %>").selectedIndex = 0;
                document.getElementById("<%= Ind_ddlCommunicationState.ClientID %>").selectedIndex = 0;
                document.getElementById("<%= Ind_ddlCommunicationDistrict.ClientID %>").selectedIndex = 0;
            }
        }

        // Function to set dropdown value
        function setDropdownValue(dropdownId, value) {
            var dropdown = document.getElementById(dropdownId);
            for (var i = 0; i < dropdown.options.length; i++) {
                if (dropdown.options[i].text === value || dropdown.options[i].value === value) {
                    dropdown.selectedIndex = i;
                    break;
                }
            }
        }

        //Automatically Show Spouse Name
        function showSpouseName(dropdown) {
            var SpouseNameDiv = document.getElementById('SpouseNameDiv');

            if (dropdown.value === "Married") {
                SpouseNameDiv.style.display = 'block';
            } else {
                SpouseNameDiv.style.display = 'none'; // Hide Spouse Name field
            }
        }

        //Automatically Show Nominee Details Section if Radio Button get Selected as YES!
        document.addEventListener("DOMContentLoaded", function () {
            var nomineeYes = document.getElementById("NomineeRequired_0");
            var nomineeNo = document.getElementById("NomineeRequired_1");
            var nomineeDetails = document.getElementById("nomineeDetails");

            function toggleNomineeDetails() {
                if (nomineeYes.checked) {
                    nomineeDetails.style.display = "block";
                } else {
                    nomineeDetails.style.display = "none";
                }
            }

            nomineeYes.addEventListener("change", toggleNomineeDetails);
            nomineeNo.addEventListener("change", toggleNomineeDetails);

            toggleNomineeDetails();
        });

        //Automatically Display the Minor nominee Details if Nominee is Minor
        document.addEventListener("DOMContentLoaded", function () {
            // Get specific minor radio buttons using their unique IDs
            var minorYes = document.getElementById("IsNomineeMinor_0");
            var minorNo = document.getElementById("IsNomineeMinor_1");
            var minorDetails = document.getElementById("minorDetails");

            // Function to toggle minor details visibility
            function toggleMinorDetails() {
                if (minorYes.checked) {
                    minorDetails.style.display = "block"; // Show the section
                } else {
                    minorDetails.style.display = "none"; // Hide the section
                }
            }

            // Attach event listeners to minor radio buttons
            minorYes.addEventListener("change", toggleMinorDetails);
            minorNo.addEventListener("change", toggleMinorDetails);

            // Run on page load to check saved values (useful for pre-filled forms)
            toggleMinorDetails();
        });

        //Copy Personal Address or Communication Address to Nominee Address
        function copyAddressFrom(source) {
            var checkBoxPermanent = document.getElementById("<%= ckkCopyPersonaltoNomineeAddress.ClientID %>");
            var checkBoxAlternate = document.getElementById("<%= ckkCopyCommunicationtoNomineeAddress.ClientID %>");

            if (source === 'permanent') {
                checkBoxAlternate.checked = false; // Uncheck Alternate address checkbox
                if (checkBoxPermanent.checked) {
                    // Copy Personal Address (Textboxes) to Nominee Fields
                    document.getElementById("<%= Ind_txtNomineeCO.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalCo.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineeStreet.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalStreet.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineeArea.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalLocation.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineePO.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalPO.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineePincode.ClientID %>").value = document.getElementById("<%= Ind_txtPersonalPincode.ClientID %>").value;

                    // Copy and set country value
                    var countryValue = document.getElementById("<%= Ind_txtPersonalCountry.ClientID %>").value;
                    setDropdownValue("<%= Ind_ddlNomineeCountry.ClientID %>", countryValue);
                    document.getElementById("<%= Ind_ddlNomineeCountry.ClientID %>").dispatchEvent(new Event('change'));

                    // Wait for country dropdown to update before setting state
                    setTimeout(function () {
                        var stateValue = document.getElementById("<%= Ind_txtPersonalState.ClientID %>").value;
                        setDropdownValue("<%= Ind_ddlNomineeState.ClientID %>", stateValue);
                        document.getElementById("<%= Ind_ddlNomineeState.ClientID %>").dispatchEvent(new Event('change'));
                                
                        // Wait for state dropdown to populate districts before setting district
                        setTimeout(function () {
                            var districtValue = document.getElementById("<%= Ind_txtPersonalDistrict.ClientID %>").value;
                            setDropdownValue("<%= Ind_ddlNomineeDistrict.ClientID %>", districtValue);
                        }, 200); // Adjust delay if needed
                    
                    }, 200); // Adjust delay if needed

                } else {
                    clearAddressFields();
                }
            } else if (source === 'alternate') {
                checkBoxPermanent.checked = false; // Uncheck Permanent address checkbox
                if (checkBoxAlternate.checked) {
                    // Copy Communication Address (Dropdowns) to Nominee Address
                    document.getElementById("<%= Ind_txtNomineeCO.ClientID %>").value = document.getElementById("<%= Ind_txtCommunicationCO.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineeStreet.ClientID %>").value = document.getElementById("<%= Ind_txtCommunicationHouseNumber.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineeArea.ClientID %>").value = document.getElementById("<%= Ind_txtCommunicationArea.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineePO.ClientID %>").value = document.getElementById("<%= Ind_txtCommunicationPO.ClientID %>").value;
                    document.getElementById("<%= Ind_txtNomineePincode.ClientID %>").value = document.getElementById("<%= Ind_txtCommunicationPincode.ClientID %>").value;

                    // Copy and set country value
                    var countryValue = document.getElementById("<%= Ind_ddlCommunicationCountry.ClientID %>").value;
                    setDropdownValue("<%= Ind_ddlNomineeCountry.ClientID %>", countryValue);
                    document.getElementById("<%= Ind_ddlNomineeCountry.ClientID %>").dispatchEvent(new Event('change'));

                    // Wait for country dropdown to update before setting state
                    setTimeout(function () {
                        var stateValue = document.getElementById("<%= Ind_ddlCommunicationState.ClientID %>").value;
                        setDropdownValue("<%= Ind_ddlNomineeState.ClientID %>", stateValue);
                        document.getElementById("<%= Ind_ddlNomineeState.ClientID %>").dispatchEvent(new Event('change'));
                                
                        // Wait for state dropdown to populate districts before setting district
                        setTimeout(function () {
                            var districtValue = document.getElementById("<%= Ind_ddlCommunicationDistrict.ClientID %>").value;
                            setDropdownValue("<%= Ind_ddlNomineeDistrict.ClientID %>", districtValue);
                        }, 200); // Adjust delay if needed
                    
                    }, 200); // Adjust delay if needed

                } else {
                    clearAddressFields();
                }
            }
        }
        
        // Clear Nominee Address Fields
        function clearAddressFields() {
            document.getElementById("<%= Ind_txtNomineeCO.ClientID %>").value = "";
            document.getElementById("<%= Ind_txtNomineeStreet.ClientID %>").value = "";
            document.getElementById("<%= Ind_txtNomineeArea.ClientID %>").value = "";
            document.getElementById("<%= Ind_txtNomineePO.ClientID %>").value = "";
            document.getElementById("<%= Ind_txtNomineePincode.ClientID %>").value = "";

            document.getElementById("<%= Ind_ddlNomineeCountry.ClientID %>").selectedIndex = 0;
            document.getElementById("<%= Ind_ddlNomineeState.ClientID %>").selectedIndex = 0;
            document.getElementById("<%= Ind_ddlNomineeDistrict.ClientID %>").selectedIndex = 0;
        }

        //To Preview Image
        document.addEventListener("DOMContentLoaded", function () {
            function previewImage(input, imageId, labelId) {
                var file = input.files[0];
                var previewImageElement = document.getElementById(imageId);
                var errorLabel = document.getElementById(labelId);

                if (!previewImageElement || !errorLabel) {
                    console.error("Preview image element or error label not found!");
                    return;
                }

                // Reset preview and error message
                previewImageElement.style.display = "none";
                previewImageElement.src = "";
                errorLabel.innerText = "";

                if (!file) return;

                var fileExt = file.name.split('.').pop().toLowerCase();

                // Validate file type
                if (fileExt !== "jpg" && fileExt !== "jpeg" && fileExt !== "png") {
                    errorLabel.innerText = "Only JPG, JPEG, and PNG files are allowed.";
                    errorLabel.style.color = "red";
                    input.value = "";
                    return;
                }

                // Validate file size
                var fileSizeKB = file.size / 1024; // Convert bytes to KB
                if (fileSizeKB < 20 || fileSizeKB > 100) {
                    errorLabel.innerText = "File size must be between 20KB and 100KB.";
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


        //API Calling and auto fill form
        function verifyAadhaarData() {
            let aadhaar = document.getElementById('Ind_txtAadhar').value;
            let otp = document.getElementById('Ind_txtOTP').value;

            if (!aadhaar || !otp) {
                alert("Please enter both Aadhaar number and OTP.");
                return;
            }

            var apiUrl = `http://localhost:64114/api/WebApi/GetData?aadhaar=${aadhaar}&otp=${otp}`;

            fetch(apiUrl)
                .then((response) => {
                    if (!response.ok) {
                        throw new Error("Network response was not ok " + response.statusText);
                    }
                    return response.json();
                })
                .then((data) => {
                    console.log("KYC Data:", data);

                    document.getElementById('Ind_txtMobileNumber').value = data.mobile;
                    document.getElementById('Ind_txtFullName').value = data.full_name;
                    document.getElementById('Ind_txtAadhar').value = data.aadhaar_number;
                    document.getElementById('Ind_txtDOB').value = data.dob;
                    document.getElementById('Ind_txtAadharNo').value = data.aadhar;
                    document.getElementById('Ind_ddlGender').value = data.gender;
                    document.getElementById('Ind_txtFatherName').value = data.father_name;
                    document.getElementById('Ind_txtMotherName').value = data.mother_name;
                    document.getElementById('Ind_txtPersonalCo').value = data.co;
                    document.getElementById('Ind_txtPersonalStreet').value = data.street;
                    document.getElementById('Ind_txtPersonalLocation').value = data.loc;
                    document.getElementById('Ind_txtPersonalPO').value = data.po;
                    document.getElementById('Ind_txtPersonalCountry').value = data.country;
                    document.getElementById('Ind_txtPersonalState').value = data.state;
                    document.getElementById('Ind_txtPersonalDistrict').value = data.dist;
                    document.getElementById('Ind_txtPersonalPincode').value = data.pincode;
                    //document.getElementById('Ind_ddlPreferredBranch').value = data.pref_branch;
                    //document.getElementById('Ind_txtPanNumber').value = data.pan_number;
                    //document.getElementById('Ind_txtPanHolderName').value = data.pan_holder_name;
                    //document.getElementById('txtAddress').value = `${data.address.house}, ${data.address.street}, ${data.address.loc}, ${data.address.dist}, ${data.address.state}, ${data.address.country} - ${data.zip}`;
                    //document.getElementById('txtZip').value = data.zip;

                    //const base64Image = data.profile_image;
                    //const imageUrl = `data:image/jpeg;base64,${base64Image}`;

                    //document.getElementById('imgProfile').src = imageUrl;
                })
                .catch((error) => {
                    console.error("Error fetching KYC data:", error);
                    alert("Failed to fetch KYC data. Please check your inputs.");
                });
        }


        //Validate Personal Details Page/
        function ValidatePersonalDetails() {
            let accountType = $('#<%= Ind_ddlAccountType.ClientID %>').val();
            let mobileNumber = $('#<%= Ind_txtMobileNumber.ClientID %>').val();
            let email = $('#<%= Ind_txtEmail.ClientID %>').val();
            let aadharNumber = $('#<%= Ind_txtAadhar.ClientID %>').val();
            let otp = $('#<%= Ind_txtOTP.ClientID %>').val();
            let fullName = $('#<%= Ind_txtFullName.ClientID %>').val();
            let gender = $('#<%= Ind_ddlGender.ClientID %>').val();
            let dob = $('#<%= Ind_txtDOB.ClientID %>').val();
            let fatherName = $('#<%= Ind_txtFatherName.ClientID %>').val();
            let motherName = $('#<%= Ind_txtMotherName.ClientID %>').val();
            let personalCo = $('#<%= Ind_txtPersonalCo.ClientID %>').val();
            let personalStreet = $('#<%= Ind_txtPersonalStreet.ClientID %>').val();
            let personalLocation = $('#<%= Ind_txtPersonalLocation.ClientID %>').val();
            let personalPO = $('#<%= Ind_txtPersonalPO.ClientID %>').val();
            let personalCountry = $('#<%= Ind_txtPersonalCountry.ClientID %>').val();
            let personalState = $('#<%= Ind_txtPersonalState.ClientID %>').val();
            let personalDistrict = $('#<%= Ind_txtPersonalDistrict.ClientID %>').val();
            let personalPincode = $('#<%= Ind_txtPersonalPincode.ClientID %>').val();
            let preferredBranch = $('#<%= Ind_ddlPreferredBranch.ClientID %>').val();
            let panNumber = $('#<%= Ind_txtPanNumber.ClientID %>').val();
            let panHolderName = $('#<%= Ind_txtPanHolderName.ClientID %>').val();

            // Account Type Validation
            if (!accountType) {
                alert("Please select an account type.");
                return false;
            }

            // Mobile Number Validation
            if (!/^[789]\d{9}$/.test(mobileNumber)) {
                alert("Please enter a valid 10-digit mobile number starting with 7, 8, or 9.");
                return false;
            }

            // Email Validation
            if (!/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/.test(email)) {
                alert("Please enter a valid email address.");
                return false;
            }

            // Aadhaar Number Validation
            if (!/^\d{12}$/.test(aadharNumber)) {
                alert("Please enter a valid 12-digit Aadhaar number.");
                return false;
            }

            // OTP Validation
            if (!/^\d{6}$/.test(otp)) {
                alert("Please enter a valid 6-digit OTP.");
                return false;
            }

            // Full Name Validation
            if (!/^[a-zA-Z\s]+$/.test(fullName)) {
                alert("Please enter a valid full name (only letters and spaces allowed).");
                return false;
            }

            // Gender Validation
            if (!gender) {
                alert("Please select a gender.");
                return false;
            }

            // Date of Birth Validation
            if (!dob) {
                alert("Please enter your date of birth.");
                return false;
            }

            // Father's Name Validation
            if (!/^[a-zA-Z\s]+$/.test(fatherName)) {
                alert("Please enter a valid father's name (only letters and spaces allowed).");
                return false;
            }

            // Mother's Name Validation
            if (!/^[a-zA-Z\s]+$/.test(motherName)) {
                alert("Please enter a valid mother's name (only letters and spaces allowed).");
                return false;
            }

            // Personal Address Validations
            if (!personalCo) {
                alert("Please enter C/O details.");
                return false;
            }

            if (!/^[a-zA-Z0-9\s./-]+$/.test(personalStreet)) {
                alert("Please enter a valid street name.");
                return false;
            }

            if (!/^[a-zA-Z0-9\s.,/-]+$/.test(personalLocation)) {
                alert("Please enter a valid location.");
                return false;
            }

            if (!/^[a-zA-Z0-9\s.-]+$/.test(personalPO)) {
                alert("Please enter a valid Post Office (P.O) name.");
                return false;
            }

            if (!/^[a-zA-Z\s]+$/.test(personalCountry)) {
                alert("Please enter a valid country name.");
                return false;
            }

            if (!/^[a-zA-Z\s]+$/.test(personalState)) {
                alert("Please enter a valid state name.");
                return false;
            }

            if (!/^[a-zA-Z\s]+$/.test(personalDistrict)) {
                alert("Please enter a valid district name.");
                return false;
            }

            if (!/^\d{6}$/.test(personalPincode)) {
                alert("Please enter a valid 6-digit Pincode.");
                return false;
            }

            // Preferred Branch Validation
            if (!preferredBranch) {
                alert("Please select a preferred branch.");
                return false;
            }

            // PAN Number Validation
            if (!/^[A-Z]{5}[0-9]{4}[A-Z]$/.test(panNumber)) {
                alert("Please enter a valid PAN Number (e.g., ABCDE1234F).");
                return false;
            }

            // PAN Holder Name Validation
            if (!/^[A-Za-z\s.'-]+$/.test(panHolderName)) {
                alert("Please enter a valid PAN holder name.");
                return false;
            }

            return true; // If everything is valid
        }


        //Validate Alternate Details
        function ValidateAlternateDetails() {
            // Communication Address Fields
            let communicationCO = $('#<%= Ind_txtCommunicationCO.ClientID %>').val();
            let houseNumber = $('#<%= Ind_txtCommunicationHouseNumber.ClientID %>').val();
            let area = $('#<%= Ind_txtCommunicationArea.ClientID %>').val();
            let postOffice = $('#<%= Ind_txtCommunicationPO.ClientID %>').val();
            let country = $('#<%= Ind_ddlCommunicationCountry.ClientID %>').val();
            let state = $('#<%= Ind_ddlCommunicationState.ClientID %>').val();
            let district = $('#<%= Ind_ddlCommunicationDistrict.ClientID %>').val();
            let pincode = $('#<%= Ind_txtCommunicationPincode.ClientID %>').val();

            // Other Details Fields
            let occupation = $('#<%= Ind_ddlOccupation.ClientID %>').val();
            let religion = $('#<%= Ind_ddlReligion.ClientID %>').val();
            let caste = $('#<%= Ind_ddlCaste.ClientID %>').val();
            let annualIncome = $('#<%= Ind_ddlAnnualIncome.ClientID %>').val();
            let sourceIncome = $('#<%= Ind_ddlSourceIncome.ClientID %>').val();
            let netWorth = $('#<%= Ind_ddlNetWorth.ClientID %>').val();
            let placeOfBirth = $('#<%= Ind_txtPOB.ClientID %>').val();
            let countryOfBirth = $('#<%= Ind_ddlCOB.ClientID %>').val();
            let maritalStatus = $('#<%= Ind_ddlMaritalStatus.ClientID %>').val();
            let spouseName = $('#<%= Ind_txtSpouseName.ClientID %>').val();

            // Communication C/O Validation
            if (!/^[a-zA-Z0-9\s./-]+$/.test(communicationCO) || communicationCO === "") {
                alert("Please enter a valid Communication C/O.");
                return false;
            }

            // House Number/Street Validation
            if (!/^[a-zA-Z0-9\s.,/-]+$/.test(houseNumber) || houseNumber === "") {
                alert("Please enter a valid House Number/Street.");
                return false;
            }

            // Area/Locality Validation
            if (!/^[a-zA-Z0-9\s.,/-]+$/.test(area) || area === "") {
                alert("Please enter a valid Area/Locality.");
                return false;
            }

            // Post Office Validation
            if (!/^[a-zA-Z0-9\s.-]+$/.test(postOffice) || postOffice === "") {
                alert("Please enter a valid Post Office (P.O).");
                return false;
            }

            // Country, State, District Validation
            if (!country) {
                alert("Please select a Country.");
                return false;
            }
            if (!state) {
                alert("Please select a State.");
                return false;
            }
            if (!district) {
                alert("Please select a District.");
                return false;
            }

            // Pincode Validation
            if (!/^\d{6}$/.test(pincode) || pincode === "") {
                alert("Please enter a valid 6-digit Pincode.");
                return false;
            }

            // Occupation, Religion, Caste Validation
            if (!occupation) {
                alert("Please select an Occupation.");
                return false;
            }
            if (!religion) {
                alert("Please select a Religion.");
                return false;
            }
            if (!caste) {
                alert("Please select a Caste.");
                return false;
            }

            // Annual Income, Source of Income, Net Worth Validation
            if (!annualIncome) {
                alert("Please select an Annual Income range.");
                return false;
            }
            if (!sourceIncome) {
                alert("Please select a Source of Income.");
                return false;
            }
            if (!netWorth) {
                alert("Please select a Net Worth range.");
                return false;
            }

            // Place of Birth & Country of Birth Validation
            if (placeOfBirth === "") {
                alert("Please enter the Place of Birth.");
                return false;
            }
            if (!countryOfBirth) {
                alert("Please select a Country of Birth.");
                return false;
            }

            // Marital Status Validation
            if (!maritalStatus) {
                alert("Please select Marital Status.");
                return false;
            }

            // If Married, Spouse Name is required
            if (maritalStatus === "Married" && spouseName === "") {
                alert("Please enter Spouse Name.");
                return false;
            }

            return true;
        }

        function ValidateNomineeDetails() {
            let isValid = true;

            // Check if Nominee is Required (Yes/No)
            let nomineeRequired = $("input[name='<%= NomineeRequired.UniqueID %>']:checked").val();

            if (!nomineeRequired) {
                alert("Please select whether you want to add a nominee.");
                return false;
            }

            if (nomineeRequired === "Yes") {
                // Nominee Details Fields
                let nomineeName = $('#<%= Ind_txtNomineeName.ClientID %>').val();
                let nomineeRelation = $('#<%= Ind_ddlNomineeRelation.ClientID %>').val();
                let nomineeCO = $('#<%= Ind_txtNomineeCO.ClientID %>').val();
                let nomineeStreet = $('#<%= Ind_txtNomineeStreet.ClientID %>').val();
                let nomineeArea = $('#<%= Ind_txtNomineeArea.ClientID %>').val();
                let nomineePO = $('#<%= Ind_txtNomineePO.ClientID %>').val();
                let nomineeCountry = $('#<%= Ind_ddlNomineeCountry.ClientID %>').val();
                let nomineeState = $('#<%= Ind_ddlNomineeState.ClientID %>').val();
                let nomineeDistrict = $('#<%= Ind_ddlNomineeDistrict.ClientID %>').val();
                let nomineePincode = $('#<%= Ind_txtNomineePincode.ClientID %>').val();

                // Nominee Name Validation
                if (!/^[a-zA-Z\s]+$/.test(nomineeName) || nomineeName === "") {
                    alert("Please enter a valid Nominee Name (letters and spaces only).");
                    return false;
                }

                // Nominee Relation Validation
                if (!nomineeRelation) {
                    alert("Please select a Nominee Relation.");
                    return false;
                }

                // Nominee Address Validations
                if (!/^[a-zA-Z0-9\s./-]+$/.test(nomineeCO) || nomineeCO === "") {
                    alert("Please enter a valid Nominee C/O.");
                    return false;
                }

                if (!/^[a-zA-Z0-9\s.,/-]+$/.test(nomineeStreet) || nomineeStreet === "") {
                    alert("Please enter a valid Nominee House No./Street.");
                    return false;
                }

                if (!/^[a-zA-Z0-9\s.,/-]+$/.test(nomineeArea) || nomineeArea === "") {
                    alert("Please enter a valid Nominee Area/Locality.");
                    return false;
                }

                if (!/^[a-zA-Z0-9\s.-]+$/.test(nomineePO) || nomineePO === "") {
                    alert("Please enter a valid Nominee P.O.");
                    return false;
                }

                // Country, State, District Validation
                if (!nomineeCountry) {
                    alert("Please select Nominee Country.");
                    return false;
                }
                if (!nomineeState) {
                    alert("Please select Nominee State.");
                    return false;
                }
                if (!nomineeDistrict) {
                    alert("Please select Nominee District.");
                    return false;
                }

                // Pincode Validation
                if (!/^\d{6}$/.test(nomineePincode) || nomineePincode === "") {
                    alert("Please enter a valid 6-digit Nominee Pincode.");
                    return false;
                }

                // Is Nominee Minor
                let isNomineeMinor = $("input[name='<%= IsNomineeMinor.UniqueID %>']:checked").val();

                if (!isNomineeMinor) {
                    alert("Please specify if the nominee is a minor.");
                    return false;
                }

                if (isNomineeMinor === "Yes") {
                    let nomineeDOB = $('#<%= Ind_txtNomineeDOB.ClientID %>').val();
                    let nomineeGuardian = $('#<%= Ind_txtNomineeGuardian.ClientID %>').val();

                    if (nomineeDOB === "") {
                        alert("Please enter the Nominee's Date of Birth.");
                        return false;
                    }

                    if (!/^[a-zA-Z\s]+$/.test(nomineeGuardian) || nomineeGuardian === "") {
                        alert("Please enter a valid Guardian Name (letters and spaces only).");
                        return false;
                    }
                }

                // Nominee Name on Passbook
                let Ind_NomineeOnPassbook = $("input[name='<%= Ind_NomineeOnPassbook.UniqueID %>']:checked").val();

                if (!Ind_NomineeOnPassbook) {
                    alert("Please specify whether the nominee's name should be printed on the passbook.");
                    return false;
                }
            }

            return true;
        }

        function ValidateDocumentDetails() {
            let isValid = true;

            // File Inputs
            let Ind_CustomerPhoto = document.getElementById('<%= Ind_CustomerPhoto.ClientID %>').files[0];
            let Ind_CustomerSignature = document.getElementById('<%= Ind_CustomerSignature.ClientID %>').files[0];
            let Ind_AadhaarCard = document.getElementById('<%= Ind_AadhaarCard.ClientID %>').files[0];
            let Ind_CommAddressProof = document.getElementById('<%= Ind_CommAddressProof.ClientID %>').files[0];

            // Dropdown Input
            let addressProof = document.getElementById('<%= Ind_ddlAddressProof.ClientID %>').value;

            //Customer Photo Validate
            if (!Ind_CustomerPhoto) {
                alert("Upload Customer Photo.");
                return false;
            }

            //Customer Signature Validate
            if (!Ind_CustomerSignature) {
                alert("Upload Customer Signature.");
                return false;
            }

            //Aadhar Card Validate
            if (!Ind_AadhaarCard) {
                alert("Upload Aadhar Card.");
                return false;
            }

            // Address Proof Selection Validation
            if (!addressProof) {
                alert("Please select an Address Proof.");
                return false;
            }

            //Address Proof Validate
            if (!Ind_CommAddressProof) {
                alert("Upload Address Proof Document.");
                return false;
            }

            return true;
        }

        function ValidateAndSubmit() {
            let isValid = ValidateDocumentDetails();

            if (!isValid) {
                console.log("Step 4 validation failed.");
                return false; // Stop form submission
            }

            console.log("Step 4 validation passed. Proceeding with submission.");
            return true; // Allow form submission
        }

    </script>

</body>

</html>