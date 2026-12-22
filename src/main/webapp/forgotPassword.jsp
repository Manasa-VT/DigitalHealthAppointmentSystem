<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Forgot Password - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f9fc;
        }

        .container {
            width: 90%;
            max-width: 450px;
            margin: 70px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.10);
        }

        h1 {
            text-align: center;
            color: #087ea4;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        label {
            display: block;
            color: #555;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .password-box {
            position: relative;
            width: 100%;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-bottom: 18px;
            border: 1px solid #ccd9df;
            border-radius: 7px;
            font-size: 15px;
        }

        .password-box input {
            padding-right: 45px;
        }

        input:focus {
            outline: none;
            border-color: #008cff;
        }

        /* REMOVE BROWSER'S EXTRA PASSWORD EYE */

        input[type="password"]::-ms-reveal,
        input[type="password"]::-ms-clear {
            display: none;
        }

        /* OUR ONE EYE BUTTON */

        .eye-button {
            position: absolute;
            right: 10px;
            top: 12px;
            border: none;
            background: transparent;
            cursor: pointer;
            font-size: 18px;
            padding: 0;
        }

        .reset-btn {
            width: 100%;
            padding: 13px;
            border: none;
            border-radius: 7px;
            background: #008cff;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .reset-btn:hover {
            background: #0072cc;
        }

        .back {
            text-align: center;
            margin-top: 20px;
        }

        .back a {
            color: #087ea4;
            text-decoration: none;
            font-weight: bold;
        }

        .message {
            text-align: center;
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 7px;
            font-weight: bold;
        }

        .success {
            background: #e1f7e9;
            color: #16833c;
        }

        .error {
            background: #ffe1e1;
            color: #b30000;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>Reset Password</h1>

        <p class="subtitle">
            Enter your email and create a new password
        </p>

<%

String message = "";
String messageClass = "";

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String email = request.getParameter("email");
    String newPassword = request.getParameter("newPassword");
    String confirmPassword = request.getParameter("confirmPassword");

    if (email == null || email.trim().isEmpty() ||
        newPassword == null || newPassword.trim().isEmpty() ||
        confirmPassword == null || confirmPassword.trim().isEmpty()) {

        message = "Please fill all fields.";
        messageClass = "error";

    }

    else if (!newPassword.equals(confirmPassword)) {

        message = "Passwords do not match.";
        messageClass = "error";

    }

    else {

        Connection con = null;
        PreparedStatement ps = null;

        try {

            Class.forName("org.postgresql.Driver");

            con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String updateSql =
                "UPDATE patient SET password = ? WHERE email = ?";

            ps = con.prepareStatement(updateSql);

            ps.setString(1, newPassword.trim());
            ps.setString(2, email.trim());

            int result = ps.executeUpdate();

            if (result > 0) {

                message = "Password reset successfully!";
                messageClass = "success";

            }

            else {

                message = "Email address not found.";
                messageClass = "error";

            }

        }

        catch (Exception e) {

            message = "Error: " + e.getMessage();
            messageClass = "error";

        }

        finally {

            try {
                if (ps != null)
                    ps.close();
            }
            catch (Exception e) {}

            try {
                if (con != null)
                    con.close();
            }
            catch (Exception e) {}

        }

    }

}

%>

<%

if (!message.isEmpty()) {

%>

    <div class="message <%= messageClass %>">
        <%= message %>
    </div>

<%

}

%>


<form method="post">

    <!-- EMAIL -->

    <label>
        Email
    </label>

    <input
        type="email"
        name="email"
        placeholder="Enter your registered email"
        autocomplete="email"
        required
    >


    <!-- NEW PASSWORD -->

    <label>
        New Password
    </label>

    <div class="password-box">

        <input
            type="password"
            id="newPassword"
            name="newPassword"
            placeholder="Enter new password"
            autocomplete="new-password"
            required
        >

        <button
            type="button"
            class="eye-button"
            onclick="togglePassword('newPassword', this)"
        >
            👁️
        </button>

    </div>


    <!-- CONFIRM PASSWORD -->

    <label>
        Confirm Password
    </label>

    <div class="password-box">

        <input
            type="password"
            id="confirmPassword"
            name="confirmPassword"
            placeholder="Confirm new password"
            autocomplete="new-password"
            required
        >

        <button
            type="button"
            class="eye-button"
            onclick="togglePassword('confirmPassword', this)"
        >
            👁️
        </button>

    </div>


    <!-- RESET BUTTON -->

    <button
        type="submit"
        class="reset-btn"
    >
        Reset Password
    </button>

</form>


<div class="back">

    <a href="loginPatient.jsp">
        ← Back to Login
    </a>

</div>


    </div>

</div>


<!-- SHOW / HIDE PASSWORD -->

<script>

function togglePassword(passwordId, button) {

    var password =
        document.getElementById(passwordId);

    if (password.type === "password") {

        password.type = "text";
        button.innerHTML = "🙈";

    }

    else {

        password.type = "password";
        button.innerHTML = "👁️";

    }

}

</script>


</body>

</html>