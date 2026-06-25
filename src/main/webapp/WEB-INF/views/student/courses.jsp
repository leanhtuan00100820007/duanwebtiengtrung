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
            <h3 class="fw-bold">Khóa Học Tiếng Trung</h3>
            <p class="text-muted">Lựa chọn khóa học phù hợp để rèn luyện kỹ năng đọc, viết và giao tiếp của bạn.</p>
        </div>

        <div class="row g-4">
            <c:choose>
                <c:when test="${empty courses}">
                    <div class="col-12 text-center text-muted py-5">
                        <i class="fa-solid fa-folder-open fa-3x mb-3 text-danger"></i>
                        <h5>Không có khóa học nào hiện có trong hệ thống.</h5>
                    </div>
                </c:when>
                <c:otherwise>
                    <c:forEach var="course" items="${courses}">
                        <div class="col-md-6 col-lg-4">
                            <div class="card-custom h-100">
                                <div class="card-img-container">
                                    <!-- Sử dụng ảnh placeholder từ Unsplash nếu không có ảnh cụ thể -->
                                    <c:choose>
                                        <c:when test="${not empty course.image}">
                                            <!-- Nếu ảnh là đường dẫn tương đối thì trỏ tới assets, nếu tuyệt đối thì giữ nguyên -->
                                            <c:choose>
                                                <c:when test="${course.image.startsWith('http')}">
                                                    <img src="${course.image}" alt="${course.title}">
                                                </c:when>
                                                <c:otherwise>
                                                    <!-- Đặt mặc định ảnh để tăng thẩm mỹ -->
                                                    <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&q=80&w=400" alt="${course.title}">
                                                </c:otherwise>
                                            </c:choose>
                                        </c:when>
                                        <c:otherwise>
                                            <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&q=80&w=400" alt="${course.title}">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="p-4 d-flex flex-column" style="height: calc(100% - 200px);">
                                    <h5 class="fw-bold mb-2">${course.title}</h5>
                                    <p class="text-muted small flex-grow-1" style="min-height: 60px;">${course.description}</p>
                                    <div class="mt-3 pt-3 border-top d-flex justify-content-between align-items-center">
                                        <span class="text-danger small fw-semibold"><i class="fa-solid fa-graduation-cap me-1"></i> Trình độ sơ cấp</span>
                                        <a href="${pageContext.request.contextPath}/student/courses?id=${course.courseId}" class="btn btn-primary-custom btn-sm"><i class="fa-solid fa-play"></i> Xem chi tiết</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

