package com.ehealth.questionnaire.questionnaire.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 问头管理对象 t_questionnaire
 *
 * @author zxy
 * @date 2025-12-03
 */
public class Questionnaire extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 调查问卷ID（INT）
     */
    @Excel(name = "调查问卷ID", readConverterExp = "I=NT")
    private Long id;

    /**
     * 问卷标题
     */
    @Excel(name = "问卷标题")
    private String title;

    /**
     * 问卷描述/说明
     */
    @Excel(name = "问卷描述/说明")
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
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
