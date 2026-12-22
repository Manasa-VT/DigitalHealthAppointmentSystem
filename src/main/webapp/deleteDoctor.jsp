<%@ page import="digitalHealth.DeleteDoctor" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Delete Doctor - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #e3f2fd, #f8fcff);
        }

        /* NAVBAR */

        .navbar {
            background: #0796d8;
            color: white;

            padding: 18px 8%;

            display: flex;
            justify-content: space-between;
            align-items: center;

            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .nav-links a {
            color: white;
            text-decoration: none;

            margin-left: 25px;

            font-size: 15px;
        }

        .nav-links a:hover {
            text-decoration: underline;
        }


        /* MAIN */

        .container {
            width: 90%;
            max-width: 520px;

            margin: 65px auto;
        }


        /* CARD */

        .card {
            background: white;

            padding: 40px;

            border-radius: 20px;

            text-align: center;

            box-shadow:
                0 10px 30px rgba(0,0,0,0.12);
        }


        /* DELETE ICON */

        .delete-icon {

            width: 75px;
            height: 75px;

            margin: 0 auto 18px;

            border-radius: 50%;

            background: #ffe5e5;

            color: #d32f2f;

            display: flex;

            justify-content: center;
            align-items: center;

            font-size: 38px;

            font-weight: bold;
        }


        /* HEADING */

        h1 {
            color: #087fb8;

            font-size: 30px;

            margin-bottom: 10px;
        }


        .subtitle {
            color: #777;

            font-size: 14px;

            line-height: 1.6;

            margin-bottom: 30px;
        }


        /* FORM */

        .form-group {
            text-align: left;

            margin-bottom: 20px;
        }


        label {
            display: block;

            margin-bottom: 8px;

            color: #333;

            font-weight: bold;
        }


        input {
            width: 100%;

            padding: 14px;

            border: 1px solid #ccd9df;

            border-radius: 9px;

            font-size: 15px;

            outline: none;
        }


        input:focus {

            border-color: #0796d8;

            box-shadow:
                0 0 6px rgba(7,150,216,0.20);
        }


        /* DELETE BUTTON */

        .delete-btn {

            width: 100%;

            padding: 14px;

            border: none;

            border-radius: 9px;

            background: #d32f2f;

            color: white;

            font-size: 17px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }


        .delete-btn:hover {

            background: #b71c1c;

            transform: translateY(-1px);
        }


        /* SUCCESS */

        .success {

            margin-bottom: 20px;

            padding: 14px;

            border-radius: 9px;

            background: #dff6e5;

            color: #18733a;

            font-weight: bold;
        }


        /* ERROR */

        .error {

            margin-bottom: 20px;

            padding: 14px;

            border-radius: 9px;

            background: #ffe1e1;

            color: #b30000;

            font-weight: bold;
        }


        /* BACK */

        .back {

            margin-top: 25px;
        }


        .back a {

            color: #0796d8;

            text-decoration: none;

            font-weight: bold;

            font-size: 14px;
        }


        .back a:hover {

            text-decoration: underline;
        }


        /* MOBILE */

        @media(max-width:600px) {

            .navbar {

                flex-direction: column;

                gap: 12px;

                padding: 15px;
            }

            .logo {

                font-size: 21px;
            }

            .nav-links {

                text-align: center;
            }

            .nav-links a {

                margin: 5px 8px;

                font-size: 12px;
            }

            .container {

                width: 94%;

                margin: 35px auto;
            }

            .card {

                padding: 30px 20px;
            }

            h1 {

                font-size: 26px;
            }

        }

    </style>

</head>


<body>


<!-- NAVIGATION BAR -->

<div class="navbar">

    <div class="logo">
        Digital Health
    </div>


    <div class="nav-links">

        <a href="index.jsp">
            Home
        </a>

        <a href="displayDoctor.jsp">
            Doctors
        </a>

        <a href="dashboard.jsp">
            Dashboard
        </a>

    </div>

</div>



<!-- MAIN -->

<div class="container">

    <div class="card">


        <div class="delete-icon">
            -
        </div>


        <h1>
            Delete Doctor
        </h1>


        <p class="subtitle">
            Remove a doctor from the Digital Health system.
            Please enter the correct Doctor ID before deleting.
        </p>


<%

if ("POST".equalsIgnoreCase(request.getMethod())) {

    try {

        int doctorId =
            Integer.parseInt(
                request.getParameter("doctor_id")
            );


        boolean deleted =
            DeleteDoctor.deleteDoctor(doctorId);


        if (deleted) {

%>

            <div class="success">
                Doctor deleted successfully!
            </div>

<%

        } else {

%>

            <div class="error">
                Doctor not found or delete failed.
            </div>

<%

        }

    } catch (Exception e) {

%>

        <div class="error">
            Error: <%= e.getMessage() %>
        </div>

<%

    }

}

%>


        <form method="post">

            <div class="form-group">

                <label>
                    Doctor ID
                </label>

                <input
                    type="number"
                    name="doctor_id"
                    placeholder="Enter Doctor ID"
                    required>

            </div>


            <button
                type="submit"
                class="delete-btn">

                Delete Doctor

            </button>

        </form>


        <div class="back">

            <a href="displayDoctor.jsp">
                Back to Doctors
            </a>

        </div>


    </div>

</div>


</body>

</html>