package com.attendancemvc.service;

import com.attendancemvc.model.Lecturer;
import com.attendancemvc.repository.LecturerRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class LecturerService {

    private final LecturerRepository repository;

    public LecturerService(LecturerRepository repository) {
        this.repository = repository;
    }

    public List<Lecturer> getAllLecturers() {
        return repository.findAll();
    }

    public Lecturer getLecturerById(Integer id) {
        return repository.findById(id);
    }

    public void saveLecturer(Lecturer lecturer) {
        repository.save(lecturer);
    }

    public void updateLecturer(Lecturer lecturer) {
        repository.update(lecturer);
    }

    public void deleteLecturer(Integer id) {
        repository.delete(id);
    }
}
