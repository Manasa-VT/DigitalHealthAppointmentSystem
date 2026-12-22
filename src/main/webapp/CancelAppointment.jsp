<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Cancel Appointment - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #e3f2fd, #f5fbff);
        }

        /* NAVBAR */

        .navbar {
            background: linear-gradient(135deg, #087fc1, #08a4df);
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

        .nav-links {
            display: flex;
            gap: 12px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;

            font-size: 14px;
            font-weight: bold;

            padding: 8px 12px;
            border-radius: 8px;
        }

        .nav-links a:hover {
            background: rgba(255,255,255,0.20);
        }


        /* MAIN CONTAINER */

        .container {
            width: 90%;
            max-width: 550px;

            margin: 55px auto;
        }


        /* CARD */

        .card {
            background: white;

            padding: 40px;

            border-radius: 20px;

            box-shadow:
                0 10px 30px rgba(0,0,0,0.10);

            text-align: center;
        }


        /* ICON */

        .icon {
            width: 70px;
            height: 70px;

            margin: 0 auto 20px;

            background: #ffe8e8;
            color: #e53935;

            border-radius: 50%;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 30px;
            font-weight: bold;
        }


        h1 {
            color: #087fb8;

            margin-bottom: 10px;

            font-size: 30px;
        }


        .subtitle {
            color: #777;

            margin-bottom: 28px;

            font-size: 14px;

            line-height: 1.5;
        }


        /* WARNING */

        .warning {
            background: #fff5e5;

            color: #8a5a00;

            padding: 14px;

            border-radius: 9px;

            margin-bottom: 25px;

            font-size: 13px;

            line-height: 1.5;

            border-left: 4px solid #f0ad4e;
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

            font-size: 14px;
        }


        input[type="number"] {
            width: 100%;

            padding: 14px;

            border: 1px solid #ccd9df;

            border-radius: 9px;

            font-size: 15px;

            outline: none;
        }


        input[type="number"]:focus {
            border-color: #0796d8;

            box-shadow:
                0 0 5px rgba(7,150,216,0.25);
        }


        /* BUTTON */

        .cancel-btn {
            width: 100%;

            padding: 14px;

            border: none;

            border-radius: 9px;

            background: #e53935;

            color: white;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            transition: 0.3s;
        }


        .cancel-btn:hover {
            background: #c62828;
        }


        /* BACK LINK */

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

        @media (max-width: 600px) {

            .navbar {
                flex-direction: column;

                gap: 14px;

                padding: 15px;
            }

            .logo {
                font-size: 21px;
            }

            .nav-links {
                gap: 3px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .nav-links a {
                font-size: 12px;
                padding: 7px 8px;
            }

            .container {
                width: 94%;
                margin: 30px auto;
            }

            .card {
                padding: 30px 20px;
            }

            h1 {
                font-size: 25px;
            }

        }

    </style>

</head>


<body>


<!-- NAVBAR -->

<div class="navbar">

    <div class="logo">
        Digital Health
    </div>

    <div class="nav-links">

        <a href="dashboard.jsp">
            Dashboard
        </a>

        <a href="displayDoctor.jsp">
            Doctors
        </a>

        <a href="displayAppointment.jsp">
            Appointments
        </a>

        <a href="profile.jsp">
            Profile
        </a>

    </div>

</div>


<!-- MAIN -->

<div class="container">

    <div class="card">


        <!-- SIMPLE X ICON -->

        <div class="icon">
            X
        </div>


        <h1>
            Cancel Appointment
        </h1>


        <p class="subtitle">
            Cancel your scheduled healthcare appointment
        </p>


        <!-- WARNING -->

        <div class="warning">

            Please make sure you enter the correct
            Appointment ID before cancelling.

        </div>


        <!-- FORM -->

        <form action="CancelAppointment" method="post">


            <div class="form-group">

                <label>
                    Appointment ID
                </label>

                <input
                    type="number"
                    name="appointment_id"
                    placeholder="Enter Appointment ID"
                    required>

            </div>


            <button
                type="submit"
                class="cancel-btn">

                Cancel Appointment

            </button>


        </form>


        <!-- BACK -->

        <div class="back">

            <a href="displayAppointment.jsp">
                Back to My Appointments
            </a>

        </div>


    </div>

</div>


</body>

</html>