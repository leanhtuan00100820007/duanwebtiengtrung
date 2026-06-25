package com.chinese.learning.controller.student;

import com.chinese.learning.dao.CourseDao;
import com.chinese.learning.model.Course;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/courses")
public class StudentCourseController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String courseIdStr = request.getParameter("id");

        if (courseIdStr != null) {
            // Chi tiết khóa học
            try {
                int courseId = Integer.parseInt(courseIdStr);
                Course course = courseDao.findById(courseId);
                if (course != null) {
                    request.setAttribute("course", course);
                    request.getRequestDispatcher("/WEB-INF/views/student/course-detail.jsp").forward(request, response);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            response.sendRedirect(request.getContextPath() + "/student/courses");
        } else {
            // Danh sách tất cả khóa học
            try {
                List<Course> courses = courseDao.findAll();
                request.setAttribute("courses", courses);
            } catch (Exception e) {
                e.printStackTrace();
            }
            request.getRequestDispatcher("/WEB-INF/views/student/courses.jsp").forward(request, response);
        }
    }
}

