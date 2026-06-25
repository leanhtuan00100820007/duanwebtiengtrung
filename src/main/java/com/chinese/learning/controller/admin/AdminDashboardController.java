package com.chinese.learning.controller.admin;

import com.chinese.learning.dao.UserDao;
import com.chinese.learning.dao.CourseDao;
import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.dao.ResultDao;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {
    private UserDao userDao = new UserDao();
    private CourseDao courseDao = new CourseDao();
    private LessonDao lessonDao = new LessonDao();
    private ResultDao resultDao = new ResultDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            long totalUsers = userDao.countAllUsers();
            long totalCourses = courseDao.countAllCourses();
            long totalLessons = lessonDao.countAllLessons();
            long totalResults = resultDao.countAllResults();

            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalCourses", totalCourses);
            request.setAttribute("totalLessons", totalLessons);
            request.setAttribute("totalResults", totalResults);
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);
    }
}

