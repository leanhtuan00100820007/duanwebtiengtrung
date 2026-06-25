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
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/lessons?id=${lesson.lessonId}" class="text-danger">${lesson.title}</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Quiz</li>
                </ol>
            </nav>
            <h3 class="fw-bold">Bài Kiểm Tra Trắc Nghiệm</h3>
            <p class="text-muted">Chọn các đáp án chính xác nhất để hoàn thành bài thi.</p>
        </div>

        <div class="row g-4">
            <div class="col-lg-9">
                <form id="quizForm" action="${pageContext.request.contextPath}/student/quiz" method="POST">
                    <input type="hidden" name="lessonId" value="${lesson.lessonId}">
                    
                    <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                        <div class="card-custom p-4 mb-4">
                            <h5 class="fw-bold mb-3 text-danger">Câu ${status.count}: ${quiz.question}</h5>
                            
                            <div class="quiz-options-group">
                                <div class="form-check quiz-option">
                                    <input class="form-check-input" type="radio" name="answer_${quiz.quizId}" id="q_${quiz.quizId}_A" value="A" required>
                                    <label class="form-check-label w-100 cursor-pointer" for="q_${quiz.quizId}_A">
                                        <strong>A.</strong> ${quiz.optionA}
                                    </label>
                                </div>
                                <div class="form-check quiz-option">
                                    <input class="form-check-input" type="radio" name="answer_${quiz.quizId}" id="q_${quiz.quizId}_B" value="B">
                                    <label class="form-check-label w-100 cursor-pointer" for="q_${quiz.quizId}_B">
                                        <strong>B.</strong> ${quiz.optionB}
                                    </label>
                                </div>
                                <div class="form-check quiz-option">
                                    <input class="form-check-input" type="radio" name="answer_${quiz.quizId}" id="q_${quiz.quizId}_C" value="C">
                                    <label class="form-check-label w-100 cursor-pointer" for="q_${quiz.quizId}_C">
                                        <strong>C.</strong> ${quiz.optionC}
                                    </label>
                                </div>
                                <div class="form-check quiz-option">
                                    <input class="form-check-input" type="radio" name="answer_${quiz.quizId}" id="q_${quiz.quizId}_D" value="D">
                                    <label class="form-check-label w-100 cursor-pointer" for="q_${quiz.quizId}_D">
                                        <strong>D.</strong> ${quiz.optionD}
                                    </label>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <button type="submit" id="submitBtn" class="btn btn-primary-custom btn-lg py-2 px-5 shadow mb-5"><i class="fa-solid fa-paper-plane me-1"></i> Nộp bài làm</button>
                </form>
            </div>

            <!-- Đồng hồ thời gian đếm ngược -->
            <div class="col-lg-3">
                <div class="card-custom p-4 text-center sticky-top" style="top: 90px; border-top: 5px solid var(--primary-color);">
                    <h5 class="fw-bold mb-3">Thời Gian Làm Bài</h5>
                    <div id="countdown" class="fs-1 fw-bold text-danger my-3">05:00</div>
                    <p class="text-muted small">Thời gian sẽ tự động chạy ngược. Khi hết giờ, bài làm sẽ tự động được gửi lên hệ thống.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Kích hoạt đồng hồ đếm ngược 5 phút (300 giây) -->
<script>
    document.addEventListener("DOMContentLoaded", function() {
        startQuizTimer(300, "countdown", "submitBtn");
    });
</script>

<jsp:include page="../common/footer.jsp" />

