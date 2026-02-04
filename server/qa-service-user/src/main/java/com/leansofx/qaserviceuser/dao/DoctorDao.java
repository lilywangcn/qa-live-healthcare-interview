package com.leansofx.qaserviceuser.dao;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.leansofx.qaserviceuser.entity.Doctor;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

/**
 * 医生数据访问层
 * 使用 Spring JdbcTemplate 进行数据库操作
 */
@Repository
public class DoctorDao {

    private final JdbcTemplate jdbcTemplate;
    private final ObjectMapper objectMapper;

    public DoctorDao(JdbcTemplate jdbcTemplate, ObjectMapper objectMapper) {
        this.jdbcTemplate = jdbcTemplate;
        this.objectMapper = objectMapper;
    }

    /**
     * 查询所有医生
     */
    public List<Doctor> findAll() {
        String sql = "SELECT * FROM doctors ORDER BY created_at DESC";
        return jdbcTemplate.query(sql, new DoctorRowMapper());
    }

    /**
     * 根据ID查询医生
     */
    public Doctor findById(String id) {
        String sql = "SELECT * FROM doctors WHERE id = ?";
        List<Doctor> doctors = jdbcTemplate.query(sql, new DoctorRowMapper(), id);
        return doctors.isEmpty() ? null : doctors.get(0);
    }

    /**
     * 根据用户名查询医生
     */
    public Doctor findByUsername(String username) {
        String sql = "SELECT * FROM doctors WHERE username = ?";
        List<Doctor> doctors = jdbcTemplate.query(sql, new DoctorRowMapper(), username);
        return doctors.isEmpty() ? null : doctors.get(0);
    }

    /**
     * 查询在线医生列表
     */
    public List<Doctor> findActiveDoctors() {
        String sql = "SELECT * FROM doctors WHERE is_active = 1 ORDER BY created_at DESC";
        return jdbcTemplate.query(sql, new DoctorRowMapper());
    }

    /**
     * 根据科室查询医生
     */
    public List<Doctor> findByDepartment(String department) {
        String sql = "SELECT * FROM doctors WHERE department = ? ORDER BY created_at DESC";
        return jdbcTemplate.query(sql, new DoctorRowMapper(), department);
    }

    /**
     * 医生行映射器
     * 将数据库记录映射为 Doctor 对象
     */
    private class DoctorRowMapper implements RowMapper<Doctor> {
        @Override
        public Doctor mapRow(ResultSet rs, int rowNum) throws SQLException {
            Doctor doctor = new Doctor();
            doctor.setId(rs.getString("id"));
            doctor.setUsername(rs.getString("username"));
            doctor.setPassword(rs.getString("password"));
            doctor.setName(rs.getString("name"));
            doctor.setTitle(rs.getString("title"));
            doctor.setDepartment(rs.getString("department"));
            doctor.setAvatar(rs.getString("avatar"));
            doctor.setExperience(rs.getString("experience"));
            doctor.setIsActive(rs.getBoolean("is_active"));
            
            // 处理时间字段
            if (rs.getTimestamp("created_at") != null) {
                doctor.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
            }
            if (rs.getTimestamp("updated_at") != null) {
                doctor.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
            }

            // 解析 JSON 格式的 specialties 字段
            String specialtiesJson = rs.getString("specialties");
            if (specialtiesJson != null && !specialtiesJson.isEmpty()) {
                try {
                    List<String> specialties = objectMapper.readValue(
                        specialtiesJson,
                        new TypeReference<List<String>>() {}
                    );
                    doctor.setSpecialties(specialties);
                } catch (Exception e) {
                    throw new SQLException("解析 specialties JSON 字段失败: " + e.getMessage(), e);
                }
            }

            return doctor;
        }
    }
}
