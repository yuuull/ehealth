package com.ehealth.base.olderinfo.socialRelationship.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 社会信息对象 t_survey_social_relationship
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveySocialRelationship extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 主键
     */
    private Long id;

    /**
     * 关联用户ID
     */
    @Excel(name = "关联用户ID")
    private Long userId;

    /**
     * 父亲是否健在
     */
    @Excel(name = "父亲是否健在")
    private String fatherStatus;

    /**
     * 父亲健在时的年龄（岁）
     */
    @Excel(name = "父亲健在时的年龄", readConverterExp = "岁=")
    private String fatherAliveAge;

    /**
     * 父亲去世时的年龄（岁）
     */
    @Excel(name = "父亲去世时的年龄", readConverterExp = "岁=")
    private String fatherDeathAge;

    /**
     * 父亲死亡原因
     */
    @Excel(name = "父亲死亡原因")
    private String fatherDeathCause;

    /**
     * 母亲是否健在
     */
    @Excel(name = "母亲是否健在")
    private String motherStatus;

    /**
     * 母亲健在时的年龄（岁）
     */
    @Excel(name = "母亲健在时的年龄", readConverterExp = "岁=")
    private String motherAliveAge;

    /**
     * 母亲去世时的年龄（岁）
     */
    @Excel(name = "母亲去世时的年龄", readConverterExp = "岁=")
    private String motherDeathAge;

    /**
     * 母亲死亡原因
     */
    @Excel(name = "母亲死亡原因")
    private String motherDeathCause;

    /**
     * 创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "创建时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    /**
     * 更新时间
     */
    private Date updatedAt;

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

    public void setFatherStatus(String fatherStatus) {
        this.fatherStatus = fatherStatus;
    }

    public String getFatherStatus() {
        return fatherStatus;
    }

    public void setFatherAliveAge(String fatherAliveAge) {
        this.fatherAliveAge = fatherAliveAge;
    }

    public String getFatherAliveAge() {
        return fatherAliveAge;
    }

    public void setFatherDeathAge(String fatherDeathAge) {
        this.fatherDeathAge = fatherDeathAge;
    }

    public String getFatherDeathAge() {
        return fatherDeathAge;
    }

    public void setFatherDeathCause(String fatherDeathCause) {
        this.fatherDeathCause = fatherDeathCause;
    }

    public String getFatherDeathCause() {
        return fatherDeathCause;
    }

    public void setMotherStatus(String motherStatus) {
        this.motherStatus = motherStatus;
    }

    public String getMotherStatus() {
        return motherStatus;
    }

    public void setMotherAliveAge(String motherAliveAge) {
        this.motherAliveAge = motherAliveAge;
    }

    public String getMotherAliveAge() {
        return motherAliveAge;
    }

    public void setMotherDeathAge(String motherDeathAge) {
        this.motherDeathAge = motherDeathAge;
    }

    public String getMotherDeathAge() {
        return motherDeathAge;
    }

    public void setMotherDeathCause(String motherDeathCause) {
        this.motherDeathCause = motherDeathCause;
    }

    public String getMotherDeathCause() {
        return motherDeathCause;
    }

    public void setCreatedAt(Date createdAt) {
        this.createdAt = createdAt;
    }

    public Date getCreatedAt() {
        return createdAt;
    }

    public void setUpdatedAt(Date updatedAt) {
        this.updatedAt = updatedAt;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("userId", getUserId())
                .append("fatherStatus", getFatherStatus())
                .append("fatherAliveAge", getFatherAliveAge())
                .append("fatherDeathAge", getFatherDeathAge())
                .append("fatherDeathCause", getFatherDeathCause())
                .append("motherStatus", getMotherStatus())
                .append("motherAliveAge", getMotherAliveAge())
                .append("motherDeathAge", getMotherDeathAge())
                .append("motherDeathCause", getMotherDeathCause())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .toString();
    }
}
