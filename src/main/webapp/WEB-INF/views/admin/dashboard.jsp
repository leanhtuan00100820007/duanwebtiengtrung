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
            <h3 class="fw-bold">Tổng Quan Quản Trị Hệ Thống</h3>
            <p class="text-muted">Theo dõi thống kê số lượng tài khoản học viên, khóa học, bài học và hoạt động luyện tập.</p>
        </div>

        <!-- Cards -->
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Tổng học viên</span>
                        <h2 class="fw-bold mb-0 mt-1">${totalUsers}</h2>
                    </div>
                    <div class="stat-icon icon-red">
                        <i class="fa-solid fa-users"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Tổng khóa học</span>
                        <h2 class="fw-bold mb-0 mt-1">${totalCourses}</h2>
                    </div>
                    <div class="stat-icon icon-gold">
                        <i class="fa-solid fa-graduation-cap"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Tổng bài học</span>
                        <h2 class="fw-bold mb-0 mt-1">${totalLessons}</h2>
                    </div>
                    <div class="stat-icon icon-blue">
                        <i class="fa-solid fa-play"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Lượt làm bài Quiz</span>
                        <h2 class="fw-bold mb-0 mt-1">${totalResults}</h2>
                    </div>
                    <div class="stat-icon icon-green">
                        <i class="fa-solid fa-feather-pointed"></i>
                    </div>
                </div>
            </div>
        </div>

        <!-- Biểu đồ phân bổ dữ liệu hệ thống -->
        <div class="row g-4">
            <div class="col-lg-8">
                <div class="card-custom p-4">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-chart-bar text-danger me-2"></i> Thống Kê Phân Bổ Tài Nguyên Hệ Thống</h5>
                    <div style="height: 300px; position: relative;">
                        <canvas id="sysChart"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card-custom p-4 text-center h-100">
                    <h5 class="fw-bold mb-4">Lối Tắt Quản Trị</h5>
                    <i class="fa-solid fa-screwdriver-wrench fa-4x text-danger mb-4"></i>
                    <div class="d-flex flex-column gap-2 text-start">
                        <a href="${pageContext.request.contextPath}/admin/courses" class="btn btn-outline-custom w-100 text-start"><i class="fa-solid fa-circle-plus me-2"></i> Thêm khóa học mới</a>
                        <a href="${pageContext.request.contextPath}/admin/lessons" class="btn btn-outline-custom w-100 text-start"><i class="fa-solid fa-circle-plus me-2"></i> Thêm bài học mới</a>
                        <a href="${pageContext.request.contextPath}/admin/vocabularies" class="btn btn-outline-custom w-100 text-start"><i class="fa-solid fa-circle-plus me-2"></i> Thêm từ vựng mới</a>
                        <a href="${pageContext.request.contextPath}/admin/quizzes" class="btn btn-outline-custom w-100 text-start"><i class="fa-solid fa-circle-plus me-2"></i> Thêm câu hỏi quiz</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Script Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        var ctx = document.getElementById('sysChart').getContext('2d');
        var sysChart = new Chart(ctx, {
            type: 'bar',
            data: {
                labels: ['Học viên', 'Khóa học', 'Bài học', 'Lượt làm Quiz'],
                datasets: [{
                    label: 'Số lượng thực thể',
                    data: [${totalUsers}, ${totalCourses}, ${totalLessons}, ${totalResults}],
                    backgroundColor: [
                        'rgba(229, 57, 53, 0.7)',
                        'rgba(255, 193, 7, 0.7)',
                        'rgba(13, 110, 253, 0.7)',
                        'rgba(25, 135, 84, 0.7)'
                    ],
                    borderColor: [
                        '#E53935',
                        '#FFC107',
                        '#0d6efd',
                        '#198754'
                    ],
                    borderWidth: 1.5,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                plugins: {
                    legend: {
                        display: false
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true
                    }
                }
            }
        });
    });
</script>

<jsp:include page="../common/footer.jsp" />

