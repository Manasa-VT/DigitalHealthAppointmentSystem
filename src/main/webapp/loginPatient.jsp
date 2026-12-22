<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%
/*
=========================================================
GET ERROR AND SUCCESS MESSAGES
=========================================================
*/

String error =
    request.getParameter("error");

String success =
    request.getParameter("success");


/*
=========================================================
OPTIONAL: REMOVE OLD LOGIN SESSION WHEN LOGIN PAGE OPENS

IMPORTANT:
Do NOT invalidate the session automatically here.

If you invalidate it every time loginPatient.jsp loads,
it can interfere with other navigation.

Logout should be handled by LogoutServlet.
=========================================================
*/
%>


<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">


<title>
    Patient Login - Digital Health
</title>


<style>

/* =====================================================
   RESET
===================================================== */

* {

    box-sizing: border-box;

}


body {

    margin: 0;

    min-height: 100vh;

    font-family: Arial, sans-serif;

    background:
        linear-gradient(
            135deg,
            #eaf6ff,
            #f7fbff
        );

    display: flex;

    justify-content: center;

    align-items: center;

}


/* =====================================================
   LOGIN CONTAINER
===================================================== */

.login-container {

    width: 90%;

    max-width: 560px;

    margin: 30px auto;

}


/* =====================================================
   LOGIN CARD
===================================================== */

.login-card {

    background: white;

    padding: 40px;

    border-radius: 20px;

    box-shadow:
        0 10px 30px
        rgba(0,0,0,0.12);

}


/* =====================================================
   TITLE
===================================================== */

.login-card h1 {

    margin: 0;

    text-align: center;

    color: #1565c0;

    font-size: 32px;

}


.subtitle {

    text-align: center;

    color: #666;

    margin-top: 12px;

    margin-bottom: 30px;

    font-size: 16px;

}


/* =====================================================
   ERROR MESSAGE
===================================================== */

.error-message {

    background: #ffe5e5;

    color: #b30000;

    padding: 13px;

    border-radius: 8px;

    text-align: center;

    margin-bottom: 20px;

    font-weight: bold;

    border:
        1px solid #ffbcbc;

}


/* =====================================================
   SUCCESS MESSAGE
===================================================== */

.success-message {

    background: #e1f7e6;

    color: #166534;

    padding: 13px;

    border-radius: 8px;

    text-align: center;

    margin-bottom: 20px;

    font-weight: bold;

    border:
        1px solid #b7e4c7;

}


/* =====================================================
   LABEL
===================================================== */

label {

    display: block;

    margin-top: 18px;

    margin-bottom: 8px;

    font-size: 16px;

    font-weight: bold;

    color: #444;

}


/* =====================================================
   INPUT
===================================================== */

input {

    width: 100%;

    padding: 14px;

    border:
        1px solid #ccd9df;

    border-radius: 8px;

    font-size: 16px;

    outline: none;

    transition: 0.3s;

}


input:focus {

    border-color: #008cff;

    box-shadow:
        0 0 6px
        rgba(0,140,255,0.25);

}


/* =====================================================
   PASSWORD CONTAINER
===================================================== */

.password-container {

    position: relative;

}


.password-container input {

    padding-right: 50px;

}


/* =====================================================
   SHOW PASSWORD BUTTON
===================================================== */

.show-password {

    position: absolute;

    right: 12px;

    top: 50%;

    transform: translateY(-50%);

    border: none;

    background: transparent;

    cursor: pointer;

    font-size: 18px;

}


/* =====================================================
   FORGOT PASSWORD
===================================================== */

.forgot-password {

    display: block;

    text-align: right;

    margin-top: 10px;

    text-decoration: none;

    color: #1976d2;

    font-weight: bold;

}


.forgot-password:hover {

    text-decoration: underline;

}


/* =====================================================
   LOGIN BUTTON
===================================================== */

.login-btn {

    width: 100%;

    padding: 15px;

    margin-top: 28px;

    border: none;

    border-radius: 8px;

    background: #1976d2;

    color: white;

    font-size: 17px;

    font-weight: bold;

    cursor: pointer;

    transition: 0.3s;

}


