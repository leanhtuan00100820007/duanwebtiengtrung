-- Tạo cơ sở dữ liệu
CREATE DATABASE ChineseLearning;
GO
USE ChineseLearning;
GO

-- 1. Bảng Users (Người dùng)
CREATE TABLE Users (
    userId INT IDENTITY(1,1) PRIMARY KEY,
    fullName NVARCHAR(100) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(256) NOT NULL, -- Mã hóa SHA-256
    role VARCHAR(20) NOT NULL DEFAULT 'STUDENT' -- 'STUDENT' hoặc 'ADMIN'
);

-- 2. Bảng Courses (Khóa học)
CREATE TABLE Courses (
    courseId INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    description NVARCHAR(MAX),
    image VARCHAR(255)
);

-- 3. Bảng Lessons (Bài học)
CREATE TABLE Lessons (
    lessonId INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(150) NOT NULL,
    content NVARCHAR(MAX),
    videoUrl VARCHAR(255),
    courseId INT FOREIGN KEY REFERENCES Courses(courseId) ON DELETE CASCADE
);

-- 4. Bảng Vocabularies (Từ vựng)
CREATE TABLE Vocabularies (
    vocabularyId INT IDENTITY(1,1) PRIMARY KEY,
    chineseWord NVARCHAR(50) NOT NULL,
    pinyin NVARCHAR(100) NOT NULL,
    meaning NVARCHAR(255) NOT NULL,
    lessonId INT FOREIGN KEY REFERENCES Lessons(lessonId) ON DELETE CASCADE
);

-- 5. Bảng Quizzes (Câu hỏi trắc nghiệm)
CREATE TABLE Quizzes (
    quizId INT IDENTITY(1,1) PRIMARY KEY,
    question NVARCHAR(MAX) NOT NULL,
    optionA NVARCHAR(255) NOT NULL,
    optionB NVARCHAR(255) NOT NULL,
    optionC NVARCHAR(255) NOT NULL,
    optionD NVARCHAR(255) NOT NULL,
    correctAnswer CHAR(1) NOT NULL, -- 'A', 'B', 'C', 'D'
    lessonId INT FOREIGN KEY REFERENCES Lessons(lessonId) ON DELETE CASCADE
);

-- 6. Bảng Results (Kết quả thi/luyện tập)
CREATE TABLE Results (
    resultId INT IDENTITY(1,1) PRIMARY KEY,
    score FLOAT NOT NULL,
    submitDate DATETIME DEFAULT GETDATE(),
    userId INT FOREIGN KEY REFERENCES Users(userId) ON DELETE CASCADE,
    quizId INT FOREIGN KEY REFERENCES Quizzes(quizId) ON DELETE NO ACTION -- Tránh chu trình xóa (cascade path cycle)
);
GO

-- Chèn dữ liệu mẫu
-- 1. Tài khoản admin và học viên mẫu (Mật khẩu mặc định là '123456' đã mã hóa SHA-256: 8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92)
INSERT INTO Users (fullName, username, email, password, role) VALUES 
(N'Quản trị viên', 'admin', 'admin@chinese.edu.vn', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'ADMIN'),
(N'Nguyễn Văn A', 'student', 'student@gmail.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'STUDENT');

-- 2. Khóa học mẫu
INSERT INTO Courses (title, description, image) VALUES 
(N'Tiếng Trung Sơ Cấp HSK 1', N'Khóa học tiếng Trung dành cho người mới bắt đầu, làm quen với phiên âm Pinyin, chữ Hán cơ bản và giao tiếp hàng ngày đơn giản.', 'hsk1.jpg'),
(N'Tiếng Trung Sơ Trung Cấp HSK 2', N'Khóa học nâng cao từ HSK 1, mở rộng vốn từ vựng lên 300 từ và ngữ pháp giao tiếp thông dụng.', 'hsk2.jpg'),
(N'Tiếng Trung Trung Cấp HSK 3', N'Nâng cao khả năng đọc hiểu, viết đoạn văn ngắn và hội thoại tự tin trong công việc cũng như cuộc sống.', 'hsk3.jpg');

-- 3. Bài học mẫu cho HSK 1 (Course ID = 1)
INSERT INTO Lessons (title, content, videoUrl, courseId) VALUES 
(N'Bài 1: Xin chào - 你好', N'Trong bài học này, chúng ta sẽ học cách chào hỏi cơ bản bằng tiếng Trung, học thanh điệu và phiên âm Pinyin cơ bản.', 'https://www.youtube.com/embed/P_tFf5S-65I', 1),
(N'Bài 2: Bạn khỏe không? - 你身体好吗？', N'Học cách hỏi thăm sức khỏe, cảm ơn, xin lỗi và làm quen với các nét vẽ chữ Hán cơ bản.', 'https://www.youtube.com/embed/P_tFf5S-65I', 1);

-- 4. Từ vựng mẫu cho Bài 1 (Lesson ID = 1)
INSERT INTO Vocabularies (chineseWord, pinyin, meaning, lessonId) VALUES 
(N'你', N'nǐ', N'Bạn, anh, chị (ngôi thứ 2 số ít)', 1),
(N'好', N'hǎo', N'Tốt, khỏe, ngon, đẹp', 1),
(N'你好', N'nǐ hǎo', N'Xin chào', 1),
(N'您', N'nín', N'Ngài, ông, bà (kính trọng)', 1),
(N'你们', N'nǐ men', N'Các bạn, các anh (số nhiều)', 1);

-- Từ vựng mẫu cho Bài 2 (Lesson ID = 2)
INSERT INTO Vocabularies (chineseWord, pinyin, meaning, lessonId) VALUES 
(N'我', N'wǒ', N'Tôi, tớ, tao (ngôi thứ nhất)', 2),
(N'很', N'hěn', N'Rất', 2),
(N'吗', N'ma', N'Không? (trợ từ nghi vấn)', 2),
(N'谢谢', N'xièxie', N'Cảm ơn', 2),
(N'不客气', N'bú kèqi', N'Đừng khách sáo, không có chi', 2);

-- 5. Câu hỏi trắc nghiệm (Quiz) mẫu cho Bài 1 (Lesson ID = 1)
INSERT INTO Quizzes (question, optionA, optionB, optionC, optionD, correctAnswer, lessonId) VALUES 
(N'Từ "你好" có nghĩa là gì?', N'Tạm biệt', N'Xin chào', N'Cảm ơn', N'Xin lỗi', 'B', 1),
(N'Phiên âm Pinyin của từ "您" (kính trọng) là gì?', N'nǐ', N'nín', N'nǐ men', N'tā', 'B', 1),
(N'Lựa chọn nào nghĩa là "Các bạn" (số nhiều)?', N'你', N'您', N'你们', N'我们', 'C', 1);

-- Câu hỏi cho Bài 2 (Lesson ID = 2)
INSERT INTO Quizzes (question, optionA, optionB, optionC, optionD, correctAnswer, lessonId) VALUES 
(N'Từ "我" mang ý nghĩa gì?', N'Bạn', N'Anh ấy', N'Tôi', N'Chúng tôi', 'C', 2),
(N'Từ nào dịch là "Cảm ơn"?', N'谢谢', N'再见', N'对不起', N'没关系', 'A', 2);
GO
