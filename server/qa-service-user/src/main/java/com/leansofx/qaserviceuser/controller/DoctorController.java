package com.leansofx.qaserviceuser.controller;

import com.leansofx.qaserviceuser.entity.Doctor;
import com.leansofx.qaserviceuser.service.DoctorService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * 医生控制器
 * 提供医生相关的 RESTful API
 */
@RestController
@RequestMapping("/api/doctors")
@CrossOrigin(origins = {"http://localhost:3000", "http://127.0.0.1:3000"}, allowCredentials = "true")
public class DoctorController {

    private final DoctorService doctorService;

    public DoctorController(DoctorService doctorService) {
        this.doctorService = doctorService;
    }

    /**
     * 获取所有医生列表
     * GET /api/doctors
     */
    @GetMapping
    public ResponseEntity<Map<String, Object>> getAllDoctors() {
        try {
            List<Doctor> doctors = doctorService.getAllDoctors();
            
            // 移除密码字段（安全考虑）
            doctors.forEach(doctor -> doctor.setPassword(null));
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctors);
            response.put("total", doctors.size());
            response.put("message", "获取医生列表成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("获取医生列表失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据ID获取医生详情
     * GET /api/doctors/{id}
     */
    @GetMapping("/{id}")
    public ResponseEntity<Map<String, Object>> getDoctorById(@PathVariable String id) {
        try {
            Doctor doctor = doctorService.getDoctorById(id);
            
            if (doctor == null) {
                return buildErrorResponse("医生不存在", HttpStatus.NOT_FOUND);
            }
            
            // 移除密码字段
            doctor.setPassword(null);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctor);
            response.put("message", "获取医生信息成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("获取医生信息失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据用户名获取医生信息
     * GET /api/doctors/username/{username}
     */
    @GetMapping("/username/{username}")
    public ResponseEntity<Map<String, Object>> getDoctorByUsername(@PathVariable String username) {
        try {
            Doctor doctor = doctorService.getDoctorByUsername(username);
            
            if (doctor == null) {
                return buildErrorResponse("医生不存在", HttpStatus.NOT_FOUND);
            }
            
            // 移除密码字段
            doctor.setPassword(null);
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctor);
            response.put("message", "获取医生信息成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("获取医生信息失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 获取在线医生列表
     * GET /api/doctors/active
     */
    @GetMapping("/active")
    public ResponseEntity<Map<String, Object>> getActiveDoctors() {
        try {
            List<Doctor> doctors = doctorService.getActiveDoctors();
            
            // 移除密码字段
            doctors.forEach(doctor -> doctor.setPassword(null));
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctors);
            response.put("total", doctors.size());
            response.put("message", "获取在线医生列表成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("获取在线医生列表失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 根据科室查询医生
     * GET /api/doctors/department/{department}
     */
    @GetMapping("/department/{department}")
    public ResponseEntity<Map<String, Object>> getDoctorsByDepartment(@PathVariable String department) {
        try {
            List<Doctor> doctors = doctorService.getDoctorsByDepartment(department);
            
            // 移除密码字段
            doctors.forEach(doctor -> doctor.setPassword(null));
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctors);
            response.put("total", doctors.size());
            response.put("message", "获取科室医生列表成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("获取科室医生列表失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 医生登录
     * POST /api/doctors/login
     * 请求体: { "username": "xxx", "password": "xxx" }
     */
    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@RequestBody Map<String, String> loginRequest) {
        try {
            String username = loginRequest.get("username");
            String password = loginRequest.get("password");
            
            if (username == null || password == null || username.isEmpty() || password.isEmpty()) {
                return buildErrorResponse("用户名和密码不能为空", HttpStatus.BAD_REQUEST);
            }
            
            Doctor doctor = doctorService.login(username, password);
            
            if (doctor == null) {
                return buildErrorResponse("用户名或密码错误", HttpStatus.UNAUTHORIZED);
            }
            
            Map<String, Object> response = new HashMap<>();
            response.put("success", true);
            response.put("data", doctor);
            response.put("message", "登录成功");
            
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            return buildErrorResponse("登录失败: " + e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    /**
     * 构建错误响应
     */
    private ResponseEntity<Map<String, Object>> buildErrorResponse(String message, HttpStatus status) {
        Map<String, Object> errorResponse = new HashMap<>();
        errorResponse.put("success", false);
        errorResponse.put("message", message);
        return ResponseEntity.status(status).body(errorResponse);
    }
}
