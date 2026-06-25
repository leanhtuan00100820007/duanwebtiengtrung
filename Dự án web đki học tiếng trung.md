# **THIẾT KẾ WEBSITE HỌC TIẾNG TRUNG ONLINE** 
1. ## **Thông tin dự án** 
Tên dự án: Chinese Learning Online 

Công nghệ: 

- Java Servlet/JSP 
- JPA (Hibernate) 
- SQL Server 
- Bootstrap 5 
- HTML/CSS/JavaScript 

Mục tiêu: 

Xây dựng website học tiếng Trung trực tuyến giúp người dùng học từ vựng, ngữ pháp, luyện nghe, làm bài kiểm tra và theo dõi tiến độ học tập. ![ref1]
2. # **Phong cách thiết kế** 
## **Giao diện** 
- Hiện đại 
- Tối giản 
- Chuyên nghiệp 
- Màu sắc chủ đạo: 
- Đỏ Trung Quốc (#E53935) 
- Vàng (#FFC107) 
- Trắng (#FFFFFF) 
## **Font** 
- Google Font: Poppins 
- Font-size dễ đọc 
## **Responsive** 
- Desktop 
- Tablet 
- Mobile ![ref1]
3. # **Các vai trò hệ thống** 
## **Guest** 
Có thể: 

- Xem trang chủ 
- Xem khóa học 
- Xem bài học mẫu 
- Đăng ký tài khoản 
- Đăng nhập ![ref1]
## **Student** 
Có thể: 

- Học bài 
- Làm quiz 
- Xem tiến độ học tập 
- Quản lý hồ sơ cá nhân 
- Đổi mật khẩu ![ref1]
## **Admin** 
Có thể: 

- Quản lý người dùng 
- Quản lý khóa học 
- Quản lý bài học 
- Quản lý từ vựng 
- Quản lý bài kiểm tra 
- Xem thống kê ![ref1]
4. # **Sitemap** 
## **Trang chủ** 
Navbar 

- Logo Chinese Learning 
- Home 
- Courses 
- Vocabulary 
- Grammar 
- Login 
- Register 

Hero Section 

Tiêu đề: 

"Học tiếng Trung từ cơ bản đến nâng cao" 

Nút: 

- Bắt đầu học 
- Khám phá khóa học 

Banner minh họa: 

- Sinh viên học tiếng Trung 
- Cờ Trung Quốc 
- Chữ Hán 

Các section: 

- Khóa học nổi bật 
- Từ vựng phổ biến 
- Thành tích học viên 
- Đánh giá học viên 

Footer 

- Giới thiệu 
- Liên hệ 
- Mạng xã hội ![ref1]
5. # **Trang đăng ký** 
Form: 

- Họ tên 
- Username 
- Email 
- Password 
- Confirm Password 

Button: 

Đăng ký 

Link: 

Đã có tài khoản? Đăng nhập ![ref1]
6. # **Trang đăng nhập** 
Form: 

- Username 
- Password 

Button: 

Đăng nhập 

Link: 

Quên mật khẩu 

Đăng ký tài khoản ![ref1]
7. # **Dashboard Student** 
Sidebar: 

- Dashboard 
- Courses 
- Vocabulary 
- Grammar 
- Quiz 
- Profile 
- Logout 

Main Content 

Cards: 

- Tổng số khóa học 
- Bài học đã hoàn thành 
- Điểm quiz 
- Tiến độ học tập 

Biểu đồ tiến độ học tập ![ref1]
8. # **Quản lý khóa học** 
Danh sách khóa học 

Hiển thị: 

- Hình ảnh 
- Tên khóa học 
- Mô tả 
- Số bài học 

Button: 

- Xem chi tiết 
- Học ngay ![ref1]
9. # **Chi tiết khóa học** 
Thông tin: 

- Tên khóa học 
- Mô tả 
- Danh sách bài học 

Sidebar: 

Danh sách lesson 

Main: 

Nội dung bài học 

Button: 

- Bài trước 
- Bài tiếp theo ![ref1]
10. # **Trang từ vựng** 
Hiển thị dạng card 

Thông tin: 

- Từ tiếng Trung 
- Phiên âm Pinyin 
- Nghĩa tiếng Việt 

Ví dụ: 

你好 

Nǐ hǎo 

Xin chào 

Button: 

Nghe phát âm ![ref1]
11. # **Trang ngữ pháp** 
Danh sách chủ đề: 

- Câu khẳng định 
- Câu phủ định 
- Hỏi đáp 
- Bổ ngữ kết quả 
- Chữ 把 
- Chữ 被 

Mỗi chủ đề gồm: 

- Giải thích 
- Ví dụ 
- Bài tập 
12. # **Trang Quiz ![ref1]**
Các loại câu hỏi: 

- Trắc nghiệm 
- Chọn nghĩa 
- Điền từ 

Hiển thị: 

- Tiến độ làm bài 
- Đồng hồ đếm ngược 

Sau khi nộp: 

- Điểm số 
- Số câu đúng 
- Số câu sai ![ref1]
13. # **Trang hồ sơ cá nhân** 
Thông tin: 

- Avatar 
- Họ tên 
- Email 
- Ngày tạo tài khoản 

Chức năng: 

- Cập nhật thông tin 
- Đổi mật khẩu ![ref1]
14. # **Dashboard Admin** 
Sidebar: 

- Dashboard 
- User Management 
- Course Management 
- Lesson Management 
- Vocabulary Management 
- Quiz Management 
- Statistics 

Cards: 

- Tổng người dùng 
- Tổng khóa học 
- Tổng bài học 
- Tổng lượt học 

Biểu đồ thống kê ![ref1]
15. # **CRUD Course** 
Bảng dữ liệu: 

- ID 
- Tên khóa học 
- Mô tả 
- Ảnh 

Chức năng: 

- Create 
- Update 
- Delete 
- Search ![ref1]
16. # **CRUD Lesson** 
Thông tin: 

- Tên bài học 
- Nội dung 
- Video URL 
- Course 

Chức năng: 

- Thêm 
- Sửa 
- Xóa ![ref1]
17. # **CRUD Vocabulary** 
Thông tin: 

- Chinese Word 
- Pinyin 
- Meaning 

Chức năng: 

- Thêm 
- Sửa 
- Xóa ![ref1]
18. # **CRUD Quiz** 
Thông tin: 

- Question 
- Option A 
- Option B 
- Option C 
- Option D 
- Correct Answer 

Chức năng: 

- Thêm 
- Sửa 
- Xóa ![ref1]
19. # **Database Entity** 
User 

- userId 
- fullName 
- username 
- email 
- password 
- role 

Course 

- courseId 
- title 
- description 
- image 

Lesson 

- lessonId 
- title 
- content 
- videoUrl 
- courseId 

Vocabulary 

- vocabularyId 
- chineseWord 
- pinyin 
- meaning 
- lessonId 

Quiz 

- quizId 
- question 
- optionA 
- optionB 
- optionC 
- optionD 
- correctAnswer 
- lessonId 

Result 

- resultId 
- score 
- submitDate 
- userId 
- quizId ![ref1]
20. # **Yêu cầu cuối cùng** 
Thiết kế giao diện đầy đủ: 

- Home Page 
- Login 
- Register 
- Student Dashboard 
- Course Page 
- Lesson Detail 
- Vocabulary Page 
- Grammar Page 
- Quiz Page 
- Profile Page 
- Admin Dashboard 
- CRUD Management Pages 

Thiết kế theo chuẩn UI/UX hiện đại, Bootstrap 5, màu sắc học tiếng Trung chuyên nghiệp, phù hợp cho đồ án JavaWeb JPA môn Dự Án 1. 
21. # **SƠ ĐỒ LUỒNG HỆ THỐNG** 
## **Tổng quan** 
Người dùng 

| 

v 

Trang Chủ 

| 

+------------------+ 

|                  | 

v                  v 

Đăng ký          Đăng nhập 

`    `|                  | 

`    `+--------+---------+ 

`             `| 

`             `v 

Xác thực tài khoản 

| 

v 

`       `Phân quyền Role 

`             `| 

`     `+-------+-------+ 

`     `|               | 

`     `v               v 

` `Student         Admin ![ref1]
# **Luồng Student** 
Student 

`   `| 

`   `v 

Dashboard 

| 

+----------------------------+ 

|            |               | v            v               v 

Khóa học     Từ vựng       Ngữ pháp 

| 

v 

Chọn khóa học 

| 

v 

Danh sách bài học 

| 

v 

Học bài 

| 

v 

Làm Quiz 

| 

v 

Nộp bài 

| 

v 

Tính điểm 

| 

v 

Lưu Result 

| 

v 

Cập nhật Progress 
# **Luồng Admin ![ref1]**
Admin 

| 

v 

Dashboard 

| 

+---------------------------------------------------+ 

|           |            |            |             | v           v            v            v             v 

Users      Courses      Lessons     Vocabulary      Quiz \
`   `| 

CRUD 

(Create 

` `Read 

` `Update 

` `Delete) 

| 

v 

Lưu Database ![ref1]
22. # **USE CASE DIAGRAM** 
## **Guest** 
Guest 

` `├── Xem trang chủ 

` `├── Xem khóa học 

` `├── Đăng ký 

` `└── Đăng nhập ![ref1]
## **Student** 
Student 

` `├── Đăng nhập 

` `├── Xem khóa học 

` `├── Học bài 

` `├── Xem từ vựng 

` `├── Xem ngữ pháp 

` `├── Làm Quiz 

` `├── Xem điểm 

` `├── Xem tiến độ học tập 

` `├── Cập nhật hồ sơ 

` `└── Đăng xuất ![ref1]
## **Admin** 
Admin 

` `├── Đăng nhập 

` `├── Quản lý User 

` `├── Quản lý Course 

` `├── Quản lý Lesson 

` `├── Quản lý Vocabulary 

` `├── Quản lý Quiz 

` `├── Xem thống kê 

` `└── Đăng xuất ![ref1]
23. # **DATABASE RELATIONSHIP FLOW** 
User 

` `| 

` `| 1-N 

` `| 

` `v 

Result 

` `| 

` `| N-1 

` `| 

` `v 

Quiz 

` `| 

` `| N-1 

` `| 

` `v 

Lesson 

` `| 

` `| N-1 

` `| 

` `v 

Course 

Lesson 

` `| 

` `| 1-N 

` `| 

` `v 

Vocabulary ![ref1]
24. # **QUY TRÌNH ĐĂNG NHẬP** 
Người dùng nhập tài khoản 

| 

v 

Kiểm tra dữ liệu 

`        `| 

`   `+----+----+ 

`   `|         | 

`   `v         v 

Sai       Đúng 

|         | 

v         v 

Thông báo   Kiểm tra Role 

`                `| 

`       `+--------+--------+ 

`       `|                 | 

`       `v                 v 

Student Dashboard   Admin Dashboard ![ref1]
25. # **QUY TRÌNH LÀM QUIZ** 
Chọn bài Quiz 

| 

v 

Hiển thị câu hỏi 

| 

v 

Người dùng trả lời 

| 

v 

Nộp bài 

| 

v 

Chấm điểm 

| 

v 

Lưu Result 

| 

v 

Hiển thị kết quả ![ref1]
26. # **QUY TRÌNH CRUD KHÓA HỌC** 
Admin 

| 

v 

Course Management 

| 

+-------------------------+ 

|     |       |          | v     v       v          v 

Create Read Update Delete 

| 

v 

JPA Repository 

| 

v 

SQL Server 

| 

v 

Hiển thị kết quả 

[ref1]: Aspose.Words.411ea19f-cf9e-467d-a656-fbda835734e1.001.png
