package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.CourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/course_controller")
public class CourseController extends HttpServlet {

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
		String mode = req.getParameter("mode");
		if(mode.equals(""))
		{
			mode="showAllCourse";
		}
		switch (mode) {
		case "showAllCourse":
			showAllCourse(req,resp);
			break;

		default:
			break;
		}
	}
	private void showAllCourse(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<Course> courses = courseDAO.getAllCouses();
		req.setAttribute("courses", courses);
		req.getSession().setAttribute("courses", courses);
		req.getRequestDispatcher("courseLists.jsp").forward(req, resp);
		
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
	
	
}
