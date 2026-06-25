<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="container my-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card-custom p-5">
                <div class="text-center mb-4">
                    <div class="stat-icon icon-gold mx-auto mb-3">
                        <i class="fa-solid fa-user-plus"></i>
                    </div>
                    <h3 class="fw-bold">Tạo Tài Khoản Mới</h3>
                    <p class="text-muted">Bắt đầu hành trình chinh phục tiếng Trung của bạn</p>
                </div>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        ${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="POST">
                    <div class="mb-3">
                        <label for="fullName" class="form-label">Họ và tên</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-signature text-danger"></i></span>
                            <input type="text" class="form-control" id="fullName" name="fullName" placeholder="Nhập họ tên đầy đủ" required value="${param.fullName}">
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="username" class="form-label">Tên đăng nhập</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-user text-danger"></i></span>
                            <input type="text" class="form-control" id="username" name="username" placeholder="Nhập username mong muốn" required value="${param.username}">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-envelope text-danger"></i></span>
                            <input type="email" class="form-control" id="email" name="email" placeholder="example@gmail.com" required value="${param.email}">
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label">Mật khẩu</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-lock text-danger"></i></span>
                            <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu (tối thiểu 6 ký tự)" required>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label for="confirmPassword" class="form-label">Xác nhận mật khẩu</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fa-solid fa-circle-check text-danger"></i></span>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" placeholder="Nhập lại mật khẩu" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn btn-primary-custom w-100 py-2 mb-3"><i class="fa-solid fa-user-plus me-2"></i> Đăng Ký Tài Khoản</button>
                </form>

                <div class="text-center mt-3">
                    <span class="text-muted">Đã có tài khoản? </span>
                    <a href="${pageContext.request.contextPath}/login" class="text-danger fw-bold">Đăng nhập</a>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../common/footer.jsp" />

