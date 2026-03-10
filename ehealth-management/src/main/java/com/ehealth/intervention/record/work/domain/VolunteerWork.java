package com.ehealth.intervention.record.work.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 志愿工量对象 t_volunteer_work
 *
 * @author zxy
 * @date 2025-12-03
 */
public class VolunteerWork extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 工作量记录ID
     */
    @Excel(name = "工作量记录ID")
    private Long id;

    /**
     * 志愿者ID（来自t_simple_user，角色=volunteer）
     */
    @Excel(name = "志愿者ID", readConverterExp = "来=自t_simple_user，角色=volunteer")
    private Long volunteerId;

    /**
     * 服务会话ID（对应一次服务）
     */
    @Excel(name = "服务会话ID", readConverterExp = "对=应一次服务")
    private String sessionId;

    /**
     * 服务人次（被调查用户数）
     */
    @Excel(name = "服务人次", readConverterExp = "被=调查用户数")
    private Long servedCount;

    /**
     * 服务内容文字描述
     */
    @Excel(name = "服务内容文字描述")
    private String workContent;

    /**
     * 难易程度：easy简单/medium中等/hard困难
     */
    @Excel(name = "难易程度：easy简单/medium中等/hard困难")
    private String difficultyLevel;

    /**
     * 服务时长（分钟）
     */
    @Excel(name = "服务时长", readConverterExp = "分=钟")
    private Long workMinutes;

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

    public void setVolunteerId(Long volunteerId) {
        this.volunteerId = volunteerId;
    }

    public Long getVolunteerId() {
        return volunteerId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setServedCount(Long servedCount) {
        this.servedCount = servedCount;
    }

    public Long getServedCount() {
        return servedCount;
    }

    public void setWorkContent(String workContent) {
        this.workContent = workContent;
    }

    public String getWorkContent() {
        return workContent;
    }

    public void setDifficultyLevel(String difficultyLevel) {
        this.difficultyLevel = difficultyLevel;
    }

    public String getDifficultyLevel() {
        return difficultyLevel;
    }

    public void setWorkMinutes(Long workMinutes) {
        this.workMinutes = workMinutes;
    }

    public Long getWorkMinutes() {
        return workMinutes;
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
                .append("volunteerId", getVolunteerId())
                .append("sessionId", getSessionId())
                .append("servedCount", getServedCount())
                .append("workContent", getWorkContent())
                .append("difficultyLevel", getDifficultyLevel())
                .append("workMinutes", getWorkMinutes())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
