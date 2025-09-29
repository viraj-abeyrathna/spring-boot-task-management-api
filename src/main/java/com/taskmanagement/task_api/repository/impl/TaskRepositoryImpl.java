package com.taskmanagement.task_api.repository.impl;

import com.taskmanagement.task_api.model.Task;
import com.taskmanagement.task_api.model.TaskStatus;
import com.taskmanagement.task_api.repository.TaskRepository;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Repository
@Transactional
public class TaskRepositoryImpl implements TaskRepository {
    @PersistenceContext
    private EntityManager entityManager;

    @Override
    public Task save(Task task) {
        if (task.getId() == null) {
            entityManager.persist(task);
            return task;
        } else {
            return entityManager.merge(task);
        }
    }

    @Override
    public Optional<Task> findById(Long id) {
        Task task = entityManager.find(Task.class, id);
        return Optional.ofNullable(task);
    }

    @Override
    public List<Task> findAll() {
        TypedQuery<Task> query = entityManager.createQuery("SELECT t FROM Task t ORDER BY t.createdAt DESC", Task.class);
        return query.getResultList();
    }

    @Override
    public List<Task> findByStatus(TaskStatus status) {
        TypedQuery<Task> query = entityManager.createQuery("SELECT t FROM Task t WHERE t.status = :status ORDER BY t.createdAt DESC", Task.class);
        query.setParameter("status", status);
        return query.getResultList();
    }

    @Override
    public void deleteById(Long id) {
        Task task = entityManager.find(Task.class, id);
        if (task != null) {
            entityManager.remove(task);
        }
    }

    @Override
    public boolean existsById(Long id) {
        Long count = entityManager.createQuery("SELECT COUNT(t) FROM Task t WHERE t.id = :id", Long.class)
                .setParameter("id", id)
                .getSingleResult();
        return count > 0;
    }
}
