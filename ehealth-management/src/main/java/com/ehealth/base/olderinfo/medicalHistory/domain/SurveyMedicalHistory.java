package com.ehealth.base.olderinfo.medicalHistory.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 病史信息对象 t_survey_medical_history
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveyMedicalHistory extends BaseEntity {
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
     * 是否有高血压
     */
    @Excel(name = "是否有高血压")
    private String hasHypertension;

    /**
     * 高血压确诊几年
     */
    @Excel(name = "高血压确诊几年")
    private String hypertensionYears;

    /**
     * 高血压有无并发症
     */
    @Excel(name = "高血压有无并发症")
    private String hypertensionComplication;

    /**
     * 高血压并发症类型
     */
    @Excel(name = "高血压并发症类型")
    private String hypertensionComplicationTypes;

    /**
     * 高血压并发症-其他
     */
    @Excel(name = "高血压并发症-其他")
    private String hypertensionComplicationOther;

    /**
     * 是否有糖尿病
     */
    @Excel(name = "是否有糖尿病")
    private String hasDiabetes;

    /**
     * 糖尿病确诊几年
     */
    @Excel(name = "糖尿病确诊几年")
    private String diabetesYears;

    /**
     * 糖尿病有无并发症
     */
    @Excel(name = "糖尿病有无并发症")
    private String diabetesComplication;

    /**
     * 糖尿病并发症类型
     */
    @Excel(name = "糖尿病并发症类型")
    private String diabetesComplicationTypes;

    /**
     * 糖尿病并发症-其他
     */
    @Excel(name = "糖尿病并发症-其他")
    private String diabetesComplicationOther;

    /**
     * 糖化血红蛋白≥6.5%是否确诊糖尿病
     */
    @Excel(name = "糖化血红蛋白≥6.5%是否确诊糖尿病")
    private String hba1cDiabetes;

    /**
     * 糖化血红蛋白确诊糖尿病几年
     */
    @Excel(name = "糖化血红蛋白确诊糖尿病几年")
    private String hba1cYears;

    /**
     * 糖化血红蛋白糖尿病有无并发症
     */
    @Excel(name = "糖化血红蛋白糖尿病有无并发症")
    private String hba1cComplication;

    /**
     * 糖化血红蛋白糖尿病并发症类型
     */
    @Excel(name = "糖化血红蛋白糖尿病并发症类型")
    private String hba1cComplicationTypes;

    /**
     * 糖化血红蛋白糖尿病并发症-其他
     */
    @Excel(name = "糖化血红蛋白糖尿病并发症-其他")
    private String hba1cComplicationOther;

    /**
     * 是否有高血脂
     */
    @Excel(name = "是否有高血脂")
    private String hasHyperlipidemia;

    /**
     * 高血脂确诊几年
     */
    @Excel(name = "高血脂确诊几年")
    private String hyperlipidemiaYears;

    /**
     * 高血脂有无并发症
     */
    @Excel(name = "高血脂有无并发症")
    private String hyperlipidemiaComplication;

    /**
     * 高血脂并发症类型
     */
    @Excel(name = "高血脂并发症类型")
    private String hyperlipidemiaComplicationTypes;

    /**
     * 高血脂并发症-其他
     */
    @Excel(name = "高血脂并发症-其他")
    private String hyperlipidemiaComplicationOther;

    /**
     * 是否有高原常见病
     */
    @Excel(name = "是否有高原常见病")
    private String hasHighlandDiseases;

    /**
     * 高原常见病（可多选）
     */
    @Excel(name = "高原常见病", readConverterExp = "可=多选")
    private String highlandDiseases;

    /**
     * 高原常见病-其他
     */
    @Excel(name = "高原常见病-其他")
    private String highlandDiseasesOther;

    /**
     * 高原病是否接受正规治疗
     */
    @Excel(name = "高原病是否接受正规治疗")
    private String highlandTreatmentStatus;

    /**
     * 长期服用的药物或保健品
     */
    @Excel(name = "长期服用的药物或保健品")
    private String longTermMedications;

    /**
     * 长期用药-其他
     */
    @Excel(name = "长期用药-其他")
    private String longTermMedicationsOther;

    /**
     * 服用的止痛药类型
     */
    @Excel(name = "服用的止痛药类型")
    private String analgesicType;

    /**
     * 服用的中枢止痛药
     */
    @Excel(name = "服用的中枢止痛药")
    private String centralAnalgesics;

    /**
     * 中枢止痛药-其他
     */
    @Excel(name = "中枢止痛药-其他")
    private String centralAnalgesicsOther;

    /**
     * 具体服用的解热镇痛抗炎药
     */
    @Excel(name = "具体服用的解热镇痛抗炎药")
    private String antipyreticAnalgesics;

    /**
     * 解热镇痛抗炎药-其他
     */
    @Excel(name = "解热镇痛抗炎药-其他")
    private String antipyreticAnalgesicsOther;

    /**
     * 慢性疾病控制措施
     */
    @Excel(name = "慢性疾病控制措施")
    private String chronicControlMeasures;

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

    public void setHasHypertension(String hasHypertension) {
        this.hasHypertension = hasHypertension;
    }

    public String getHasHypertension() {
        return hasHypertension;
    }

    public void setHypertensionYears(String hypertensionYears) {
        this.hypertensionYears = hypertensionYears;
    }

    public String getHypertensionYears() {
        return hypertensionYears;
    }

    public void setHypertensionComplication(String hypertensionComplication) {
        this.hypertensionComplication = hypertensionComplication;
    }

    public String getHypertensionComplication() {
        return hypertensionComplication;
    }

    public void setHypertensionComplicationTypes(String hypertensionComplicationTypes) {
        this.hypertensionComplicationTypes = hypertensionComplicationTypes;
    }

    public String getHypertensionComplicationTypes() {
        return hypertensionComplicationTypes;
    }

    public void setHypertensionComplicationOther(String hypertensionComplicationOther) {
        this.hypertensionComplicationOther = hypertensionComplicationOther;
    }

    public String getHypertensionComplicationOther() {
        return hypertensionComplicationOther;
    }

    public void setHasDiabetes(String hasDiabetes) {
        this.hasDiabetes = hasDiabetes;
    }

    public String getHasDiabetes() {
        return hasDiabetes;
    }

    public void setDiabetesYears(String diabetesYears) {
        this.diabetesYears = diabetesYears;
    }

    public String getDiabetesYears() {
        return diabetesYears;
    }

    public void setDiabetesComplication(String diabetesComplication) {
        this.diabetesComplication = diabetesComplication;
    }

    public String getDiabetesComplication() {
        return diabetesComplication;
    }

    public void setDiabetesComplicationTypes(String diabetesComplicationTypes) {
        this.diabetesComplicationTypes = diabetesComplicationTypes;
    }

    public String getDiabetesComplicationTypes() {
        return diabetesComplicationTypes;
    }

    public void setDiabetesComplicationOther(String diabetesComplicationOther) {
        this.diabetesComplicationOther = diabetesComplicationOther;
    }

    public String getDiabetesComplicationOther() {
        return diabetesComplicationOther;
    }

    public void setHba1cDiabetes(String hba1cDiabetes) {
        this.hba1cDiabetes = hba1cDiabetes;
    }

    public String getHba1cDiabetes() {
        return hba1cDiabetes;
    }

    public void setHba1cYears(String hba1cYears) {
        this.hba1cYears = hba1cYears;
    }

    public String getHba1cYears() {
        return hba1cYears;
    }

    public void setHba1cComplication(String hba1cComplication) {
        this.hba1cComplication = hba1cComplication;
    }

    public String getHba1cComplication() {
        return hba1cComplication;
    }

    public void setHba1cComplicationTypes(String hba1cComplicationTypes) {
        this.hba1cComplicationTypes = hba1cComplicationTypes;
    }

    public String getHba1cComplicationTypes() {
        return hba1cComplicationTypes;
    }

    public void setHba1cComplicationOther(String hba1cComplicationOther) {
        this.hba1cComplicationOther = hba1cComplicationOther;
    }

    public String getHba1cComplicationOther() {
        return hba1cComplicationOther;
    }

    public void setHasHyperlipidemia(String hasHyperlipidemia) {
        this.hasHyperlipidemia = hasHyperlipidemia;
    }

    public String getHasHyperlipidemia() {
        return hasHyperlipidemia;
    }

    public void setHyperlipidemiaYears(String hyperlipidemiaYears) {
        this.hyperlipidemiaYears = hyperlipidemiaYears;
    }

    public String getHyperlipidemiaYears() {
        return hyperlipidemiaYears;
    }

    public void setHyperlipidemiaComplication(String hyperlipidemiaComplication) {
        this.hyperlipidemiaComplication = hyperlipidemiaComplication;
    }

    public String getHyperlipidemiaComplication() {
        return hyperlipidemiaComplication;
    }

    public void setHyperlipidemiaComplicationTypes(String hyperlipidemiaComplicationTypes) {
        this.hyperlipidemiaComplicationTypes = hyperlipidemiaComplicationTypes;
    }

    public String getHyperlipidemiaComplicationTypes() {
        return hyperlipidemiaComplicationTypes;
    }

    public void setHyperlipidemiaComplicationOther(String hyperlipidemiaComplicationOther) {
        this.hyperlipidemiaComplicationOther = hyperlipidemiaComplicationOther;
    }

    public String getHyperlipidemiaComplicationOther() {
        return hyperlipidemiaComplicationOther;
    }

    public void setHasHighlandDiseases(String hasHighlandDiseases) {
        this.hasHighlandDiseases = hasHighlandDiseases;
    }

    public String getHasHighlandDiseases() {
        return hasHighlandDiseases;
    }

    public void setHighlandDiseases(String highlandDiseases) {
        this.highlandDiseases = highlandDiseases;
    }

    public String getHighlandDiseases() {
        return highlandDiseases;
    }

    public void setHighlandDiseasesOther(String highlandDiseasesOther) {
        this.highlandDiseasesOther = highlandDiseasesOther;
    }

    public String getHighlandDiseasesOther() {
        return highlandDiseasesOther;
    }

    public void setHighlandTreatmentStatus(String highlandTreatmentStatus) {
        this.highlandTreatmentStatus = highlandTreatmentStatus;
    }

    public String getHighlandTreatmentStatus() {
        return highlandTreatmentStatus;
    }

    public void setLongTermMedications(String longTermMedications) {
        this.longTermMedications = longTermMedications;
    }

    public String getLongTermMedications() {
        return longTermMedications;
    }

    public void setLongTermMedicationsOther(String longTermMedicationsOther) {
        this.longTermMedicationsOther = longTermMedicationsOther;
    }

    public String getLongTermMedicationsOther() {
        return longTermMedicationsOther;
    }

    public void setAnalgesicType(String analgesicType) {
        this.analgesicType = analgesicType;
    }

    public String getAnalgesicType() {
        return analgesicType;
    }

    public void setCentralAnalgesics(String centralAnalgesics) {
        this.centralAnalgesics = centralAnalgesics;
    }

    public String getCentralAnalgesics() {
        return centralAnalgesics;
    }

    public void setCentralAnalgesicsOther(String centralAnalgesicsOther) {
        this.centralAnalgesicsOther = centralAnalgesicsOther;
    }

    public String getCentralAnalgesicsOther() {
        return centralAnalgesicsOther;
    }

    public void setAntipyreticAnalgesics(String antipyreticAnalgesics) {
        this.antipyreticAnalgesics = antipyreticAnalgesics;
    }

    public String getAntipyreticAnalgesics() {
        return antipyreticAnalgesics;
    }

    public void setAntipyreticAnalgesicsOther(String antipyreticAnalgesicsOther) {
        this.antipyreticAnalgesicsOther = antipyreticAnalgesicsOther;
    }

    public String getAntipyreticAnalgesicsOther() {
        return antipyreticAnalgesicsOther;
    }

    public void setChronicControlMeasures(String chronicControlMeasures) {
        this.chronicControlMeasures = chronicControlMeasures;
    }

    public String getChronicControlMeasures() {
        return chronicControlMeasures;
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
                .append("hasHypertension", getHasHypertension())
                .append("hypertensionYears", getHypertensionYears())
                .append("hypertensionComplication", getHypertensionComplication())
                .append("hypertensionComplicationTypes", getHypertensionComplicationTypes())
                .append("hypertensionComplicationOther", getHypertensionComplicationOther())
                .append("hasDiabetes", getHasDiabetes())
                .append("diabetesYears", getDiabetesYears())
                .append("diabetesComplication", getDiabetesComplication())
                .append("diabetesComplicationTypes", getDiabetesComplicationTypes())
                .append("diabetesComplicationOther", getDiabetesComplicationOther())
                .append("hba1cDiabetes", getHba1cDiabetes())
                .append("hba1cYears", getHba1cYears())
                .append("hba1cComplication", getHba1cComplication())
                .append("hba1cComplicationTypes", getHba1cComplicationTypes())
                .append("hba1cComplicationOther", getHba1cComplicationOther())
                .append("hasHyperlipidemia", getHasHyperlipidemia())
                .append("hyperlipidemiaYears", getHyperlipidemiaYears())
                .append("hyperlipidemiaComplication", getHyperlipidemiaComplication())
                .append("hyperlipidemiaComplicationTypes", getHyperlipidemiaComplicationTypes())
                .append("hyperlipidemiaComplicationOther", getHyperlipidemiaComplicationOther())
                .append("hasHighlandDiseases", getHasHighlandDiseases())
                .append("highlandDiseases", getHighlandDiseases())
                .append("highlandDiseasesOther", getHighlandDiseasesOther())
                .append("highlandTreatmentStatus", getHighlandTreatmentStatus())
                .append("longTermMedications", getLongTermMedications())
                .append("longTermMedicationsOther", getLongTermMedicationsOther())
                .append("analgesicType", getAnalgesicType())
                .append("centralAnalgesics", getCentralAnalgesics())
                .append("centralAnalgesicsOther", getCentralAnalgesicsOther())
                .append("antipyreticAnalgesics", getAntipyreticAnalgesics())
                .append("antipyreticAnalgesicsOther", getAntipyreticAnalgesicsOther())
                .append("chronicControlMeasures", getChronicControlMeasures())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .toString();
    }
}
