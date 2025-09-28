package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.CourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.Role;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginController extends HttpServlet{

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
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
		doPost(req, resp);
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode=req.getParameter("mode");
		
		if (mode==null) {
			showLoginForm(req,resp);
		}
		else {
			try {
				checkLogin(req, resp);
			} catch (ServletException | IOException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		
		
		
	}
	
	private void checkLogin(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException, SQLException {
		String usernameOremail = req.getParameter("nameOremail");
		String password = req.getParameter("password");
		
		User user = userDAO.getUserbyEmailAndPassword(usernameOremail,password);
//		System.out.println("user Role " + user.getRole().name());
		if(user!=null)
		{
			if(user.getRole().name().equals("INSTRUCTOR"))
			{
				
				int instructor_id = user.getUser_id();
				List<Course> courses = courseDAO.getCoursesByInstructor(instructor_id);
				req.getSession().setAttribute("courses", courses);
				req.getSession().setAttribute("user", user);
				resp.sendRedirect("home_controller");
			}
			else if ("STUDENT".equalsIgnoreCase(user.getRole().name())) {
				
 				req.getSession().setAttribute("user", user);
 				Boolean hasCourse = courseDAO.studentHasCourses(user.getUser_id());
 				if(hasCourse)
 				{
 					req.getSession().setAttribute("hasCourses", hasCourse);
 					
 				}
 				resp.sendRedirect("home_controller");
			}
			else {
				resp.sendRedirect("admin_controller");
			}
			
		}
		else {
			resp.sendRedirect("login");
		}
		
	}
	
	private void showLoginForm(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		req.getRequestDispatcher("login.jsp").forward(req, resp);
		
	}
	
	

	
}
