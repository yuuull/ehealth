package com.ehealth.intervention.plan.mode.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 干预模式对象 t_intervention_mode
 *
 * @author zxy
 * @date 2025-12-03
 */
public class InterventionMode extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 模式ID
     */
    @Excel(name = "模式ID")
    private Long id;

    /**
     * 所属策略ID
     */
    @Excel(name = "所属策略ID")
    private Long strategyId;

    /**
     * 模式名称
     */
    @Excel(name = "模式名称")
    private String modeName;

    /**
     * 模式描述/说明
     */
    @Excel(name = "模式描述/说明")
    private String description;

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

    public void setStrategyId(Long strategyId) {
        this.strategyId = strategyId;
    }

    public Long getStrategyId() {
        return strategyId;
    }

    public void setModeName(String modeName) {
        this.modeName = modeName;
    }

    public String getModeName() {
        return modeName;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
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
                .append("strategyId", getStrategyId())
                .append("modeName", getModeName())
                .append("description", getDescription())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
