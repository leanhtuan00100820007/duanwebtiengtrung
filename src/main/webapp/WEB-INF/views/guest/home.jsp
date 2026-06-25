<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<!-- Hero Section -->
<section class="hero-section">
    <div class="container">
        <div class="row align-items-center">
            <div class="col-lg-6 mb-5 mb-lg-0">
                <h1 class="hero-title">
                    Học Tiếng Trung<br>
                    <span>Từ Cơ Bản Đến Nâng Cao</span>
                </h1>
                <p class="lead text-secondary mb-4">
                    Khám phá phương pháp học tập trực tuyến thông minh. Rèn luyện từ vựng qua thẻ ghi nhớ (flashcard), nắm chắc ngữ pháp, làm bài thi thử HSK với kết quả tức thì.
                </p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-primary-custom btn-lg"><i class="fa-solid fa-graduation-cap me-2"></i> Bắt đầu học ngay</a>
                    <a href="#featured-courses" class="btn btn-outline-custom btn-lg"><i class="fa-solid fa-magnifying-glass me-2"></i> Khám phá khóa học</a>
                </div>
            </div>
            <div class="col-lg-6 text-center">
                <!-- Sử dụng hình ảnh minh họa học tiếng Trung -->
                <div class="position-relative d-inline-block">
                    <img src="https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?auto=format&fit=crop&q=80&w=600" class="img-fluid rounded-4 shadow-lg" alt="Học tiếng Trung" style="max-height: 400px; object-fit: cover; border-top: 8px solid var(--primary-color);">
                    <div class="position-absolute top-100 start-0 translate-middle-y bg-white p-3 rounded-3 shadow d-flex align-items-center gap-3" style="margin-left: 20px;">
                        <div class="bg-warning-subtle text-warning p-2 rounded-circle">
                            <i class="fa-solid fa-star fa-lg"></i>
                        </div>
                        <div>
                            <h6 class="mb-0 fw-bold">4.9/5 Điểm</h6>
                            <small class="text-muted">Đánh giá từ 1000+ học viên</small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Feature Section -->
<section class="py-5 bg-white">
    <div class="container">
        <div class="text-center mb-5">
            <h2 class="fw-bold">Phương Pháp Học Tập Vượt Trội</h2>
            <p class="text-muted">Chúng tôi cung cấp lộ trình học tập khoa học nhất giúp bạn làm chủ tiếng Trung</p>
        </div>
        <div class="row g-4">
            <div class="col-md-4">
                <div class="card-custom p-4 h-100">
                    <div class="stat-icon icon-red mb-3">
                        <i class="fa-solid fa-photo-film"></i>
                    </div>
                    <h4>Video & Bài Giảng Trực Quan</h4>
                    <p class="text-muted">Các bài học được sắp xếp khoa học đi kèm video hướng dẫn âm điệu, luyện nghe và ngữ cảnh giao tiếp cụ thể.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card-custom p-4 h-100">
                    <div class="stat-icon icon-gold mb-3">
                        <i class="fa-solid fa-chalkboard-user"></i>
                    </div>
                    <h4>Thẻ Từ Vựng Thông Minh</h4>
                    <p class="text-muted">Phương pháp lật thẻ (flashcard) kết hợp phát âm giọng chuẩn giúp ghi nhớ mặt chữ, phiên âm Pinyin và dịch nghĩa tiếng Việt dễ dàng.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card-custom p-4 h-100">
                    <div class="stat-icon icon-blue mb-3">
                        <i class="fa-solid fa-clipboard-question"></i>
                    </div>
                    <h4>Luyện Tập & Chấm Điểm Quiz</h4>
                    <p class="text-muted">Các bài kiểm tra trắc nghiệm thiết kế riêng sau mỗi bài học để củng cố kiến thức và lưu trữ điểm số tiến trình.</p>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Featured Courses Section -->
<section id="featured-courses" class="py-5 bg-light">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end mb-5">
            <div>
                <h2 class="fw-bold">Các Khóa Học Nổi Bật</h2>
                <p class="text-muted mb-0">Lựa chọn khóa học phù hợp với trình độ của bạn để bắt đầu</p>
            </div>
            <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-outline-custom">Xem tất cả khóa học <i class="fa-solid fa-arrow-right ms-1"></i></a>
        </div>
        <div class="row g-4">
            <c:forEach var="course" items="${courses}" varStatus="status">
                <c:if test="${status.index < 3}">
                    <div class="col-md-4">
                        <div class="card-custom h-100">
                            <div class="card-img-container">
                                <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&q=80&w=400" alt="${course.title}">
                            </div>
                            <div class="p-4">
                                <h5 class="fw-bold mb-2">${course.title}</h5>
                                <p class="text-muted small text-truncate-3" style="min-height: 72px;">${course.description}</p>
                                <hr>
                                <div class="d-flex justify-content-between align-items-center">
                                    <span class="text-danger fw-bold"><i class="fa-solid fa-graduation-cap me-1"></i> Khóa Sơ Cấp</span>
                                    <a href="${pageContext.request.contextPath}/student/courses?id=${course.courseId}" class="btn btn-primary-custom btn-sm">Xem chi tiết</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:if>
            </c:forEach>
        </div>
    </div>
</section>

<jsp:include page="../common/footer.jsp" />

