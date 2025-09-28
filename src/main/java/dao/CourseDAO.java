package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import entity.Course;
import entity.Role;
import entity.StudentCourseInfo;
import entity.Topic;
import java.sql.Timestamp;


public class CourseDAO {

	private Connection connection;
	
	public CourseDAO(Connection connection)
	{
		this.connection = connection;
	}
	
	public Course getDetailCourseBycourse_id(int course_id) {
		String sql = "SELECT * FROM course WHERE course_id = ?";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
            stmt.setInt(1, course_id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Course(
                        rs.getInt("course_id"),
                        rs.getInt("price"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("duration_weeks"),
                        rs.getString("image")
                        );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
	}
	
	public List<Course> getCoursesByInstructor(int instructorId) throws SQLException {
	    List<Course> courses = new ArrayList<>();

	    String sql = "SELECT * " +
	                 "FROM course c " +
	                 "JOIN instructor_course ic ON c.course_id = ic.course_id " +
	                 "WHERE ic.instructor_id = ?";

	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, instructorId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            Course course = new Course();
	            course.setCourse_id(rs.getInt("course_id"));
	            course.setTitle(rs.getString("title"));
	            course.setDescription(rs.getString("description"));
	            course.setDuration(rs.getString("duration_weeks"));
	            courses.add(course);
	        }
	    }
	    return courses;
	}
	
	public List<Course> getAllCouses() {
        List<Course> courses = new ArrayList<>();
//        System.out.println(courses.size());
        String sql = "SELECT * FROM course";
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery(sql);
            while (rs.next()) {
                Course c = new Course(
                    rs.getInt("course_id"),
                    rs.getInt("price"),
                    rs.getString("title"),
                    rs.getString("description"),
                    rs.getString("duration_weeks"),
                    rs.getString("image"),
                    rs.getString("created_at")
                );
//                System.out.println("Loaded course: " + c.getTitle());
                courses.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }
	
	public boolean addCourse(int course_id, int instructor_id) {
        String sql = "INSERT INTO instructor_course (course_id,instructor_id) VALUES (?,?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
        	stmt.setInt(1, course_id);
            stmt.setInt(2, instructor_id);
           
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

	public Course addCourseReturnObject(Course new_course) {
		String sql = "INSERT INTO course(title,description,duration_weeks,created_at,price,image) VALUES (?,?,?,?,?,?)";        
        try (PreparedStatement stmt = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
        	stmt.setString(1, new_course.getTitle());
            stmt.setString(2, new_course.getDescription());
            stmt.setString(3, new_course.getDuration());
            stmt.setString(4, new_course.getCreated_at());
            stmt.setInt(5, new_course.getPrice());
            stmt.setString(6, new_course.getImagePath());
            int rowsAffected = stmt.executeUpdate();  
            if (rowsAffected > 0) {
                try (ResultSet rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        int generatedId = rs.getInt(1); 
                        return new Course(
                            generatedId,
                            new_course.getPrice(),
                            new_course.getTitle(),
                            new_course.getDescription(),
                            new_course.getDuration(),
                            new_course.getImagePath()
                        );
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
	}

	public boolean addStu_Cou(StudentCourseInfo sc) {
		String sql = "INSERT INTO student_course (student_id,course_id,date) VALUES (?,?,?)";
        try (PreparedStatement stmt = connection.prepareStatement(sql)) {
        	stmt.setInt(1, sc.getStudentId() );
            stmt.setInt(2, sc.getCourseId());
            stmt.setTimestamp(3, Timestamp.valueOf(sc.getDate()));
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
	}

	public List<Course> getAllCoursesByStudentId(int user_id) {
	    List<Course> courses = new ArrayList<>();
	    String sql = "SELECT * FROM course WHERE course_id IN (SELECT course_id FROM student_course WHERE student_id = ?)";
	    try (PreparedStatement stmt = connection.prepareStatement(sql)) {
	        stmt.setInt(1, user_id);   // set the parameter
	        try (ResultSet rs = stmt.executeQuery()) {  // no sql string here!
	            while (rs.next()) {
	                Course c = new Course(
	                    rs.getInt("course_id"),
	                    rs.getInt("price"),
	                    rs.getString("title"),
	                    rs.getString("description"),
	                    rs.getString("duration_weeks"),
	                    rs.getString("image"),
	                    rs.getString("created_at")
	                );
	                courses.add(c);
	            }
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return courses;
	}

	public boolean studentHasCourses(int user_id) throws SQLException {
		String sql = "SELECT COUNT(*) FROM student_course WHERE student_id = ?";
	    try (PreparedStatement ps = connection.prepareStatement(sql)) {
	        ps.setInt(1, user_id);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            return rs.getInt(1) > 0; // true if student has any course
	        }
	    }
	    return false;
	}

	public List<Integer> getAllRevenues() {
	    List<Integer> prices = new ArrayList<>();
	    String sql = "SELECT c.price FROM course c WHERE c.course_id IN "
	               + "(SELECT sc.course_id FROM student_course sc)";

	    try (PreparedStatement ps = connection.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            prices.add(rs.getInt("price"));  // get price column
	        }

	    } catch (SQLException e) {
	        e.printStackTrace(); // better: log this properly
	    }

	    return prices;
	}



}
