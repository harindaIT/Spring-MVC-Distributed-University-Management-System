package com.attendancemvc.service;

import com.attendancemvc.model.Department;
import com.attendancemvc.repository.DepartmentRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DepartmentService {

    private final DepartmentRepository repository;

    public DepartmentService(DepartmentRepository repository) {
        this.repository = repository;
    }

    public List<Department> getAllDepartments() {
        return repository.findAll();
    }

    public Department getDepartmentById(Integer id) {
        return repository.findById(id);
    }

    public void saveDepartment(Department department) {
        repository.save(department);
    }

    public void updateDepartment(Department department) {
        repository.update(department);
    }

    public void deleteDepartment(Integer id) {
        repository.delete(id);
    }
}
