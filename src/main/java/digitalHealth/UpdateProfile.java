package digitalHealth;

import java.io.IOException;
import java.net.URLEncoder;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/UpdatePatientProfile")
public class UpdateProfile extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session =
            request.getSession(false);

        // Check if patient is logged in
        if (session == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                "loginPatient.jsp?error=Please%20login%20first"
            );

            return;
        }

        int patientId =
            (Integer) session.getAttribute("patientId");

        String name =
            request.getParameter("name");

        String email =
            request.getParameter("email");

        String phone =
            request.getParameter("phone");

        String ageText =
            request.getParameter("age");

        String gender =
            request.getParameter("gender");

        // Validate fields
        if (name == null || name.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            phone == null || phone.trim().isEmpty() ||
            ageText == null || ageText.trim().isEmpty() ||
            gender == null || gender.trim().isEmpty()) {

            response.sendRedirect(
                "editProfile.jsp?error=" +
                URLEncoder.encode(
                    "All fields are required",
                    "UTF-8"
                )
            );

            return;
        }

        try {

            int age =
                Integer.parseInt(ageText);

            // Validate age
            if (age < 1 || age > 120) {

                response.sendRedirect(
                    "editProfile.jsp?error=" +
                    URLEncoder.encode(
                        "Please enter a valid age",
                        "UTF-8"
                    )
                );

                return;
            }

            Class.forName(
                "org.postgresql.Driver"
            );

            Connection con =
                DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
                );

            // Update using patient_id
            String sql =
                "UPDATE patient SET " +
                "name = ?, " +
                "email = ?, " +
                "phone = ?, " +
                "age = ?, " +
                "gender = ? " +
                "WHERE patient_id = ?";

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setString(1, name.trim());
            ps.setString(2, email.trim());
            ps.setString(3, phone.trim());
            ps.setInt(4, age);
            ps.setString(5, gender);
            ps.setInt(6, patientId);

            int result =
                ps.executeUpdate();

            ps.close();
            con.close();

            if (result > 0) {

                // Update session values
                session.setAttribute(
                    "user",
                    email.trim()
                );

                session.setAttribute(
                    "patientName",
                    name.trim()
                );

                // Redirect back to edit profile
                response.sendRedirect(
                    "editProfile.jsp?success=" +
                    URLEncoder.encode(
                        "Profile updated successfully!",
                        "UTF-8"
                    )
                );

            } else {

                response.sendRedirect(
                    "editProfile.jsp?error=" +
                    URLEncoder.encode(
                        "Profile could not be updated",
                        "UTF-8"
                    )
                );
            }

        } catch (NumberFormatException e) {

            response.sendRedirect(
                "editProfile.jsp?error=" +
                URLEncoder.encode(
                    "Age must be a valid number",
                    "UTF-8"
                )
            );

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "editProfile.jsp?error=" +
                URLEncoder.encode(
                    "Update failed: " + e.getMessage(),
                    "UTF-8"
                )
            );
        }
    }


    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            "editProfile.jsp"
        );
    }
}