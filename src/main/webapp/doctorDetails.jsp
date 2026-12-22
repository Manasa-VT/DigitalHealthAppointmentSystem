<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Doctor Details - Digital Health</title>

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

        /* NAVBAR */

        .navbar {
            background: linear-gradient(135deg, #008cff, #00b4d8);
            padding: 18px 7%;

            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: white;
            font-size: 25px;
            font-weight: bold;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            font-weight: bold;
        }

        .nav-links a:hover {
            text-decoration: underline;
        }


        /* HEADER */

        .page-header {
            text-align: center;
            padding: 40px 20px 25px;
        }

        .page-header h1 {
            color: #087ea4;
            font-size: 34px;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #666;
            font-size: 15px;
        }


        /* DOCTOR CARD */

        .doctor-container {
            width: 90%;
            max-width: 700px;

            margin: 20px auto 50px;
        }

        .doctor-card {
            background: white;

            border-radius: 18px;

            padding: 35px;

            box-shadow: 0 8px 25px rgba(0,0,0,0.10);
        }


        /* DOCTOR ICON */

        .doctor-icon {
            width: 90px;
            height: 90px;

            margin: 0 auto 20px;

            border-radius: 50%;

            background: #e1f5fe;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 48px;
        }


        .doctor-name {
            text-align: center;

            color: #087ea4;

            font-size: 27px;

            margin-bottom: 8px;
        }

        .specialization {
            text-align: center;

            color: #008cff;

            font-size: 17px;

            font-weight: bold;

            margin-bottom: 25px;
        }


        /* DETAILS */

        .details {
            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 15px;
        }

        .detail-box {
            background: #f7fbfd;

            border: 1px solid #e1edf2;

            border-radius: 10px;

            padding: 16px;
        }

        .label {
            display: block;

            color: #777;

            font-size: 13px;

            margin-bottom: 7px;
        }

        .value {
            color: #333;

            font-size: 15px;

            font-weight: bold;

            word-break: break-word;
        }


        /* AVAILABILITY */

        .availability {
            display: inline-block;

            background: #e1f7e9;

            color: #16833c;

            padding: 7px 12px;

            border-radius: 20px;

            font-size: 13px;

            font-weight: bold;
        }


        /* BUTTONS */

        .buttons {
            text-align: center;

            margin-top: 30px;
        }

        .book-btn {
            display: inline-block;

            background: #008cff;

            color: white;

            text-decoration: none;

            padding: 12px 22px;

            border-radius: 8px;

            font-weight: bold;

            margin: 5px;
        }

        .book-btn:hover {
            background: #0072cc;
        }

        .back-btn {
            display: inline-block;

            background: #087ea4;

            color: white;

            text-decoration: none;

            padding: 12px 22px;

            border-radius: 8px;

            font-weight: bold;

            margin: 5px;
        }

        .back-btn:hover {
            background: #055d78;
        }


        /* ERROR */

        .error {
            background: #ffe1e1;

            color: #b30000;

            padding: 20px;

            border-radius: 10px;

            text-align: center;

            font-weight: bold;
        }


        /* FOOTER */

        footer {
            background: #073b4c;

            color: white;

            text-align: center;

            padding: 22px;
        }

        footer p {
            margin: 5px;
        }


        /* MOBILE */

        @media (max-width: 600px) {

            .navbar {
                flex-direction: column;

                gap: 15px;

                text-align: center;
            }

            .nav-links a {
                margin: 0 7px;

                font-size: 13px;
            }

            .page-header h1 {
                font-size: 28px;
            }

            .doctor-card {
                padding: 25px 18px;
            }

            .details {
                grid-template-columns: 1fr;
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

        <a href="index.jsp">
            Home
        </a>

        <a href="displayDoctor.jsp">
            Doctors
        </a>

        <a href="displayAppointment.jsp">
            Appointments
        </a>

    </div>

</div>


<!-- PAGE HEADER -->

<div class="page-header">

    <h1>
        Doctor Details
    </h1>

    <p>
        View complete information about your selected doctor
    </p>

</div>


<!-- DOCTOR DETAILS -->

<div class="doctor-container">

<%

    Connection con = null;

    PreparedStatement ps = null;

    ResultSet rs = null;

    try {

        String id = request.getParameter("doctor_id");


        if (id == null || id.trim().isEmpty()) {

%>

            <div class="error">

                Doctor ID is missing.

            </div>

<%

        } else {

            int doctorId = Integer.parseInt(id);


            Class.forName("org.postgresql.Driver");


            con = DriverManager.getConnection(

                "jdbc:postgresql://localhost:5432/health_appointment",

                "postgres",

                "123"

            );


            String sql =
                "SELECT * FROM doctor WHERE doctor_id = ?";


            ps = con.prepareStatement(sql);

            ps.setInt(1, doctorId);


            rs = ps.executeQuery();


            if (rs.next()) {

%>


        <div class="doctor-card">


            <!-- DOCTOR ICON -->

            <div class="doctor-icon">
                Doctor
            </div>


            <!-- NAME -->

            <h2 class="doctor-name">

                <%= rs.getString("name") %>

            </h2>


            <!-- SPECIALIZATION -->

            <div class="specialization">

                <%= rs.getString("specialization") %>

            </div>


            <!-- DETAILS -->

            <div class="details">


                <!-- DOCTOR ID -->

                <div class="detail-box">

                    <span class="label">
                        Doctor ID
                    </span>

                    <span class="value">

                        <%= rs.getInt("doctor_id") %>

                    </span>

                </div>


                <!-- QUALIFICATION -->

                <div class="detail-box">

                    <span class="label">
                        Qualification
                    </span>

                    <span class="value">

                        <%= rs.getString("qualification") %>

                    </span>

                </div>


                <!-- EXPERIENCE -->

                <div class="detail-box">

                    <span class="label">
                        Experience
                    </span>

                    <span class="value">

                        <%= rs.getString("experience") %>

                    </span>

                </div>


                <!-- GENDER -->

                <div class="detail-box">

                    <span class="label">
                        Gender
                    </span>

                    <span class="value">

                        <%= rs.getString("gender") %>

                    </span>

                </div>


                <!-- EMAIL -->

                <div class="detail-box">

                    <span class="label">
                        Email
                    </span>

                    <span class="value">

                        <%= rs.getString("email") %>

                    </span>

                </div>


                <!-- PHONE -->

                <div class="detail-box">

                    <span class="label">
                        Phone
                    </span>

                    <span class="value">

                        <%= rs.getString("phone") %>

                    </span>

                </div>


                <!-- AVAILABILITY -->

                <div class="detail-box">

                    <span class="label">
                        Availability
                    </span>

                    <span class="value">

                        <span class="availability">

                            <%= rs.getString("availability") %>

                        </span>

                    </span>

                </div>


            </div>


            <!-- BUTTONS -->

            <div class="buttons">


                <a
                    href="bookAppointment.jsp?doctor_id=<%= rs.getInt("doctor_id") %>"
                    class="book-btn">

                    Book Appointment

                </a>


                <a
                    href="displayDoctor.jsp"
                    class="back-btn">

                    Back to Doctors

                </a>


            </div>


        </div>


<%

            } else {

%>


        <div class="error">

            Doctor not found.

        </div>


<%

            }

        }

    }
    catch (Exception e) {

%>


        <div class="error">

            Error:

            <%= e.getMessage() %>

        </div>


<%

    }
    finally {

        try {

            if (rs != null)
                rs.close();

        } catch (Exception e) {}


        try {

            if (ps != null)
                ps.close();

        } catch (Exception e) {}


        try {

            if (con != null)
                con.close();

        } catch (Exception e) {}

    }

%>

</div>


<!-- FOOTER -->

<footer>

    <p>
        Digital Health Appointment System
    </p>

    <p>
        Your Health, Our Priority
    </p>

</footer>


</body>

</html>