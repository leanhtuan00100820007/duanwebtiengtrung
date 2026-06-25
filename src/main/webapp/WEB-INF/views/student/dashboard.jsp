<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<jsp:include page="../common/header.jsp" />
<jsp:include page="../common/navbar.jsp" />

<div class="dashboard-container">
    <!-- Sidebar -->
    <jsp:include page="sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h3 class="fw-bold">Bảng Điều Khiển Học Viên</h3>
                <p class="text-muted">Chào mừng trở lại, <span class="text-danger fw-bold">${sessionScope.user.fullName}</span>! Theo dõi tiến độ học tập của bạn tại đây.</p>
            </div>
            <a href="${pageContext.request.contextPath}/student/courses" class="btn btn-primary-custom"><i class="fa-solid fa-play"></i> Học tiếp tục</a>
        </div>

        <!-- Stat Cards -->
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Tổng khóa học hệ thống</span>
                        <h2 class="fw-bold mb-0 mt-1">${totalCourses}</h2>
                    </div>
                    <div class="stat-icon icon-red">
                        <i class="fa-solid fa-book-bookmark"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Bài kiểm tra đã nộp</span>
                        <h2 class="fw-bold mb-0 mt-1">${quizCompleted}</h2>
                    </div>
                    <div class="stat-icon icon-gold">
                        <i class="fa-solid fa-clipboard-check"></i>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card">
                    <div>
                        <span class="text-muted d-block">Điểm số trung bình</span>
                        <h2 class="fw-bold mb-0 mt-1">${avgScore} <small class="text-muted">/10</small></h2>
                    </div>
                    <div class="stat-icon icon-blue">
                        <i class="fa-solid fa-chart-simple"></i>
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-4">
            <!-- Biểu đồ tiến trình học tập -->
            <div class="col-lg-6">
                <div class="card-custom p-4 h-100">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-chart-line text-danger me-2"></i> Biểu Đồ Điểm Số Gần Đây</h5>
                    <div style="height: 300px; position: relative;">
                        <canvas id="progressChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Bảng kết quả làm bài gần đây -->
            <div class="col-lg-6">
                <div class="card-custom p-4 h-100">
                    <h5 class="fw-bold mb-4"><i class="fa-solid fa-clock-rotate-left text-danger me-2"></i> Lịch Sử Làm Bài Gần Đây</h5>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Bài học</th>
                                    <th>Thời gian</th>
                                    <th>Điểm số</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty results}">
                                        <tr>
                                            <td colspan="3" class="text-center text-muted py-4">Bạn chưa thực hiện bài kiểm tra nào.</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="res" items="${results}" varStatus="status">
                                            <c:if test="${status.index < 5}">
                                                <tr>
                                                    <td>
                                                        <span class="fw-semibold">${res.quiz.lesson.title}</span><br>
                                                        <small class="text-muted">${res.quiz.lesson.course.title}</small>
                                                    </td>
                                                    <td>
                                                        <fmt:formatDate value="${res.submitDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                    </td>
                                                    <td>
                                                        <span class="badge ${res.score >= 5.0 ? 'bg-success' : 'bg-danger'} fs-6">${res.score}</span>
                                                    </td>
                                                </tr>
                                            </c:if>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Thư viện Chart.js vẽ biểu đồ -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    document.addEventListener("DOMContentLoaded", function() {
        var ctx = document.getElementById('progressChart').getContext('2d');
        
        // Trích xuất dữ liệu kết quả học tập để vẽ biểu đồ
        var labels = [];
        var scores = [];
        
        <c:forEach var="res" items="${results}" varStatus="status">
            // Lấy tối đa 7 kết quả gần nhất, đảo ngược để vẽ từ cũ đến mới
            <c:if test="${status.index < 7}">
                labels.unshift('${res.quiz.lesson.title}');
                scores.unshift(${res.score});
            </c:if>
        </c:forEach>

        // Nếu chưa có điểm, hiển thị mockup mẫu nhạt để giữ tính thẩm mỹ
        if (labels.length === 0) {
            labels = ["Bài mẫu 1", "Bài mẫu 2", "Bài mẫu 3"];
            scores = [0, 0, 0];
        }

        var progressChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Điểm Quiz',
                    data: scores,
                    borderColor: '#E53935',
                    backgroundColor: 'rgba(229, 57, 53, 0.1)',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4,
                    pointBackgroundColor: '#FFC107',
                    pointRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        max: 10,
                        ticks: {
                            stepSize: 2
                        }
                    },
                    x: {
                        ticks: {
                            maxRotation: 30,
                            minRotation: 30
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: false
                    }
                }
            }
        });
    });
</script>

<jsp:include page="../common/footer.jsp" />

