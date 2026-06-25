<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-5">
            <div class="card-custom p-5">
                <div class="text-center mb-4">
                    <div class="stat-icon icon-red mx-auto mb-3">
                        <i class="fa-solid fa-key"></i>
                    </div>
                    <h3 class="fw-bold">Chào Mừng Quay Lại</h3>
                    <p class="text-muted">Đăng nhập tài khoản Chinese Learning của bạn</p>
                </div>

                <!-- Thông báo đăng ký thành công -->
                <c:if test="${param.status == 'registered'}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        Đăng ký thành công! Vui lòng đăng nhập tại đây.
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <!-- Thông báo yêu cầu đăng nhập trước khi truy cập -->
                <c:if test="${param.error == 'please_login'}">
                    <div class="alert alert-warning alert-dismissible fade show" role="alert">
                        Vui lòng đăng nhập trước khi truy cập các tính năng.
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <!-- Thông báo lỗi xác thực đăng nhập -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="POST">
                    <div class="mb-3">
                        <label for="username" class="form-label">Tên đăng nhập</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-user text-danger"></i></span>
                            <input type="text" class="form-control" id="username" name="username" placeholder="Nhập username" required value="${param.username}">
                        </div>
                    </div>
                    <div class="mb-4">
                        <label for="password" class="form-label">Mật khẩu</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-lock text-danger"></i></span>
                            <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary-custom w-100 py-2 mb-3"><i class="fa-solid fa-right-to-bracket me-2"></i> Đăng Nhập</button>
                </form>

                <div class="text-center mt-3">
                    <span class="text-muted">Chưa có tài khoản? </span>
                    <a href="${pageContext.request.contextPath}/register" class="text-danger fw-bold">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

