package com.taskmanagement.task_api.service;

import com.taskmanagement.task_api.dto.TaskRequestDTO;
import com.taskmanagement.task_api.dto.TaskResponseDTO;
import com.taskmanagement.task_api.model.TaskStatus;

import java.util.List;

public interface TaskService {
    TaskResponseDTO createTask(TaskRequestDTO requestDTO);
    TaskResponseDTO getTaskById(Long id);
    List<TaskResponseDTO> getAllTasks();
    List<TaskResponseDTO> getTasksByStatus(TaskStatus status);
    TaskResponseDTO updateTask(Long id, TaskRequestDTO requestDTO);
    void deleteTask(Long id);
}
