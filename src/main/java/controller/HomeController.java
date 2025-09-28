package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.CourseDAO;
import databasesetup.DBConnection;
import entity.Course;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/home_controller")
public class HomeController extends HttpServlet {

	private Connection connection;
	private CourseDAO courseDAO;
	@Override
	public void init() throws ServletException {
		try {
			connection = DBConnection.getConnection();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		courseDAO = new CourseDAO(connection);
	}
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode = req.getParameter("mode");
		List<Course> courses = courseDAO.getAllCouses();
		
//		System.out.println("courses : "+courses);
//		System.out.println(mode);
		
		req.setAttribute("courses", courses);
		if(mode==null)
		{
			req.getRequestDispatcher("index.jsp").forward(req, resp);
		}
		else if(mode.equals("allCourses")) {
			req.getRequestDispatcher("courses.jsp").forward(req, resp);
		}
		else {
			System.out.println("Fail");
		}
		
		
		
		
	}

	

	
}
