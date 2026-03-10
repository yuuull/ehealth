package com.ehealth.scaleManagement.question.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 题目管理对象 t_question
 *
 * @author zxy
 * @date 2025-12-03
 */
public class Question extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 题目ID
     */
    @Excel(name = "题目ID")
    private Long id;

    /**
     * 所属板块ID
     */
    @Excel(name = "所属板块ID")
    private Long sectionId;

    /**
     * 题目类型
     */
    @Excel(name = "题目类型")
    private String qType;

    /**
     * 题干文字
     */
    @Excel(name = "题干文字")
    private String qText;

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

    public void setSectionId(Long sectionId) {
        this.sectionId = sectionId;
    }

    public Long getSectionId() {
        return sectionId;
    }

    public void setqType(String qType) {
        this.qType = qType;
    }

    public String getqType() {
        return qType;
    }

    public void setqText(String qText) {
        this.qText = qText;
    }

    public String getqText() {
        return qText;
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
                .append("sectionId", getSectionId())
                .append("qType", getqType())
                .append("qText", getqText())
                .append("sortOrder", getSortOrder())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
