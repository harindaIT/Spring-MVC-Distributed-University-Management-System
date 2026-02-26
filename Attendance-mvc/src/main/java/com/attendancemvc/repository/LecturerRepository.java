package com.attendancemvc.repository;

import com.attendancemvc.model.Lecturer;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class LecturerRepository {

    private final JdbcTemplate jdbcTemplate;

    public LecturerRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Lecturer> rowMapper = (rs, rowNum) -> {
        Lecturer l = new Lecturer();
        l.setId(rs.getInt("id"));
        l.setFullName(rs.getString("full_name"));
        l.setEmail(rs.getString("email"));
        l.setDepartmentId(rs.getInt("department_id"));
        return l;
    };

    private final RowMapper<Lecturer> rowMapperWithDept = (rs, rowNum) -> {
        Lecturer l = new Lecturer();
        l.setId(rs.getInt("id"));
        l.setFullName(rs.getString("full_name"));
        l.setEmail(rs.getString("email"));
        l.setDepartmentId(rs.getInt("department_id"));
        l.setDepartmentName(rs.getString("department_name"));
        return l;
    };

    public List<Lecturer> findAll() {
        String sql = "SELECT l.*, d.department_name FROM lecturers l " +
                "LEFT JOIN departments d ON l.department_id = d.id ORDER BY l.id";
        return jdbcTemplate.query(sql, rowMapperWithDept);
    }

    public Lecturer findById(Integer id) {
        return jdbcTemplate.queryForObject("SELECT * FROM lecturers WHERE id = ?", rowMapper, id);
    }

    public void save(Lecturer lecturer) {
        jdbcTemplate.update(
                "INSERT INTO lecturers(full_name, email, department_id) VALUES (?, ?, ?)",
                lecturer.getFullName(), lecturer.getEmail(), lecturer.getDepartmentId());
    }

    public void update(Lecturer lecturer) {
        jdbcTemplate.update(
                "UPDATE lecturers SET full_name=?, email=?, department_id=? WHERE id=?",
                lecturer.getFullName(), lecturer.getEmail(), lecturer.getDepartmentId(), lecturer.getId());
    }

    public void delete(Integer id) {
        jdbcTemplate.update("DELETE FROM lecturers WHERE id = ?", id);
    }
}
