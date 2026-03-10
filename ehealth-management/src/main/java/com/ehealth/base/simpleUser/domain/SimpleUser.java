package com.ehealth.base.simpleUser.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 极简用户对象 t_simple_user
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SimpleUser extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 用户主键（志愿者/非被调查者）
     */
    @Excel(name = "用户主键", readConverterExp = "志=愿者/非被调查者")
    private Long id;

    /**
     * 登录用户名
     */
    @Excel(name = "登录用户名")
    private String username;

    /**
     * 登录密码哈希
     */
    @Excel(name = "登录密码哈希")
    private String passwordHash;

    /**
     * 真实姓名
     */
    @Excel(name = "真实姓名")
    private String realName;

    /**
     * 手机号（可选）
     */
    @Excel(name = "手机号", readConverterExp = "可=选")
    private String phone;

    /**
     * 角色：志愿者或其他非被调查者
     */
    @Excel(name = "角色：志愿者或其他非被调查者")
    private String role;

    /**
     * 记录创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "记录创建时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getUsername() {
        return username;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    public String getRealName() {
        return realName;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPhone() {
        return phone;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public String getRole() {
        return role;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("username", getUsername())
                .append("passwordHash", getPasswordHash())
                .append("realName", getRealName())
                .append("phone", getPhone())
                .append("role", getRole())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
