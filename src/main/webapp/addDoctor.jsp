<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Doctor - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f4f9fc;
            color: #333;
        }

        .container {
            width: 90%;
            max-width: 650px;
            margin: 40px auto;
        }

        .card {
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.10);
        }

        h1 {
            text-align: center;
            color: #087ea4;
            font-size: 32px;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
            font-size: 16px;
        }

        label {
            display: block;
            color: #444;
            font-weight: bold;
            margin-bottom: 8px;
            margin-top: 18px;
        }

        input,
        select {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccd9df;
            border-radius: 7px;
            font-size: 15px;
            outline: none;
            background: white;
        }

        input:focus,
        select:focus {
            border-color: #008cff;
            box-shadow: 0 0 5px rgba(0,140,255,0.20);
        }

        select {
            cursor: pointer;
            color: #555;
            appearance: auto;
        }

        .add-btn {
            width: 100%;
            padding: 14px;
            margin-top: 28px;
            border: none;
            border-radius: 7px;
            background: #00a8cc;
            color: white;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
        }

        .add-btn:hover {
            background: #007ea7;
        }

        .links {
            text-align: center;
            margin-top: 22px;
        }

        .links a {
            color: #087ea4;
            text-decoration: none;
            font-weight: bold;
            margin: 0 10px;
        }

        .links a:hover {
            text-decoration: underline;
        }

        @media (max-width: 600px) {

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .card {
                padding: 25px 20px;
            }

            h1 {
                font-size: 28px;
            }
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>Add Doctor</h1>

        <p class="subtitle">
            Enter doctor details and availability
        </p>

        <form action="addDoctor" method="post">

            <!-- NAME -->

            <label>Doctor Name</label>

            <input
                type="text"
                name="name"
                placeholder="Enter doctor name"
                required
            >


            <!-- SPECIALIZATION -->

            <label>Specialization</label>

            <input
                type="text"
                name="specialization"
                placeholder="Example: Cardiologist"
                required
            >


            <!-- EMAIL -->

            <label>Email</label>

            <input
                type="email"
                name="email"
                placeholder="Enter doctor email"
                required
            >


            <!-- PHONE -->

            <label>Phone</label>

            <input
                type="tel"
                name="phone"
                placeholder="Enter phone number"
                required
            >


            <!-- QUALIFICATION -->

            <label>Qualification</label>

            <input
                type="text"
                name="qualification"
                placeholder="Example: MBBS, MD"
                required
            >


            <!-- EXPERIENCE -->

            <label>Experience</label>

            <input
                type="text"
                name="experience"
                placeholder="Years of experience"
                required
            >


            <!-- GENDER -->

            <label>Gender</label>

            <select name="gender" required>

                <option value="">
                    Select Gender
                </option>

                <option value="Male">
                    Male
                </option>

                <option value="Female">
                    Female
                </option>

                <option value="Other">
                    Other
                </option>

            </select>


            <!-- AVAILABILITY -->

            <label>Availability</label>

            <select name="availability" required>

                <option value="">
                    Select Date & Time
                </option>

                <option value="Mon-Sat 10:00 AM - 1:00 PM">
                    Mon-Sat | 10:00 AM - 1:00 PM
                </option>

                <option value="Mon-Sat 12:00 PM - 1:00 PM">
                    Mon-Sat | 12:00 PM - 1:00 PM
                </option>

                <option value="Mon-Fri 2:00 PM - 8:00 PM">
                    Mon-Fri | 2:00 PM - 8:00 PM
                </option>

                <option value="Mon-Fri 10:00 AM - 7:00 PM">
                    Mon-Fri | 10:00 AM - 7:00 PM
                </option>

            </select>


            <!-- ADD DOCTOR -->

            <button
                type="submit"
                class="add-btn">

                + Add Doctor

            </button>

        </form>


        <div class="links">

            <a href="displayDoctor.jsp">
                View Doctors
            </a>

            |

            <a href="index.jsp">
                Back to Home
            </a>

        </div>

    </div>

</div>

</body>

</html>