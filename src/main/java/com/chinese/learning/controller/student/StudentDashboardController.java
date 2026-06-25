package com.chinese.learning.controller.student;

import com.chinese.learning.dao.CourseDao;
import com.chinese.learning.dao.ResultDao;
import com.chinese.learning.model.Result;
import com.chinese.learning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/dashboard")
public class StudentDashboardController extends HttpServlet {
    private CourseDao courseDao = new CourseDao();
    private ResultDao resultDao = new ResultDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        try {
            // Lấy danh sách kết quả thi của học viên
            List<Result> results = resultDao.findByUserId(user.getUserId());
            long totalCourses = courseDao.countAllCourses();
            double avgScore = resultDao.getAverageScoreByUserId(user.getUserId());

            request.setAttribute("results", results);
            request.setAttribute("totalCourses", totalCourses);
            request.setAttribute("quizCompleted", results.size());
            request.setAttribute("avgScore", Math.round(avgScore * 10.0) / 10.0);

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("/WEB-INF/views/student/dashboard.jsp").forward(request, response);
    }
}

