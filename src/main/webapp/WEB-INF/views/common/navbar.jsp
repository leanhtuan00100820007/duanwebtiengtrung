<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<nav class="navbar navbar-expand-lg sticky-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="fa-solid fa-dragon me-2"></i>Chinese<span>Learning</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home"><i class="fa-solid fa-house me-1"></i> Trang chủ</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/student/courses"><i class="fa-solid fa-book-open me-1"></i> Khóa học</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/student/vocabularies"><i class="fa-solid fa-spell-check me-1"></i> Từ vựng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/student/grammar"><i class="fa-solid fa-list-check me-1"></i> Ngữ pháp</a>
                </li>
            </ul>
            <div class="d-flex align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <span class="me-3 text-dark">Xin chào, <strong>${sessionScope.user.fullName}</strong></span>
                        <c:choose>
                            <c:when test="${sessionScope.user.role == 'ADMIN'}">
                                <a href="${pageContext.request.contextPath}/admin/dashboard" class="btn btn-primary-custom me-2"><i class="fa-solid fa-gauge"></i> Admin Panel</a>
                            </c:when>
                            <c:otherwise>
                                <a href="${pageContext.request.contextPath}/student/dashboard" class="btn btn-primary-custom me-2"><i class="fa-solid fa-user-graduate"></i> Dashboard</a>
                            </c:otherwise>
                        </c:choose>
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-custom"><i class="fa-solid fa-right-from-bracket"></i> Đăng xuất</a>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-custom me-2"><i class="fa-solid fa-key"></i> Đăng nhập</a>
                        <a href="${pageContext.request.contextPath}/register" class="btn btn-primary-custom"><i class="fa-solid fa-user-plus"></i> Đăng ký</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</nav>

