<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Doctor - Digital Health</title>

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


        /* FORM CONTAINER */

        .form-container {
            width: 90%;
            max-width: 700px;

            margin: 20px auto 50px;

            background: white;

            padding: 35px;

            border-radius: 18px;

            box-shadow: 0 8px 25px rgba(0,0,0,0.10);
        }


        /* FORM GROUP */

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;

            color: #087ea4;

            font-size: 15px;

            font-weight: bold;

            margin-bottom: 8px;
        }

        .form-group input,
        .form-group select {
            width: 100%;

            padding: 13px;

            border: 1px solid #ccd9df;

            border-radius: 7px;

            font-size: 15px;

            outline: none;

            background: white;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #008cff;

            box-shadow: 0 0 5px rgba(0,140,255,0.20);
        }


        /* DOCTOR ID */

        .readonly {
            background: #eeeeee !important;
            cursor: not-allowed;
        }


        /* UPDATE BUTTON */

        .update-btn {
            width: 100%;

            padding: 14px;

            border: none;

            border-radius: 8px;

            background: #00a8cc;

            color: white;

            font-size: 16px;

            font-weight: bold;

            cursor: pointer;

            margin-top: 10px;
        }

        .update-btn:hover {
            background: #007ea7;
        }


        /* BACK BUTTON */

        .back-btn {
            display: block;

            width: 100%;

            text-align: center;

            background: #087ea4;

            color: white;

            padding: 13px;

            text-decoration: none;

            border-radius: 8px;

            font-weight: bold;

            margin-top: 12px;
        }

        .back-btn:hover {
            background: #055d78;
        }


        /* ERROR */

        .error {
            width: 90%;
            max-width: 700px;

            margin: 30px auto;

            background: #ffe1e1;

            color: #b30000;

            padding: 20px;

            border-radius: 10px;

            text-align: center;

            font-weight: bold;
        }


        /* SUCCESS */

        .success {
            width: 90%;
            max-width: 700px;

            margin: 30px auto;

            background: #e1f7e9;

            color: #16833c;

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

            margin-top: 20px;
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

            .form-container {
                padding: 25px 18px;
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
        Edit Doctor
    </h1>

    <p>
        Update doctor information
    </p>

</div>


<%

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {

    Class.forName("org.postgresql.Driver");

    con = DriverManager.getConnection(

        "jdbc:postgresql://localhost:5432/health_appointment",

        "postgres",

        "123"

    );


    /* =========================
       UPDATE DOCTOR
       ========================= */

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        int doctorId =
            Integer.parseInt(
                request.getParameter("doctor_id")
            );

        String name =
            request.getParameter("name");

        String specialization =
            request.getParameter("specialization");

        String qualification =
            request.getParameter("qualification");

        int experience =
            Integer.parseInt(
                request.getParameter("experience")
            );

        String gender =
            request.getParameter("gender");

        String email =
            request.getParameter("email");

        String phone =
            request.getParameter("phone");

        String availability =
            request.getParameter("availability");


        String updateSql =
            "UPDATE doctor SET " +
            "name=?, " +
            "specialization=?, " +
            "qualification=?, " +
            "experience=?, " +
            "gender=?, " +
            "email=?, " +
            "phone=?, " +
            "availability=? " +
            "WHERE doctor_id=?";


        ps = con.prepareStatement(updateSql);


        ps.setString(1, name);

        ps.setString(2, specialization);

        ps.setString(3, qualification);

        ps.setInt(4, experience);

        ps.setString(5, gender);

        ps.setString(6, email);

        ps.setString(7, phone);

        ps.setString(8, availability);

        ps.setInt(9, doctorId);


        int result =
            ps.executeUpdate();


        if (result > 0) {

            response.sendRedirect(
                "displayDoctor.jsp"
            );

            return;

        }

    }


    /* =========================
       GET DOCTOR DETAILS
       ========================= */

    String id =
        request.getParameter("doctor_id");


    if (id == null || id.trim().isEmpty()) {

%>

        <div class="error">

            Doctor ID is missing.

        </div>

<%

    } else {

        int doctorId =
            Integer.parseInt(id);


        String selectSql =
            "SELECT * FROM doctor WHERE doctor_id=?";


        ps = con.prepareStatement(selectSql);

        ps.setInt(1, doctorId);

        rs = ps.executeQuery();


        if (rs.next()) {

%>


<!-- EDIT FORM -->

<div class="form-container">

<form method="post">


    <!-- DOCTOR ID -->

    <div class="form-group">

        <label>
            Doctor ID
        </label>

        <input
            type="text"
            name="doctor_id"
            value="<%= rs.getInt("doctor_id") %>"
            class="readonly"
            readonly
        >

    </div>


    <!-- NAME -->

    <div class="form-group">

        <label>
            Doctor Name
        </label>

        <input
            type="text"
            name="name"
            value="<%= rs.getString("name") %>"
            required
        >

    </div>


    <!-- SPECIALIZATION -->

    <div class="form-group">

        <label>
            Specialization
        </label>

        <input
            type="text"
            name="specialization"
            value="<%= rs.getString("specialization") %>"
            required
        >

    </div>


    <!-- QUALIFICATION -->

    <div class="form-group">

        <label>
            Qualification
        </label>

        <input
            type="text"
            name="qualification"
            value="<%= rs.getString("qualification") %>"
            required
        >

    </div>


    <!-- EXPERIENCE -->

    <div class="form-group">

        <label>
            Experience (Years)
        </label>

        <input
            type="number"
            name="experience"
            value="<%= rs.getInt("experience") %>"
            min="0"
            required
        >

    </div>


    <!-- GENDER -->

    <div class="form-group">

        <label>
            Gender
        </label>

        <select name="gender" required>

            <option value="">
                Select Gender
            </option>

            <option value="Male"
                <%= "Male".equals(rs.getString("gender"))
                    ? "selected"
                    : "" %>>
                Male
            </option>

            <option value="Female"
                <%= "Female".equals(rs.getString("gender"))
                    ? "selected"
                    : "" %>>
                Female
            </option>

            <option value="Other"
                <%= "Other".equals(rs.getString("gender"))
                    ? "selected"
                    : "" %>>
                Other
            </option>

        </select>

    </div>


    <!-- EMAIL -->

    <div class="form-group">

        <label>
            Email Address
        </label>

        <input
            type="email"
            name="email"
            value="<%= rs.getString("email") %>"
            required
        >

    </div>


    <!-- PHONE -->

    <div class="form-group">

        <label>
            Phone Number
        </label>

        <input
            type="text"
            name="phone"
            value="<%= rs.getString("phone") %>"
            required
        >

    </div>


    <!-- AVAILABILITY -->

    <div class="form-group">

        <label>
            Availability
        </label>

        <select name="availability" required>

            <option value="">
                Select Availability
            </option>


            <option value="Monday-Friday"
                <%= "Monday-Friday".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Monday-Friday

            </option>


            <option value="Mon-Sat 9 AM - 2 PM"
                <%= "Mon-Sat 9 AM - 2 PM".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Mon-Sat 9 AM - 2 PM

            </option>


            <option value="Mon-Thu 10 AM - 2 PM"
                <%= "Mon-Thu 10 AM - 2 PM".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Mon-Thu 10 AM - 2 PM

            </option>


            <option value="Mon-Sat 10 AM - 2 PM"
                <%= "Mon-Sat 10 AM - 2 PM".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Mon-Sat 10 AM - 2 PM

            </option>


            <option value="Monday-Saturday 10 AM - 6 PM"
                <%= "Monday-Saturday 10 AM - 6 PM".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Monday-Saturday 10 AM - 6 PM

            </option>


            <option value="Tuesday-Saturday 10 AM - 4 PM"
                <%= "Tuesday-Saturday 10 AM - 4 PM".equals(
                        rs.getString("availability"))
                    ? "selected"
                    : "" %>>

                Tuesday-Saturday 10 AM - 4 PM

            </option>


        </select>

    </div>


    <!-- UPDATE BUTTON -->

    <button
        type="submit"
        class="update-btn">

        Update Doctor

    </button>


    <!-- BACK BUTTON -->

    <a
        href="displayDoctor.jsp"
        class="back-btn">

        Back to Doctors

    </a>


</form>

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