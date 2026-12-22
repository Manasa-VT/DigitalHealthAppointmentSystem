<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Patient Registration - Digital Health</title>

<style>

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
}

body {
    min-height: 100vh;

    background: linear-gradient(
        135deg,
        #e8f7ff,
        #f7fbff
    );

    display: flex;
    justify-content: center;
    align-items: center;

    padding: 25px;
}

.register-card {

    width: 100%;
    max-width: 650px;

    background: white;

    padding: 35px 40px;

    border-radius: 22px;

    box-shadow:
        0 12px 40px rgba(0,0,0,0.10);
}

.header {
    text-align: center;
    margin-bottom: 28px;
}

.logo-icon {

    width: 70px;
    height: 70px;

    margin: auto;
    margin-bottom: 15px;

    border-radius: 20px;

    background: linear-gradient(
        135deg,
        #0796d8,
        #35c0ee
    );

    display: flex;
    justify-content: center;
    align-items: center;

    font-size: 35px;

    box-shadow:
        0 8px 20px rgba(7,150,216,0.25);
}

.header h1 {

    color: #087fb8;

    font-size: 29px;

    margin-bottom: 8px;
}

.header p {

    color: #777;

    font-size: 14px;

    line-height: 1.5;
}

.form-row {

    display: grid;

    grid-template-columns: 1fr 1fr;

    gap: 18px;
}

.form-group {

    margin-bottom: 19px;
}

label {

    display: block;

    margin-bottom: 8px;

    font-size: 14px;

    font-weight: bold;

    color: #37474f;
}

.input-box {

    position: relative;
}

.input-icon {

    position: absolute;

    left: 14px;

    top: 50%;

    transform: translateY(-50%);

    font-size: 17px;

    color: #0796d8;

    z-index: 1;
}

input,
select {

    width: 100%;

    padding: 13px 14px 13px 43px;

    border: 1px solid #d5e2e9;

    border-radius: 10px;

    background: #f9fcfe;

    font-size: 14px;

    outline: none;

    transition: 0.3s;
}

input:focus,
select:focus {

    border-color: #0796d8;

    background: white;

    box-shadow:
        0 0 0 4px rgba(7,150,216,0.10);
}

.password-input {

    padding-right: 45px;
}

.eye-button {

    position: absolute;

    right: 12px;

    top: 50%;

    transform: translateY(-50%);

    border: none;

    background: transparent;

    cursor: pointer;

    font-size: 18px;

    padding: 3px;
}

.register-btn {

    width: 100%;

    padding: 15px;

    margin-top: 8px;

    border: none;

    border-radius: 11px;

    background: linear-gradient(
        135deg,
        #0796d8,
        #06a6df
    );

    color: white;

    font-size: 16px;

    font-weight: bold;

    cursor: pointer;

    box-shadow:
        0 7px 18px rgba(7,150,216,0.25);

    transition: 0.3s;
}

.register-btn:hover {

    transform: translateY(-2px);

    box-shadow:
        0 10px 25px rgba(7,150,216,0.35);
}

.login-text {

    text-align: center;

    margin-top: 20px;

    color: #777;

    font-size: 14px;
}

.login-text a {

    color: #0796d8;

    text-decoration: none;

    font-weight: bold;
}

.login-text a:hover {

    text-decoration: underline;
}

.home-link {

    display: block;

    text-align: center;

    margin-top: 14px;

    color: #555;

    text-decoration: none;

    font-size: 13px;
}

.home-link:hover {

    color: #0796d8;
}

.security {

    margin-top: 20px;

    padding: 13px;

    border-radius: 10px;

    background: #eef9ff;

    text-align: center;

    color: #477080;

    font-size: 12px;
}

@media(max-width:600px) {

    body {

        padding: 15px;

    }

    .register-card {

        padding: 28px 20px;

        border-radius: 18px;
    }

    .header h1 {

        font-size: 25px;

    }

    .form-row {

        grid-template-columns: 1fr;

        gap: 0;

    }

}

</style>

</head>

<body>

<div class="register-card">

    <div class="header">

        <div class="logo-icon">
            🏥
        </div>

        <h1>
            Create Patient Account
        </h1>

        <p>
            Join Digital Health and manage
            your healthcare easily.
        </p>

    </div>

    <form action="${pageContext.request.contextPath}/RegisterPatient"
          method="post">

        <div class="form-row">

            <div class="form-group">

                <label>
                    Patient ID
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        🆔
                    </span>

                    <input
                        type="number"
                        name="patientId"
                        placeholder="Enter patient ID"
                        required>

                </div>

            </div>

            <div class="form-group">

                <label>
                    Full Name
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        👤
                    </span>

                    <input
                        type="text"
                        name="name"
                        placeholder="Enter your name"
                        required>

                </div>

            </div>

        </div>

        <div class="form-row">

            <div class="form-group">

                <label>
                    Email
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        📧
                    </span>

                    <input
                        type="email"
                        name="email"
                        placeholder="Enter your email"
                        required>

                </div>

            </div>

            <div class="form-group">

                <label>
                    Phone
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        📱
                    </span>

                    <input
                        type="tel"
                        name="phone"
                        placeholder="Enter phone number"
                        required>

                </div>

            </div>

        </div>

        <div class="form-row">

            <div class="form-group">

                <label>
                    Age
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        🎂
                    </span>

                    <input
                        type="number"
                        name="age"
                        min="1"
                        max="120"
                        placeholder="Enter age"
                        required>

                </div>

            </div>

            <div class="form-group">

                <label>
                    Gender
                </label>

                <div class="input-box">

                    <span class="input-icon">
                        ⚧️
                    </span>

                    <select name="gender" required>

                        <option value="">
                            Select Gender
                        </option>

                        <option value="Male">
                            Male
                        </option>

                        <option value="Female">
                            Female
                        </option>

                        <option value="Other">
                            Other
                        </option>

                    </select>

                </div>

            </div>

        </div>

        <div class="form-group">

            <label>
                Password
            </label>

            <div class="input-box">

                <span class="input-icon">
                    🔒
                </span>

                <input
                    type="password"
                    id="password"
                    name="password"
                    class="password-input"
                    placeholder="Create a password"
                    minlength="4"
                    required>

                <button
                    type="button"
                    class="eye-button"
                    onclick="togglePassword()"
                    id="eyeButton">

                    👁️

                </button>

            </div>

        </div>

        <button
            type="submit"
            class="register-btn">

            ✓ Create Patient Account

        </button>

    </form>

    <div class="security">

        🔒 Your personal information is securely
        stored in Digital Health.

    </div>

    <div class="login-text">

        Already have an account?

        <a href="loginPatient.jsp">
            Login here
        </a>

    </div>

    <a href="index.jsp"
       class="home-link">

        &larr; Back to Home

    </a>

</div>

<script>

function togglePassword() {

    var password = document.getElementById("password");

    var eyeButton = document.getElementById("eyeButton");

    if (password.type === "password") {

        password.type = "text";

        eyeButton.innerHTML = "🙈";

    } else {

        password.type = "password";

        eyeButton.innerHTML = "👁️";

    }

}

</script>

</body>

</html>