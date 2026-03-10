package com.ehealth.scaleManagement.scale.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 量头管理对象 t_scale
 *
 * @author zxy
 * @date 2025-12-01
 */
public class Scale extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 量表ID（INT）
     */
    @Excel(name = "量表ID", readConverterExp = "I=NT")
    private Long id;

    /**
     * 量表标题
     */
    @Excel(name = "量表标题")
    private String title;

    /**
     * 量表描述/说明
     */
    @Excel(name = "量表描述/说明")
    private String description;

    /**
     * 量表加权权重
     */
    @Excel(name = "量表加权权重")
    private BigDecimal weight;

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

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }

    public void setWeight(BigDecimal weight) {
        this.weight = weight;
    }

    public BigDecimal getWeight() {
        return weight;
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
                .append("title", getTitle())
                .append("description", getDescription())
                .append("weight", getWeight())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
