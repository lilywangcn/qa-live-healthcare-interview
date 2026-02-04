package com.leansofx.qaserviceuser.service;

import com.leansofx.qaserviceuser.dao.DoctorDao;
import com.leansofx.qaserviceuser.entity.Doctor;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DoctorService {

    @Autowired
    private DoctorDao doctorDao;

    public List<Doctor> getAllDoctors() {
        return doctorDao.getAllDoctors();
    }
}
