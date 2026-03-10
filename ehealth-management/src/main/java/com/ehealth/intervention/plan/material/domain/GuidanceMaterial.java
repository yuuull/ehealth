package com.ehealth.intervention.plan.material.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 指导资料对象 t_guidance_material
 *
 * @author zxy
 * @date 2025-12-03
 */
public class GuidanceMaterial extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 资料ID
     */
    @Excel(name = "资料ID")
    private Long id;

    /**
     * 所属策略ID
     */
    @Excel(name = "所属策略ID")
    private Long strategyId;

    /**
     * 资料标题
     */
    @Excel(name = "资料标题")
    private String title;

    /**
     * 文件URL（可选）
     */
    @Excel(name = "文件URL", readConverterExp = "可=选")
    private String fileUrl;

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

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setFileUrl(String fileUrl) {
        this.fileUrl = fileUrl;
    }

    public String getFileUrl() {
        return fileUrl;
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
                .append("title", getTitle())
                .append("fileUrl", getFileUrl())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
