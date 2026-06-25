package com.chinese.learning.controller.admin;

import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.dao.QuizDao;
import com.chinese.learning.model.Lesson;
import com.chinese.learning.model.Quiz;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/quizzes")
public class AdminQuizController extends HttpServlet {
    private QuizDao quizDao = new QuizDao();
    private LessonDao lessonDao = new LessonDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Quiz> quizzes = quizDao.findAll();
            List<Lesson> lessons = lessonDao.findAll();
            request.setAttribute("quizzes", quizzes);
            request.setAttribute("lessons", lessons);
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("/WEB-INF/views/admin/quiz.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String question = request.getParameter("question");
                String optionA = request.getParameter("optionA");
                String optionB = request.getParameter("optionB");
                String optionC = request.getParameter("optionC");
                String optionD = request.getParameter("optionD");
                String correctAnswer = request.getParameter("correctAnswer");
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));

                Lesson lesson = lessonDao.findById(lessonId);
                if (lesson != null) {
                    Quiz quiz = new Quiz(question, optionA, optionB, optionC, optionD, correctAnswer, lesson);
                    quizDao.insert(quiz);
                }
            } else if ("update".equalsIgnoreCase(action)) {
                int quizId = Integer.parseInt(request.getParameter("quizId"));
                String question = request.getParameter("question");
                String optionA = request.getParameter("optionA");
                String optionB = request.getParameter("optionB");
                String optionC = request.getParameter("optionC");
                String optionD = request.getParameter("optionD");
                String correctAnswer = request.getParameter("correctAnswer");
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));

                Quiz quiz = quizDao.findById(quizId);
                Lesson lesson = lessonDao.findById(lessonId);
                if (quiz != null && lesson != null) {
                    quiz.setQuestion(question);
                    quiz.setOptionA(optionA);
                    quiz.setOptionB(optionB);
                    quiz.setOptionC(optionC);
                    quiz.setOptionD(optionD);
                    quiz.setCorrectAnswer(correctAnswer);
                    quiz.setLesson(lesson);
                    quizDao.update(quiz);
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                int quizId = Integer.parseInt(request.getParameter("quizId"));
                quizDao.delete(quizId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/quizzes");
    }
}

