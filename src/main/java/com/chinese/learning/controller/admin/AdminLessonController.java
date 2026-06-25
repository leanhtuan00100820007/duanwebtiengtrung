package com.chinese.learning.controller.admin;

import com.chinese.learning.dao.CourseDao;
import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.model.Course;
import com.chinese.learning.model.Lesson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/lessons")
public class AdminLessonController extends HttpServlet {
    private LessonDao lessonDao = new LessonDao();
    private CourseDao courseDao = new CourseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Lesson> lessons = lessonDao.findAll();
            List<Course> courses = courseDao.findAll();
            request.setAttribute("lessons", lessons);
            request.setAttribute("courses", courses);
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("/WEB-INF/views/admin/lessons.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String title = request.getParameter("title");
                String content = request.getParameter("content");
                String videoUrl = request.getParameter("videoUrl");
                int courseId = Integer.parseInt(request.getParameter("courseId"));

                Course course = courseDao.findById(courseId);
                if (course != null) {
                    Lesson lesson = new Lesson(title, content, videoUrl, course);
                    lessonDao.insert(lesson);
                }
            } else if ("update".equalsIgnoreCase(action)) {
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));
                String title = request.getParameter("title");
                String content = request.getParameter("content");
                String videoUrl = request.getParameter("videoUrl");
                int courseId = Integer.parseInt(request.getParameter("courseId"));

                Lesson lesson = lessonDao.findById(lessonId);
                Course course = courseDao.findById(courseId);
                if (lesson != null && course != null) {
                    lesson.setTitle(title);
                    lesson.setContent(content);
                    lesson.setVideoUrl(videoUrl);
                    lesson.setCourse(course);
                    lessonDao.update(lesson);
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));
                lessonDao.delete(lessonId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/lessons");
    }
}

