package com.attendancemvc.repository;

import com.attendancemvc.model.Course;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class CourseRepository {

    private final JdbcTemplate jdbcTemplate;

    public CourseRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Course> rowMapper = (rs, rowNum) -> {
        Course c = new Course();
        c.setId(rs.getInt("id"));
        c.setCourseCode(rs.getString("course_code"));
        c.setCourseName(rs.getString("course_name"));
        c.setCredits(rs.getInt("credits"));
        c.setLecturerId(rs.getInt("lecturer_id"));
        return c;
    };

    private final RowMapper<Course> rowMapperWithLecturer = (rs, rowNum) -> {
        Course c = new Course();
        c.setId(rs.getInt("id"));
        c.setCourseCode(rs.getString("course_code"));
        c.setCourseName(rs.getString("course_name"));
        c.setCredits(rs.getInt("credits"));
        c.setLecturerId(rs.getInt("lecturer_id"));
        c.setLecturerName(rs.getString("full_name"));
        return c;
    };

    public List<Course> findAll() {
        String sql = "SELECT c.*, l.full_name FROM courses c " +
                "LEFT JOIN lecturers l ON c.lecturer_id = l.id ORDER BY c.id";
        return jdbcTemplate.query(sql, rowMapperWithLecturer);
    }

    public Course findById(Integer id) {
        return jdbcTemplate.queryForObject("SELECT * FROM courses WHERE id = ?", rowMapper, id);
    }

    public void save(Course course) {
        jdbcTemplate.update(
                "INSERT INTO courses(course_code, course_name, credits, lecturer_id) VALUES (?, ?, ?, ?)",
                course.getCourseCode(), course.getCourseName(), course.getCredits(), course.getLecturerId());
    }

    public void update(Course course) {
        jdbcTemplate.update(
                "UPDATE courses SET course_code=?, course_name=?, credits=?, lecturer_id=? WHERE id=?",
                course.getCourseCode(), course.getCourseName(), course.getCredits(),
                course.getLecturerId(), course.getId());
    }

    public void delete(Integer id) {
        jdbcTemplate.update("DELETE FROM courses WHERE id = ?", id);
    }
}
