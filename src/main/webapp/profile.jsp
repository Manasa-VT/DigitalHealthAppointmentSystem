<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Profile - Digital Health</title>

<style>

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f9fc;
}

.navbar {
    background: white;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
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

.container {
    width: 90%;
    max-width: 600px;
    margin: 40px auto;
}

.card {
    background: white;
    padding: 35px;
    border-radius: 20px;
    box-shadow: 0 7px 20px rgba(0,0,0,0.1);
}

h1 {
    text-align: center;
    color: #1565c0;
}

label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 12px;
    margin-top: 7px;
    border: 1px solid #ccc;
    border-radius: 7px;
    box-sizing: border-box;
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 13px;
    background: #1976d2;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #0d47a1;
}

.back {
    display: block;
    text-align: center;
    margin-top: 15px;
    color: #1976d2;
    text-decoration: none;
}

.error {
    color: red;
    text-align: center;
}

</style>

</head>

<body>

<div class="navbar">

    <div class="logo">
        🏥 Digital Health
    </div>

    <div class="nav-links">

        <a href="dashboard.jsp">Home</a>
        <a href="profile.jsp">Profile</a>

    </div>

</div>


<%

String userEmail = (String) session.getAttribute("user");

if (userEmail == null || userEmail.trim().isEmpty()) {

%>

    <div class="container">
        <div class="card">
            <h2 class="error">Please login first.</h2>

            <a class="back" href="loginPatient.jsp">
                Go to Login
            </a>
        </div>
    </div>

<%

} else {

    String name = "";
    String email = "";
    String phone = "";
    int age = 0;
    String gender = "";

    try {

        Class.forName("org.postgresql.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/health_appointment",
            "postgres",
            "123"
        );

        String sql =
            "SELECT name, email, phone, age, gender " +
            "FROM patient WHERE email=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, userEmail);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            name = rs.getString("name");
            email = rs.getString("email");
            phone = rs.getString("phone");
            age = rs.getInt("age");
            gender = rs.getString("gender");

%>

<div class="container">

    <div class="card">

        <h1>Edit Profile</h1>

        <form action="UpdatePatientProfile" method="post">

            <label>Name</label>

            <input type="text"
                   name="name"
                   value="<%= name %>"
                   required>


            <label>Email</label>

            <input type="email"
                   name="email"
                   value="<%= email %>"
                   required>


            <label>Phone</label>

            <input type="text"
                   name="phone"
                   value="<%= phone %>"
                   required>


            <label>Age</label>

            <input type="number"
                   name="age"
                   value="<%= age %>"
                   required>


            <label>Gender</label>

            <select name="gender" required>

                <option value="Male"
                    <%= "Male".equals(gender) ? "selected" : "" %>>
                    Male
                </option>

                <option value="Female"
                    <%= "Female".equals(gender) ? "selected" : "" %>>
                    Female
                </option>

                <option value="Other"
                    <%= "Other".equals(gender) ? "selected" : "" %>>
                    Other
                </option>

            </select>


            <button type="submit">
                Update Profile
            </button>

        </form>


        <a class="back" href="profile.jsp">
            ← Back to Profile
        </a>

    </div>

</div>

<%

        }

        rs.close();
        ps.close();
        con.close();

    }
    catch(Exception e) {

%>

        <div class="container">
            <div class="card">

                <h2 class="error">
                    Error Loading Profile
                </h2>

                <p>
                    <%= e.getMessage() %>
                </p>

            </div>
        </div>

<%

    }

}

%>

</body>
</html>