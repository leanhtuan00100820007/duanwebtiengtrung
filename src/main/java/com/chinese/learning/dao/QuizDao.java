package com.chinese.learning.dao;

import com.chinese.learning.model.Quiz;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class QuizDao extends GenericDao<Quiz> {
    public QuizDao() {
        super(Quiz.class);
    }

    public List<Quiz> findByLessonId(int lessonId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT q FROM Quiz q WHERE q.lesson.lessonId = :lessonId";
            TypedQuery<Quiz> query = em.createQuery(jpql, Quiz.class);
            query.setParameter("lessonId", lessonId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}

