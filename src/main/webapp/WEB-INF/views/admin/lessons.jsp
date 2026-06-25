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
                <h3 class="fw-bold">Quản Lý Bài Học</h3>
                <p class="text-muted mb-0">Thực hiện các thao tác Thêm, Sửa, Xóa bài học, liên kết với các khóa học cụ thể.</p>
            </div>
            <!-- Nút kích hoạt modal thêm mới -->
            <button class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addLessonModal">
                <i class="fa-solid fa-plus me-1"></i> Thêm bài học
            </button>
        </div>

        <div class="card-custom p-4">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 80px;">ID</th>
                            <th>Khóa học</th>
                            <th>Tên bài học</th>
                            <th>Video URL</th>
                            <th style="width: 200px;" class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty lessons}">
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">Chưa có bài học nào được tạo.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="l" items="${lessons}">
                                    <tr>
                                        <td><strong>#${l.lessonId}</strong></td>
                                        <td class="text-danger fw-bold">${l.course.title}</td>
                                        <td>${l.title}</td>
                                        <td>
                                            <span class="text-secondary small text-truncate d-inline-block" style="max-width: 200px;">${l.videoUrl}</span>
                                        </td>
                                        <td class="text-center">
                                            <button class="btn btn-outline-warning btn-sm me-1" 
                                                    onclick="editLesson(${l.lessonId}, '${l.title}', `${l.content}`, '${l.videoUrl}', ${l.course.courseId})">
                                                <i class="fa-solid fa-pen"></i> Sửa
                                            </button>
                                            <form action="${pageContext.request.contextPath}/admin/lessons" method="POST" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa bài học này không? Tất cả từ vựng và câu hỏi trắc nghiệm của bài học này cũng sẽ bị xóa!')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="lessonId" value="${l.lessonId}">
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

<!-- Modal Thêm Bài Học -->
<div class="modal fade" id="addLessonModal" tabindex="-1" aria-labelledby="addLessonModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <form action="${pageContext.request.contextPath}/admin/lessons" method="POST" class="modal-content">
            <input type="hidden" name="action" value="add">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="addLessonModalLabel">Thêm Bài Học Mới</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="addCourseId" class="form-label">Thuộc khóa học</label>
                    <select class="form-select" id="addCourseId" name="courseId" required>
                        <option value="">-- Chọn khóa học --</option>
                        <c:forEach var="course" items="${courses}">
                            <option value="${course.courseId}">${course.title}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="addTitle" class="form-label">Tên bài học</label>
                    <input type="text" class="form-control" id="addTitle" name="title" placeholder="Ví dụ: Bài 1: Xin chào - 你好" required>
                </div>
                <div class="mb-3">
                    <label for="addVideoUrl" class="form-label">YouTube Video URL (Dạng nhúng embed)</label>
                    <input type="url" class="form-control" id="addVideoUrl" name="videoUrl" placeholder="Ví dụ: https://www.youtube.com/embed/P_tFf5S-65I">
                </div>
                <div class="mb-3">
                    <label for="addContent" class="form-label">Nội dung bài giảng lý thuyết (Có thể dùng mã HTML)</label>
                    <textarea class="form-control" id="addContent" name="content" rows="8" placeholder="Viết nội dung bài giảng tại đây..."></textarea>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<!-- Modal Sửa Bài Học -->
<div class="modal fade" id="editLessonModal" tabindex="-1" aria-labelledby="editLessonModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <form action="${pageContext.request.contextPath}/admin/lessons" method="POST" class="modal-content">
            <input type="hidden" name="action" value="update">
            <input type="hidden" id="editId" name="lessonId">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="editLessonModalLabel">Sửa Thông Tin Bài Học</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="editCourseId" class="form-label">Thuộc khóa học</label>
                    <select class="form-select" id="editCourseId" name="courseId" required>
                        <c:forEach var="course" items="${courses}">
                            <option value="${course.courseId}">${course.title}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="editTitle" class="form-label">Tên bài học</label>
                    <input type="text" class="form-control" id="editTitle" name="title" required>
                </div>
                <div class="mb-3">
                    <label for="editVideoUrl" class="form-label">YouTube Video URL</label>
                    <input type="url" class="form-control" id="editVideoUrl" name="videoUrl">
                </div>
                <div class="mb-3">
                    <label for="editContent" class="form-label">Nội dung bài giảng</label>
                    <textarea class="form-control" id="editContent" name="content" rows="8" required></textarea>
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
    function editLesson(id, title, content, videoUrl, courseId) {
        document.getElementById('editId').value = id;
        document.getElementById('editTitle').value = title;
        document.getElementById('editContent').value = content;
        document.getElementById('editVideoUrl').value = videoUrl;
        document.getElementById('editCourseId').value = courseId;
        
        var editModal = new bootstrap.Modal(document.getElementById('editLessonModal'));
        editModal.show();
    }
</script>

<jsp:include page="../common/footer.jsp" />

