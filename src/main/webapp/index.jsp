<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>

    <meta charset="UTF-8">

    <title>Digital Health Appointment System</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: white;
        }

        /* ================= HERO SECTION ================= */

        .hero {
            height: 500px;
            background: linear-gradient(135deg, #0878d1, #12b5d8);

            display: flex;
            justify-content: center;
            align-items: center;

            text-align: center;
            color: white;
        }

        .hero-content {
            width: 100%;
        }

        .hero h1 {
            font-size: 45px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        /* ================= BUTTONS ================= */

        .btn {
            display: inline-block;

            padding: 14px 25px;

            margin: 5px;

            border-radius: 6px;

            text-decoration: none;

            font-size: 16px;

            cursor: pointer;
        }

        .register-btn {
            background-color: white;
            color: #0878d1;
        }

        .login-btn {
            background-color: transparent;
            color: white;
            border: 1px solid white;
        }

        .btn:hover {
            opacity: 0.85;
        }


        /* ================= SERVICES ================= */

        .services {
            padding: 60px 5%;

            text-align: center;
        }

        .services h2 {
            font-size: 32px;
            color: #234b70;

            margin-bottom: 10px;
        }

        .services > p {
            color: #777;

            margin-bottom: 40px;
        }

        .service-container {

            display: flex;

            justify-content: center;

            gap: 30px;

            flex-wrap: wrap;
        }

        .service-card {

            width: 30%;

            min-width: 280px;

            padding: 35px 25px;

            background-color: white;

            border-radius: 10px;

            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
        }

        .service-icon {

            font-size: 45px;

            margin-bottom: 15px;
        }

        .service-card h3 {

            font-size: 22px;

            color: #444;

            margin-bottom: 12px;
        }

        .service-card p {

            color: #777;

            margin-bottom: 25px;
        }

        .service-btn {

            display: block;

            width: 100%;

            padding: 12px;

            background-color: #0aa5d8;

            color: white;

            text-decoration: none;

            border-radius: 5px;

            font-size: 16px;
        }

        .service-btn:hover {

            background-color: #078db9;
        }


        /* ================= MOBILE ================= */

        @media (max-width: 768px) {

            .hero {

                height: 450px;

                padding: 20px;
            }

            .hero h1 {

                font-size: 32px;
            }

            .hero p {

                font-size: 16px;
            }

            .service-card {

                width: 90%;
            }
        }

    </style>

</head>


<body>


<!-- ================= HERO SECTION ================= -->

<section class="hero">

    <div class="hero-content">

        <h1>Your Health, Our Priority</h1>

        <p>
            Book and manage your healthcare appointments easily.
        </p>


        <!-- REGISTER BUTTON -->

        <a href="register.jsp"
           class="btn register-btn">

            👤 Register as Patient

        </a>


        <!-- LOGIN BUTTON -->

        <a href="loginPatient.jsp"
           class="btn login-btn">

            🔐 Login

        </a>

    </div>

</section>



<!-- ================= SERVICES SECTION ================= -->

<section class="services">

    <h2>Our Services</h2>

    <p>
        Simple and convenient healthcare management
    </p>


    <div class="service-container">


        <!-- PATIENT REGISTRATION -->

        <div class="service-card">

            <div class="service-icon">
                👤
            </div>

            <h3>
                Patient Registration
            </h3>

            <p>
                Register easily and manage your healthcare information.
            </p>

            <a href="register.jsp"
               class="service-btn">

                Register Now

            </a>

        </div>



        <!-- DOCTORS -->

        <div class="service-card">

            <div class="service-icon">
                👨‍⚕️
            </div>

            <h3>
                Doctors
            </h3>

            <p>
                Add and manage doctors and their specialization.
            </p>

            <a href="addDoctor.jsp"
               class="service-btn">

                Add Doctor

            </a>

        </div>



        <!-- APPOINTMENTS -->

        <div class="service-card">

            <div class="service-icon">
                📅
            </div>

            <h3>
                Appointments
            </h3>

            <p>
                Book and manage healthcare appointments easily.
            </p>

            <a href="appointment.jsp"
               class="service-btn">

                Book Appointment

            </a>

        </div>


    </div>

</section>


</body>
</html>