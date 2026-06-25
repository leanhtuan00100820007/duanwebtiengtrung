package com.chinese.learning.controller.student;

import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.dao.QuizDao;
import com.chinese.learning.dao.ResultDao;
import com.chinese.learning.model.Lesson;
import com.chinese.learning.model.Quiz;
import com.chinese.learning.model.Result;
import com.chinese.learning.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Date;
import java.util.List;

@WebServlet("/student/quiz")
public class StudentQuizController extends HttpServlet {
    private LessonDao lessonDao = new LessonDao();
    private QuizDao quizDao = new QuizDao();
    private ResultDao resultDao = new ResultDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lessonIdStr = request.getParameter("lessonId");
        if (lessonIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/student/courses");
            return;
        }

        try {
            int lessonId = Integer.parseInt(lessonIdStr);
            Lesson lesson = lessonDao.findById(lessonId);
            List<Quiz> quizzes = quizDao.findByLessonId(lessonId);

            if (lesson == null || quizzes.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/student/lessons?id=" + lessonIdStr);
                return;
            }

            request.setAttribute("lesson", lesson);
            request.setAttribute("quizzes", quizzes);
            request.getRequestDispatcher("/WEB-INF/views/student/quiz.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/student/courses");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lessonIdStr = request.getParameter("lessonId");
        HttpSession session = request.getSession(false);
        User user = (User) session.getAttribute("user");

        if (lessonIdStr == null || user == null) {
            response.sendRedirect(request.getContextPath() + "/student/courses");
            return;
        }

        try {
            int lessonId = Integer.parseInt(lessonIdStr);
            Lesson lesson = lessonDao.findById(lessonId);
            List<Quiz> quizzes = quizDao.findByLessonId(lessonId);

            int totalQuestions = quizzes.size();
            int correctAnswers = 0;

            for (Quiz q : quizzes) {
                String submittedAnswer = request.getParameter("answer_" + q.getQuizId());
                if (submittedAnswer != null && submittedAnswer.trim().equalsIgnoreCase(q.getCorrectAnswer().trim())) {
                    correctAnswers++;
                }
            }

            // Tính điểm trên thang điểm 10
            double score = totalQuestions > 0 ? ((double) correctAnswers / totalQuestions) * 10.0 : 0.0;
            score = Math.round(score * 10.0) / 10.0; // Làm tròn 1 chữ số thập phân

            // Lưu kết quả vào cơ sở dữ liệu nếu có câu hỏi
            if (totalQuestions > 0) {
                Quiz firstQuiz = quizzes.get(0); // Kết nối với câu hỏi đầu tiên của bài thi
                Result result = new Result(score, new Date(), user, firstQuiz);
                resultDao.insert(result);
            }

            request.setAttribute("lesson", lesson);
            request.setAttribute("totalQuestions", totalQuestions);
            request.setAttribute("correctAnswers", correctAnswers);
            request.setAttribute("wrongAnswers", totalQuestions - correctAnswers);
            request.setAttribute("score", score);

            request.getRequestDispatcher("/WEB-INF/views/student/quiz-result.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/student/courses");
        }
    }
}

