package com.attendancemvc.service;

import com.attendancemvc.model.Course;
import com.attendancemvc.repository.CourseRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseService {

    private final CourseRepository repository;

    public CourseService(CourseRepository repository) {
        this.repository = repository;
    }

    public List<Course> getAllCourses() {
        return repository.findAll();
    }

    public Course getCourseById(Integer id) {
        return repository.findById(id);
    }

    public void saveCourse(Course course) {
        repository.save(course);
    }

    public void updateCourse(Course course) {
        repository.update(course);
    }

    public void deleteCourse(Integer id) {
        repository.delete(id);
    }
}
