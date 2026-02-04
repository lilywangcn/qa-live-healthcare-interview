package com.leansofx.qaserviceuser.entity;

import lombok.Data;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 医生实体类
 */
@Data
public class Doctor {
    /**
     * 医生ID
     */
    private String id;

    /**
     * 用户名
     */
    private String username;

    /**
     * 密码（注意：在返回给前端时应该移除）
     */
    private String password;

    /**
     * 医生姓名
     */
    private String name;

    /**
     * 职称
     */
    private String title;

    /**
     * 科室
     */
    private String department;

    /**
     * 头像URL
     */
    private String avatar;

    /**
     * 临床经验
     */
    private String experience;

    /**
     * 专业领域列表
     */
    private List<String> specialties;

    /**
     * 是否在线
     */
    private Boolean isActive;

    /**
     * 创建时间
     */
    private LocalDateTime createdAt;

    /**
     * 更新时间
     */
    private LocalDateTime updatedAt;
}
