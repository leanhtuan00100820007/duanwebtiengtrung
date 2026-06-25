<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<div class="sidebar">
    <div class="sidebar-brand">
        <i class="fa-solid fa-user-graduate me-2"></i> Học Viên Panel
    </div>
    <ul class="sidebar-menu">
        <li class="${pageContext.request.requestURI.endsWith('dashboard.jsp') or pageContext.request.requestURI.contains('/dashboard') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/student/dashboard">
                <i class="fa-solid fa-chart-line"></i> Bảng điều khiển
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/courses') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/student/courses">
                <i class="fa-solid fa-book-open"></i> Các khóa học
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/vocabularies') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/student/vocabularies">
                <i class="fa-solid fa-spell-check"></i> Từ vựng (Cards)
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('grammar') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/student/grammar">
                <i class="fa-solid fa-language"></i> Chủ đề ngữ pháp
            </a>
        </li>
        <li class="${pageContext.request.requestURI.contains('/profile') ? 'active' : ''}">
            <a href="${pageContext.request.contextPath}/student/profile">
                <i class="fa-solid fa-user-gear"></i> Hồ sơ cá nhân
            </a>
        </li>
        <hr class="border-secondary my-3">
        <li>
            <a href="${pageContext.request.contextPath}/logout" class="text-danger">
                <i class="fa-solid fa-right-from-bracket"></i> Đăng xuất
            </a>
        </li>
    </ul>
</div>
