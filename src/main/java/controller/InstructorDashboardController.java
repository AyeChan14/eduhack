package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.CourseDAO;
import dao.FileDAO;
import dao.TopicDAO;
import databasesetup.DBConnection;
import entity.Course;
import entity.TopicFile;
import entity.Topic;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/instDashboard")
public class InstructorDashboardController extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	private Connection connection;
	private CourseDAO courseDAO;
	private TopicDAO topicDAO;
	private FileDAO fileDAO;

	@Override
	public void init() throws ServletException {
		try {
			connection = DBConnection.getConnection();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		courseDAO = new CourseDAO(connection);
		topicDAO = new TopicDAO(connection);
		fileDAO = new FileDAO(connection);
	}

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		doPost(req, resp);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String modeString = req.getParameter("mode");
		if(modeString==null)
		{
			String courseIdString = req.getParameter("course_id");
			int course_id = Integer.parseInt(courseIdString);
			List<Topic> topics = topicDAO.getTopicbyCourseId(course_id);
			//System.out.println(topics.size() + "instructorDashController in line 51");
			List<TopicFile> topicFiles = fileDAO.getAllFileByCourseId(course_id);
			//System.out.println(topicFiles.size() + "line 56");
			req.setAttribute("files", topicFiles);
			req.setAttribute("topics", topics);
			req.getSession().setAttribute("course_id", course_id);
			req.getRequestDispatcher("dash_lectureDetail.jsp").forward(req, resp);
		}
		

		if ("gotoStudentModule".equals(modeString)) {
		    String couString = req.getParameter("course_id");
		    int courseId = Integer.parseInt(couString);
		    List<Topic> topics_1 = topicDAO.getTopicbyCourseId(courseId);
		    List<TopicFile> topicFiles_1 = fileDAO.getAllFileByCourseId(courseId);
		    System.out.println("courseid"+courseId);
		    req.setAttribute("topic_files", topicFiles_1);
		    req.setAttribute("topic", topics_1);
		    req.getRequestDispatcher("module.jsp").forward(req, resp);
		} else {
		    System.out.println("Go to module Fail!");
		}

	}

}
