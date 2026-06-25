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
                    <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/courses?id=${lesson.course.courseId}" class="text-danger">${lesson.course.title}</a></li>
                    <li class="breadcrumb-item active" aria-current="page">${lesson.title}</li>
                </ol>
            </nav>
            <h3 class="fw-bold">${lesson.title}</h3>
        </div>

        <div class="row g-4">
            <div class="col-lg-8">
                <!-- Video bài giảng -->
                <c:if test="${not empty lesson.videoUrl}">
                    <div class="card-custom p-3 mb-4">
                        <div class="ratio ratio-16x9">
                            <iframe src="${lesson.videoUrl}" title="${lesson.title}" allowfullscreen class="rounded"></iframe>
                        </div>
                    </div>
                </c:if>

                <!-- Nội dung bài học -->
                <div class="card-custom p-4 mb-4">
                    <h5 class="fw-bold mb-3"><i class="fa-solid fa-book-open text-danger me-2"></i> Nội Dung Bài Học</h5>
                    <div class="lh-lg" style="font-size: 1.05rem;">
                        ${lesson.content}
                    </div>
                </div>

                <!-- Từ vựng trong bài học (Flashcard) -->
                <c:if test="${not empty vocabularies}">
                    <div class="mb-4">
                        <h5 class="fw-bold mb-3"><i class="fa-solid fa-spell-check text-danger me-2"></i> Từ Vựng Của Bài Học</h5>
                        <p class="text-muted small">Click vào thẻ để xem phiên âm Pinyin và nghĩa tiếng Việt. Nhấp vào loa để nghe phát âm.</p>
                        <div class="row g-3">
                            <c:forEach var="vocab" items="${vocabularies}">
                                <div class="col-md-6 col-lg-4">
                                    <div class="vocab-card">
                                        <div class="vocab-card-inner">
                                            <!-- Mặt trước -->
                                            <div class="vocab-card-front">
                                                <div class="chinese-word">${vocab.chineseWord}</div>
                                                <button onclick="speakChinese('${vocab.chineseWord}')" class="speak-btn shadow-sm" title="Nghe phát âm">
                                                    <i class="fa-solid fa-volume-high"></i>
                                                </button>
                                            </div>
                                            <!-- Mặt sau -->
                                            <div class="vocab-card-back">
                                                <div class="pinyin mb-2">${vocab.pinyin}</div>
                                                <div class="vocab-meaning">${vocab.meaning}</div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <!-- Điều hướng Bài trước / Bài tiếp theo -->
                <div class="d-flex justify-content-between align-items-center mt-5">
                    <c:choose>
                        <c:when test="${not empty prevLesson}">
                            <a href="${pageContext.request.contextPath}/student/lessons?id=${prevLesson.lessonId}" class="btn btn-outline-custom"><i class="fa-solid fa-arrow-left me-1"></i> Bài học trước</a>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-outline-secondary" disabled><i class="fa-solid fa-arrow-left me-1"></i> Bài học trước</button>
                        </c:otherwise>
                    </c:choose>

                    <c:choose>
                        <c:when test="${not empty nextLesson}">
                            <a href="${pageContext.request.contextPath}/student/lessons?id=${nextLesson.lessonId}" class="btn btn-outline-custom">Bài học tiếp theo <i class="fa-solid fa-arrow-right ms-1"></i></a>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-outline-secondary" disabled>Bài học tiếp theo <i class="fa-solid fa-arrow-right ms-1"></i></button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="col-lg-4">
                <!-- Làm bài kiểm tra (Quiz) -->
                <div class="card-custom p-4 text-center mb-4 border-top border-danger border-4">
                    <h5 class="fw-bold mb-3"><i class="fa-solid fa-clipboard-question text-danger me-2"></i> Trắc Nghiệm Bài Học</h5>
                    <p class="text-muted small">Kiểm tra lại kiến thức vừa học bằng các câu hỏi trắc nghiệm nhanh.</p>
                    <c:choose>
                        <c:when test="${not empty quizzes}">
                            <a href="${pageContext.request.contextPath}/student/quiz?lessonId=${lesson.lessonId}" class="btn btn-primary-custom w-100 py-2"><i class="fa-solid fa-pen-to-square me-1"></i> Bắt đầu làm Quiz (${quizzes.size()} câu)</a>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-secondary w-100" disabled><i class="fa-solid fa-ban me-1"></i> Chưa có câu hỏi quiz</button>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Giáo trình khóa học (Sidebar bên phải) -->
                <div class="card-custom p-4">
                    <h5 class="fw-bold mb-3"><i class="fa-solid fa-folder-tree text-danger me-2"></i> Giáo Trình</h5>
                    <div class="list-group list-group-flush">
                        <c:forEach var="sib" items="${lesson.course.lessons}">
                            <a href="${pageContext.request.contextPath}/student/lessons?id=${sib.lessonId}" class="list-group-item list-group-item-action py-3 px-2 border-0 border-bottom d-flex align-items-center justify-content-between ${sib.lessonId == lesson.lessonId ? 'active bg-danger-subtle text-danger' : ''}">
                                <span><i class="fa-solid fa-circle-play me-2"></i> ${sib.title}</span>
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

