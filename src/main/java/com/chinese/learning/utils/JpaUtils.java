package com.chinese.learning.utils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class JpaUtils {
    private static EntityManagerFactory factory;

    static {
        try {
            // Tên persistence-unit khớp với khai báo trong persistence.xml
            factory = Persistence.createEntityManagerFactory("ChineseLearningPU");
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("Lỗi khởi tạo EntityManagerFactory: " + e.getMessage());
        }
    }

    public static EntityManager getEntityManager() {
        if (factory == null) {
            throw new IllegalStateException("EntityManagerFactory chưa được khởi tạo thành công.");
        }
        return factory.createEntityManager();
    }

    public static void shutdown() {
        if (factory != null && factory.isOpen()) {
            factory.close();
        }
    }
}

