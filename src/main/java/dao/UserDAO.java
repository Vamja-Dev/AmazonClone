package dao;
import java.sql.*;

public class UserDAO {
    public static boolean register(String name, String email, String password) {
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,email,password) VALUES(?,?,?)");
            ps.setString(1, name);
            ps.setString(2, email.toLowerCase());
            ps.setString(3, password);
            return ps.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); return false; }
    }
    public static boolean login(String email, String password) {
        boolean status = false;
        try (Connection con = DBConnection.getConnection()) {
            // Query using lowercase email to match the registration logic
            String query = "SELECT * FROM users WHERE LOWER(email)=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email.toLowerCase().trim());
            ps.setString(2, password.trim());
            
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = true; 
            }
        } catch (Exception e) {
            e.printStackTrace(); 
        }
        return status;
    }
}