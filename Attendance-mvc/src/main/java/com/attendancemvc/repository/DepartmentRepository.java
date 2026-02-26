package com.attendancemvc.repository;

import com.attendancemvc.model.Department;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DepartmentRepository {

    private final JdbcTemplate jdbcTemplate;

    public DepartmentRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Department> rowMapper = (rs, rowNum) -> {
        Department d = new Department();
        d.setId(rs.getInt("id"));
        d.setDepartmentName(rs.getString("department_name"));
        return d;
    };

    public List<Department> findAll() {
        return jdbcTemplate.query("SELECT * FROM departments ORDER BY id", rowMapper);
    }

    public Department findById(Integer id) {
        return jdbcTemplate.queryForObject("SELECT * FROM departments WHERE id = ?", rowMapper, id);
    }

    public void save(Department department) {
        jdbcTemplate.update("INSERT INTO departments(department_name) VALUES (?)",
                department.getDepartmentName());
    }

    public void update(Department department) {
        jdbcTemplate.update("UPDATE departments SET department_name = ? WHERE id = ?",
                department.getDepartmentName(), department.getId());
    }

    public void delete(Integer id) {
        jdbcTemplate.update("DELETE FROM departments WHERE id = ?", id);
    }
}
