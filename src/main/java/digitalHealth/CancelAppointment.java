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

@WebServlet("/CancelAppointment")
public class CancelAppointment extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        int appointmentId =
                Integer.parseInt(request.getParameter("appointment_id"));

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
            );

            String sql =
                    "UPDATE appointment SET status=? " +
                    "WHERE appointment_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, "Cancelled");
            ps.setInt(2, appointmentId);

            int result = ps.executeUpdate();

            if (result > 0) {

                out.println("<h2>Appointment Cancelled Successfully!</h2>");
                out.println("<p>Appointment ID: "
                        + appointmentId + "</p>");

                out.println(
                    "<a href='displayAppointment.jsp'>View My Appointments</a>"
                );

            } else {

                out.println("<h2>Appointment Not Found</h2>");

                out.println(
                    "<a href='cancelAppointment.jsp'>Try Again</a>"
                );
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            out.println("<h2>Error</h2>");
            out.println("<p>" + e.getMessage() + "</p>");

        }
    }
}