package com.ehealth.base.olderinfo.healthRelated.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 健康相关对象 t_survey_health_related
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveyHealthRelated extends BaseEntity {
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
     * 养老保险
     */
    @Excel(name = "养老保险")
    private String pensionInsurance;

    /**
     * 医疗保险
     */
    @Excel(name = "医疗保险")
    private String medicalInsurance;

    /**
     * 现在居住地的类型
     */
    @Excel(name = "现在居住地的类型")
    private String residenceType;

    /**
     * 长期居住地
     */
    @Excel(name = "长期居住地")
    private String longTermResidence;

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

    public void setPensionInsurance(String pensionInsurance) {
        this.pensionInsurance = pensionInsurance;
    }

    public String getPensionInsurance() {
        return pensionInsurance;
    }

    public void setMedicalInsurance(String medicalInsurance) {
        this.medicalInsurance = medicalInsurance;
    }

    public String getMedicalInsurance() {
        return medicalInsurance;
    }

    public void setResidenceType(String residenceType) {
        this.residenceType = residenceType;
    }

    public String getResidenceType() {
        return residenceType;
    }

    public void setLongTermResidence(String longTermResidence) {
        this.longTermResidence = longTermResidence;
    }

    public String getLongTermResidence() {
        return longTermResidence;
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
                .append("pensionInsurance", getPensionInsurance())
                .append("medicalInsurance", getMedicalInsurance())
                .append("residenceType", getResidenceType())
                .append("longTermResidence", getLongTermResidence())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .toString();
    }
}
