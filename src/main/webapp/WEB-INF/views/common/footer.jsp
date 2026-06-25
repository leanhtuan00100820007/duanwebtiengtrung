<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<footer class="mt-5">
    <div class="container">
        <div class="row">
            <div class="col-md-6 mb-3">
                <h5 class="text-white font-weight-bold mb-3"><i class="fa-solid fa-dragon me-2 text-danger"></i>Chinese Learning</h5>
                <p>Hệ thống học tiếng Trung trực tuyến hiện đại, hỗ trợ rèn luyện từ vựng, ngữ pháp, luyện nghe và kiểm tra năng lực HSK từ sơ cấp đến trung cấp.</p>
            </div>
            <div class="col-md-3 mb-3">
                <h5 class="text-white mb-3">Liên kết nhanh</h5>
                <ul class="list-unstyled">
                    <li><a href="${pageContext.request.contextPath}/home" class="text-white-50"><i class="fa-solid fa-chevron-right me-1"></i> Trang chủ</a></li>
                    <li><a href="${pageContext.request.contextPath}/student/courses" class="text-white-50"><i class="fa-solid fa-chevron-right me-1"></i> Khóa học</a></li>
                    <li><a href="${pageContext.request.contextPath}/student/vocabularies" class="text-white-50"><i class="fa-solid fa-chevron-right me-1"></i> Từ vựng</a></li>
                </ul>
            </div>
            <div class="col-md-3 mb-3">
                <h5 class="text-white mb-3">Liên hệ</h5>
                <p class="text-white-50 mb-1"><i class="fa-solid fa-envelope me-2"></i> info@chinese.edu.vn</p>
                <p class="text-white-50 mb-1"><i class="fa-solid fa-phone me-2"></i> +84 123 456 789</p>
                <p class="text-white-50"><i class="fa-solid fa-location-dot me-2"></i> Hà Nội, Việt Nam</p>
            </div>
        </div>
        <hr class="border-secondary">
        <div class="row">
            <div class="col-md-12 text-center text-white-50">
                <p class="mb-0">&copy; 2026 Chinese Learning Online. Tất cả các quyền được bảo lưu.</p>
            </div>
        </div>
    </div>
</footer>

<!-- Bootstrap 5 JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- Custom Script Main JS -->
<script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
