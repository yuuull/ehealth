package com.ehealth.base.olderinfo.surveyUser.domain;

import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 基本信息对象 t_survey_user
 *
 * @author zxy
 * @date 2025-12-03
 */
public class SurveyUser extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 被调查用户主键
     */
    @Excel(name = "被调查用户主键")
    private Long id;

    /**
     * 真实姓名
     */
    @Excel(name = "真实姓名")
    private String realName;

    /**
     * 出生年月
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "出生年月", width = 30, dateFormat = "yyyy-MM-dd")
    private Date birthDate;

    /**
     * 性别（M男 F女 O其他）
     */
    @Excel(name = "性别", readConverterExp = "M=男,F=女,O=其他")
    private String gender;

    /**
     * 身份证号（脱敏存储）
     */
    @Excel(name = "身份证号", readConverterExp = "脱=敏存储")
    private String idCard;

    /**
     * 手机号
     */
    @Excel(name = "手机号")
    private String phone;

    /**
     * 现居省份
     */
    @Excel(name = "现居省份")
    private String province;

    /**
     * 现居城市
     */
    @Excel(name = "现居城市")
    private String city;

    /**
     * 现居区县
     */
    @Excel(name = "现居区县")
    private String district;

    /**
     * 详细地址（可选）
     */
    @Excel(name = "详细地址", readConverterExp = "可=选")
    private String addressDetail;

    /**
     * 籍贯（省-市格式，可选）
     */
    @Excel(name = "籍贯", readConverterExp = "省=-市格式，可选")
    private String nativePlace;

    /**
     * 现居住地开始日期（可选）
     */
    @Excel(name = "现居住地开始日期", readConverterExp = "可=选")
    private Date livingStartDate;

    /**
     * 民族（可选，默认汉族）
     */
    @Excel(name = "民族", readConverterExp = "可=选，默认汉族")
    private String ethnicity;

    /**
     * 学历（可选）
     */
    @Excel(name = "学历", readConverterExp = "可=选")
    private String educationLevel;

    /**
     * 婚姻状况（可选）
     */
    @Excel(name = "婚姻状况", readConverterExp = "可=选")
    private String maritalStatus;

    /**
     * 退休前职业（可选）
     */
    @Excel(name = "退休前职业", readConverterExp = "可=选")
    private String preRetirementJob;

    /**
     * 宗教信仰（可选）
     */
    @Excel(name = "宗教信仰", readConverterExp = "可=选")
    private String religion;

    /**
     * 户口类型（可选）
     */
    @Excel(name = "户口类型", readConverterExp = "可=选")
    private String hukouType;

    /**
     * 社保类型（可选）
     */
    @Excel(name = "社保类型", readConverterExp = "可=选")
    private String socialSecurity;

    /**
     * 年收入（支持“3万以上”等描述，可选）
     */
    @Excel(name = "年收入", readConverterExp = "支=持“3万以上”等描述，可选")
    private String annualIncome;

    /**
     * 紧急联系人姓名
     */
    @Excel(name = "紧急联系人姓名")
    private String emergencyContact;

    /**
     * 紧急联系人电话
     */
    @Excel(name = "紧急联系人电话")
    private String emergencyPhone;

    /**
     * 记录创建时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "记录创建时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    public String getRealName() {
        return realName;
    }

    public void setBirthDate(Date birthDate) {
        this.birthDate = birthDate;
    }

    public Date getBirthDate() {
        return birthDate;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getGender() {
        return gender;
    }

    public void setIdCard(String idCard) {
        this.idCard = idCard;
    }

    public String getIdCard() {
        return idCard;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPhone() {
        return phone;
    }

    public void setProvince(String province) {
        this.province = province;
    }

    public String getProvince() {
        return province;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getCity() {
        return city;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getDistrict() {
        return district;
    }

    public void setAddressDetail(String addressDetail) {
        this.addressDetail = addressDetail;
    }

    public String getAddressDetail() {
        return addressDetail;
    }

    public void setNativePlace(String nativePlace) {
        this.nativePlace = nativePlace;
    }

    public String getNativePlace() {
        return nativePlace;
    }

    public void setLivingStartDate(Date livingStartDate) {
        this.livingStartDate = livingStartDate;
    }

    public Date getLivingStartDate() {
        return livingStartDate;
    }

    public void setEthnicity(String ethnicity) {
        this.ethnicity = ethnicity;
    }

    public String getEthnicity() {
        return ethnicity;
    }

    public void setEducationLevel(String educationLevel) {
        this.educationLevel = educationLevel;
    }

    public String getEducationLevel() {
        return educationLevel;
    }

    public void setMaritalStatus(String maritalStatus) {
        this.maritalStatus = maritalStatus;
    }

    public String getMaritalStatus() {
        return maritalStatus;
    }

    public void setPreRetirementJob(String preRetirementJob) {
        this.preRetirementJob = preRetirementJob;
    }

    public String getPreRetirementJob() {
        return preRetirementJob;
    }

    public void setReligion(String religion) {
        this.religion = religion;
    }

    public String getReligion() {
        return religion;
    }

    public void setHukouType(String hukouType) {
        this.hukouType = hukouType;
    }

    public String getHukouType() {
        return hukouType;
    }

    public void setSocialSecurity(String socialSecurity) {
        this.socialSecurity = socialSecurity;
    }

    public String getSocialSecurity() {
        return socialSecurity;
    }

    public void setAnnualIncome(String annualIncome) {
        this.annualIncome = annualIncome;
    }

    public String getAnnualIncome() {
        return annualIncome;
    }

    public void setEmergencyContact(String emergencyContact) {
        this.emergencyContact = emergencyContact;
    }

    public String getEmergencyContact() {
        return emergencyContact;
    }

    public void setEmergencyPhone(String emergencyPhone) {
        this.emergencyPhone = emergencyPhone;
    }

    public String getEmergencyPhone() {
        return emergencyPhone;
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
                .append("realName", getRealName())
                .append("birthDate", getBirthDate())
                .append("gender", getGender())
                .append("idCard", getIdCard())
                .append("phone", getPhone())
                .append("province", getProvince())
                .append("city", getCity())
                .append("district", getDistrict())
                .append("addressDetail", getAddressDetail())
                .append("nativePlace", getNativePlace())
                .append("livingStartDate", getLivingStartDate())
                .append("ethnicity", getEthnicity())
                .append("educationLevel", getEducationLevel())
                .append("maritalStatus", getMaritalStatus())
                .append("preRetirementJob", getPreRetirementJob())
                .append("religion", getReligion())
                .append("hukouType", getHukouType())
                .append("socialSecurity", getSocialSecurity())
                .append("annualIncome", getAnnualIncome())
                .append("emergencyContact", getEmergencyContact())
                .append("emergencyPhone", getEmergencyPhone())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
