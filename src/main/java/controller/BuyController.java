package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.SQLException;

import dao.CourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.StudentCourseInfo;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/buy_controller")
public class BuyController extends HttpServlet {
	private UserDAO userDAO;
	private CourseDAO courseDAO;
	private Connection connection;
	@Override
	public void init() throws ServletException {
		// TODO Auto-generated method stub
		try {
			connection=DBConnection.getConnection();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		userDAO=new UserDAO(connection);
		courseDAO=new CourseDAO(connection);
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode = req.getParameter("mode");
		User user = (User) req.getSession().getAttribute("user");
		String courseId = req.getParameter("course_id");
		int course_id = Integer.parseInt(courseId);
		Course course = courseDAO.getDetailCourseBycourse_id(course_id);
		if (mode == null) {
						
			//test user is login or not
			if(user==null)
			{
				resp.sendRedirect("login");
			}
			else {
				req.getSession().setAttribute("course", course);
				req.getRequestDispatcher("payment.jsp").forward(req, resp);
			}
		}
		else {
			boolean hasCourses = false;
			req.getSession().setAttribute("course", course); 
			StudentCourseInfo sc = new StudentCourseInfo(user.getUser_id(), course.getCourse_id());
			if(courseDAO.addStu_Cou(sc))
			{
				System.out.println("Successfully add to student_course");
				hasCourses = true;
			}
			
			if(hasCourses)
			{
				try {
					hasCourses = courseDAO.studentHasCourses(user.getUser_id());
					req.getSession().setAttribute("hasCourses", hasCourses);
	 				resp.sendRedirect("home_controller");
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			}else {
				System.out.println("Buy controller : has Course "+ hasCourses);
			}
			
			
		}

	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
	
}
