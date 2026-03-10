package com.ehealth.base.olderinfo.lifestyle.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 生活习惯对象 t_survey_lifestyle
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveyLifestyle extends BaseEntity {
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
     * 吸烟状态
     */
    @Excel(name = "吸烟状态")
    private String smokingStatus;

    /**
     * 开始吸烟年龄（岁）
     */
    @Excel(name = "开始吸烟年龄", readConverterExp = "岁=")
    private String smokingStartAge;

    /**
     * 每日吸烟量（根）
     */
    @Excel(name = "每日吸烟量", readConverterExp = "根=")
    private String dailyCigarettes;

    /**
     * 吸烟年限（年）
     */
    @Excel(name = "吸烟年限", readConverterExp = "年=")
    private String smokingDuration;

    /**
     * 是否有戒烟尝试
     */
    @Excel(name = "是否有戒烟尝试")
    private String quitSmokingAttempt;

    /**
     * 被动吸烟暴露年限（年）
     */
    @Excel(name = "被动吸烟暴露年限", readConverterExp = "年=")
    private String passiveSmokingDuration;

    /**
     * 饮酒频率
     */
    @Excel(name = "饮酒频率")
    private String drinkingFrequency;

    /**
     * 偶尔饮酒每次饮酒量（两）
     */
    @Excel(name = "偶尔饮酒每次饮酒量", readConverterExp = "两=")
    private BigDecimal occasionalDrinkingAmount;

    /**
     * 每天饮酒每次饮酒量（两）
     */
    @Excel(name = "每天饮酒每次饮酒量", readConverterExp = "两=")
    private BigDecimal dailyDrinkingAmount;

    /**
     * 饮酒史（年）
     */
    @Excel(name = "饮酒史", readConverterExp = "年=")
    private String drinkingHistoryYears;

    /**
     * 睡眠时长
     */
    @Excel(name = "睡眠时长")
    private String sleepDuration;

    /**
     * 对睡眠质量是否满意
     */
    @Excel(name = "对睡眠质量是否满意")
    private String sleepSatisfaction;

    /**
     * 影响睡眠的主要因素
     */
    @Excel(name = "影响睡眠的主要因素")
    private String sleepIssues;

    /**
     * 影响睡眠因素-其他
     */
    @Excel(name = "影响睡眠因素-其他")
    private String sleepIssuesOther;

    /**
     * 常进行的身体活动类型
     */
    @Excel(name = "常进行的身体活动类型")
    private String exerciseTypes;

    /**
     * 身体活动类型-其他
     */
    @Excel(name = "身体活动类型-其他")
    private String exerciseTypesOther;

    /**
     * 每周身体活动情况
     */
    @Excel(name = "每周身体活动情况")
    private String exerciseFrequency;

    /**
     * 每天久坐或卧躺累计时间
     */
    @Excel(name = "每天久坐或卧躺累计时间")
    private String sedentaryDuration;

    /**
     * 久坐时常做的事情
     */
    @Excel(name = "久坐时常做的事情")
    private String sedentaryActivities;

    /**
     * 久坐活动-其他
     */
    @Excel(name = "久坐活动-其他")
    private String sedentaryActivitiesOther;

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

    public void setSmokingStatus(String smokingStatus) {
        this.smokingStatus = smokingStatus;
    }

    public String getSmokingStatus() {
        return smokingStatus;
    }

    public void setSmokingStartAge(String smokingStartAge) {
        this.smokingStartAge = smokingStartAge;
    }

    public String getSmokingStartAge() {
        return smokingStartAge;
    }

    public void setDailyCigarettes(String dailyCigarettes) {
        this.dailyCigarettes = dailyCigarettes;
    }

    public String getDailyCigarettes() {
        return dailyCigarettes;
    }

    public void setSmokingDuration(String smokingDuration) {
        this.smokingDuration = smokingDuration;
    }

    public String getSmokingDuration() {
        return smokingDuration;
    }

    public void setQuitSmokingAttempt(String quitSmokingAttempt) {
        this.quitSmokingAttempt = quitSmokingAttempt;
    }

    public String getQuitSmokingAttempt() {
        return quitSmokingAttempt;
    }

    public void setPassiveSmokingDuration(String passiveSmokingDuration) {
        this.passiveSmokingDuration = passiveSmokingDuration;
    }

    public String getPassiveSmokingDuration() {
        return passiveSmokingDuration;
    }

    public void setDrinkingFrequency(String drinkingFrequency) {
        this.drinkingFrequency = drinkingFrequency;
    }

    public String getDrinkingFrequency() {
        return drinkingFrequency;
    }

    public void setOccasionalDrinkingAmount(BigDecimal occasionalDrinkingAmount) {
        this.occasionalDrinkingAmount = occasionalDrinkingAmount;
    }

    public BigDecimal getOccasionalDrinkingAmount() {
        return occasionalDrinkingAmount;
    }

    public void setDailyDrinkingAmount(BigDecimal dailyDrinkingAmount) {
        this.dailyDrinkingAmount = dailyDrinkingAmount;
    }

    public BigDecimal getDailyDrinkingAmount() {
        return dailyDrinkingAmount;
    }

    public void setDrinkingHistoryYears(String drinkingHistoryYears) {
        this.drinkingHistoryYears = drinkingHistoryYears;
    }

    public String getDrinkingHistoryYears() {
        return drinkingHistoryYears;
    }

    public void setSleepDuration(String sleepDuration) {
        this.sleepDuration = sleepDuration;
    }

    public String getSleepDuration() {
        return sleepDuration;
    }

    public void setSleepSatisfaction(String sleepSatisfaction) {
        this.sleepSatisfaction = sleepSatisfaction;
    }

    public String getSleepSatisfaction() {
        return sleepSatisfaction;
    }

    public void setSleepIssues(String sleepIssues) {
        this.sleepIssues = sleepIssues;
    }

    public String getSleepIssues() {
        return sleepIssues;
    }

    public void setSleepIssuesOther(String sleepIssuesOther) {
        this.sleepIssuesOther = sleepIssuesOther;
    }

    public String getSleepIssuesOther() {
        return sleepIssuesOther;
    }

    public void setExerciseTypes(String exerciseTypes) {
        this.exerciseTypes = exerciseTypes;
    }

    public String getExerciseTypes() {
        return exerciseTypes;
    }

    public void setExerciseTypesOther(String exerciseTypesOther) {
        this.exerciseTypesOther = exerciseTypesOther;
    }

    public String getExerciseTypesOther() {
        return exerciseTypesOther;
    }

    public void setExerciseFrequency(String exerciseFrequency) {
        this.exerciseFrequency = exerciseFrequency;
    }

    public String getExerciseFrequency() {
        return exerciseFrequency;
    }

    public void setSedentaryDuration(String sedentaryDuration) {
        this.sedentaryDuration = sedentaryDuration;
    }

    public String getSedentaryDuration() {
        return sedentaryDuration;
    }

    public void setSedentaryActivities(String sedentaryActivities) {
        this.sedentaryActivities = sedentaryActivities;
    }

    public String getSedentaryActivities() {
        return sedentaryActivities;
    }

    public void setSedentaryActivitiesOther(String sedentaryActivitiesOther) {
        this.sedentaryActivitiesOther = sedentaryActivitiesOther;
    }

    public String getSedentaryActivitiesOther() {
        return sedentaryActivitiesOther;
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
                .append("smokingStatus", getSmokingStatus())
                .append("smokingStartAge", getSmokingStartAge())
                .append("dailyCigarettes", getDailyCigarettes())
                .append("smokingDuration", getSmokingDuration())
                .append("quitSmokingAttempt", getQuitSmokingAttempt())
                .append("passiveSmokingDuration", getPassiveSmokingDuration())
                .append("drinkingFrequency", getDrinkingFrequency())
                .append("occasionalDrinkingAmount", getOccasionalDrinkingAmount())
                .append("dailyDrinkingAmount", getDailyDrinkingAmount())
                .append("drinkingHistoryYears", getDrinkingHistoryYears())
                .append("sleepDuration", getSleepDuration())
                .append("sleepSatisfaction", getSleepSatisfaction())
                .append("sleepIssues", getSleepIssues())
                .append("sleepIssuesOther", getSleepIssuesOther())
                .append("exerciseTypes", getExerciseTypes())
                .append("exerciseTypesOther", getExerciseTypesOther())
                .append("exerciseFrequency", getExerciseFrequency())
                .append("sedentaryDuration", getSedentaryDuration())
                .append("sedentaryActivities", getSedentaryActivities())
                .append("sedentaryActivitiesOther", getSedentaryActivitiesOther())
                .append("createdAt", getCreatedAt())
                .append("updatedAt", getUpdatedAt())
                .toString();
    }
}
