<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         import="java.sql.*" %>

<%@ page import="digitalHealth.EmailSender" %>

<%
String selectedDoctorId = request.getParameter("doctor_id");

if (selectedDoctorId == null) {
    selectedDoctorId = "";
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Book Appointment - Digital Health</title>

<style>

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
}

body {
    background: #f2f8fc;
    min-height: 100vh;
}

.navbar {
    background: #0796d8;
    color: white;
    padding: 18px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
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

.container {
    width: 90%;
    max-width: 600px;
    margin: 45px auto;
}

.appointment-card {
    background: white;
    border-radius: 18px;
    padding: 35px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.10);
}

.header {
    text-align: center;
    margin-bottom: 30px;
}

.calendar-icon {
    width: 65px;
    height: 65px;
    background: #0796d8;
    color: white;
    border-radius: 50%;
    display: flex;
    justify-content: center;
    align-items: center;
    margin: 0 auto 15px;
    font-size: 28px;
    font-weight: bold;
}

.header h1 {
    color: #087fb8;
    margin-bottom: 8px;
    font-size: 30px;
}

.header p {
    color: #777;
    font-size: 14px;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    margin-bottom: 8px;
    color: #333;
    font-weight: bold;
}

input,
select {
    width: 100%;
    padding: 14px;
    border: 1px solid #ccd9df;
    border-radius: 8px;
    font-size: 15px;
    outline: none;
}

input:focus,
select:focus {
    border-color: #0796d8;
}

.book-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 8px;
    background: #0796d8;
    color: white;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 10px;
}

.book-btn:hover {
    background: #0575aa;
}

.success {
    margin-top: 20px;
    padding: 15px;
    background: #dff6e5;
    color: #18733a;
    border-radius: 8px;
    text-align: center;
    font-weight: bold;
}

.error {
    margin-top: 20px;
    padding: 15px;
    background: #ffe1e1;
    color: #b30000;
    border-radius: 8px;
    text-align: center;
}

.back {
    text-align: center;
    margin-top: 22px;
}

.back a {
    color: #0796d8;
    text-decoration: none;
    font-weight: bold;
}

.back a:hover {
    text-decoration: underline;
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

        <a href="doctor.jsp">
            Doctors
        </a>

    </div>

</div>


<!-- MAIN -->

<div class="container">

<div class="appointment-card">

<!-- HEADER -->

<div class="header">

    <div class="calendar-icon">
        +
    </div>

    <h1>
        Book Appointment
    </h1>

    <p>
        Schedule an appointment with your preferred doctor
    </p>

</div>


<!-- FORM -->

<form method="post"
      action="bookAppointment.jsp">

<!-- PATIENT ID -->

<div class="form-group">

    <label>
        Patient ID
    </label>

    <input
        type="number"
        name="patient_id"
        placeholder="Enter your patient ID"
        required>

</div>


<!-- DOCTOR -->

<div class="form-group">

    <label>
        Select Doctor
    </label>

    <select name="doctor_id" required>

        <option value="">
            -- Select Doctor --
        </option>

<%

try {

    Class.forName("org.postgresql.Driver");

    Connection doctorCon =
        DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/health_appointment",
            "postgres",
            "123"
        );

    String doctorSql =
        "SELECT doctor_id, name, specialization " +
        "FROM doctor ORDER BY doctor_id";

    PreparedStatement doctorPs =
        doctorCon.prepareStatement(doctorSql);

    ResultSet doctorRs =
        doctorPs.executeQuery();

    while (doctorRs.next()) {

        int id =
            doctorRs.getInt("doctor_id");

        String name =
            doctorRs.getString("name");

        String specialization =
            doctorRs.getString("specialization");

%>

        <option value="<%= id %>"
            <%= selectedDoctorId.equals(String.valueOf(id))
                ? "selected" : "" %>>

            <%= id %> -
            <%= name %> -
            <%= specialization %>

        </option>

<%

    }

    doctorRs.close();
    doctorPs.close();
    doctorCon.close();

}
catch (Exception e) {

%>

    <option value="">
        Error loading doctors
    </option>

<%

}

%>

    </select>

</div>


<!-- DATE -->

<div class="form-group">

    <label>
        Appointment Date
    </label>

    <input
        type="date"
        name="appointment_date"
        required>

</div>


<!-- TIME -->

<div class="form-group">

    <label>
        Appointment Time
    </label>

    <input
        type="time"
        name="appointment_time"
        required>

</div>


<!-- BUTTON -->

<button
    type="submit"
    class="book-btn">

    Book Appointment

