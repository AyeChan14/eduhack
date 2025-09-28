package controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import com.mysql.cj.Session;

import dao.CourseDAO;
import dao.UserDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.Role;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/users")
@MultipartConfig
public class UserController extends HttpServlet {

	private UserDAO userDAO;
	private CourseDAO courseDAO;
    private Connection connection;
    
    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        userDAO = new UserDAO(connection);
        courseDAO = new CourseDAO(connection);
    }

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String mode = req.getParameter("mode");
		if(mode==null)
		{
			mode = "showPage";
		}
		switch (mode) {
		case "showPage":
			showPage(req,resp);
			break;
		case "addUser":
			addUser(req,resp);
			break;
		case "showAllInstructor":
			showAllInstructor(req,resp);
			break;
		case "addInstructor":
			addInstructor(req,resp);
			break;
		case "updatePwdForInstructor":
			updatePwdForInstructor(req,resp);
			break;
		case "goToDashboard":
			goToDashboard(req,resp);
			break;
		case "showAllStudents":
			showAllStudents(req,resp);
			break;
			
			
			

			
		default:
			break;
		}
		
		
	}

	private void showAllStudents(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<User> allStudents = userDAO.getAllUserByRole(Role.STUDENT.name());
		req.getSession().setAttribute("allstudents", allStudents);
		System.out.print("students : "+allStudents);
		req.getRequestDispatcher("allStudentList.jsp").forward(req, resp);
	}

	private void goToDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		User user = (User) req.getSession().getAttribute("user");
		if(user.getRole().name().equals("INSTRUCTOR"))
		{
			req.getRequestDispatcher("instructorDashboard.jsp").forward(req, resp);
		}
		else {
			List<Course> courses = courseDAO.getAllCoursesByStudentId(user.getUser_id());
			req.getSession().setAttribute("courses", courses);
			System.out.println(user.getName()+" have "+courses);
			req.getRequestDispatcher("student_dashboard.jsp").forward(req, resp);
		}
	}

	private void updatePwdForInstructor(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String password = req.getParameter("password");
		String useridString = req.getParameter("user_id");
		int user_id = Integer.parseInt(useridString);
		if(userDAO.updatePwdForInstructor(password, user_id)) {
			List<User> instructors = userDAO.getAllUserByRole("INSTRUCTOR");
			req.setAttribute("instructors", instructors);
			req.getRequestDispatcher("instructorLists.jsp").forward(req, resp);
		}
		else {
			System.out.println("Fail in userController");
		}
		
	}

	private void addInstructor(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
	    String name = req.getParameter("userName");
	    String email = req.getParameter("email");
	    String specialization = req.getParameter("specialization");

	    String filePath = null;

	    // Upload directory path
	    String uploadPath = getServletContext().getRealPath("/instructors_img");
	    File uploadDir = new File(uploadPath);
	    if (!uploadDir.exists()) {
	        uploadDir.mkdir();
	    }

	    // Handle uploaded image
	    Part filePart = req.getPart("Imgfile");
	    if (filePart != null && filePart.getSize() > 0) {
	        String fileName = filePart.getSubmittedFileName();
	        if (fileName != null && !fileName.isEmpty()) {
	            File savedFile = new File(uploadDir, fileName);
	            filePart.write(savedFile.getAbsolutePath());
	            filePath = "instructors_img/" + fileName;
	        }
	    }

	    // ✅ Always set role to INSTRUCTOR
	    Role role = Role.INSTRUCTOR;

	    // Save to DB
	    User instructor = new User(name, email, specialization, role, filePath);
	    if (userDAO.addInstructor(instructor)) {
	    	List<User> instructors = userDAO.getAllUserByRole("INSTRUCTOR");
	    	req.setAttribute("instructors", instructors);
	        req.getRequestDispatcher("instructorLists.jsp").forward(req, resp);
	    } else {
	        req.setAttribute("error", "Failed to save instructor.");
	        List<User> instructors = userDAO.getAllUserByRole("INSTRUCTOR");
	    	req.setAttribute("instructors", instructors);
	        req.getRequestDispatcher("instructorLists.jsp").forward(req, resp);
	    }
	}

	private void showAllInstructor(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		List<User> instructors = userDAO.getAllUserByRole("INSTRUCTOR");
		req.setAttribute("instructors", instructors);
		req.getRequestDispatcher("instructorLists.jsp").forward(req, resp);
		
	}

	private void addUser(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name = req.getParameter("name");
		String email = req.getParameter("email");
		String password1 = req.getParameter("password");
//		int password = Integer.parseInt(password1);
 		String student_role = req.getParameter("student_role");
		String instructor_role = req.getParameter("instructor_role");
		User user = null;
		if(student_role==null)
		{
			user = new User(name, email, password1);
			user.setRole(Role.INSTRUCTOR);
		}
		else {
			user = new User(name, email, password1);
			user.setRole(Role.STUDENT);
		}
		
		
		if(userDAO.addUser(user))
		{
			
			resp.sendRedirect("home_controller");
		}
		
		
	}

	private void showPage(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		resp.sendRedirect("home_controller");
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doGet(req, resp);
	}
    
    

}
