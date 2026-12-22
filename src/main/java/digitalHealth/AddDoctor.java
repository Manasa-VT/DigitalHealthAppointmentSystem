package digitalHealth;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/addDoctor")
public class AddDoctor extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");

        String specialization =
                request.getParameter("specialization");

        String email =
                request.getParameter("email");

        String phone =
                request.getParameter("phone");

        String qualification =
                request.getParameter("qualification");

        String experienceText =
                request.getParameter("experience");

        String gender =
                request.getParameter("gender");

        // Get availability from the dropdown
        String availability =
                request.getParameter("availability");


        try {

            int experience =
                    Integer.parseInt(experienceText);


            Class.forName("org.postgresql.Driver");


            Connection con =
                    DriverManager.getConnection(
                            "jdbc:postgresql://localhost:5432/health_appointment",
                            "postgres",
                            "123"
                    );


            String sql =
                    "INSERT INTO doctor " +
                    "(name, specialization, email, phone, qualification, " +
                    "experience, gender, availability) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";


            PreparedStatement ps =
                    con.prepareStatement(sql);


            ps.setString(1, name);

            ps.setString(2, specialization);

            ps.setString(3, email);

            ps.setString(4, phone);

            ps.setString(5, qualification);

            ps.setInt(6, experience);

            ps.setString(7, gender);

            ps.setString(8, availability);


            int result =
                    ps.executeUpdate();


            ps.close();

            con.close();


            if (result > 0) {

                response.sendRedirect(
                        "displayDoctor.jsp?message=Doctor%20added%20successfully"
                );

            } else {

                response.sendRedirect(
                        "addDoctor.jsp?error=Doctor%20could%20not%20be%20added"
                );
            }


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    "addDoctor.jsp?error=" +
                    java.net.URLEncoder.encode(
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

        response.sendRedirect("addDoctor.jsp");

    }
}