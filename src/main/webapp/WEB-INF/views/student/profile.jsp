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
            <h3 class="fw-bold">Hồ Sơ Cá Nhân</h3>
            <p class="text-muted">Quản lý và cập nhật thông tin cá nhân hoặc thay đổi mật khẩu tài khoản của bạn.</p>
        </div>

        <div class="row g-4">
            <!-- Form cập nhật thông tin -->
            <div class="col-lg-6">
                <div class="card-custom p-4">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-user-pen text-danger me-2"></i> Cập Nhật Thông Tin</h5>

                    <c:if test="${not empty message}">
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            ${message}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show" role="alert">
                            ${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/student/profile" method="POST">
                        <div class="mb-3">
                            <label for="username" class="form-label">Tên đăng nhập (Username)</label>
                            <input type="text" class="form-control bg-light" id="username" value="${sessionScope.user.username}" readonly>
                            <small class="text-muted">Username không thể thay đổi sau khi đăng ký.</small>
                        </div>

                        <div class="mb-3">
                            <label for="fullName" class="form-label">Họ và tên</label>
                            <input type="text" class="form-control" id="fullName" name="fullName" value="${sessionScope.user.fullName}" required>
                        </div>

                        <div class="mb-3">
                            <label for="email" class="form-label">Email</label>
                            <input type="email" class="form-control" id="email" name="email" value="${sessionScope.user.email}" required>
                        </div>

                        <div class="mb-3">
                            <label for="role" class="form-label">Vai trò hệ thống</label>
                            <input type="text" class="form-control bg-light" id="role" value="${sessionScope.user.role}" readonly>
                        </div>

                        <button type="submit" class="btn btn-primary-custom py-2 px-4 mt-3"><i class="fa-solid fa-floppy-disk me-1"></i> Lưu thay đổi</button>
                    </form>
                </div>
            </div>

            <!-- Form đổi mật khẩu -->
            <div class="col-lg-6">
                <div class="card-custom p-4">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-lock-open text-danger me-2"></i> Thay Đổi Mật Khẩu</h5>
                    
                    <form action="${pageContext.request.contextPath}/student/profile" method="POST">
                        <input type="hidden" name="fullName" value="${sessionScope.user.fullName}">
                        <input type="hidden" name="email" value="${sessionScope.user.email}">
                        
                        <div class="mb-3">
                            <label for="oldPassword" class="form-label">Mật khẩu hiện tại</label>
                            <input type="password" class="form-control" id="oldPassword" name="oldPassword" placeholder="Nhập mật khẩu hiện tại" required>
                        </div>

                        <div class="mb-3">
                            <label for="newPassword" class="form-label">Mật khẩu mới</label>
                            <input type="password" class="form-control" id="newPassword" name="newPassword" placeholder="Nhập mật khẩu mới" required>
                        </div>

                        <div class="mb-4">
                            <label for="confirmPassword" class="form-label">Xác nhận mật khẩu mới</label>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Nhập lại mật khẩu mới" required>
                        </div>

                        <button type="submit" class="btn btn-outline-custom py-2 px-4"><i class="fa-solid fa-key me-1"></i> Đổi mật khẩu</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

