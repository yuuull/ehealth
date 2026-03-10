package com.ehealth.base.olderinfo.measurement.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 身体状态对象 t_survey_body_measurement
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveyBodyMeasurement extends BaseEntity {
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
     * 身高（米）
     */
    @Excel(name = "身高", readConverterExp = "米=")
    private BigDecimal heightM;

    /**
     * 体重（公斤）
     */
    @Excel(name = "体重", readConverterExp = "公=斤")
    private BigDecimal weightKg;

    /**
     * BMI=体重/(身高*身高)
     */
    @Excel(name = "BMI=体重/(身高*身高)")
    private BigDecimal bmi;

    /**
     * 自动筛查肥胖(kg/m²)
     */
    @Excel(name = "自动筛查肥胖(kg/m²)")
    private String obesityScreening;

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

    public void setHeightM(BigDecimal heightM) {
        this.heightM = heightM;
    }

    public BigDecimal getHeightM() {
        return heightM;
    }

    public void setWeightKg(BigDecimal weightKg) {
        this.weightKg = weightKg;
    }

    public BigDecimal getWeightKg() {
        return weightKg;
    }

    public void setBmi(BigDecimal bmi) {
        this.bmi = bmi;
    }

    public BigDecimal getBmi() {
        return bmi;
    }

    public void setObesityScreening(String obesityScreening) {
        this.obesityScreening = obesityScreening;
    }

    public String getObesityScreening() {
        return obesityScreening;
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
                .append("heightM", getHeightM())
                .append("weightKg", getWeightKg())
                .append("bmi", getBmi())
                .append("obesityScreening", getObesityScreening())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .toString();
    }
}
