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
            <h3 class="fw-bold">Kho Từ Vựng Tiếng Trung</h3>
            <p class="text-muted">Rèn luyện từ vựng qua thẻ ghi nhớ thông minh (Flashcards). Nhấp vào loa để nghe giọng đọc và nhấp vào thẻ để dịch nghĩa.</p>
        </div>

        <c:choose>
            <c:when test="${empty vocabularies}">
                <div class="col-12 text-center text-muted py-5">
                    <i class="fa-solid fa-folder-open fa-3x mb-3 text-danger"></i>
                    <h5>Hệ thống chưa cập nhật từ vựng nào.</h5>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row g-4">
                    <c:forEach var="vocab" items="${vocabularies}">
                        <div class="col-md-6 col-lg-4 col-xl-3">
                            <div class="vocab-card">
                                <div class="vocab-card-inner">
                                    <!-- Mặt trước -->
                                    <div class="vocab-card-front">
                                        <div class="chinese-word">${vocab.chineseWord}</div>
                                        <button onclick="speakChinese('${vocab.chineseWord}')" class="speak-btn shadow-sm" title="Nghe phát âm">
                                            <i class="fa-solid fa-volume-high"></i>
                                        </button>
                                        <div class="mt-3 text-muted small"><i class="fa-solid fa-bookmark me-1 text-danger"></i>${vocab.lesson.title}</div>
                                    </div>
                                    <!-- Mặt sau -->
                                    <div class="vocab-card-back">
                                        <div class="pinyin mb-2">${vocab.pinyin}</div>
                                        <div class="vocab-meaning">${vocab.meaning}</div>
                                        <div class="mt-3 text-white-50 small">${vocab.lesson.course.title}</div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

