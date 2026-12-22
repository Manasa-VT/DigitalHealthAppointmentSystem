package digitalHealth;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class DeleteDoctor {

    public static boolean deleteDoctor(int doctorId) {

        boolean deleted = false;

        try {
            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String sql = "DELETE FROM doctor WHERE doctor_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, doctorId);

            int result = ps.executeUpdate();

            if (result > 0) {
                deleted = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return deleted;
    }
}