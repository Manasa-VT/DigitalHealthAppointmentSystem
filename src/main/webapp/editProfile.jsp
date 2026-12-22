<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*" %>

<%

/*
=========================================================
SESSION CHECK
=========================================================
*/

Integer sessionPatientId =
    (Integer) session.getAttribute("patientId");


if (sessionPatientId == null) {

    response.sendRedirect(
        "loginPatient.jsp?error=Please%20login%20first"
    );

    return;
}


/*
=========================================================
SUCCESS AND ERROR MESSAGES
=========================================================
*/

String successMessage =
    request.getParameter("success");

String errorMessage =
    request.getParameter("error");


/*
=========================================================
PATIENT VARIABLES
=========================================================
*/

int patientId = 0;

String name = "";

String email = "";

String phone = "";

int age = 0;

String gender = "";


/*
=========================================================
LOAD PATIENT DETAILS
=========================================================
*/

try {

    Class.forName(
        "org.postgresql.Driver"
    );


    Connection con =
        DriverManager.getConnection(

            "jdbc:postgresql://localhost:5432/health_appointment",

            "postgres",

            "123"
        );


    String sql =

        "SELECT patient_id, name, email, phone, age, gender " +

        "FROM patient " +

        "WHERE patient_id = ?";


    PreparedStatement ps =
        con.prepareStatement(sql);


    ps.setInt(
        1,
        sessionPatientId
    );


    ResultSet rs =
        ps.executeQuery();


    if (rs.next()) {

        patientId =
            rs.getInt("patient_id");


        name =
            rs.getString("name");


        email =
            rs.getString("email");


        phone =
            rs.getString("phone");


        age =
            rs.getInt("age");


        gender =
            rs.getString("gender");

    }


    rs.close();

    ps.close();

    con.close();


} catch (Exception e) {

    e.printStackTrace();

    errorMessage =
        "Error loading profile: " +
        e.getMessage();

}

%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">


<title>
    Edit Patient Profile - Digital Health
</title>


<style>

/* =====================================================
   GENERAL
===================================================== */

* {

    box-sizing: border-box;

}


body {

    margin: 0;

    font-family: Arial, sans-serif;

    background: #f4f9fc;

}


/* =====================================================
   NAVBAR
===================================================== */

.navbar {

    background: white;

    padding: 18px 7%;

    display: flex;

    justify-content: space-between;

    align-items: center;

    box-shadow:
        0 2px 10px rgba(0,0,0,0.08);

}


.logo {

    color: #1976d2;

    font-size: 23px;

    font-weight: bold;

}


.nav-links {

    display: flex;

    align-items: center;

}


.nav-links a {

    text-decoration: none;

    color: #555;

    margin-left: 25px;

    font-weight: 500;

}


.nav-links a:hover {

    color: #1976d2;

}


/* =====================================================
   PROFILE CONTAINER
===================================================== */

.profile-container {

    width: 90%;

    max-width: 650px;

    margin: 45px auto;

}


/* =====================================================
   PROFILE CARD
===================================================== */

.profile-card {

    background: white;

    padding: 35px;

    border-radius: 20px;

    box-shadow:
        0 7px 20px rgba(0,0,0,0.10);

}


.profile-card h1 {

    text-align: center;

    color: #1565c0;

    margin-top: 0;

    margin-bottom: 8px;

}


.subtitle {

    text-align: center;

    color: #777;

    margin-bottom: 30px;

}


/* =====================================================
   SUCCESS MESSAGE
===================================================== */

.success {

    background: #d4edda;

    color: #155724;

    padding: 13px;

    border-radius: 7px;

    text-align: center;

    margin-bottom: 20px;

    font-weight: bold;

    border:
        1px solid #c3e6cb;

}


/* =====================================================
   ERROR MESSAGE
===================================================== */

.error {

    background: #ffe1e1;

    color: #b30000;

    padding: 13px;

    border-radius: 7px;

    text-align: center;

    margin-bottom: 20px;

    font-weight: bold;

    border:
        1px solid #ffbcbc;

}


/* =====================================================
   LABEL
===================================================== */

label {

    display: block;

    color: #444;

    font-weight: bold;

    margin-top: 17px;

    margin-bottom: 7px;

}


/* =====================================================
   INPUTS
===================================================== */

input,

select {

    width: 100%;

    padding: 13px;

    border:
        1px solid #ccd9df;

    border-radius: 7px;

    font-size: 15px;

    outline: none;

    background: white;

}


input:focus,

select:focus {

    border-color: #008cff;

    box-shadow:
        0 0 5px rgba(0,140,255,0.20);

}


/* =====================================================
   PATIENT ID
===================================================== */

.patient-id {

    background: #eef7fc;

    color: #555;

    padding: 13px;

    border-radius: 7px;

    font-weight: bold;

    border:
        1px solid #d8eaf5;

}


/* =====================================================
   UPDATE BUTTON
===================================================== */

