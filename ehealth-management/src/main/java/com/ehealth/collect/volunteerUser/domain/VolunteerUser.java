package com.ehealth.collect.volunteerUser.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 志愿关联对象 t_volunteer_user
 *
 * @author zxy
 * @date 2025-12-03
 */
public class VolunteerUser extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 关系记录主键
     */
    private Long id;

    /**
     * 志愿者ID（来自t_simple_user，角色=volunteer）
     */
    @Excel(name = "志愿者ID", readConverterExp = "来=自t_simple_user，角色=volunteer")
    private Long volunteerId;

    /**
     * 被服务用户ID（来自t_survey_user）
     */
    @Excel(name = "被服务用户ID", readConverterExp = "来=自t_survey_user")
    private Long surveyUserId;

    /**
     * 关系建立时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "关系建立时间", width = 30, dateFormat = "yyyy-MM-dd")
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

    public void setSurveyUserId(Long surveyUserId) {
        this.surveyUserId = surveyUserId;
    }

    public Long getSurveyUserId() {
        return surveyUserId;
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
                .append("surveyUserId", getSurveyUserId())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
