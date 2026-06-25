<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="dashboard-container">
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold">Quản Lý Câu Hỏi Trắc Nghiệm</h3>
                <p class="text-muted mb-0">Thực hiện các thao tác Thêm, Sửa, Xóa câu hỏi kiểm tra cho từng bài học.</p>
            </div>
            <!-- Nút kích hoạt modal thêm mới -->
            <button class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addQuizModal">
                <i class="fa-solid fa-plus me-1"></i> Thêm câu hỏi
            </button>
        </div>

        <div class="card-custom p-4">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 80px;">ID</th>
                            <th>Bài học</th>
                            <th>Câu hỏi</th>
                            <th>Các tùy chọn (A/B/C/D)</th>
                            <th style="width: 100px;" class="text-center">Đáp án</th>
                            <th style="width: 200px;" class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty quizzes}">
                                <tr>
                                    <td colspan="6" class="text-center text-muted py-4">Chưa có câu hỏi trắc nghiệm nào được tạo.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="q" items="${quizzes}">
                                    <tr>
                                        <td><strong>#${q.quizId}</strong></td>
                                        <td class="text-secondary small">${q.lesson.title}</td>
                                        <td class="fw-semibold">${q.question}</td>
                                        <td class="small text-muted">
                                            A: ${q.optionA}<br>
                                            B: ${q.optionB}<br>
                                            C: ${q.optionC}<br>
                                            D: ${q.optionD}
                                        </td>
                                        <td class="text-center">
                                            <span class="badge bg-success fs-6">${q.correctAnswer}</span>
                                        </td>
                                        <td class="text-center">
                                            <button class="btn btn-outline-warning btn-sm me-1" 
                                                    onclick="editQuiz(${q.quizId}, '${q.question}', '${q.optionA}', '${q.optionB}', '${q.optionC}', '${q.optionD}', '${q.correctAnswer}', ${q.lesson.lessonId})">
                                                <i class="fa-solid fa-pen"></i> Sửa
                                            </button>
                                            <form action="${pageContext.request.contextPath}/admin/quizzes" method="POST" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa câu hỏi này không?')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="quizId" value="${q.quizId}">
                                                <button type="submit" class="btn btn-outline-danger btn-sm">
                                                    <i class="fa-solid fa-trash"></i> Xóa
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Modal Thêm Câu Hỏi -->
<div class="modal fade" id="addQuizModal" tabindex="-1" aria-labelledby="addQuizModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <form action="${pageContext.request.contextPath}/admin/quizzes" method="POST" class="modal-content">
            <input type="hidden" name="action" value="add">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="addQuizModalLabel">Thêm Câu Hỏi Trắc Nghiệm Mới</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="addLessonId" class="form-label">Thuộc bài học</label>
                    <select class="form-select" id="addLessonId" name="lessonId" required>
                        <option value="">-- Chọn bài học --</option>
                        <c:forEach var="lesson" items="${lessons}">
                            <option value="${lesson.lessonId}">${lesson.title} (${lesson.course.title})</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="addQuestion" class="form-label">Câu hỏi</label>
                    <textarea class="form-control" id="addQuestion" name="question" rows="2" placeholder="Ví dụ: Từ nào sau đây có nghĩa là 'Cảm ơn'?" required></textarea>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label for="addOptionA" class="form-label">Lựa chọn A</label>
                        <input type="text" class="form-control" id="addOptionA" name="optionA" required>
                    </div>
                    <div class="col-md-6">
                        <label for="addOptionB" class="form-label">Lựa chọn B</label>
                        <input type="text" class="form-control" id="addOptionB" name="optionB" required>
                    </div>
                    <div class="col-md-6">
                        <label for="addOptionC" class="form-label">Lựa chọn C</label>
                        <input type="text" class="form-control" id="addOptionC" name="optionC" required>
                    </div>
                    <div class="col-md-6">
                        <label for="addOptionD" class="form-label">Lựa chọn D</label>
                        <input type="text" class="form-control" id="addOptionD" name="optionD" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="addCorrectAnswer" class="form-label">Đáp án đúng</label>
                    <select class="form-select" id="addCorrectAnswer" name="correctAnswer" required>
                        <option value="">-- Chọn đáp án đúng --</option>
                        <option value="A">A</option>
                        <option value="B">B</option>
                        <option value="C">C</option>
                        <option value="D">D</option>
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<!-- Modal Sửa Câu Hỏi -->
<div class="modal fade" id="editQuizModal" tabindex="-1" aria-labelledby="editQuizModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <form action="${pageContext.request.contextPath}/admin/quizzes" method="POST" class="modal-content">
            <input type="hidden" name="action" value="update">
            <input type="hidden" id="editId" name="quizId">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="editQuizModalLabel">Sửa Câu Hỏi</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="editLessonId" class="form-label">Thuộc bài học</label>
                    <select class="form-select" id="editLessonId" name="lessonId" required>
                        <c:forEach var="lesson" items="${lessons}">
                            <option value="${lesson.lessonId}">${lesson.title}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="editQuestion" class="form-label">Câu hỏi</label>
                    <textarea class="form-control" id="editQuestion" name="question" rows="2" required></textarea>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-md-6">
                        <label for="editOptionA" class="form-label">Lựa chọn A</label>
                        <input type="text" class="form-control" id="editOptionA" name="optionA" required>
                    </div>
                    <div class="col-md-6">
                        <label for="editOptionB" class="form-label">Lựa chọn B</label>
                        <input type="text" class="form-control" id="editOptionB" name="optionB" required>
                    </div>
                    <div class="col-md-6">
                        <label for="editOptionC" class="form-label">Lựa chọn C</label>
                        <input type="text" class="form-control" id="editOptionC" name="optionC" required>
                    </div>
                    <div class="col-md-6">
                        <label for="editOptionD" class="form-label">Lựa chọn D</label>
                        <input type="text" class="form-control" id="editOptionD" name="optionD" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="editCorrectAnswer" class="form-label">Đáp án đúng</label>
                    <select class="form-select" id="editCorrectAnswer" name="correctAnswer" required>
                        <option value="A">A</option>
                        <option value="B">B</option>
                        <option value="C">C</option>
                        <option value="D">D</option>
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Lưu thay đổi</button>
            </div>
        </form>
    </div>
</div>

<script>
    function editQuiz(id, question, a, b, c, d, correct, lessonId) {
        document.getElementById('editId').value = id;
        document.getElementById('editQuestion').value = question;
        document.getElementById('editOptionA').value = a;
        document.getElementById('editOptionB').value = b;
        document.getElementById('editOptionC').value = c;
        document.getElementById('editOptionD').value = d;
        document.getElementById('editCorrectAnswer').value = correct;
        document.getElementById('editLessonId').value = lessonId;
        
        var editModal = new bootstrap.Modal(document.getElementById('editQuizModal'));
        editModal.show();
    }
</script>

<jsp:include page="../common/footer.jsp" />

