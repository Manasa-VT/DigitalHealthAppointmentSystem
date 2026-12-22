package digitalHealth;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class DisplayPatient {

    public static void main(String[] args) {

        try {
            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String sql = "SELECT * FROM patient";

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery(sql);

            System.out.println("Patient Details");
            System.out.println("-----------------------------");

            while (rs.next()) {

                System.out.println("Patient ID : " + rs.getInt("patient_id"));
                System.out.println("Name       : " + rs.getString("name"));
                System.out.println("Age        : " + rs.getInt("age"));
                System.out.println("Gender     : " + rs.getString("gender"));
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}