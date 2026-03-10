package com.ehealth.intervention.plan.strategy.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 干预策略对象 t_intervention_strategy
 *
 * @author zxy
 * @date 2025-12-03
 */
public class InterventionStrategy extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 策略ID
     */
    @Excel(name = "策略ID")
    private Long id;

    /**
     * 策略名称
     */
    @Excel(name = "策略名称")
    private String name;

    /**
     * 策略描述/说明
     */
    @Excel(name = "策略描述/说明")
    private String description;

    /**
     * 最小得分阈值
     */
    @Excel(name = "最小得分阈值")
    private BigDecimal minScore;

    /**
     * 最大得分阈值
     */
    @Excel(name = "最大得分阈值")
    private BigDecimal maxScore;

    /**
     * 创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "创建时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }

    public void setMinScore(BigDecimal minScore) {
        this.minScore = minScore;
    }

    public BigDecimal getMinScore() {
        return minScore;
    }

    public void setMaxScore(BigDecimal maxScore) {
        this.maxScore = maxScore;
    }

    public BigDecimal getMaxScore() {
        return maxScore;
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
                .append("name", getName())
                .append("description", getDescription())
                .append("minScore", getMinScore())
                .append("maxScore", getMaxScore())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
