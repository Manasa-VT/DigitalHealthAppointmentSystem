<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Patient Details - Digital Health</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #e3f2fd, #f8fcff);
        }

        /* NAVBAR */

        .navbar {
            background: #0796d8;
            color: white;

            padding: 18px 7%;

            display: flex;
            justify-content: space-between;
            align-items: center;

            box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .nav-links a {
            color: white;
            text-decoration: none;

            margin-left: 22px;

            font-size: 15px;
        }

        .nav-links a:hover {
            text-decoration: underline;
        }


        /* MAIN */

        .container {
            width: 92%;
            max-width: 1100px;

            margin: 45px auto;
        }


        /* HEADER */

        .page-header {
            text-align: center;

            margin-bottom: 30px;
        }

        .patient-icon {
            width: 70px;
            height: 70px;

            margin: 0 auto 15px;

            border-radius: 50%;

            background: #0796d8;

            color: white;

            display: flex;

            justify-content: center;
            align-items: center;

            font-size: 35px;

            font-weight: bold;
        }

        .page-header h1 {
            color: #087fb8;

            font-size: 30px;

            margin-bottom: 8px;
        }

        .page-header p {
            color: #777;

            font-size: 14px;
        }


        /* TABLE CARD */

        .table-card {
            background: white;

            padding: 25px;

            border-radius: 18px;

            box-shadow:
                0 10px 30px rgba(0,0,0,0.10);

            overflow-x: auto;
        }


        /* TABLE */

        table {
            width: 100%;

            border-collapse: collapse;

            min-width: 650px;
        }

        th {
            background: #0796d8;

            color: white;

            padding: 15px;

            text-align: left;

            font-size: 14px;
        }

        td {
            padding: 14px 15px;

            border-bottom: 1px solid #e5edf1;

            color: #444;

            font-size: 14px;
        }

        tr:hover td {
            background: #f4fbff;
        }


        /* PATIENT ID */

        .patient-id {
            color: #087fb8;

            font-weight: bold;
        }


        /* GENDER */

        .gender {
            display: inline-block;

            padding: 6px 12px;

            border-radius: 20px;

            background: #e3f2fd;

            color: #087fb8;

            font-size: 12px;

            font-weight: bold;
        }


        /* BUTTONS */

        .actions {
            text-align: center;

            margin-top: 25px;
        }

        .actions a {
            display: inline-block;

            padding: 12px 20px;

            margin: 5px;

            border-radius: 8px;

            background: #0796d8;

            color: white;

            text-decoration: none;

            font-weight: bold;

            font-size: 14px;
        }

        .actions a:hover {
            background: #0575aa;
        }


        /* BACK BUTTON */

        .back {
            background: white !important;

            color: #0796d8 !important;

            border: 1px solid #0796d8;
        }

        .back:hover {
            background: #eaf7fd !important;
        }


        /* ERROR */

        .error {
            padding: 15px;

            background: #ffe1e1;

            color: #b30000;

            border-radius: 8px;

            text-align: center;
        }


        /* NO DATA */

        .no-data {
            padding: 30px;

            text-align: center;

            color: #777;
        }


        /* MOBILE */

        @media(max-width:700px) {

            .navbar {
                flex-direction: column;

                gap: 12px;

                padding: 15px;
            }

            .logo {
                font-size: 21px;
            }

            .nav-links {
                text-align: center;
            }

            .nav-links a {
                margin: 5px 8px;

                font-size: 12px;
            }

            .container {
                width: 94%;

                margin: 30px auto;
            }

            .table-card {
                padding: 15px;
            }

            .page-header h1 {
                font-size: 26px;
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

        <a href="${pageContext.request.contextPath}/index.jsp">
            Home
        </a>

        <a href="${pageContext.request.contextPath}/dashboard.jsp">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/displayDoctor.jsp">
            Doctors
        </a>

    </div>

</div>


<!-- MAIN CONTENT -->

<div class="container">


    <!-- HEADER -->

    <div class="page-header">

        <div class="patient-icon">
            +
        </div>

        <h1>
            Patient Details
        </h1>

        <p>
            View registered patients in the Digital Health system
        </p>

    </div>


    <!-- TABLE -->

    <div class="table-card">

<%

try {

    Class.forName("org.postgresql.Driver");

    Connection con =
        DriverManager.getConnection(
            "jdbc:postgresql://localhost:5432/health_appointment",
            "postgres",
            "123"
        );

    String sql =
        "SELECT patient_id, name, age, gender " +
        "FROM patient ORDER BY patient_id ASC";

    Statement st =
        con.createStatement();

    ResultSet rs =
        st.executeQuery(sql);

    boolean hasData = false;

%>


        <table>

            <tr>

                <th>
                    Patient ID
                </th>

                <th>
                    Name
                </th>

                <th>
                    Age
                </th>

                <th>
                    Gender
                </th>

            </tr>


<%

    while (rs.next()) {

        hasData = true;

%>

            <tr>

                <td class="patient-id">
                    <%= rs.getInt("patient_id") %>
                </td>

                <td>
                    <%= rs.getString("name") %>
                </td>

                <td>
                    <%= rs.getInt("age") %>
                </td>

                <td>

                    <span class="gender">
                        <%= rs.getString("gender") %>
                    </span>

                </td>

            </tr>

<%

    }

%>

        </table>


<%

    if (!hasData) {

%>

        <div class="no-data">
            No patients registered yet.
        </div>

<%

    }

    rs.close();

    st.close();

    con.close();

} catch (Exception e) {

%>

        <div class="error">

            Unable to load patient details.

            <br><br>

            <%= e.getMessage() %>

        </div>

<%

}

%>

    </div>


    <!-- BUTTONS -->

    <div class="actions">

        <a href="${pageContext.request.contextPath}/registerPatient.jsp">
            + Register Patient
        </a>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="back">
            &larr; Back to Home
        </a>

    </div>


</div>


</body>

</html>