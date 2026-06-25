<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="sidebar">
    <div class="sidebar-brand">
        <i class="fa-solid fa-dragon-portrait me-2 text-danger"></i> Quản Trị Viên
    </div>
    <ul class="sidebar-menu">
        <li class="${pageContext.request.requestURI.contains('/dashboard') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/dashboard">
                <i class="fa-solid fa-chart-line"></i> Tổng quan
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/courses') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/courses">
                <i class="fa-solid fa-book-open"></i> Quản lý khóa học
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/lessons') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/lessons">
                <i class="fa-solid fa-play"></i> Quản lý bài học
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/vocabularies') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/vocabularies">
                <i class="fa-solid fa-spell-check"></i> Quản lý từ vựng
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/quizzes') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/admin/quizzes">
                <i class="fa-solid fa-clipboard-question"></i> Quản lý câu hỏi thi
            </a>
        </li>
        <hr class="border-secondary my-3">
        <li>
            <a href="${pageContext.request.contextPath}/student/dashboard" class="text-warning">
                <i class="fa-solid fa-circle-arrow-left"></i> Giao diện học viên
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/logout" class="text-danger">
                <i class="fa-solid fa-right-from-bracket"></i> Đăng xuất
            </a>
        </li>
    </ul>
</div>
