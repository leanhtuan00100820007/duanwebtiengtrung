package com.chinese.learning.dao;

import com.chinese.learning.model.Course;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class CourseDao extends GenericDao<Course> {
    public CourseDao() {
        super(Course.class);
    }

    public List<Course> searchByTitle(String keyword) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT c FROM Course c WHERE c.title LIKE :keyword";
            TypedQuery<Course> query = em.createQuery(jpql, Course.class);
            query.setParameter("keyword", "%" + keyword + "%");
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAllCourses() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(c) FROM Course c";
            return em.createQuery(jpql, Long.class).getSingleResult();
        } catch (Exception e) {
            return 0;
        } finally {
            em.close();
        }
    }
}