.update-btn {

    width: 100%;

    padding: 14px;

    margin-top: 28px;

    border: none;

    border-radius: 7px;

    background: #1976d2;

    color: white;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;

}


.update-btn:hover {

    background: #0d47a1;

}


.update-btn:active {

    transform:
        scale(0.99);

}


/* =====================================================
   CANCEL BUTTON
===================================================== */

.cancel-btn {

    display: block;

    text-align: center;

    margin-top: 18px;

    color: #1976d2;

    text-decoration: none;

    font-weight: bold;

}


.cancel-btn:hover {

    text-decoration: underline;

}


/* =====================================================
   MOBILE
===================================================== */

@media (max-width: 600px) {

    .navbar {

        flex-direction: column;

        gap: 15px;

        padding: 18px;

    }


    .nav-links {

        flex-wrap: wrap;

        justify-content: center;

    }


    .nav-links a {

        margin: 5px 10px;

        font-size: 14px;

    }


    .profile-container {

        width: 95%;

        margin: 25px auto;

    }


    .profile-card {

        padding: 25px 18px;

    }

}

</style>


</head>


<body>


<!-- =====================================================
     NAVBAR
===================================================== -->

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


        <a href="logout">

            Logout

        </a>


    </div>


</div>



<!-- =====================================================
     PROFILE CONTAINER
===================================================== -->

<div class="profile-container">


    <div class="profile-card">


        <!-- =================================================
             TITLE
        ================================================= -->

        <h1>

            Edit Patient Profile

        </h1>


        <p class="subtitle">

            Update your personal information

        </p>



        <!-- =================================================
             SUCCESS MESSAGE
        ================================================= -->

        <%

        if (successMessage != null &&
            !successMessage.trim().isEmpty()) {

        %>


            <div class="success">

                ✓ <%= successMessage %>

            </div>


        <%

        }

        %>



        <!-- =================================================
             ERROR MESSAGE
        ================================================= -->

        <%

        if (errorMessage != null &&
            !errorMessage.trim().isEmpty()) {

        %>


            <div class="error">

                <%= errorMessage %>

            </div>


        <%

        }

        %>



        <!-- =================================================
             CHECK IF PATIENT EXISTS
        ================================================= -->

        <%

        if (patientId != 0) {

        %>



        <!-- =================================================
             UPDATE PROFILE FORM
        ================================================= -->

        <form action="UpdatePatientProfile"

              method="post">



            <!-- =============================================
                 PATIENT ID
            ============================================== -->

            <label>

                Patient ID

            </label>


            <div class="patient-id">

                P<%= patientId %>

            </div>



            <!-- =============================================
                 NAME
            ============================================== -->

            <label>

                Patient Name

            </label>


            <input

                type="text"

                name="name"

                value="<%= name == null ? "" : name %>"

                required

            >



            <!-- =============================================
                 EMAIL
            ============================================== -->

            <label>

                Email

            </label>


            <input

                type="email"

                name="email"

                value="<%= email == null ? "" : email %>"

                required

            >



            <!-- =============================================
                 PHONE
            ============================================== -->

            <label>

                Phone

            </label>


            <input

                type="tel"

                name="phone"

                value="<%= phone == null ? "" : phone %>"

                required

            >



            <!-- =============================================
                 AGE
            ============================================== -->

            <label>

                Age

            </label>


            <input

                type="number"

                name="age"

                value="<%= age %>"

                min="1"

                max="120"

                required

            >



            <!-- =============================================
                 GENDER
            ============================================== -->

            <label>

                Gender

            </label>


            <select

                name="gender"

                required

            >


                <option value="">

                    Select Gender

                </option>



                <option

                    value="Male"

                    <%= "Male".equalsIgnoreCase(gender)

                        ? "selected"

                        : "" %>

                >

                    Male

                </option>



                <option

                    value="Female"

                    <%= "Female".equalsIgnoreCase(gender)

                        ? "selected"

                        : "" %>

                >

                    Female

                </option>



                <option

                    value="Other"

                    <%= "Other".equalsIgnoreCase(gender)

                        ? "selected"

                        : "" %>

                >

                    Other

                </option>


            </select>



            <!-- =============================================
                 UPDATE BUTTON
            ============================================== -->

            <button

                type="submit"

                class="update-btn"

            >

                Update Profile

            </button>


        </form>



        <!-- =================================================
             CANCEL BUTTON
        ================================================= -->

        <a

            href="profile.jsp"

            class="cancel-btn"

        >

            ← Cancel and Go Back

        </a>



        <%

        } else {

        %>


            <!-- =============================================
                 PATIENT NOT FOUND
            ============================================== -->

            <div class="error">

                Patient profile could not be found.

                <br><br>

                Please login again.

            </div>


            <div
                style="
                    text-align:center;
                    margin-top:20px;
                "
            >

                <a
                    href="loginPatient.jsp"
                    class="cancel-btn"
                >

                    Go to Login

                </a>

            </div>


        <%

        }

        %>


    </div>


</div>


</body>


</html>