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

@WebServlet("/loginPatient")
public class LoginPatient extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
            );

            String sql =
                    "SELECT * FROM patient WHERE email = ? AND password = ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // Get patient name
                String name = rs.getString("name");

                // Create session
                HttpSession session = request.getSession();

                session.setAttribute("patientName", name);
                session.setAttribute("patientEmail", email);

                // Go to patient dashboard
                response.sendRedirect(
                        request.getContextPath() + "/dashboard.jsp"
                );

            } else {

                response.setContentType("text/html");

                response.getWriter().println(
                        "<h2 style='color:red; text-align:center;'>"
                        + "Invalid Email or Password!"
                        + "</h2>"
                );

                response.getWriter().println(
                        "<div style='text-align:center;'>"
                        + "<a href='loginPatient.jsp'>Back to Login</a>"
                        + "</div>"
                );
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();

            response.setContentType("text/html");

            response.getWriter().println(
                    "<h2 style='color:red;'>Error: "
                    + e.getMessage()
                    + "</h2>"
            );
        }
    }
}