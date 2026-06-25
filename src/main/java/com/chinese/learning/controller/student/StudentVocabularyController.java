package com.chinese.learning.controller.student;

import com.chinese.learning.dao.VocabularyDao;
import com.chinese.learning.model.Vocabulary;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/student/vocabularies")
public class StudentVocabularyController extends HttpServlet {
    private VocabularyDao vocabularyDao = new VocabularyDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Vocabulary> list = vocabularyDao.findAll();
            request.setAttribute("vocabularies", list);
        } catch (Exception e) {
            e.printStackTrace();
        }
        request.getRequestDispatcher("/WEB-INF/views/student/vocabulary.jsp").forward(request, response);
    }
}

