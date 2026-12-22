package digitalHealth;

import java.sql.*;

public class DisplayDoctor {

    public static void main(String[] args) {

        try {
            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
            );

            String sql = "SELECT * FROM doctor ORDER BY doctor_id ASC";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            System.out.println("Doctor Details");
            System.out.println("-----------------------------------------------");

            while (rs.next()) {

                System.out.println("Doctor ID      : " + rs.getInt("doctor_id"));
                System.out.println("Name           : " + rs.getString("name"));
                System.out.println("Specialization : " + rs.getString("specialization"));
                System.out.println("Email          : " + rs.getString("email"));
                System.out.println("Phone          : " + rs.getString("phone"));
                System.out.println("Availability   : " + rs.getString("availability"));

                System.out.println("-----------------------------------------------");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}