package com.attendancemvc.repository;

import com.attendancemvc.model.Student;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class StudentRepository {

    private final JdbcTemplate jdbcTemplate;

    public StudentRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Student> rowMapper = (rs, rowNum) -> {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        s.setRegistrationNumber(rs.getString("registration_number"));
        s.setFullName(rs.getString("full_name"));
        s.setEmail(rs.getString("email"));
        s.setDepartmentId(rs.getInt("department_id"));
        s.setAcademicYear(rs.getString("academic_year"));
        s.setStatus(rs.getString("status"));
        return s;
    };

    private final RowMapper<Student> rowMapperWithDept = (rs, rowNum) -> {
        Student s = new Student();
        s.setId(rs.getInt("id"));
        s.setRegistrationNumber(rs.getString("registration_number"));
        s.setFullName(rs.getString("full_name"));
        s.setEmail(rs.getString("email"));
        s.setDepartmentId(rs.getInt("department_id"));
        s.setAcademicYear(rs.getString("academic_year"));
        s.setStatus(rs.getString("status"));
        s.setDepartmentName(rs.getString("department_name"));
        return s;
    };

    public List<Student> findAll() {
        String sql = "SELECT s.*, d.department_name FROM students s " +
                "LEFT JOIN departments d ON s.department_id = d.id ORDER BY s.id";
        return jdbcTemplate.query(sql, rowMapperWithDept);
    }

    public Student findById(Integer id) {
        return jdbcTemplate.queryForObject("SELECT * FROM students WHERE id = ?", rowMapper, id);
    }

    public void save(Student student) {
        jdbcTemplate.update(
                "INSERT INTO students(registration_number, full_name, email, department_id, academic_year, status) VALUES (?, ?, ?, ?, ?, ?)",
                student.getRegistrationNumber(), student.getFullName(), student.getEmail(),
                student.getDepartmentId(), student.getAcademicYear(),
                student.getStatus() != null ? student.getStatus() : "ACTIVE");
    }

    public void update(Student student) {
        jdbcTemplate.update(
                "UPDATE students SET registration_number=?, full_name=?, email=?, department_id=?, academic_year=?, status=? WHERE id=?",
                student.getRegistrationNumber(), student.getFullName(), student.getEmail(),
                student.getDepartmentId(), student.getAcademicYear(), student.getStatus(), student.getId());
    }

    public void delete(Integer id) {
        jdbcTemplate.update("DELETE FROM students WHERE id = ?", id);
    }
}
