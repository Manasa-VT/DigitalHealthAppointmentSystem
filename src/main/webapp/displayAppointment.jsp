<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Appointments - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f2f8fc;
            color: #333;
        }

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

        .page-header {
            background: linear-gradient(135deg, #008cff, #00b4d8);
            color: white;
            text-align: center;
            padding: 40px 20px;
        }

        .page-header h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .page-header p {
            font-size: 15px;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 35px auto;
        }

        .top-buttons {
            text-align: right;
            margin-bottom: 20px;
        }

        .top-btn {
            display: inline-block;
            background: #008cff;
            color: white;
            text-decoration: none;
            padding: 11px 18px;
            border-radius: 7px;
            margin-left: 8px;
            font-size: 14px;
            font-weight: bold;
        }

        .top-btn:hover {
            background: #0072cc;
        }

        .filter-box {
            background: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.08);
            text-align: center;
        }

        .filter-title {
            color: #087ea4;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .filter-btn {
            display: inline-block;
            padding: 10px 20px;
            margin: 5px;
            border-radius: 7px;
            text-decoration: none;
            background: #e8f5fb;
            color: #087ea4;
            font-weight: bold;
            font-size: 14px;
        }

        .filter-btn:hover {
            background: #cdefff;
        }

        .active {
            background: #008cff;
            color: white;
        }

        .active:hover {
            background: #0072cc;
        }

        .appointment-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 22px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.08);
        }

        .appointment-title {
            color: #087ea4;
            font-size: 21px;
            font-weight: bold;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e5e5e5;
        }

        .details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .detail-box {
            background: #f7fbfd;
            border: 1px solid #e1edf2;
            border-radius: 9px;
            padding: 15px;
        }

        .label {
            display: block;
            color: #777;
            font-size: 13px;
            margin-bottom: 6px;
        }

        .value {
            color: #333;
            font-size: 15px;
            font-weight: bold;
        }

        .status-section {
            margin-top: 20px;
        }

        .status-booked {
            display: inline-block;
            background: #dff6e5;
            color: #18733a;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }

        .status-cancelled {
            display: inline-block;
            background: #ffe1e1;
            color: #b30000;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: bold;
        }

        /* BUTTONS */

        .action-section {
            margin-top: 20px;
            text-align: right;
        }

        .edit-btn {
            background: #00a8cc;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
            text-decoration: none;
            display: inline-block;
            margin-right: 8px;
        }

        .edit-btn:hover {
            background: #007ea7;
        }

        .cancel-btn {
            background: #e53935;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .cancel-btn:hover {
            background: #c62828;
        }

        .empty {
            background: white;
            padding: 45px 20px;
            text-align: center;
            border-radius: 15px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.08);
        }

        .empty h2 {
            color: #087ea4;
            margin-bottom: 10px;
        }

        .empty p {
            color: #777;
            margin-bottom: 20px;
        }

        .error {
            background: #ffe1e1;
            color: #b30000;
            padding: 15px;
            border-radius: 8px;
            text-align: center;
            margin-bottom: 20px;
        }

        footer {
            background: #073b4c;
            color: white;
            text-align: center;
            padding: 22px;
            margin-top: 50px;
        }

        footer p {
            margin: 5px;
        }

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
                font-size: 27px;
            }

            .container {
                width: 94%;
            }

            .details {
                grid-template-columns: 1fr;
            }

            .top-buttons {
                text-align: center;
            }

            .top-btn {
                margin: 5px;
            }

            .action-section {
                text-align: center;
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


<!-- HEADER -->

<div class="page-header">

    <h1>
        My Appointments
    </h1>

    <p>
        View and manage your healthcare appointments
    </p>

</div>


<!-- MAIN -->

<div class="container">

    <!-- TOP BUTTONS -->

    <div class="top-buttons">

        <a href="dashboard.jsp"
           class="top-btn">
            Dashboard
        </a>

        <a href="bookAppointment.jsp"
           class="top-btn">
            + Book Appointment
        </a>

    </div>


    <!-- FILTER -->

    <div class="filter-box">

        <div class="filter-title">
            Filter Appointments
        </div>

<%

String selectedStatus =
    request.getParameter("status");

if (selectedStatus == null ||
    selectedStatus.trim().isEmpty()) {

    selectedStatus = "All";

}

%>

        <a href="displayAppointment.jsp?status=All"
           class="filter-btn
           <%= "All".equalsIgnoreCase(selectedStatus)
               ? "active" : "" %>">

            All

        </a>

        <a href="displayAppointment.jsp?status=Booked"
           class="filter-btn
           <%= "Booked".equalsIgnoreCase(selectedStatus)
               ? "active" : "" %>">

            Booked

        </a>

        <a href="displayAppointment.jsp?status=Cancelled"
           class="filter-btn
           <%= "Cancelled".equalsIgnoreCase(selectedStatus)
               ? "active" : "" %>">

            Cancelled

        </a>

    </div>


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

    String sql;

    if ("Booked".equalsIgnoreCase(selectedStatus)) {

        sql =
            "SELECT * FROM appointment " +
            "WHERE status = ? " +
            "ORDER BY appointment_id ASC";

        ps = con.prepareStatement(sql);

        ps.setString(1, "Booked");

    }

    else if ("Cancelled".equalsIgnoreCase(selectedStatus)) {

        sql =
            "SELECT * FROM appointment " +
            "WHERE status = ? " +
            "ORDER BY appointment_id ASC";

        ps = con.prepareStatement(sql);

        ps.setString(1, "Cancelled");

    }

    else {

        sql =
            "SELECT * FROM appointment " +
            "ORDER BY appointment_id ASC";

        ps = con.prepareStatement(sql);

    }

    rs = ps.executeQuery();


    while (rs.next()) {

        found = true;

        int appointmentId =
            rs.getInt("appointment_id");

        int patientId =
            rs.getInt("patient_id");

        int doctorId =
            rs.getInt("doctor_id");

        String status =
            rs.getString("status");

%>


    <!-- APPOINTMENT CARD -->

    <div class="appointment-card">

        <div class="appointment-title">

            Appointment #<%= appointmentId %>

        </div>


        <!-- DETAILS -->

        <div class="details">

            <div class="detail-box">

                <span class="label">
                    Patient ID
                </span>

                <span class="value">
                    <%= patientId %>
                </span>

            </div>


            <div class="detail-box">

                <span class="label">
                    Doctor ID
                </span>

                <span class="value">
                    <%= doctorId %>
                </span>

            </div>


            <div class="detail-box">

                <span class="label">
                    Appointment Date
                </span>

                <span class="value">
                    <%= rs.getDate("appointment_date") %>
                </span>

            </div>


            <div class="detail-box">

                <span class="label">
                    Appointment Time
                </span>

                <span class="value">
                    <%= rs.getTime("appointment_time") %>
                </span>

            </div>

        </div>


        <!-- STATUS -->

        <div class="status-section">

<%

        if ("Booked".equalsIgnoreCase(status)) {

%>

            <span class="status-booked">
                Booked
            </span>

<%

        }
        else {

%>

            <span class="status-cancelled">
                Cancelled
            </span>

<%

        }

%>

        </div>


<%

        /*
         * EDIT + CANCEL BUTTONS
         * Only Booked appointments can be edited/cancelled.
         */

        if ("Booked".equalsIgnoreCase(status)) {

%>

        <div class="action-section">

            <!-- EDIT -->

            <a href="editAppointment.jsp?appointment_id=<%= appointmentId %>"
               class="edit-btn">

                Edit Appointment

            </a>


            <!-- CANCEL -->

            <form action="CancelAppointment"
                  method="post"
                  style="display:inline;"
                  onsubmit="return confirm('Are you sure you want to cancel this appointment?');">

                <input
                    type="hidden"
                    name="appointment_id"
                    value="<%= appointmentId %>">

                <button
                    type="submit"
                    class="cancel-btn">

                    Cancel Appointment

                </button>

            </form>

        </div>

<%

        }

%>


    </div>


<%

    }


    if (!found) {

%>

    <div class="empty">

        <h2>
            No Appointments Found
        </h2>

        <p>
            There are no
            <%= selectedStatus.toLowerCase() %>
            appointments.
        </p>

        <a href="bookAppointment.jsp"
           class="top-btn">

            Book Appointment

        </a>

    </div>

<%

    }

}
catch (Exception e) {

%>

    <div class="error">

        Error loading appointments:

        <br><br>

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