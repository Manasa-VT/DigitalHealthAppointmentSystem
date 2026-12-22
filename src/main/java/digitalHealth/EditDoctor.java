package digitalHealth;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class EditDoctor {

    public static String[] getDoctor(int doctorId) {

        String[] doctor = null;

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String sql = "SELECT doctor_id, name, specialization, qualification, " +
                         "experience, gender, email, phone, availability " +
                         "FROM doctor WHERE doctor_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, doctorId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                doctor = new String[9];

                doctor[0] = String.valueOf(rs.getInt("doctor_id"));
                doctor[1] = rs.getString("name");
                doctor[2] = rs.getString("specialization");
                doctor[3] = rs.getString("qualification");
                doctor[4] = String.valueOf(rs.getInt("experience"));
                doctor[5] = rs.getString("gender");
                doctor[6] = rs.getString("email");
                doctor[7] = rs.getString("phone");
                doctor[8] = rs.getString("availability");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return doctor;
    }


    public static boolean updateDoctor(
            int doctorId,
            String name,
            String specialization,
            String qualification,
            int experience,
            String gender,
            String email,
            String phone,
            String availability) {

        boolean updated = false;

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/health_appointment",
                "postgres",
                "123"
            );

            String sql =
                "UPDATE doctor SET name=?, specialization=?, qualification=?, " +
                "experience=?, gender=?, email=?, phone=?, availability=? " +
                "WHERE doctor_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, specialization);
            ps.setString(3, qualification);
            ps.setInt(4, experience);
            ps.setString(5, gender);
            ps.setString(6, email);
            ps.setString(7, phone);
            ps.setString(8, availability);
            ps.setInt(9, doctorId);

            int result = ps.executeUpdate();

            if (result > 0) {
                updated = true;
            }

            ps.close();
            con.close();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return updated;
    }
}