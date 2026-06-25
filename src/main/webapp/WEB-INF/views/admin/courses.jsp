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
                <h3 class="fw-bold">Quản Lý Khóa Học</h3>
                <p class="text-muted mb-0">Thực hiện các thao tác Thêm, Sửa, Xóa các khóa học trên hệ thống.</p>
            </div>
            <!-- Nút kích hoạt modal thêm mới -->
            <button class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addCourseModal">
                <i class="fa-solid fa-plus me-1"></i> Thêm khóa học
            </button>
        </div>

        <div class="card-custom p-4">
            <div class="table-responsive">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th style="width: 80px;">ID</th>
                            <th>Tên khóa học</th>
                            <th>Mô tả khóa học</th>
                            <th style="width: 150px;">Ảnh đại diện</th>
                            <th style="width: 200px;" class="text-center">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty courses}">
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">Chưa có khóa học nào được tạo.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="c" items="${courses}">
                                    <tr>
                                        <td><strong>#${c.courseId}</strong></td>
                                        <td class="fw-bold">${c.title}</td>
                                        <td class="text-muted small">${c.description}</td>
                                        <td>
                                            <span class="badge bg-secondary-subtle text-dark">${c.image}</span>
                                        </td>
                                        <td class="text-center">
                                            <button class="btn btn-outline-warning btn-sm me-1" 
                                                    onclick="editCourse(${c.courseId}, '${c.title}', `${c.description}`, '${c.image}')">
                                                <i class="fa-solid fa-pen"></i> Sửa
                                            </button>
                                            <form action="${pageContext.request.contextPath}/admin/courses" method="POST" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa khóa học này không? Tất cả bài học liên quan sẽ bị xóa!')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="courseId" value="${c.courseId}">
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

<!-- Modal Thêm Khóa Học -->
<div class="modal fade" id="addCourseModal" tabindex="-1" aria-labelledby="addCourseModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="${pageContext.request.contextPath}/admin/courses" method="POST" class="modal-content">
            <input type="hidden" name="action" value="add">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="addCourseModalLabel">Thêm Khóa Học Mới</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="addTitle" class="form-label">Tên khóa học</label>
                    <input type="text" class="form-control" id="addTitle" name="title" required>
                </div>
                <div class="mb-3">
                    <label for="addDescription" class="form-label">Mô tả khóa học</label>
                    <textarea class="form-control" id="addDescription" name="description" rows="3" required></textarea>
                </div>
                <div class="mb-3">
                    <label for="addImage" class="form-label">Tên file ảnh (hoặc URL)</label>
                    <input type="text" class="form-control" id="addImage" name="image" placeholder="hsk1.jpg" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Thêm mới</button>
            </div>
        </form>
    </div>
</div>

<!-- Modal Sửa Khóa Học -->
<div class="modal fade" id="editCourseModal" tabindex="-1" aria-labelledby="editCourseModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <form action="${pageContext.request.contextPath}/admin/courses" method="POST" class="modal-content">
            <input type="hidden" name="action" value="update">
            <input type="hidden" id="editId" name="courseId">
            <div class="modal-header">
                <h5 class="modal-title fw-bold" id="editCourseModalLabel">Sửa Thông Tin Khóa Học</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label for="editTitle" class="form-label">Tên khóa học</label>
                    <input type="text" class="form-control" id="editTitle" name="title" required>
                </div>
                <div class="mb-3">
                    <label for="editDescription" class="form-label">Mô tả khóa học</label>
                    <textarea class="form-control" id="editDescription" name="description" rows="3" required></textarea>
                </div>
                <div class="mb-3">
                    <label for="editImage" class="form-label">Tên file ảnh (hoặc URL)</label>
                    <input type="text" class="form-control" id="editImage" name="image" required>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy bỏ</button>
                <button type="submit" class="btn btn-primary-custom">Lưu thay đổi</button>
            </div>
        </form>
    </div>
</div>

<!-- JavaScript đổ dữ liệu vào Form Edit Modal -->
<script>
    function editCourse(id, title, description, image) {
        document.getElementById('editId').value = id;
        document.getElementById('editTitle').value = title;
        document.getElementById('editDescription').value = description;
        document.getElementById('editImage').value = image;
        
        var editModal = new bootstrap.Modal(document.getElementById('editCourseModal'));
        editModal.show();
    }
</script>

<jsp:include page="../common/footer.jsp" />

