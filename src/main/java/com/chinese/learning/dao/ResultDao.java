package com.chinese.learning.dao;

import com.chinese.learning.model.Result;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class ResultDao extends GenericDao<Result> {
    public ResultDao() {
        super(Result.class);
    }

    public List<Result> findByUserId(int userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT r FROM Result r WHERE r.user.userId = :userId ORDER BY r.submitDate DESC";
            TypedQuery<Result> query = em.createQuery(jpql, Result.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public long countAllResults() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(r) FROM Result r";
            return em.createQuery(jpql, Long.class).getSingleResult();
        } catch (Exception e) {
            return 0;
        } finally {
            em.close();
        }
    }

    public double getAverageScoreByUserId(int userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT AVG(r.score) FROM Result r WHERE r.user.userId = :userId";
            Double avg = em.createQuery(jpql, Double.class)
                            .setParameter("userId", userId)
                            .getSingleResult();
            return avg != null ? avg : 0.0;
        } catch (Exception e) {
            return 0.0;
        } finally {
            em.close();
        }
    }
}

