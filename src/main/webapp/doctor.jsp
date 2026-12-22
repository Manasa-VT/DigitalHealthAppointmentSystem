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

<title>Our Doctors - Digital Health</title>

<style>

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f9fc;
}

/* NAVBAR */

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
}

.nav-links a:hover {
    color: #1976d2;
}


/* CONTAINER */

.container {
    width: 86%;
    max-width: 1100px;
    margin: 35px auto;
}


/* HEADING */

.heading {
    text-align: center;
    color: #1565c0;
    font-size: 30px;
    margin-bottom: 8px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 25px;
}


/* SEARCH */

.search-box {
    background: white;
    padding: 20px;

    border-radius: 12px;

    margin-bottom: 30px;

    box-shadow:
        0 5px 15px rgba(0,0,0,0.08);

    text-align: center;
}

.search-box label {
    display: block;

    font-weight: bold;

    color: #333;

    margin-bottom: 10px;
}

.search-box select {
    padding: 12px;

    width: 280px;

    max-width: 100%;

    border: 1px solid #ccd9df;

    border-radius: 8px;

    font-size: 14px;

    outline: none;
}

.search-btn {
    padding: 12px 20px;

    margin-left: 8px;

    border: none;

    border-radius: 8px;

    background: #1976d2;

    color: white;

    font-weight: bold;

    cursor: pointer;
}

.search-btn:hover {
    background: #0d47a1;
}

.show-all {
    display: inline-block;

    margin-left: 8px;

    padding: 12px 20px;

    background: #777;

    color: white;

    text-decoration: none;

    border-radius: 8px;

    font-weight: bold;
}

.show-all:hover {
    background: #555;
}


/* DOCTOR CARDS */

.doctors {
    display: grid;

    grid-template-columns:
        repeat(3, 1fr);

    gap: 25px;
}

.doctor-card {
    background: white;

    border-radius: 18px;

    padding: 28px 20px;

    text-align: center;

    box-shadow:
        0 6px 18px rgba(0,0,0,0.08);

    transition: 0.3s;
}

.doctor-card:hover {
    transform: translateY(-6px);

    box-shadow:
        0 12px 25px rgba(0,0,0,0.12);
}


/* DOCTOR ICON */

.doctor-icon {
    width: 80px;

    height: 80px;

    margin: auto;

    border-radius: 50%;

    background: #e3f2fd;

    display: flex;

    justify-content: center;

    align-items: center;

    font-size: 42px;
}


.doctor-card h2 {
    color: #1565c0;

    margin: 18px 0 8px;

    font-size: 20px;
}


.speciality {
    color: #1976d2;

    font-weight: bold;

    margin-bottom: 10px;
}


.info {
    color: #777;

    font-size: 14px;

    margin: 8px 0;
}


/* BOOK BUTTON */

.book-btn {
    display: inline-block;

    margin-top: 15px;

    padding: 11px 20px;

    background: #1976d2;

    color: white;

    text-decoration: none;

    border-radius: 8px;

    font-weight: bold;
}

.book-btn:hover {
    background: #0d47a1;
}


/* NO DOCTORS */

.no-doctors {
    background: white;

    padding: 40px;

    text-align: center;

    border-radius: 15px;

    color: #777;

    box-shadow:
        0 5px 15px rgba(0,0,0,0.08);
}


/* ERROR */

.error {
    background: #ffe1e1;

    color: #b30000;

    padding: 15px;

    border-radius: 8px;

    text-align: center;

    margin-bottom: 20px;
}


/* FOOTER */

.footer {
    text-align: center;

    margin-top: 50px;

    padding: 25px;

    background: white;

    color: #777;

    font-size: 13px;
}


/* MOBILE */

@media (max-width: 800px) {

    .doctors {
        grid-template-columns:
            repeat(2, 1fr);
    }

}


