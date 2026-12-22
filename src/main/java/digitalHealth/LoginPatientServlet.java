package digitalHealth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/loginPatientServlet")
public class LoginPatientServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("loginPatient.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // Validate empty fields
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {

            response.sendRedirect(
                "loginPatient.jsp?error=Please%20enter%20email%20and%20password"
            );

            return;
        }

        email = email.trim();

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String sql =
                "SELECT patient_id, name, email " +
                "FROM patient " +
                "WHERE email = ? AND password = ?";

            PreparedStatement ps =
                con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // Remove old session first
                HttpSession oldSession =
                    request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                // Create new session
                HttpSession session =
                    request.getSession(true);

                // Store patient information
                session.setAttribute(
                    "user",
                    rs.getString("email")
                );

                session.setAttribute(
                    "patientId",
                    rs.getInt("patient_id")
                );

                session.setAttribute(
                    "patientName",
                    rs.getString("name")
                );

                // Redirect ONLY after successful login
                response.sendRedirect("dashboard.jsp");

            } else {

                // IMPORTANT:
                // Remove old session if wrong credentials are entered
                HttpSession session =
                    request.getSession(false);

                if (session != null) {
                    session.invalidate();
                }

                response.sendRedirect(
                    "loginPatient.jsp?error=Invalid%20Email%20or%20Password"
                );
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                "loginPatient.jsp?error=Login%20error"
            );
        }
    }
}