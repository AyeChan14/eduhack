package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.CourseDAO;
import dao.StudentCourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.Role;
import entity.StudentCourseInfo;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/admin_controller")
public class AdminController extends HttpServlet{

	private Connection connection;
	private UserDAO userDAO;
	private CourseDAO courseDAO;
	private StudentCourseDAO studentCourseDAO;
	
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
		studentCourseDAO = new StudentCourseDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<User> instructors = userDAO.getAllUserByRole(Role.INSTRUCTOR.name());
		int in_count = instructors.size();
		System.out.println(in_count+" insturctor count");
		List<User> studentsList = userDAO.getAllUserByRole(Role.STUDENT.name());
		int students_count = studentsList.size();
		List<Course> courses = courseDAO.getAllCouses();
		int course_count = courses.size();
		List<Integer> prices = courseDAO.getAllRevenues();
		int TotalRevenue = 0;
		for(int i=0; i<prices.size(); i++)
		{
			TotalRevenue+=prices.get(i);
		}
		req.setAttribute("in_count",in_count);
		req.setAttribute("student_count",students_count);
		req.setAttribute("course_count",course_count);
		req.setAttribute("total_revenue",TotalRevenue);
		
		List<StudentCourseInfo> scList = studentCourseDAO.getEnrollStudents();
		System.out.println("Enroll Student : "+scList);
		req.setAttribute("scList", scList);
		req.getRequestDispatcher("adminDashboard.jsp").forward(req, resp);
	}
	
	
}
