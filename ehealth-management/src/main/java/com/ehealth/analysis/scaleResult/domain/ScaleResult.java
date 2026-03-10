package com.ehealth.analysis.scaleResult.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 加权得分对象 t_scale_result
 *
 * @author zxy
 * @date 2025-12-03
 */
public class ScaleResult extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 结果主键（BIGINT）
     */
    @Excel(name = "结果主键", readConverterExp = "B=IGINT")
    private Long id;

    /**
     * 被调查用户ID（来自t_survey_user）
     */
    @Excel(name = "被调查用户ID", readConverterExp = "来=自t_survey_user")
    private Long userId;

    /**
     * 所属量表ID
     */
    @Excel(name = "所属量表ID")
    private Long scaleId;

    /**
     * 一次填写会话ID
     */
    @Excel(name = "一次填写会话ID")
    private String sessionId;

    /**
     * 该量表加权后总分
     */
    @Excel(name = "该量表加权后总分")
    private BigDecimal totalScore;

    /**
     * 结果生成时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结果生成时间", width = 30, dateFormat = "yyyy-MM-dd")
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

    public void setScaleId(Long scaleId) {
        this.scaleId = scaleId;
    }

    public Long getScaleId() {
        return scaleId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setTotalScore(BigDecimal totalScore) {
        this.totalScore = totalScore;
    }

    public BigDecimal getTotalScore() {
        return totalScore;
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
                .append("scaleId", getScaleId())
                .append("sessionId", getSessionId())
                .append("totalScore", getTotalScore())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
