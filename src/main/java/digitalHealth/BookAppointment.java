package digitalHealth;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class BookAppointment {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        try {
            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:postgresql://localhost:5432/health_appointment",
                    "postgres",
                    "123"
            );

            System.out.print("Enter Patient ID: ");
            int patientId = sc.nextInt();

            System.out.print("Enter Doctor ID: ");
            int doctorId = sc.nextInt();

            System.out.print("Enter Appointment Date (YYYY-MM-DD): ");
            String date = sc.next();

            System.out.print("Enter Appointment Time (HH:MM): ");
            String time = sc.next();

            String sql = "INSERT INTO appointment " +
                    "(patient_id, doctor_id, appointment_date, appointment_time, status) " +
                    "VALUES (?, ?, ?, ?, ?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, patientId);
            ps.setInt(2, doctorId);
            ps.setDate(3, java.sql.Date.valueOf(date));
            ps.setTime(4, java.sql.Time.valueOf(time + ":00"));
            ps.setString(5, "Booked");

            int result = ps.executeUpdate();

            if (result > 0) {
                System.out.println("Appointment booked successfully!");
            }

            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        sc.close();
    }
}