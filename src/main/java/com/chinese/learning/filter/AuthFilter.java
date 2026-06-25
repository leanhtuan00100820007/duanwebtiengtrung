package com.chinese.learning.filter;

import com.chinese.learning.model.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        String uri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        String relativeUri = uri.substring(contextPath.length());

        // Bỏ qua kiểm tra các tài nguyên tĩnh và các trang công khai
        boolean isStaticResource = relativeUri.startsWith("/assets/");
        boolean isPublicPage = relativeUri.equals("/") || 
                               relativeUri.equals("/home") || 
                               relativeUri.equals("/login") || 
                               relativeUri.equals("/register") || 
                               relativeUri.equals("/logout");

        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (isStaticResource || isPublicPage) {
            chain.doFilter(request, response);
            return;
        }

        // Nếu chưa đăng nhập, chuyển hướng đến trang đăng nhập
        if (user == null) {
            httpResponse.sendRedirect(contextPath + "/login?error=please_login");
            return;
        }

        // Phân quyền cho trang Admin
        if (relativeUri.startsWith("/admin")) {
            if ("ADMIN".equalsIgnoreCase(user.getRole())) {
                chain.doFilter(request, response);
            } else {
                // Học viên truy cập admin -> Chuyển về trang lỗi hoặc dashboard học viên
                httpResponse.sendRedirect(contextPath + "/student/dashboard?error=access_denied");
            }
            return;
        }

        // Phân quyền cho trang Student và các khóa học
        if (relativeUri.startsWith("/student") || relativeUri.startsWith("/course") || relativeUri.startsWith("/vocabulary") || relativeUri.startsWith("/grammar") || relativeUri.startsWith("/quiz")) {
            chain.doFilter(request, response);
            return;
        }

        // Các đường dẫn khác thì đi tiếp
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}

