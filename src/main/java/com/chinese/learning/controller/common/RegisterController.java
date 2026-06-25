package com.chinese.learning.controller.common;

import com.chinese.learning.dao.UserDao;
import com.chinese.learning.model.User;
import com.chinese.learning.utils.HashUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullName = request.getParameter("fullName");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (fullName == null || username == null || email == null || password == null || confirmPassword == null ||
            fullName.trim().isEmpty() || username.trim().isEmpty() || email.trim().isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ các thông tin yêu cầu.");
            request.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            request.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(request, response);
            return;
        }

        // Kiểm tra trùng username hoặc email
        try {
            User existingUser = userDao.findByUsername(username.trim());
            if (existingUser != null) {
                request.setAttribute("error", "Tên đăng nhập đã tồn tại trong hệ thống.");
                request.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(request, response);
                return;
            }

            // Tạo người dùng mới với vai trò STUDENT
            String hashedPassword = HashUtils.hashPassword(password);
            User newUser = new User(fullName.trim(), username.trim(), email.trim(), hashedPassword, "STUDENT");
            userDao.insert(newUser);

            response.sendRedirect(request.getContextPath() + "/login?status=registered");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Đã xảy ra lỗi hệ thống: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/guest/register.jsp").forward(request, response);
        }
    }
}

