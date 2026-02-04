package com.leansofx.qaserviceuser.dao;

import com.leansofx.qaserviceuser.entity.Doctor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class DoctorDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public List<Doctor> getAllDoctors() {
        String sql = "SELECT * FROM doctors WHERE isActive = true";
        return jdbcTemplate.query(sql, new DoctorRowMapper());
    }

    // 自定义RowMapper处理JSON类型的specialties字段
    private static class DoctorRowMapper implements RowMapper<Doctor> {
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

            // 处理JSON类型的specialties字段
            String specialtiesJson = rs.getString("specialties");
            // 这里简单处理JSON字符串，实际项目中可以使用Jackson或Gson解析
            List<String> specialties = parseSpecialtiesJson(specialtiesJson);
            doctor.setSpecialties(specialties);

            doctor.setActive(rs.getBoolean("isActive"));
            return doctor;
        }

        private List<String> parseSpecialtiesJson(String json) {
            // 简单解析JSON数组字符串，实际项目中建议使用Jackson或Gson
            if (json == null || json.isEmpty()) {
                return List.of();
            }
            // 去除前后的[]和引号
            String content = json.substring(1, json.length() - 1);
            if (content.isEmpty()) {
                return List.of();
            }
            String[] items = content.split(",");
            for (int i = 0; i < items.length; i++) {
                items[i] = items[i].trim().replaceAll("\"", "");
            }
            return List.of(items);
        }
    }
}