.login-btn:hover {

    background: #0d47a1;

}


.login-btn:active {

    transform: scale(0.99);

}


/* =====================================================
   REGISTER SECTION
===================================================== */

.register-section {

    text-align: center;

    margin-top: 25px;

    color: #666;

}


.register-section a {

    color: #1976d2;

    text-decoration: none;

    font-weight: bold;

}


.register-section a:hover {

    text-decoration: underline;

}


/* =====================================================
   BACK HOME
===================================================== */

.back-home {

    display: block;

    text-align: center;

    margin-top: 25px;

    color: #1976d2;

    text-decoration: none;

    font-weight: bold;

    font-size: 16px;

}


.back-home:hover {

    text-decoration: underline;

}


/* =====================================================
   MOBILE
===================================================== */

@media (max-width: 600px) {

    .login-container {

        width: 95%;

    }


    .login-card {

        padding: 30px 22px;

    }


    .login-card h1 {

        font-size: 28px;

    }

}

</style>


</head>


<body>


<!-- =====================================================
     LOGIN CONTAINER
===================================================== -->

<div class="login-container">


    <!-- =================================================
         LOGIN CARD
    ================================================= -->

    <div class="login-card">


        <!-- TITLE -->

        <h1>

            Patient Login

        </h1>


        <p class="subtitle">

            Login to manage your health appointments

        </p>



        <!-- =============================================
             ERROR MESSAGE
        ============================================== -->

        <%

        if (error != null &&
            !error.trim().isEmpty()) {

        %>

            <div class="error-message">

                ❌ <%= error %>

            </div>

        <%

        }

        %>



        <!-- =============================================
             SUCCESS MESSAGE
        ============================================== -->

        <%

        if (success != null &&
            !success.trim().isEmpty()) {

        %>

            <div class="success-message">

                ✓ <%= success %>

            </div>

        <%

        }

        %>



        <!-- =============================================
             LOGIN FORM

             IMPORTANT:
             This matches:

             @WebServlet("/loginPatientServlet")
        ============================================== -->

        <form

            action="loginPatientServlet"

            method="post"

        >


            <!-- =========================================
                 EMAIL
            ========================================== -->

            <label>

                Email

            </label>


            <input

                type="email"

                name="email"

                placeholder="Enter your email"

                required

                autocomplete="email"

            >



            <!-- =========================================
                 PASSWORD
            ========================================== -->

            <label>

                Password

            </label>


            <div class="password-container">


                <input

                    type="password"

                    name="password"

                    id="password"

                    placeholder="Enter your password"

                    required

                    autocomplete="current-password"

                />


                <button

                    type="button"

                    class="show-password"

                    onclick="togglePassword()"

                    aria-label="Show or hide password"

                >

                    👁️

                </button>


            </div>



            <!-- =========================================
                 FORGOT PASSWORD
            ========================================== -->

            <a

                href="forgotPassword.jsp"

                class="forgot-password"

            >

                Forgot Password?

            </a>



            <!-- =========================================
                 LOGIN BUTTON
            ========================================== -->

            <button

                type="submit"

                class="login-btn"

            >

                Login

            </button>


        </form>



        <!-- =============================================
             CREATE ACCOUNT
        ============================================== -->

        <div class="register-section">


            New patient?


            <a href="registerPatient.jsp">

                Create an account

            </a>


        </div>



        <!-- =============================================
             BACK HOME
        ============================================== -->

        <a

            href="index.jsp"

            class="back-home"

        >

            ← Back to Home

        </a>


    </div>


</div>



<!-- =====================================================
     SHOW / HIDE PASSWORD JAVASCRIPT
===================================================== -->

<script>

function togglePassword() {

    const passwordInput =
        document.getElementById("password");


    if (
        passwordInput.type === "password"
    ) {

        passwordInput.type =
            "text";

    } else {

        passwordInput.type =
            "password";

    }

}

</script>


</body>


</html>