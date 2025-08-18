<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Landing Page.aspx.cs" Inherits="Trust_Project.Landing_Page" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Bank Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" />
    <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8fbff;
        }
        .container-box {
            width: 100%;
            max-width: 700px; /* Increased width for better spacing */
            padding: 30px;
            border-radius: 10px;
            background-color: white;
            text-align: center;
            box-shadow: 0px 10px 20px rgba(0, 0, 0, 0.2); /* Shadow on all sides */
        }
        .card-container {
            display: flex;
            justify-content: space-between;
            align-items: stretch; /* Ensures equal height */
            gap: 20px;
            margin-top: 30px;
            flex-wrap: nowrap; /* Prevents wrapping to next row */
        }
        .card {
            flex: 1; /* Ensures all cards take equal width */
            max-width: 220px; /* Prevents excessive stretching */
            text-align: center;
            padding: 20px;
            border-radius: 10px;
            background-color: white;
            box-shadow: 0px 4px 10px rgba(0.15, 0.15, 0.15, 0.15);
            transition: 0.3s ease-in-out;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            justify-content: center; /* Centers content */
            align-items: center;
        }
        .card:hover {
            background-color: #e3f2fd; /* Light blue background on hover */
            box-shadow: 0px 6px 15px rgba(0.2, 0.2, 0.2, 0.2);
            transform: scale(1.05);
        }
        .icon {
            font-size: 40px;
            color: #007bff;
            transition: 0.3s;
        }
        .card:hover .icon {
            color: #0056b3; /* Darker blue on hover */
        }
    </style>
</head>
    <body>
        <form id="form1" runat="server">
            <div class="container-box">
                <h3>ICICI Login</h3>
                <div class="card-container">
                    <div class="card" onclick="window.location.href='KYC_Form.aspx';" style="cursor: pointer;">
                        <i class="bi bi-person-fill icon"></i>
                        <h5>Open Bank Account</h5>
                    </div>
                    <div class="card" onclick="window.location.href='/Header/Client_Bank_Config.aspx';" style="cursor: pointer;">
                        <i class="bi bi-person-fill icon"></i>
                        <h5>Bank Admin</h5>
                    </div>
                    <div class="card" style="cursor: pointer;">
                        <i class="bi bi-person-fill icon"></i>
                        <h5>Office User</h5>
                    </div>
                </div>
            </div>
        </form>
    </body>
</html>
