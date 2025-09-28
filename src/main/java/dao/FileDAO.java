package dao;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import entity.TopicFile;
import entity.Topic;

public class FileDAO {

	private Connection connection;

	public FileDAO(Connection connection) {
		super();
		this.connection = connection;
	}
	
	public List<TopicFile> getAllFileByCourseId(int course_id) {
	    List<TopicFile> topicFiles = new ArrayList<>();

	    String sql = "SELECT f.* " +
	                 "FROM file f " +
	                 "WHERE f.topic_id IN (SELECT t.topic_id FROM topic t WHERE t.course_id = ?)";

	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, course_id);
	        try (ResultSet rs = ps.executeQuery()) {
	            while (rs.next()) {
	                topicFiles.add(new TopicFile(
	                        rs.getInt("file_id"),
	                        rs.getInt("topic_id"),
	                        rs.getString("file_name"),
	                        rs.getString("file_path"),
	                        rs.getString("description"),
	                        rs.getString("file_type"),
	                        rs.getInt("download_count"),
	                        rs.getString("uploaded_at")
	                ));
	            }
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return topicFiles;
	}
	
	public boolean addFile(TopicFile topicFile) {
        String sql = "INSERT INTO file (topic_id,file_name,file_path, description,file_type,download_count, uploaded_at) VALUES (?,?,?,?,?,?,?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
        	stmt.setInt(1, topicFile.getTopic_id());
            stmt.setString(2, topicFile.getFile_name());
            stmt.setString(3, topicFile.getFile_path());
            stmt.setString(4, topicFile.getFile_description());
            stmt.setString(5, topicFile.getFile_type());
            stmt.setInt(6, topicFile.getDownload_count());
            stmt.setString(7, topicFile.getUploaded_at());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

}
