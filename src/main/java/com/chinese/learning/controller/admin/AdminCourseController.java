package com.chinese.learning.controller.admin;

import com.chinese.learning.dao.CourseDao;
import com.chinese.learning.model.Course;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/courses")
public class AdminCourseController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Course> courses = courseDao.findAll();
            request.setAttribute("courses", courses);
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("/WEB-INF/views/admin/courses.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                String image = request.getParameter("image");

                Course course = new Course(title, description, image);
                courseDao.insert(course);
            } else if ("update".equalsIgnoreCase(action)) {
                int courseId = Integer.parseInt(request.getParameter("courseId"));
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                String image = request.getParameter("image");

                Course course = courseDao.findById(courseId);
                if (course != null) {
                    course.setTitle(title);
                    course.setDescription(description);
                    course.setImage(image);
                    courseDao.update(course);
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                int courseId = Integer.parseInt(request.getParameter("courseId"));
                courseDao.delete(courseId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/courses");
    }
}

