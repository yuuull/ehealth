package com.ehealth.base.olderinfo.familyRelation.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 亲属关系对象 t_family_relation
 *
 * @author zxy
 * @date 2025-12-03
 */
public class FamilyRelation extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 关系记录主键
     */
    private Long id;

    /**
     * 被调查用户ID
     */
    @Excel(name = "被调查用户ID")
    private Long surveyUserId;

    /**
     * 家属用户ID（来自t_simple_user）
     */
    @Excel(name = "家属用户ID", readConverterExp = "来=自t_simple_user")
    private Long familyUserId;

    /**
     * 关系描述（如：母子、夫妻等）
     */
    @Excel(name = "关系描述", readConverterExp = "如=：母子、夫妻等")
    private String relationship;

    /**
     * 是否与被调查人同住（Y是 N否）
     */
    @Excel(name = "是否与被调查人同住", readConverterExp = "Y=是,N=否")
    private String isCohabiting;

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

    public void setSurveyUserId(Long surveyUserId) {
        this.surveyUserId = surveyUserId;
    }

    public Long getSurveyUserId() {
        return surveyUserId;
    }

    public void setFamilyUserId(Long familyUserId) {
        this.familyUserId = familyUserId;
    }

    public Long getFamilyUserId() {
        return familyUserId;
    }

    public void setRelationship(String relationship) {
        this.relationship = relationship;
    }

    public String getRelationship() {
        return relationship;
    }

    public void setIsCohabiting(String isCohabiting) {
        this.isCohabiting = isCohabiting;
    }

    public String getIsCohabiting() {
        return isCohabiting;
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
                .append("surveyUserId", getSurveyUserId())
                .append("familyUserId", getFamilyUserId())
                .append("relationship", getRelationship())
                .append("isCohabiting", getIsCohabiting())
                .append("remark", getRemark())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
