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

    <title>Edit Appointment - Digital Health</title>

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

        .container {
            width: 90%;
            max-width: 650px;
            margin: 50px auto;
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
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 30px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-top: 20px;
            margin-bottom: 8px;
            color: #444;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccd9df;
            border-radius: 7px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #008cff;
            box-shadow: 0 0 5px rgba(0,140,255,0.20);
        }

        .update-btn {
            width: 100%;
            padding: 14px;
            margin-top: 30px;
            border: none;
            border-radius: 7px;
            background: #00a8cc;
            color: white;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
        }

        .update-btn:hover {
            background: #007ea7;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #087ea4;
            text-decoration: none;
            font-weight: bold;
        }

        .error {
            background: #ffe1e1;
            color: #b30000;
            padding: 12px;
            border-radius: 7px;
            margin-bottom: 20px;
            text-align: center;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <h1>
            Edit Appointment
        </h1>

        <p class="subtitle">
            Change your appointment date and time
        </p>

<%

String appointmentIdText =
    request.getParameter("appointment_id");

if (appointmentIdText == null ||
    appointmentIdText.trim().isEmpty()) {

%>

        <div class="error">
            Appointment ID is missing.
        </div>

<%

}
else {

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {

        int appointmentId =
            Integer.parseInt(appointmentIdText);

        Class.forName("org.postgresql.Driver");

        con = DriverManager.getConnection(

            "jdbc:postgresql://localhost:5432/health_appointment",

            "postgres",

            "123"

        );

        String sql =
            "SELECT appointment_date, appointment_time " +
            "FROM appointment " +
            "WHERE appointment_id = ?";

        ps = con.prepareStatement(sql);

        ps.setInt(1, appointmentId);

        rs = ps.executeQuery();

        if (rs.next()) {

            Date appointmentDate =
                rs.getDate("appointment_date");

            Time appointmentTime =
                rs.getTime("appointment_time");

%>

        <form action="EditAppointment"
              method="post">

            <input type="hidden"
                   name="appointment_id"
                   value="<%= appointmentId %>">


            <label>
                Appointment Date
            </label>

            <input type="date"
                   name="appointment_date"
                   value="<%= appointmentDate %>"
                   required>


            <label>
                Appointment Time
            </label>

            <input type="time"
                   name="appointment_time"
                   value="<%= appointmentTime.toLocalTime().toString().substring(0,5) %>"
                   required>


            <button type="submit"
                    class="update-btn">

                Update Appointment

            </button>

        </form>

<%

        }
        else {

%>

        <div class="error">
            Appointment not found.
        </div>

<%

        }

    }
    catch (Exception e) {

%>

        <div class="error">

            Error:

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

}

%>

        <a href="displayAppointment.jsp"
           class="back">

            ← Back to Appointments

        </a>

    </div>

</div>

</body>

</html>