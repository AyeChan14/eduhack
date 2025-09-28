package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;

import dao.CourseDAO;
import databasesetup.DBConnection;
import entity.Course;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/courseDetail_controller")
public class CourseDetailController extends HttpServlet{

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
		String courseidString = req.getParameter("id");
		int course_id = Integer.parseInt(courseidString);
		Course course = courseDAO.getDetailCourseBycourse_id(course_id);
		System.out.println("course after filter : "+ course);
		req.setAttribute("course", course);
		req.getRequestDispatcher("courseDetail.jsp").forward(req, resp);
	}

	

	
}