@media (max-width: 500px) {

    .navbar {
        flex-direction: column;

        gap: 12px;
    }

    .nav-links a {
        margin-left: 10px;
    }

    .container {
        width: 92%;
    }

    .doctors {
        grid-template-columns: 1fr;
    }

    .search-btn,
    .show-all {
        margin-top: 10px;
        margin-left: 0;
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
            Home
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


    <h1 class="heading">
        Our Doctors
    </h1>


    <p class="subtitle">
        Search for a doctor by specialization
    </p>


    <!-- SEARCH BOX -->

    <div class="search-box">

        <form method="get"
              action="doctor.jsp">

            <label>
                Search by Specialization
            </label>


            <select name="specialization">

                <option value="">
                    All Specializations
                </option>


<%

try {

    Class.forName("org.postgresql.Driver");

    Connection con =
        DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/health_appointment",
            "postgres",
            "123"
        );


    String specialitySql =
        "SELECT DISTINCT specialization " +
        "FROM doctor " +
        "WHERE specialization IS NOT NULL " +
        "ORDER BY specialization";


    Statement specialitySt =
        con.createStatement();


    ResultSet specialityRs =
        specialitySt.executeQuery(specialitySql);


    String selectedSpecialization =
        request.getParameter("specialization");


    while (specialityRs.next()) {

        String specialization =
            specialityRs.getString("specialization");

%>

                <option value="<%= specialization %>"
                    <%= specialization.equals(selectedSpecialization)
                        ? "selected"
                        : "" %>>

                    <%= specialization %>

                </option>

<%

    }


    specialityRs.close();

    specialitySt.close();

%>

            </select>


            <button type="submit"
                    class="search-btn">

                Search

            </button>


            <a href="doctor.jsp"
               class="show-all">

                Show All

            </a>


        </form>

    </div>


    <!-- DOCTORS -->

    <div class="doctors">


<%

    String sql;

    PreparedStatement ps;


    if (selectedSpecialization == null ||
        selectedSpecialization.trim().equals("")) {


        sql =
            "SELECT * FROM doctor " +
            "ORDER BY doctor_id ASC";


        ps =
            con.prepareStatement(sql);

    }
    else {


        sql =
            "SELECT * FROM doctor " +
            "WHERE LOWER(specialization) = LOWER(?) " +
            "ORDER BY doctor_id ASC";


        ps =
            con.prepareStatement(sql);


        ps.setString(
            1,
            selectedSpecialization
        );

    }


    ResultSet rs =
        ps.executeQuery();


    boolean found = false;


    while (rs.next()) {

        found = true;

        int doctorId =
            rs.getInt("doctor_id");

        String name =
            rs.getString("name");

        String specialization =
            rs.getString("specialization");

        String email =
            rs.getString("email");

        String phone =
            rs.getString("phone");

        String availability =
            rs.getString("availability");

%>


        <!-- DOCTOR CARD -->

        <div class="doctor-card">


            <div class="doctor-icon">
                Doctor
            </div>


            <h2>
                <%= name %>
            </h2>


            <div class="speciality">

                <%= specialization %>

            </div>


            <div class="info">

                Email:
                <%= email %>

            </div>


            <div class="info">

                Phone:
                <%= phone %>

            </div>


            <div class="info">

                Available:
                <%= availability %>

            </div>


            <!-- BOOK APPOINTMENT -->

            <a href="bookAppointment.jsp?doctor_id=<%= doctorId %>"
               class="book-btn">

                Book Appointment

            </a>


        </div>


<%

    }


    if (!found) {

%>


        <div class="no-doctors">

            <h2>
                No Doctors Found
            </h2>

            <p>
                No doctor is available for this specialization.
            </p>

        </div>


<%

    }


    rs.close();

    ps.close();

    con.close();


}
catch (Exception e) {

%>


        <div class="error">

            <strong>
                Unable to load doctors
            </strong>

            <br><br>

            <%= e.getMessage() %>

        </div>


<%

}

%>


    </div>


</div>


<!-- FOOTER -->

<div class="footer">

    © 2026 Digital Health Appointment System

</div>


</body>

</html>