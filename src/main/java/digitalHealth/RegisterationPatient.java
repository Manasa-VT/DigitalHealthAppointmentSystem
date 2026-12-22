package digitalHealth;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/RegisterPatient")
public class RegisterationPatient extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        int patientId = Integer.parseInt(request.getParameter("patientId"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        String password = request.getParameter("password");

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
            );

            String sql = "INSERT INTO patient " +
                    "(patient_id, name, email, phone, age, gender, password) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, patientId);
            ps.setString(2, name);
            ps.setString(3, email);
            ps.setString(4, phone);
            ps.setInt(5, age);
            ps.setString(6, gender);
            ps.setString(7, password);

            int result = ps.executeUpdate();

            if (result > 0) {
                out.println("<h2>Patient Registration Successful!</h2>");
                out.println("<p>Patient Name: " + name + "</p>");
                out.println("<a href='index.jsp'>Back to Home</a>");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            out.println("<h2>Registration Failed</h2>");
            out.println("<p>" + e.getMessage() + "</p>");
        }
    }
}