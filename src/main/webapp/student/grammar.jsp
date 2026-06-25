<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="../WEB-INF/views/common/header.jsp" />
<jsp:include page="../WEB-INF/views/common/navbar.jsp" />

<div class="dashboard-container">
    <!-- Sidebar -->
    <jsp:include page="../WEB-INF/views/student/sidebar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <div class="mb-4">
            <h3 class="fw-bold">Chủ Đề Ngữ Pháp Tiếng Trung</h3>
            <p class="text-muted">Tổng hợp các cấu trúc ngữ pháp cốt lõi từ HSK 1 đến HSK 3 giúp bạn nói viết chính xác hơn.</p>
        </div>

        <div class="row g-4">
            <!-- 1. Câu khẳng định -->
            <div class="col-md-6">
                <div class="card-custom p-4 h-100 border-start border-danger border-4">
                    <h5 class="fw-bold text-danger mb-3"><i class="fa-solid fa-square-plus"></i> 1. Cấu Trúc Khẳng Định Cơ Bản</h5>
                    <p class="fw-semibold">Cấu trúc: Chủ ngữ (S) + Động từ (V) + Tân ngữ (O)</p>
                    <p class="text-muted">Đây là cấu trúc cơ bản nhất của tiếng Trung, tương tự tiếng Việt.</p>
                    <div class="bg-light p-3 rounded">
                        <span class="d-block fw-bold text-danger">我 学习 汉语。</span>
                        <span class="d-block text-secondary small">Wǒ xuéxí hànyǔ.</span>
                        <span class="d-block text-muted">Tôi học tiếng Trung.</span>
                    </div>
                </div>
            </div>

            <!-- 2. Câu phủ định -->
            <div class="col-md-6">
                <div class="card-custom p-4 h-100 border-start border-warning border-4">
                    <h5 class="fw-bold text-warning mb-3"><i class="fa-solid fa-square-minus"></i> 2. Cấu Trúc Phủ Định với 不 và 没</h5>
                    <p class="fw-semibold">Cấu trúc: S + 不 (bù) / 没 (méi) + V + O</p>
                    <p class="text-muted">Dùng <strong>不</strong> cho hiện tại/tương lai/thói quen và <strong>没</strong> cho hành động trong quá khứ.</p>
                    <div class="bg-light p-3 rounded mb-2">
                        <span class="d-block fw-bold text-danger">我不去学校。</span>
                        <span class="d-block text-secondary small">Wǒ bù qù xuéxiào. (Hiện tại)</span>
                        <span class="d-block text-muted">Tôi không đi học.</span>
                    </div>
                    <div class="bg-light p-3 rounded">
                        <span class="d-block fw-bold text-danger">我没买水果。</span>
                        <span class="d-block text-secondary small">Wǒ méi mǎi shuǐguǒ. (Quá khứ)</span>
                        <span class="d-block text-muted">Tôi đã không mua hoa quả.</span>
                    </div>
                </div>
            </div>

            <!-- 3. Hỏi đáp với 吗 -->
            <div class="col-md-6">
                <div class="card-custom p-4 h-100 border-start border-primary border-4">
                    <h5 class="fw-bold text-primary mb-3"><i class="fa-solid fa-circle-question"></i> 3. Câu Hỏi Nghi Vấn với "吗"</h5>
                    <p class="fw-semibold">Cấu trúc: Câu khẳng định + 吗 (ma) ?</p>
                    <p class="text-muted">Chỉ cần thêm trợ từ "吗" vào cuối câu khẳng định để biến thành câu hỏi có/không.</p>
                    <div class="bg-light p-3 rounded">
                        <span class="d-block fw-bold text-danger">你身体好吗？</span>
                        <span class="d-block text-secondary small">Nǐ shēntǐ hǎo ma?</span>
                        <span class="d-block text-muted">Sức khỏe của bạn tốt không (Bạn khỏe không)?</span>
                    </div>
                </div>
            </div>

            <!-- 4. Chữ 把 -->
            <div class="col-md-6">
                <div class="card-custom p-4 h-100 border-start border-success border-4">
                    <h5 class="fw-bold text-success mb-3"><i class="fa-solid fa-share"></i> 4. Câu Chữ "把" (Câu Chủ Động)</h5>
                    <p class="fw-semibold">Cấu trúc: S + 把 + O + V + Thành phần khác</p>
                    <p class="text-muted">Nhấn mạnh tác động của chủ ngữ làm thay đổi trạng thái của tân ngữ.</p>
                    <div class="bg-light p-3 rounded">
                        <span class="d-block fw-bold text-danger">我把苹果吃了。</span>
                        <span class="d-block text-secondary small">Wǒ bǎ píngguǒ chī le.</span>
                        <span class="d-block text-muted">Tôi đã ăn quả táo mất rồi.</span>
                    </div>
                </div>
            </div>

            <!-- 5. Chữ 被 -->
            <div class="col-md-6">
                <div class="card-custom p-4 h-100 border-start border-info border-4">
                    <h5 class="fw-bold text-info mb-3"><i class="fa-solid fa-reply"></i> 5. Câu Chữ "被" (Câu Bị Động)</h5>
                    <p class="fw-semibold">Cấu trúc: O (bị tác động) + 被 + S (chủ thể) + V + Thành phần khác</p>
                    <p class="text-muted">Biểu thị vật/người chịu tác động hay chịu tổn hại bởi một tác nhân khác.</p>
                    <div class="bg-light p-3 rounded">
                        <span class="d-block fw-bold text-danger">苹果被我 吃了。</span>
                        <span class="d-block text-secondary small">Píngguǒ bèi wǒ chī le.</span>
                        <span class="d-block text-muted">Quả táo bị tôi ăn mất rồi.</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../WEB-INF/views/common/footer.jsp" />

