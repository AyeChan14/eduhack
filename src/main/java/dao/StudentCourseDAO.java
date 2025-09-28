package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import entity.StudentCourseInfo;

public class StudentCourseDAO {

	private Connection connection;

	public StudentCourseDAO(Connection connection) {
		super();
		this.connection = connection;
	}
	
	public List<StudentCourseInfo> getEnrollStudents() {
		List<StudentCourseInfo> list = new ArrayList<>();

		String sql = "SELECT DISTINCT u.name, c.title, sc.date " +
		             "FROM student_course sc " +
		             "JOIN users u ON sc.student_id = u.user_id " +
		             "JOIN course c ON sc.course_id = c.course_id";

		try (PreparedStatement ps = connection.prepareStatement(sql);
		     ResultSet rs = ps.executeQuery()) {

		    while (rs.next()) {
		        String name = rs.getString("name");
		        String title = rs.getString("title");
		        LocalDateTime date = rs.getTimestamp("date").toLocalDateTime();
		        

		        list.add(new StudentCourseInfo(name, title, date));
		    }
		    return list;
		} catch (Exception e) {
		    e.printStackTrace();
		}
		return null;
	
	}
}
