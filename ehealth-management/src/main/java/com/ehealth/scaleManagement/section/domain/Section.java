package com.ehealth.scaleManagement.section.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 板块管理对象 t_section
 *
 * @author zxy
 * @date 2025-12-03
 */
public class Section extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 板块ID
     */
    @Excel(name = "板块ID")
    private Long id;

    /**
     * 父板块ID（NULL=顶级）
     */
    @Excel(name = "父板块ID", readConverterExp = "N=ULL=顶级")
    private Long parentId;

    /**
     * 所属问卷ID（NULL=属于量表）
     */
    @Excel(name = "所属问卷ID", readConverterExp = "N=ULL=属于量表")
    private Long questionnaireId;

    /**
     * 所属量表ID（NULL=属于问卷）
     */
    @Excel(name = "所属量表ID", readConverterExp = "N=ULL=属于问卷")
    private Long scaleId;

    /**
     * 板块标题
     */
    @Excel(name = "板块标题")
    private String title;

    /**
     * 板块内排序
     */
    @Excel(name = "板块内排序")
    private Long sortOrder;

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

    public void setParentId(Long parentId) {
        this.parentId = parentId;
    }

    public Long getParentId() {
        return parentId;
    }

    public void setQuestionnaireId(Long questionnaireId) {
        this.questionnaireId = questionnaireId;
    }

    public Long getQuestionnaireId() {
        return questionnaireId;
    }

    public void setScaleId(Long scaleId) {
        this.scaleId = scaleId;
    }

    public Long getScaleId() {
        return scaleId;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setSortOrder(Long sortOrder) {
        this.sortOrder = sortOrder;
    }

    public Long getSortOrder() {
        return sortOrder;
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
                .append("parentId", getParentId())
                .append("questionnaireId", getQuestionnaireId())
                .append("scaleId", getScaleId())
                .append("title", getTitle())
                .append("sortOrder", getSortOrder())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
