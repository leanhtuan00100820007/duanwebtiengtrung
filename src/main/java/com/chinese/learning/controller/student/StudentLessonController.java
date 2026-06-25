package com.chinese.learning.controller.student;

import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.dao.VocabularyDao;
import com.chinese.learning.dao.QuizDao;
import com.chinese.learning.model.Lesson;
import com.chinese.learning.model.Vocabulary;
import com.chinese.learning.model.Quiz;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/lessons")
public class StudentLessonController extends HttpServlet {
    private LessonDao lessonDao = new LessonDao();
    private VocabularyDao vocabularyDao = new VocabularyDao();
    private QuizDao quizDao = new QuizDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String lessonIdStr = request.getParameter("id");
        if (lessonIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/student/courses");
            return;
        }

        try {
            int lessonId = Integer.parseInt(lessonIdStr);
            Lesson lesson = lessonDao.findById(lessonId);
            if (lesson == null) {
                response.sendRedirect(request.getContextPath() + "/student/courses");
                return;
            }

            // Lấy từ vựng và quiz của bài học
            List<Vocabulary> vocabularies = vocabularyDao.findByLessonId(lessonId);
            List<Quiz> quizzes = quizDao.findByLessonId(lessonId);

            // Tìm bài học trước và bài học tiếp theo trong cùng khóa học
            List<Lesson> siblings = lessonDao.findByCourseId(lesson.getCourse().getCourseId());
            Lesson prevLesson = null;
            Lesson nextLesson = null;

            for (int i = 0; i < siblings.size(); i++) {
                if (siblings.get(i).getLessonId() == lessonId) {
                    if (i > 0) prevLesson = siblings.get(i - 1);
                    if (i < siblings.size() - 1) nextLesson = siblings.get(i + 1);
                    break;
                }
            }

            request.setAttribute("lesson", lesson);
            request.setAttribute("vocabularies", vocabularies);
            request.setAttribute("quizzes", quizzes);
            request.setAttribute("prevLesson", prevLesson);
            request.setAttribute("nextLesson", nextLesson);

            request.getRequestDispatcher("/WEB-INF/views/student/lesson-detail.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/student/courses");
        }
    }
}

