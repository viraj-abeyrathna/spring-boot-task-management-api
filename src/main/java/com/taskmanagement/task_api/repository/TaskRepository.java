package com.taskmanagement.task_api.repository;

import com.taskmanagement.task_api.model.Task;
import com.taskmanagement.task_api.model.TaskStatus;

import java.util.List;
import java.util.Optional;

public interface TaskRepository {
    Task save(Task task);
    Optional<Task> findById(Long id);
    List<Task> findAll();
    List<Task> findByStatus(TaskStatus status);
    void deleteById(Long id);
    boolean existsById(Long id);
}
