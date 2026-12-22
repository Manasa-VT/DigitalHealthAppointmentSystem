<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Patient Registration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        body {
            background: #f4f8fb;
        }

        .register-container {
            max-width: 650px;
            margin: 50px auto;
        }

        .card {
            border: none;
            border-radius: 18px;
        }

        .card-header {
            background: #0d6efd;
            color: white;
            border-radius: 18px 18px 0 0 !important;
            padding: 25px;
        }

        .form-control,
        .form-select {
            border-radius: 10px;
        }

        .btn-register {
            border-radius: 10px;
            padding: 12px;
            font-weight: bold;
        }

        .password-message {
            font-size: 13px;
        }

    </style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-dark bg-primary">

    <div class="container">

        <a class="navbar-brand fw-bold" href="index.jsp">
            <i class="bi bi-heart-pulse-fill"></i>
            Digital Health
        </a>

        <a href="index.jsp" class="btn btn-light btn-sm">
            <i class="bi bi-house"></i> Home
        </a>

    </div>

</nav>


<!-- REGISTRATION -->

<div class="container">

    <div class="register-container">

        <div class="card shadow">

            <div class="card-header text-center">

                <i class="bi bi-person-plus-fill fs-1"></i>

                <h2 class="mb-0 mt-2">
                    Patient Registration
                </h2>

                <p class="mb-0">
                    Create your healthcare account
                </p>

            </div>


            <div class="card-body p-4">

                <form action="RegisterPatient"
                      method="post"
                      onsubmit="return validateForm()">


                    <!-- Patient ID -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-person-badge"></i>
                            Patient ID
                        </label>

                        <input type="number"
                               class="form-control"
                               id="patientId"
                               name="patientId"
                               placeholder="Enter patient ID"
                               required>

                    </div>


                    <!-- Name -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-person"></i>
                            Full Name
                        </label>

                        <input type="text"
                               class="form-control"
                               id="name"
                               name="name"
                               placeholder="Enter your full name"
                               required>

                    </div>


                    <!-- Email -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-envelope"></i>
                            Email
                        </label>

                        <input type="email"
                               class="form-control"
                               id="email"
                               name="email"
                               placeholder="example@gmail.com"
                               required>

                    </div>


                    <!-- Phone -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-telephone"></i>
                            Phone Number
                        </label>

                        <input type="text"
                               class="form-control"
                               id="phone"
                               name="phone"
                               placeholder="10-digit phone number"
                               maxlength="10"
                               required>

                    </div>


                    <!-- Age -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-calendar"></i>
                            Age
                        </label>

                        <input type="number"
                               class="form-control"
                               id="age"
                               name="age"
                               placeholder="Enter your age"
                               min="1"
                               max="120"
                               required>

                    </div>


                    <!-- Gender -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-gender-ambiguous"></i>
                            Gender
                        </label>

                        <select class="form-select"
                                id="gender"
                                name="gender"
                                required>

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


                    <!-- Password -->

                    <div class="mb-3">

                        <label class="form-label">
                            <i class="bi bi-lock"></i>
                            Password
                        </label>

                        <input type="password"
                               class="form-control"
                               id="password"
                               name="password"
                               placeholder="Create a password"
                               required>

                        <div id="passwordMessage"
                             class="password-message mt-1">
                        </div>

                    </div>


                    <!-- Submit -->

                    <button type="submit"
                            class="btn btn-primary btn-register w-100">

                        <i class="bi bi-person-check"></i>
                        Register Patient

                    </button>

                </form>


                <div class="text-center mt-3">

                    <a href="index.jsp">
                        <i class="bi bi-arrow-left"></i>
                        Back to Home
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>


<!-- JAVASCRIPT -->

<script>

    // Phone number validation

    document.getElementById("phone").addEventListener("input", function() {

        this.value = this.value.replace(/[^0-9]/g, "");

    });


    // Password strength

    document.getElementById("password").addEventListener("input", function() {

        let password = this.value;

        let message = document.getElementById("passwordMessage");

        if (password.length < 6) {

            message.innerHTML =
                "Password should contain at least 6 characters.";

            message.style.color = "red";

        } else {

            message.innerHTML =
                "Password strength: Good ✓";

            message.style.color = "green";

        }

    });


    // Form validation

    function validateForm() {

        let name =
            document.getElementById("name").value.trim();

        let email =
            document.getElementById("email").value.trim();

        let phone =
            document.getElementById("phone").value.trim();

        let age =
            document.getElementById("age").value;

        let gender =
            document.getElementById("gender").value;

        let password =
            document.getElementById("password").value;


        // Name validation

        if (name.length < 3) {

            alert("Please enter a valid name.");

            return false;
        }


        // Email validation

        let emailPattern =
            /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (!emailPattern.test(email)) {

            alert("Please enter a valid email address.");

            return false;
        }


        // Phone validation

        if (phone.length !== 10) {

            alert("Phone number must contain exactly 10 digits.");

            return false;
        }


        // Age validation

        if (age < 1 || age > 120) {

            alert("Please enter a valid age.");

            return false;
        }


        // Gender validation

        if (gender === "") {

            alert("Please select your gender.");

            return false;
        }


        // Password validation

        if (password.length < 6) {

            alert("Password must contain at least 6 characters.");

            return false;
        }


        // Confirmation

        return confirm(
            "Are you sure you want to register this patient?"
        );

    }

</script>


</body>
</html>