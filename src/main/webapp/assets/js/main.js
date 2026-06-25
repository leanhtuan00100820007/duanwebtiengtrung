// 1. Chức năng phát âm tiếng Trung sử dụng Web Speech API
function speakChinese(text) {
    if ('speechSynthesis' in window) {
        window.speechSynthesis.cancel(); // Dừng các giọng đọc đang phát
        var utterance = new SpeechSynthesisUtterance(text);
        utterance.lang = 'zh-CN'; // Ngôn ngữ tiếng Trung Quốc phổ thông
        utterance.rate = 0.8;      // Tốc độ đọc vừa phải để dễ nghe
        
        // Tìm giọng đọc tiếng Trung phù hợp
        var voices = window.speechSynthesis.getVoices();
        var zhVoice = voices.find(function(voice) {
            return voice.lang === 'zh-CN' || voice.lang.indexOf('zh') === 0;
        });
        if (zhVoice) {
            utterance.voice = zhVoice;
        }
        
        window.speechSynthesis.speak(utterance);
    } else {
        alert("Trình duyệt của bạn không hỗ trợ chức năng phát âm giọng nói Speech Synthesis.");
    }
}

// Tải giọng đọc khi trình duyệt sẵn sàng (quan trọng đối với Chrome)
if ('speechSynthesis' in window) {
    window.speechSynthesis.onvoiceschanged = function() {
        window.speechSynthesis.getVoices();
    };
}

// 2. Chức năng lật thẻ Flashcard từ vựng
document.addEventListener('DOMContentLoaded', function() {
    var vocabCards = document.querySelectorAll('.vocab-card');
    vocabCards.forEach(function(card) {
        card.addEventListener('click', function(e) {
            // Tránh lật thẻ khi click vào nút nghe phát âm
            if (e.target.closest('.speak-btn')) {
                return;
            }
            card.classList.toggle('flipped');
        });
    });
});

// 3. Đồng hồ đếm ngược cho thi Quiz
function startQuizTimer(durationSeconds, displayElementId, submitButtonId) {
    var timer = durationSeconds;
    var display = document.getElementById(displayElementId);
    if (!display) return;

    var interval = setInterval(function () {
        var minutes = parseInt(timer / 60, 10);
        var seconds = parseInt(timer % 60, 10);

        minutes = minutes < 10 ? "0" + minutes : minutes;
        seconds = seconds < 10 ? "0" + seconds : seconds;

        display.textContent = minutes + ":" + seconds;

        if (--timer < 0) {
            clearInterval(interval);
            display.textContent = "00:00";
            alert("Đã hết thời gian làm bài! Hệ thống tự động nộp bài.");
            var submitBtn = document.getElementById(submitButtonId);
            if (submitBtn) {
                submitBtn.click();
            } else {
                var form = display.closest('form');
                if (form) form.submit();
            }
        }
    }, 1000);
}
