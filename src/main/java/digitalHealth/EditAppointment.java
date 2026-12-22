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

@WebServlet("/EditAppointment")
public class EditAppointment extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String appointmentIdText =
                request.getParameter("appointment_id");

        String appointmentDate =
                request.getParameter("appointment_date");

        String appointmentTime =
                request.getParameter("appointment_time");

        try {

            int appointmentId =
                    Integer.parseInt(appointmentIdText);

            Class.forName("org.postgresql.Driver");

            Connection con =
                    DriverManager.getConnection(
                            "jdbc:postgresql://localhost:5432/health_appointment",
                            "postgres",
                            "123"
                    );

            String sql =
                    "UPDATE appointment " +
                    "SET appointment_date = ?, " +
                    "appointment_time = ? " +
                    "WHERE appointment_id = ?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setDate(
                    1,
                    java.sql.Date.valueOf(appointmentDate)
            );

            ps.setTime(
                    2,
                    java.sql.Time.valueOf(
                            appointmentTime + ":00"
                    )
            );

            ps.setInt(
                    3,
                    appointmentId
            );

            int result =
                    ps.executeUpdate();

            ps.close();
            con.close();

            if (result > 0) {

                response.sendRedirect(
                        "displayAppointment.jsp?message=" +
                        URLEncoder.encode(
                                "Appointment updated successfully",
                                "UTF-8"
                        )
                );

            }
            else {

                response.sendRedirect(
                        "displayAppointment.jsp?error=" +
                        URLEncoder.encode(
                                "Appointment could not be updated",
                                "UTF-8"
                        )
                );

            }

        }
        catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "displayAppointment.jsp?error=" +
                    URLEncoder.encode(
                            e.getMessage(),
                            "UTF-8"
                    )
            );

        }

    }


    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
                "displayAppointment.jsp"
        );

    }

}