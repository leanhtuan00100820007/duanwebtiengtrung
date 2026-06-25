package com.chinese.learning.controller.admin;

import com.chinese.learning.dao.LessonDao;
import com.chinese.learning.dao.VocabularyDao;
import com.chinese.learning.model.Lesson;
import com.chinese.learning.model.Vocabulary;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/vocabularies")
public class AdminVocabularyController extends HttpServlet {
    private VocabularyDao vocabularyDao = new VocabularyDao();
    private LessonDao lessonDao = new LessonDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Vocabulary> vocabularies = vocabularyDao.findAll();
            List<Lesson> lessons = lessonDao.findAll();
            request.setAttribute("vocabularies", vocabularies);
            request.setAttribute("lessons", lessons);
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("/WEB-INF/views/admin/vocabulary.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String chineseWord = request.getParameter("chineseWord");
                String pinyin = request.getParameter("pinyin");
                String meaning = request.getParameter("meaning");
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));

                Lesson lesson = lessonDao.findById(lessonId);
                if (lesson != null) {
                    Vocabulary vocab = new Vocabulary(chineseWord, pinyin, meaning, lesson);
                    vocabularyDao.insert(vocab);
                }
            } else if ("update".equalsIgnoreCase(action)) {
                int vocabularyId = Integer.parseInt(request.getParameter("vocabularyId"));
                String chineseWord = request.getParameter("chineseWord");
                String pinyin = request.getParameter("pinyin");
                String meaning = request.getParameter("meaning");
                int lessonId = Integer.parseInt(request.getParameter("lessonId"));

                Vocabulary vocab = vocabularyDao.findById(vocabularyId);
                Lesson lesson = lessonDao.findById(lessonId);
                if (vocab != null && lesson != null) {
                    vocab.setChineseWord(chineseWord);
                    vocab.setPinyin(pinyin);
                    vocab.setMeaning(meaning);
                    vocab.setLesson(lesson);
                    vocabularyDao.update(vocab);
                }
            } else if ("delete".equalsIgnoreCase(action)) {
                int vocabularyId = Integer.parseInt(request.getParameter("vocabularyId"));
                vocabularyDao.delete(vocabularyId);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/vocabularies");
    }
}

