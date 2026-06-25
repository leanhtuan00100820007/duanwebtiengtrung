package com.chinese.learning.controller.student;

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

@WebServlet("/student/profile")
public class StudentProfileController extends HttpServlet {
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/views/student/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User userSession = (User) session.getAttribute("user");

        if (userSession == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String oldPassword = request.getParameter("oldPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        try {
            User userDb = userDao.findById(userSession.getUserId());
            
            if (fullName != null && !fullName.trim().isEmpty()) {
                userDb.setFullName(fullName.trim());
            }
            if (email != null && !email.trim().isEmpty()) {
                userDb.setEmail(email.trim());
            }

            // Thay đổi mật khẩu nếu người dùng nhập mật khẩu cũ
            if (oldPassword != null && !oldPassword.isEmpty()) {
                String hashedOld = HashUtils.hashPassword(oldPassword);
                if (!userDb.getPassword().equals(hashedOld)) {
                    request.setAttribute("error", "Mật khẩu cũ không chính xác.");
                    request.getRequestDispatcher("/WEB-INF/views/student/profile.jsp").forward(request, response);
                    return;
                }

                if (newPassword == null || newPassword.isEmpty() || !newPassword.equals(confirmPassword)) {
                    request.setAttribute("error", "Mật khẩu mới không trùng khớp với mật khẩu xác nhận.");
                    request.getRequestDispatcher("/WEB-INF/views/student/profile.jsp").forward(request, response);
                    return;
                }

                userDb.setPassword(HashUtils.hashPassword(newPassword));
            }

            userDao.update(userDb);
            session.setAttribute("user", userDb); // Cập nhật session
            request.setAttribute("message", "Cập nhật thông tin thành công!");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Đã xảy ra lỗi khi cập nhật: " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/views/student/profile.jsp").forward(request, response);
    }
}

