package controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

import dao.FileDAO;
import dao.TopicDAO;
import databasesetup.DBConnection;
import entity.Topic;
import entity.TopicFile;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/topic_controller")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,   // 1 MB
    maxFileSize = 1024 * 1024 * 10,    // 10 MB
    maxRequestSize = 1024 * 1024 * 50  // 50 MB
)
public class TopicController extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private Connection connection;
    private TopicDAO topicDAO;
    private FileDAO fileDAO;

    @Override
    public void init() throws ServletException {
        try {
            connection = DBConnection.getConnection();
            topicDAO = new TopicDAO(connection);
            fileDAO = new FileDAO(connection);
        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("DB Connection failed", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        createLecture(req, resp);
    }

    private void createLecture(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String topicName = req.getParameter("topic_name");
        String couString = req.getParameter("id");
        int course_id = Integer.parseInt(couString);
        String fileDescription = req.getParameter("description");
        String fileType = req.getParameter("file_type");

        // ✅ Use servlet context path for uploads
        String uploadPath = "C:/JavaEEWS/EduHack/src/main/webapp/uploads";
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
        String filePath = "uploads/" + fileName;

        // Save to DB
        Topic topic = new Topic(course_id, topicName);
        Topic createdTopic = topicDAO.addTopicReturnObject(topic);

        if (createdTopic != null) {
            TopicFile file = new TopicFile(
                createdTopic.getTopicId(),
                fileName,
                filePath,
                fileDescription,
                fileType,
                0
            );
            if (fileDAO.addFile(file)) {
                List<Topic> topics = topicDAO.getTopicbyCourseId(course_id);
                List<TopicFile> topicFiles = fileDAO.getAllFileByCourseId(course_id);
                req.setAttribute("files", topicFiles);
                req.setAttribute("topics", topics);
                req.getSession().setAttribute("course_id", course_id);
                req.getRequestDispatcher("dash_lectureDetail.jsp").forward(req, resp);
            } else {
                System.out.println("File creation failed");
            }
            System.out.println("Upload dir: " + uploadPath);
            System.out.println("Saving file to: " + savedFile.getAbsolutePath());

        } else {
            System.out.println("Topic creation failed");
        }
    }
}