</button>

</form>


<%

/* PROCESS FORM */

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String patientIdText =
        request.getParameter("patient_id");

    String doctorIdText =
        request.getParameter("doctor_id");

    String date =
        request.getParameter("appointment_date");

    String time =
        request.getParameter("appointment_time");


    try {

        int patientId =
            Integer.parseInt(patientIdText);

        int doctorId =
            Integer.parseInt(doctorIdText);


        Class.forName(
            "org.postgresql.Driver"
        );


        Connection con =
            DriverManager.getConnection(

                "jdbc:postgresql://localhost:5432/health_appointment",

                "postgres",

                "123"
            );


        /* CHECK PATIENT */

        String patientCheckSql =
            "SELECT patient_id FROM patient WHERE patient_id = ?";

        PreparedStatement patientCheck =
            con.prepareStatement(patientCheckSql);

        patientCheck.setInt(
            1,
            patientId
        );

        ResultSet patientRs =
            patientCheck.executeQuery();


        if (!patientRs.next()) {

%>

            <div class="error">

                Patient ID <%= patientId %> does not exist.

            </div>

<%

            patientRs.close();
            patientCheck.close();
            con.close();

        }
        else {

            patientRs.close();
            patientCheck.close();


            /* CHECK DOCTOR */

            String doctorCheckSql =
                "SELECT doctor_id FROM doctor WHERE doctor_id = ?";

            PreparedStatement doctorCheck =
                con.prepareStatement(
                    doctorCheckSql
                );

            doctorCheck.setInt(
                1,
                doctorId
            );

            ResultSet doctorRs =
                doctorCheck.executeQuery();


            if (!doctorRs.next()) {

%>

                <div class="error">

                    Doctor ID <%= doctorId %>
                    does not exist.

                </div>

<%

                doctorRs.close();
                doctorCheck.close();
                con.close();

            }
            else {

                doctorRs.close();
                doctorCheck.close();


                /* INSERT APPOINTMENT */

                String sql =
                    "INSERT INTO appointment " +
                    "(patient_id, doctor_id, appointment_date, appointment_time, status) " +
                    "VALUES (?, ?, ?, ?, ?)";


                PreparedStatement ps =
                    con.prepareStatement(sql);


                ps.setInt(
                    1,
                    patientId
                );

                ps.setInt(
                    2,
                    doctorId
                );

                ps.setDate(
                    3,
                    java.sql.Date.valueOf(date)
                );

                ps.setTime(
                    4,
                    java.sql.Time.valueOf(
                        time + ":00"
                    )
                );

                ps.setString(
                    5,
                    "Booked"
                );


                int result =
                    ps.executeUpdate();


                /* EMAIL */

                if (result > 0) {

                    String emailSql =
                        "SELECT email FROM patient WHERE patient_id = ?";

                    PreparedStatement emailPs =
                        con.prepareStatement(emailSql);

                    emailPs.setInt(
                        1,
                        patientId
                    );

                    ResultSet emailRs =
                        emailPs.executeQuery();


                    if (emailRs.next()) {

                        String patientEmail =
                            emailRs.getString("email");


                        String subject =
                            "Appointment Booked - Digital Health";


                        String message =
                            "Dear Patient,\n\n" +

                            "Your appointment has been booked successfully.\n\n" +

                            "Appointment Details:\n" +

                            "Patient ID: " +
                            patientId + "\n" +

                            "Doctor ID: " +
                            doctorId + "\n" +

                            "Appointment Date: " +
                            date + "\n" +

                            "Appointment Time: " +
                            time + "\n" +

                            "Status: Booked\n\n" +

                            "Thank you for using Digital Health Appointment System.\n\n" +

                            "Regards,\n" +

                            "Digital Health";


                        EmailSender.sendEmail(
                            patientEmail,
                            subject,
                            message
                        );

                    }


                    emailRs.close();
                    emailPs.close();

%>

                    <div class="success">

                        Appointment booked successfully!

                        <br><br>

                        Patient ID:
                        <%= patientId %>

                        <br>

                        Doctor ID:
                        <%= doctorId %>

                        <br>

                        Date:
                        <%= date %>

                        <br>

                        Time:
                        <%= time %>

                        <br><br>

                        📧 Appointment confirmation email sent.

                    </div>

<%

                }

                ps.close();
                con.close();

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

}

%>


<!-- BACK -->

<div class="back">

    <a href="doctor.jsp">
        Back to Doctors
    </a>

</div>


</div>

</div>

</body>

</html>