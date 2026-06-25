<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="dashboard-container">
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <div class="mb-4">
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/courses" class="text-danger">Khóa học</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Chi tiết</li>
                </ol>
            </nav>
            <h3 class="fw-bold">${course.title}</h3>
            <p class="text-muted">${course.description}</p>
        </div>

        <div class="row g-4">
            <div class="col-lg-8">
                <div class="card-custom p-4">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-list-ol text-danger me-2"></i> Lộ Trình Các Bài Học</h5>
                    
                    <c:choose>
                        <c:when test="${empty course.lessons}">
                            <div class="text-center text-muted py-5">
                                <i class="fa-solid fa-circle-info fa-2x mb-3 text-warning"></i>
                                <p class="mb-0">Chưa có bài học nào được thêm vào khóa học này.</p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="list-group list-group-flush">
                                <c:forEach var="lesson" items="${course.lessons}" varStatus="status">
                                    <div class="list-group-item d-flex justify-content-between align-items-center py-3 px-0 border-bottom">
                                        <div class="d-flex align-items-center">
                                            <div class="stat-icon icon-red me-3" style="width: 45px; height: 45px; font-size: 1.1rem;">
                                                ${status.count}
                                            </div>
                                            <div>
                                                <h6 class="fw-bold mb-0">${lesson.title}</h6>
                                                <small class="text-muted">Bài viết học lý thuyết & luyện nghe</small>
                                            </div>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/student/lessons?id=${lesson.lessonId}" class="btn btn-outline-custom btn-sm"><i class="fa-solid fa-play"></i> Bắt đầu học</a>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="col-lg-4">
                <div class="card-custom p-4 text-center">
                    <h5 class="fw-bold mb-3">Thông Tin Chung</h5>
                    <div class="my-4">
                        <i class="fa-solid fa-school-flag fa-4x text-danger mb-3"></i>
                    </div>
                    <ul class="list-unstyled text-start mb-4">
                        <li class="mb-2"><i class="fa-solid fa-book-open text-danger me-2"></i> <strong>Bài học:</strong> ${course.lessons.size()} bài học</li>
                        <li class="mb-2"><i class="fa-solid fa-clock text-danger me-2"></i> <strong>Thời gian học:</strong> Tự chọn (Trực tuyến)</li>
                        <li class="mb-2"><i class="fa-solid fa-award text-danger me-2"></i> <strong>Chứng chỉ:</strong> Không cung cấp</li>
                    </ul>
                    <c:if test="${not empty course.lessons}">
                        <a href="${pageContext.request.contextPath}/student/lessons?id=${course.lessons[0].lessonId}" class="btn btn-primary-custom w-100"><i class="fa-solid fa-bolt me-1"></i> Học bài đầu tiên</a>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

