package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import entity.Role;
import entity.Topic;
import entity.User;


public class TopicDAO {
	private Connection connection;

	public TopicDAO(Connection connection) {
		super();
		this.connection = connection;
	}
	
	public List<Topic> getTopicbyCourseId(int course_id) {
		List<Topic> topics = new ArrayList<>();
        System.out.println(topics.size());
        String sql = "SELECT * FROM topic where course_id="+course_id;
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            while (rs.next()) {
                topics.add(new Topic(
                    rs.getInt("topic_id"),
                    rs.getInt("course_id"),
                    rs.getString("topic_name"),
                    rs.getString("created_at")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return topics;
		
	}
	
	// Create a new user
    public boolean addTopic(Topic topic) {
        String sql = "INSERT INTO topic (course_id,topic_name, created_at) VALUES (?,?,?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
        	stmt.setInt(1, topic.getCourseId());
            stmt.setString(2, topic.getTopicName());
            stmt.setString(3, topic.getCreatedAt());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    public Topic addTopicReturnObject(Topic topic) {
        String sql = "INSERT INTO topic (course_id, topic_name, created_at) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            stmt.setInt(1, topic.getCourseId());
            stmt.setString(2, topic.getTopicName());
            stmt.setString(3, topic.getCreatedAt());
            int rowsAffected = stmt.executeUpdate();  
            if (rowsAffected > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        int generatedId = rs.getInt(1); 
                        return new Topic(
                            generatedId,
                            topic.getCourseId(),
                            topic.getTopicName(),
                            topic.getCreatedAt()
                        );
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    
   
    
}
