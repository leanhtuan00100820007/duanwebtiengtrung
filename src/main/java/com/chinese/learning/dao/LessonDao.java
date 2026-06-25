package com.chinese.learning.dao;

import com.chinese.learning.model.Lesson;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class LessonDao extends GenericDao<Lesson> {
    public LessonDao() {
        super(Lesson.class);
    }

    public List<Lesson> findByCourseId(int courseId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT l FROM Lesson l WHERE l.course.courseId = :courseId";
            TypedQuery<Lesson> query = em.createQuery(jpql, Lesson.class);
            query.setParameter("courseId", courseId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAllLessons() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(l) FROM Lesson l";
            return em.createQuery(jpql, Long.class).getSingleResult();
        } catch (Exception e) {
            return 0;
        } finally {
            em.close();
        }
    }
}

