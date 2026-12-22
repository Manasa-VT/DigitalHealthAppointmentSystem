<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
HttpSession dashboardSession =
    request.getSession(false);

if (dashboardSession == null ||
    dashboardSession.getAttribute("patientId") == null) {

    response.sendRedirect(
        "loginPatient.jsp?error=Please%20login%20first"
    );

    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Patient Dashboard - Digital Health</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f9fc;
    color: #333;
}

/* TOP NAVBAR */

.navbar {
    background: white;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 10px rgba(0,0,0,0.08);
}

.logo {
    color: #1976d2;
    font-size: 23px;
    font-weight: bold;
}

.nav-links a {
    text-decoration: none;
    color: #555;
    margin-left: 25px;
    font-size: 14px;
}

.nav-links a:hover {
    color: #1976d2;
}

/* LOGOUT BUTTON */

.logout-btn {
    background: #e53935;
    color: white !important;
    padding: 9px 15px;
    border-radius: 7px;
}

.logout-btn:hover {
    background: #c62828 !important;
}

/* MAIN */

.container {
    width: 86%;
    max-width: 1100px;
    margin: 35px auto;
}

/* WELCOME */

.welcome {
    background: linear-gradient(135deg, #1976d2, #42a5f5);
    color: white;
    padding: 35px;
    border-radius: 20px;
    box-shadow: 0 8px 20px rgba(25,118,210,0.2);
}

.welcome h1 {
    margin: 0 0 10px;
    font-size: 30px;
}

.welcome p {
    margin: 0;
    font-size: 16px;
    opacity: 0.95;
}

/* SECTION TITLE */

.section-title {
    margin-top: 35px;
    margin-bottom: 18px;
    font-size: 22px;
    color: #333;
}

/* CARDS */

.cards {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 18px;
}

.card {
    background: white;
    padding: 25px 15px;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 22px rgba(0,0,0,0.12);
}

.icon {
    font-size: 35px;
    margin-bottom: 12px;
}

.card h3 {
    margin: 5px 0;
    color: #1976d2;
}

.card p {
    font-size: 13px;
    color: #777;
}

.card a {
    display: inline-block;
    margin-top: 10px;
    padding: 9px 15px;
    background: #1976d2;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-size: 13px;
}

.card a:hover {
    background: #0d47a1;
}

/* APPOINTMENT */

.appointment {
    background: white;
    padding: 25px;
    border-radius: 15px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.08);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.doctor-name {
    font-size: 18px;
    font-weight: bold;
    color: #1976d2;
}

.details {
    color: #666;
    margin-top: 8px;
    font-size: 14px;
}

.view-btn {
    background: #1976d2;
    color: white;
    padding: 10px 18px;
    border-radius: 7px;
    text-decoration: none;
}

.view-btn:hover {
    background: #0d47a1;
}

/* FOOTER */

.footer {
    text-align: center;
    padding: 25px;
    margin-top: 50px;
    background: white;
    color: #777;
    font-size: 13px;
}

/* TABLET */

@media (max-width: 800px) {

    .navbar {
        padding: 15px 5%;
    }

    .nav-links a {
        margin-left: 10px;
    }

    .container {
        width: 92%;
    }

    .cards {
        grid-template-columns: repeat(2, 1fr);
    }

    .appointment {
        flex-direction: column;
        align-items: flex-start;
        gap: 15px;
    }

}

/* MOBILE */

@media (max-width: 500px) {

    .navbar {
        flex-direction: column;
        gap: 12px;
    }

    .welcome {
        padding: 25px;
    }

    .welcome h1 {
        font-size: 24px;
    }

    .cards {
        grid-template-columns: 1fr 1fr;
        gap: 12px;
    }

    .card {
        padding: 18px 8px;
    }

    .nav-links {
        text-align: center;
    }

    .nav-links a {
        margin: 4px;
        font-size: 12px;
    }

}

</style>

</head>

<body>


<!-- ================= NAVBAR ================= -->

<div class="navbar">

    <div class="logo">
        🏥 Digital Health
    </div>

    <div class="nav-links">

        <a href="dashboard.jsp">
            Home
        </a>

        <a href="displayAppointment.jsp">
            Appointments
        </a>

        <a href="profile.jsp">
            Profile
        </a>

        <!-- LOGOUT -->

        <a href="LogoutServlet"
           class="logout-btn">
            Logout
        </a>

    </div>

</div>


<!-- ================= MAIN ================= -->

<div class="container">


    <!-- WELCOME -->

    <div class="welcome">

        <h1>
            Hello, Patient 👋
        </h1>

        <p>
            Welcome to your Digital Health Dashboard.
            Manage your appointments and healthcare easily.
        </p>

    </div>


    <!-- QUICK ACTIONS -->

    <h2 class="section-title">
        Quick Actions
    </h2>


    <div class="cards">


        <!-- DOCTORS -->

        <div class="card">

            <div class="icon">
                👨‍⚕️
            </div>

            <h3>
                Doctors
            </h3>

            <p>
                Find and view available doctors.
            </p>

            <a href="doctor.jsp">
                View Doctors
            </a>

        </div>


        <!-- BOOK APPOINTMENT -->

        <div class="card">

            <div class="icon">
                📅
            </div>

            <h3>
                Book Visit
            </h3>

            <p>
                Schedule an appointment.
            </p>

            <a href="bookAppointment.jsp">
                Book Now
            </a>

        </div>


        <!-- APPOINTMENTS -->

        <div class="card">

            <div class="icon">
                📋
            </div>

            <h3>
                My Visits
            </h3>

            <p>
                View your appointments.
            </p>

            <a href="displayAppointment.jsp">
                View Visits
            </a>

        </div>


        <!-- PROFILE -->

        <div class="card">

            <div class="icon">
                👤
            </div>

            <h3>
                Profile
            </h3>

            <p>
                View your patient profile.
            </p>

            <a href="profile.jsp">
                My Profile
            </a>

        </div>


    </div>


    <!-- ================= UPCOMING APPOINTMENT ================= -->

    <h2 class="section-title">
        Upcoming Appointment
    </h2>


    <div class="appointment">

        <div>

            <div class="doctor-name">
                👨‍⚕️ Doctor Appointment
            </div>

            <div class="details">
                📅 Check your scheduled appointment
            </div>

            <div class="details">
                🏥 Digital Health Hospital
            </div>

        </div>


        <a href="displayAppointment.jsp"
           class="view-btn">

            View Appointment

        </a>

    </div>


</div>


<!-- ================= FOOTER ================= -->

<div class="footer">

    © 2026 Digital Health Appointment System

</div>


</body>
</html>