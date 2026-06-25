package com.chinese.learning.dao;

import com.chinese.learning.model.Vocabulary;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class VocabularyDao extends GenericDao<Vocabulary> {
    public VocabularyDao() {
        super(Vocabulary.class);
    }

    public List<Vocabulary> findByLessonId(int lessonId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT v FROM Vocabulary v WHERE v.lesson.lessonId = :lessonId";
            TypedQuery<Vocabulary> query = em.createQuery(jpql, Vocabulary.class);
            query.setParameter("lessonId", lessonId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAllVocabulary() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(v) FROM Vocabulary v";
            return em.createQuery(jpql, Long.class).getSingleResult();
        } catch (Exception e) {
            return 0;
        } finally {
            em.close();
        }
    }
}

