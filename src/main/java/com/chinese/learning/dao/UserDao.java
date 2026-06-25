package com.chinese.learning.dao;

import com.chinese.learning.model.User;
import com.chinese.learning.utils.JpaUtils;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

public class UserDao extends GenericDao<User> {
    public UserDao() {
        super(User.class);
    }

    public User findByUsername(String username) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE u.username = :username";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("username", username);
            return query.getSingleResult();
        } catch (Exception e) {
            return null; // Trả về null nếu không tìm thấy hoặc có lỗi
        } finally {
            em.close();
        }
    }

    public User checkLogin(String username, String hashedPassword) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT u FROM User u WHERE u.username = :username AND u.password = :password";
            TypedQuery<User> query = em.createQuery(jpql, User.class);
            query.setParameter("username", username);
            query.setParameter("password", hashedPassword);
            return query.getSingleResult();
        } catch (Exception e) {
            return null; // Đăng nhập thất bại
        } finally {
            em.close();
        }
    }

    public long countAllUsers() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT COUNT(u) FROM User u";
            return em.createQuery(jpql, Long.class).getSingleResult();
        } catch (Exception e) {
            return 0;
        } finally {
            em.close();
        }
    }
}

