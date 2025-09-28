package controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.CourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/addCourse")
@MultipartConfig
public class addCourseController extends HttpServlet {

	private Connection connection;
	private CourseDAO courseDAO;
	private UserDAO userDAO;
	@Override
	public void init() throws ServletException {
		try {
			connection = DBConnection.getConnection();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		courseDAO = new CourseDAO(connection);
		userDAO = new UserDAO(connection);
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String modeString = req.getParameter("mode");
		System.out.println(modeString);
		if(modeString.equals("insertInstructor"))
		{
			List<User> allINstructors = userDAO.getAllUserByRole("INSTRUCTOR");
			req.setAttribute("instructors", allINstructors);
			req.getRequestDispatcher("addCourse.jsp").forward(req, resp);
			System.out.print("All instructors"+allINstructors);
			
		}
		if(modeString.equals("add_course")) {
			String title=req.getParameter("title");
			String course_priceString = req.getParameter("price");
			int price = Integer.parseInt(course_priceString);
			String duration=req.getParameter("duration");
			String description = req.getParameter("description");
			String instructor=req.getParameter("instructorId");
			int instructor_id = Integer.parseInt(instructor);
			System.out.print(instructor_id);
			
			
			// ✅ Use servlet context path for uploads
	        String uploadPath = getServletContext().getRealPath("/courses_img");
	        File uploadDir = new File(uploadPath);
	        if (!uploadDir.exists()) {
	            uploadDir.mkdir();
	        }

	        // ✅ File part
	        Part filePart = req.getPart("file");
	        if (filePart == null) {
	            throw new ServletException("No file uploaded! Check form enctype and input name.");
	        }

	        String fileName = filePart.getSubmittedFileName();
	        File savedFile = new File(uploadDir, fileName);

	        // ✅ Save the file
	        filePart.write(savedFile.getAbsolutePath());
	        String filePath = "courses_img/" + fileName;

	        // Save to DB
	        Course course = new Course(price,title,description,duration,filePath);
	        Course new_Course = courseDAO.addCourseReturnObject(course);
	        if(new_Course!=null)
	        {
	        	if(courseDAO.addCourse(new_Course.getCourse_id(), instructor_id))
	        	{
	        		List<Course> courses = courseDAO.getAllCouses();
	        		req.setAttribute("courses",courses);
	        		
	        		req.getRequestDispatcher("courseLists.jsp").forward(req, resp);
	        	}
	        }
		}
		
	}
	
}
