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
                <h3 class="fw-bold">Quản Lý Từ Vựng</h3>
                <p class="text-muted mb-0">Thực hiện các thao tác Thêm, Sửa, Xóa từ vựng tiếng Trung, liên kết với các bài học cụ thể.</p>
            </div>
            <!-- Nút kích hoạt modal thêm mới -->
            <button class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addVocabModal">
                <i class="fa-solid fa-plus me-1"></i> Thêm từ vựng
            </button>
        </div>

        <div class="card-custom p-4">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 80px;">ID</th>
                            <th>Bài học</th>
                            <th class="text-danger" style="font-size: 1.1rem;">Chữ Hán</th>
                            <th>Phiên âm Pinyin</th>
                            <th>Ý nghĩa</th>
                            <th style="width: 200px;" class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty vocabularies}">
                                <tr>
                                    <td colspan="6" class="text-center text-muted py-4">Chưa có từ vựng nào được tạo.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="v" items="${vocabularies}">
                                    <tr>
                                        <td><strong>#${v.vocabularyId}</strong></td>
                                        <td class="text-secondary small">${v.lesson.title}</td>
                                        <td class="fw-bold text-danger fs-5">${v.chineseWord}</td>
                                        <td><span class="text-primary fw-medium">${v.pinyin}</span></td>
                                        <td>${v.meaning}</td>
                                        <td class="text-center">
                                            <button class="btn btn-outline-warning btn-sm me-1" 
                                                    onclick="editVocab(${v.vocabularyId}, '${v.chineseWord}', '${v.pinyin}', '${v.meaning}', ${v.lesson.lessonId})">
                                                <i class="fa-solid fa-pen"></i> Sửa
                                            </button>
                                            <form action="${pageContext.request.contextPath}/admin/vocabularies" method="POST" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa từ vựng này không?')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="vocabularyId" value="${v.vocabularyId}">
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

<!-- Modal Thêm Từ Vựng -->
<div class="modal fade" id="addVocabModal" tabindex="-1" aria-labelledby="addVocabModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="${pageContext.request.contextPath}/admin/vocabularies" method="POST" class="modal-content">
            <input type="hidden" name="action" value="add">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="addVocabModalLabel">Thêm Từ Vựng Mới</h5>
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
                    <label for="addChineseWord" class="form-label">Chữ Hán (giản thể)</label>
                    <input type="text" class="form-control" id="addChineseWord" name="chineseWord" placeholder="Ví dụ: 谢谢" required>
                </div>
                <div class="mb-3">
                    <label for="addPinyin" class="form-label">Phiên âm Pinyin</label>
                    <input type="text" class="form-control" id="addPinyin" name="pinyin" placeholder="Ví dụ: xièxie" required>
                </div>
                <div class="mb-3">
                    <label for="addMeaning" class="form-label">Ý nghĩa tiếng Việt</label>
                    <input type="text" class="form-control" id="addMeaning" name="meaning" placeholder="Ví dụ: Cảm ơn" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<!-- Modal Sửa Từ Vựng -->
<div class="modal fade" id="editVocabModal" tabindex="-1" aria-labelledby="editVocabModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="${pageContext.request.contextPath}/admin/vocabularies" method="POST" class="modal-content">
            <input type="hidden" name="action" value="update">
            <input type="hidden" id="editId" name="vocabularyId">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="editVocabModalLabel">Sửa Từ Vựng</h5>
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
                    <label for="editChineseWord" class="form-label">Chữ Hán</label>
                    <input type="text" class="form-control" id="editChineseWord" name="chineseWord" required>
                </div>
                <div class="mb-3">
                    <label for="editPinyin" class="form-label">Phiên âm Pinyin</label>
                    <input type="text" class="form-control" id="editPinyin" name="pinyin" required>
                </div>
                <div class="mb-3">
                    <label for="editMeaning" class="form-label">Ý nghĩa</label>
                    <input type="text" class="form-control" id="editMeaning" name="meaning" required>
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
    function editVocab(id, word, pinyin, meaning, lessonId) {
        document.getElementById('editId').value = id;
        document.getElementById('editChineseWord').value = word;
        document.getElementById('editPinyin').value = pinyin;
        document.getElementById('editMeaning').value = meaning;
        document.getElementById('editLessonId').value = lessonId;
        
        var editModal = new bootstrap.Modal(document.getElementById('editVocabModal'));
        editModal.show();
    }
</script>

<jsp:include page="../common/footer.jsp" />

