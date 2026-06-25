package com.chinese.learning.controller.common;

import com.chinese.learning.dao.UserDao;
import com.chinese.learning.model.User;
import com.chinese.learning.utils.HashUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            redirectBasedOnRole(user, response, request.getContextPath());
            return;
        }
        request.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String passwordRaw = request.getParameter("password");

        if (username == null || passwordRaw == null || username.trim().isEmpty() || passwordRaw.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ tên đăng nhập và mật khẩu.");
            request.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(request, response);
            return;
        }

        String hashedPassword = HashUtils.hashPassword(passwordRaw);
        User user = userDao.checkLogin(username.trim(), hashedPassword);

        if (user != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);
            redirectBasedOnRole(user, response, request.getContextPath());
        } else {
            request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không chính xác.");
            request.getRequestDispatcher("/WEB-INF/views/guest/login.jsp").forward(request, response);
        }
    }

    private void redirectBasedOnRole(User user, HttpServletResponse response, String contextPath) throws IOException {
        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(contextPath + "/admin/dashboard");
        } else {
            response.sendRedirect(contextPath + "/student/dashboard");
        }
    }
}

