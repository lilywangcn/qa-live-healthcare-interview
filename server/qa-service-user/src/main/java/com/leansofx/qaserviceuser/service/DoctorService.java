package com.leansofx.qaserviceuser.service;

import com.leansofx.qaserviceuser.dao.DoctorDao;
import com.leansofx.qaserviceuser.entity.Doctor;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 医生业务逻辑层
 */
@Service
public class DoctorService {

    private final DoctorDao doctorDao;

    public DoctorService(DoctorDao doctorDao) {
        this.doctorDao = doctorDao;
    }

    /**
     * 获取所有医生列表
     */
    public List<Doctor> getAllDoctors() {
        return doctorDao.findAll();
    }

    /**
     * 根据ID获取医生信息
     */
    public Doctor getDoctorById(String id) {
        return doctorDao.findById(id);
    }

    /**
     * 根据用户名获取医生信息
     */
    public Doctor getDoctorByUsername(String username) {
        return doctorDao.findByUsername(username);
    }

    /**
     * 获取在线医生列表
     */
    public List<Doctor> getActiveDoctors() {
        return doctorDao.findActiveDoctors();
    }

    /**
     * 根据科室获取医生列表
     */
    public List<Doctor> getDoctorsByDepartment(String department) {
        return doctorDao.findByDepartment(department);
    }

    /**
     * 医生登录验证
     */
    public Doctor login(String username, String password) {
        Doctor doctor = doctorDao.findByUsername(username);
        if (doctor != null && doctor.getPassword() != null && doctor.getPassword().equals(password)) {
            // 登录成功，移除密码字段
            doctor.setPassword(null);
            return doctor;
        }
        return null;
    }
}
