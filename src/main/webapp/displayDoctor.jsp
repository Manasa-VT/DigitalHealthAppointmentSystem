<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Our Doctors - Digital Health</title>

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


        /* PAGE HEADER */

        .page-header {
            text-align: center;
            padding: 45px 20px 30px;
        }

        .page-header h1 {
            color: #087ea4;
            font-size: 36px;
            margin-bottom: 12px;
        }

        .page-header p {
            color: #666;
            font-size: 16px;
        }


        /* SEARCH */

        .search-container {
            width: 92%;
            max-width: 800px;
            margin: 10px auto 30px;

            background: white;

            padding: 22px;

            border-radius: 12px;

            box-shadow: 0 5px 18px rgba(0,0,0,0.08);

            text-align: center;
        }

        .search-container label {
            display: block;

            color: #087ea4;

            font-size: 18px;

            font-weight: bold;

            margin-bottom: 12px;
        }

        .search-box {
            display: flex;

            justify-content: center;

            gap: 10px;
        }

        .search-box input {
            width: 70%;

            padding: 13px;

            border: 1px solid #ccd9df;

            border-radius: 7px;

            font-size: 15px;

            outline: none;
        }

        .search-box input:focus {
            border-color: #008cff;

            box-shadow: 0 0 5px rgba(0,140,255,0.20);
        }

        .search-btn {
            padding: 13px 22px;

            border: none;

            border-radius: 7px;

            background: #008cff;

            color: white;

            font-size: 15px;

            font-weight: bold;

            cursor: pointer;
        }

        .search-btn:hover {
            background: #0072cc;
        }

        .clear-btn {
            display: inline-block;

            margin-top: 12px;

            color: #087ea4;

            text-decoration: none;

            font-size: 14px;

            font-weight: bold;
        }

        .clear-btn:hover {
            text-decoration: underline;
        }


        /* TABLE CONTAINER */

        .table-container {
            width: 96%;

            max-width: 1500px;

            margin: 10px auto 40px;

            background: white;

            border-radius: 15px;

            padding: 25px;

            box-shadow: 0 8px 25px rgba(0,0,0,0.08);

            overflow-x: auto;
        }


        /* TABLE */

        table {
            width: 100%;

            border-collapse: collapse;

            min-width: 1300px;
        }

        th {
            background: #008cff;

            color: white;

            padding: 16px;

            text-align: left;

            font-size: 15px;

            white-space: nowrap;
        }

        td {
            padding: 15px;

            border-bottom: 1px solid #e5e5e5;

            font-size: 14px;

            white-space: nowrap;
        }

        tr:hover {
            background: #f3fbff;
        }


        /* DOCTOR NAME */

        .doctor-name {
            font-weight: bold;

            color: #087ea4;
        }


        /* AVAILABILITY */

        .availability {
            background: #e1f7e9;

            color: #16833c;

            padding: 7px 12px;

            border-radius: 20px;

            font-size: 13px;

            font-weight: bold;

            display: inline-block;
        }


        /* VIEW DETAILS BUTTON */

        .book-btn {
            display: inline-block;

            background: #00a8cc;

            color: white;

            text-decoration: none;

            padding: 9px 14px;

            border-radius: 7px;

            font-size: 13px;

            font-weight: bold;

            white-space: nowrap;
        }

        .book-btn:hover {
            background: #007ea7;
        }


        /* EDIT BUTTON */

        .edit-btn {
            display: inline-block;

            background: #198754;

            color: white;

            text-decoration: none;

            padding: 9px 14px;

            border-radius: 7px;

            font-size: 13px;

            font-weight: bold;

            white-space: nowrap;
        }

        .edit-btn:hover {
            background: #146c43;
        }


        /* NO RESULT */

        .no-result {
            text-align: center;

            padding: 25px;

            color: #777;

            font-size: 16px;

            font-weight: bold;
        }


        /* BACK BUTTON */

        .back-section {
            text-align: center;

            margin: 30px 0 50px;
        }

        .back-btn {
            display: inline-block;

            background: #087ea4;

            color: white;

            padding: 12px 25px;

            text-decoration: none;

            border-radius: 8px;

            font-weight: bold;
        }

        .back-btn:hover {
            background: #055d78;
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

        @media (max-width: 700px) {

            .navbar {
                flex-direction: column;

                gap: 15px;

                text-align: center;
            }

            .nav-links a {
                margin: 0 8px;

                font-size: 14px;
            }

            .page-header h1 {
                font-size: 28px;
            }

            .table-container {
                width: 96%;

                padding: 12px;
            }

            .search-container {
                width: 94%;
            }

            .search-box {
                flex-direction: column;
            }

            .search-box input {
                width: 100%;
            }

            .search-btn {
                width: 100%;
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

        <a href="displayAppointment.jsp">
            Appointments
        </a>

    </div>

</div>


<!-- PAGE HEADER -->

<div class="page-header">

    <h1>
        Our Doctors
    </h1>

    <p>
        Find the right doctor and book your healthcare appointment.
    </p>

</div>


<!-- SEARCH DOCTOR -->

<div class="search-container">

    <label>
        Search Doctor
    </label>

    <form method="get">

        <div class="search-box">

            <input
                type="text"
                name="search"
                value="<%= request.getParameter("search") != null
                        ? request.getParameter("search")
                        : "" %>"
                placeholder="Enter doctor name or specialization">

            <button
                type="submit"
                class="search-btn">

                Search

            </button>

        </div>

    </form>


<%

if (request.getParameter("search") != null &&
    !request.getParameter("search").trim().isEmpty()) {

%>

    <a href="displayDoctor.jsp"
       class="clear-btn">

        Clear Search

    </a>

<%

}

%>

</div>


<!-- DOCTOR TABLE -->

<div class="table-container">

<table>

    <tr>

        <th>Doctor ID</th>

        <th>Name</th>

        <th>Specialization</th>

        <th>Qualification</th>

        <th>Experience</th>

        <th>Gender</th>

        <th>Email</th>

        <th>Phone</th>

        <th>Availability</th>

        <th>Action</th>

    </tr>


<%

Connection con = null;

PreparedStatement ps = null;

ResultSet rs = null;

boolean found = false;

try {

    Class.forName("org.postgresql.Driver");


    con = DriverManager.getConnection(

        "jdbc:postgresql://localhost:5432/health_appointment",

        "postgres",

        "123"

    );


    String search =
        request.getParameter("search");


    String sql;


    if (search != null &&
        !search.trim().isEmpty()) {


        sql =
            "SELECT * FROM doctor " +
            "WHERE LOWER(name) LIKE LOWER(?) " +
            "OR LOWER(specialization) LIKE LOWER(?) " +
            "ORDER BY doctor_id ASC";


        ps = con.prepareStatement(sql);


        ps.setString(
            1,
            "%" + search.trim() + "%"
        );


        ps.setString(
            2,
            "%" + search.trim() + "%"
        );


    } else {


        sql =
            "SELECT * FROM doctor " +
            "ORDER BY doctor_id ASC";


        ps = con.prepareStatement(sql);

    }


    rs = ps.executeQuery();


    while (rs.next()) {

        found = true;

%>


    <tr>


        <!-- DOCTOR ID -->

        <td>

            <%= rs.getInt("doctor_id") %>

        </td>


        <!-- NAME -->

        <td class="doctor-name">

            <%= rs.getString("name") %>

        </td>


        <!-- SPECIALIZATION -->

        <td>

            <%= rs.getString("specialization") %>

        </td>


        <!-- QUALIFICATION -->

        <td>

            <%= rs.getString("qualification") %>

        </td>


        <!-- EXPERIENCE -->

        <td>

            <%= rs.getString("experience") %>

        </td>


        <!-- GENDER -->

        <td>

            <%= rs.getString("gender") %>

        </td>


        <!-- EMAIL -->

        <td>

            <%= rs.getString("email") %>

        </td>


        <!-- PHONE -->

        <td>

            <%= rs.getString("phone") %>

        </td>


        <!-- AVAILABILITY -->

        <td>

            <span class="availability">

                <%= rs.getString("availability") %>

            </span>

        </td>


        <!-- ACTION -->

        <td>

            <!-- VIEW DETAILS -->

            <a
                class="book-btn"
                href="doctorDetails.jsp?doctor_id=<%= rs.getInt("doctor_id") %>"
            >

                View Details

            </a>

            <br><br>


            <!-- EDIT DOCTOR -->

            <a
                class="edit-btn"
                href="editDoctor.jsp?doctor_id=<%= rs.getInt("doctor_id") %>"
            >

                Edit Doctor

            </a>

        </td>


    </tr>


<%

    }


    if (!found) {

%>


    <tr>

        <td colspan="10">

            <div class="no-result">

                No doctors found.

                <br><br>

                Try another doctor name or specialization.

            </div>

        </td>

    </tr>


<%

    }


}
catch (Exception e) {

%>


    <tr>

        <td
            colspan="10"
            style="color:red; text-align:center; padding:20px;"
        >

            Error:
            <%= e.getMessage() %>

        </td>

    </tr>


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


</table>

</div>


<!-- BACK TO HOME -->

<div class="back-section">

    <a href="index.jsp"
       class="back-btn">

        Back to Home

    </a>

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