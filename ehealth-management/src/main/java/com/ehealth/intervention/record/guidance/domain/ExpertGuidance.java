package com.ehealth.intervention.record.guidance.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 指导记录对象 t_expert_guidance
 *
 * @author zxy
 * @date 2025-12-03
 */
public class ExpertGuidance extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 指导记录ID（BIGINT）
     */
    @Excel(name = "指导记录ID", readConverterExp = "B=IGINT")
    private Long id;

    /**
     * 被指导用户ID（来自t_survey_user）
     */
    @Excel(name = "被指导用户ID", readConverterExp = "来=自t_survey_user")
    private Long userId;

    /**
     * 所属干预模式ID
     */
    @Excel(name = "所属干预模式ID")
    private Long modeId;

    /**
     * 专家指导文字内容
     */
    @Excel(name = "专家指导文字内容")
    private String guidanceText;

    /**
     * 指导时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "指导时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
    }

    public Long getUserId() {
        return userId;
    }

    public void setModeId(Long modeId) {
        this.modeId = modeId;
    }

    public Long getModeId() {
        return modeId;
    }

    public void setGuidanceText(String guidanceText) {
        this.guidanceText = guidanceText;
    }

    public String getGuidanceText() {
        return guidanceText;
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
                .append("userId", getUserId())
                .append("modeId", getModeId())
                .append("guidanceText", getGuidanceText())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
