package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import entity.Role;
import entity.User;

public class UserDAO {

	private Connection connection;

	public UserDAO(Connection connection) {
        this.connection = connection;
    }
	
	// Create a new user
    public boolean addUser(User user) {
        String sql = "INSERT INTO users (name, email,password,role,image) VALUES (?,?,?,?,?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, user.getName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getPassword());
            stmt.setString(4, user.getRole().name());
            stmt.setString(5, user.getImage());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

 // Get users by email containing substring (case-insensitive)
	public User getUserbyEmailAndPassword(String usernameOrEmail,String password) {
		String sql = "SELECT * FROM users WHERE (name = ? OR email = ?) AND password = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, usernameOrEmail);
            stmt.setString(2, usernameOrEmail);
            stmt.setString(3, password);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new User(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),
                    Role.valueOf(rs.getString("role")),
                    rs.getString("image")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;	}
	
	
	public List<User> getAllUserByRole(String role){
		List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM users WHERE role = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, role);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                users.add(new User(
                    rs.getInt("user_id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("password"),                   
                    Role.valueOf(rs.getString("role")),
                    rs.getString("created_at"),
                    rs.getString("image"),
                    rs.getString("specialization"),
                    rs.getString("status")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
		
	}

	public boolean addInstructor(User user) {
		String sql = "INSERT INTO users(name, email,password,role,created_at,image,specialization,status) Values (?,?,?,?,?,?,?,?) ";
		try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1, user.getName());
            stmt.setString(2, user.getEmail());
            stmt.setInt(3, 0);
            stmt.setString(4, user.getRole().name());
            stmt.setString(5, user.getCreated_at());
            stmt.setString(6, user.getImage());
            stmt.setString(7, user.getSpecialization());
            stmt.setString(8, user.getStatus());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
	}

	public boolean updatePwdForInstructor(String password, int user_id) {
		String sql = "UPDATE users SET password = ?,status=? WHERE user_id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setString(1,password);
            stmt.setString(2, "active");
            stmt.setInt(3,user_id);             
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
	}

	public int getUserIdByNameAndPassword(String nameOremail, String password) {
	    String sql = "SELECT user_id FROM users WHERE (name = ? OR email = ?) AND password = ?";
	    try (PreparedStatement stmt = connection.prepareStatement(sql)) {
	        stmt.setString(1, nameOremail);
	        stmt.setString(2, nameOremail);
	        stmt.setString(3, password);

	        ResultSet rs = stmt.executeQuery();
	        if (rs.next()) {  // always check before accessing result
	            return rs.getInt("user_id");
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return 0;  // default if no match
	}

	

	
}
