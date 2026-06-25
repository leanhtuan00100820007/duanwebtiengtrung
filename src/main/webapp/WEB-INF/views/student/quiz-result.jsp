<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="dashboard-container">
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content text-center py-5">
        <div class="row justify-content-center">
            <div class="col-md-7">
                <div class="card-custom p-5">
                    <div class="mb-4">
                        <c:choose>
                            <c:when test="${score >= 8.0}">
                                <div class="stat-icon icon-gold mx-auto mb-4" style="width: 80px; height: 80px; font-size: 2.5rem;">
                                    <i class="fa-solid fa-trophy"></i>
                                </div>
                                <h3 class="fw-bold text-success">Xuất Sắc!</h3>
                                <p class="text-muted">Bạn đã nắm rất vững kiến thức của bài học: <strong>${lesson.title}</strong></p>
                            </c:when>
                            <c:when test="${score >= 5.0}">
                                <div class="stat-icon icon-blue mx-auto mb-4" style="width: 80px; height: 80px; font-size: 2.5rem;">
                                    <i class="fa-solid fa-square-check"></i>
                                </div>
                                <h3 class="fw-bold text-primary">Chúc Mừng!</h3>
                                <p class="text-muted">Bạn đã đạt yêu cầu bài kiểm tra: <strong>${lesson.title}</strong></p>
                            </c:when>
                            <c:otherwise>
                                <div class="stat-icon icon-red mx-auto mb-4" style="width: 80px; height: 80px; font-size: 2.5rem;">
                                    <i class="fa-solid fa-circle-exclamation"></i>
                                </div>
                                <h3 class="fw-bold text-danger">Cố Gắng Lên!</h3>
                                <p class="text-muted">Bạn nên xem lại nội dung bài học và thực hiện lại bài kiểm tra: <strong>${lesson.title}</strong></p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="row g-3 my-4 bg-light p-4 rounded-3 text-start">
                        <div class="col-sm-6 mb-2">
                            <span class="text-muted d-block">Điểm số đạt được:</span>
                            <span class="fs-4 fw-bold text-danger">${score} <small class="text-muted" style="font-size: 1rem;">/10</small></span>
                        </div>
                        <div class="col-sm-6 mb-2">
                            <span class="text-muted d-block">Tổng số câu hỏi:</span>
                            <span class="fs-4 fw-bold text-dark">${totalQuestions} câu</span>
                        </div>
                        <div class="col-sm-6">
                            <span class="text-muted d-block text-success"><i class="fa-solid fa-circle-check me-1"></i> Trả lời đúng:</span>
                            <span class="fs-5 fw-bold text-success">${correctAnswers} câu</span>
                        </div>
                        <div class="col-sm-6">
                            <span class="text-muted d-block text-danger"><i class="fa-solid fa-circle-xmark me-1"></i> Trả lời sai:</span>
                            <span class="fs-5 fw-bold text-danger">${wrongAnswers} câu</span>
                        </div>
                    </div>

                    <div class="d-flex flex-wrap justify-content-center gap-3 mt-4">
                        <a href="${pageContext.request.contextPath}/student/lessons?id=${lesson.lessonId}" class="btn btn-outline-custom"><i class="fa-solid fa-book-open me-1"></i> Xem lại lý thuyết</a>
                        <a href="${pageContext.request.contextPath}/student/quiz?lessonId=${lesson.lessonId}" class="btn btn-primary-custom"><i class="fa-solid fa-rotate-left me-1"></i> Làm lại Quiz</a>
                        <a href="${pageContext.request.contextPath}/student/courses?id=${lesson.course.courseId}" class="btn btn-secondary py-2 px-4 rounded-5"><i class="fa-solid fa-arrow-left me-1"></i> Đề cương khóa học</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

