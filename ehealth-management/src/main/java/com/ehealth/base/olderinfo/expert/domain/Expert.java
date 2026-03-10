package com.ehealth.base.olderinfo.expert.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 专家信息对象 t_expert
 *
 * @author zxy
 * @date 2025-12-03
 */
public class Expert extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * $column.columnComment
     */
    private Long id;

    /**
     * 姓名
     */
    @Excel(name = "姓名")
    private String name;

    /**
     * 性别（M男 F女 O其他）
     */
    @Excel(name = "性别", readConverterExp = "M=男,F=女,O=其他")
    private String gender;

    /**
     * 身份证号
     */
    @Excel(name = "身份证号")
    private String idCard;

    /**
     * 手机号
     */
    @Excel(name = "手机号")
    private String phone;

    /**
     * 职称/职务
     */
    @Excel(name = "职称/职务")
    private String title;

    /**
     * 所属机构
     */
    @Excel(name = "所属机构")
    private String organization;

    /**
     * 专业领域
     */
    @Excel(name = "专业领域")
    private String specialty;

    /**
     * 从业年限（年）
     */
    @Excel(name = "从业年限", readConverterExp = "年=")
    private String workYears;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getName() {
        return name;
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

    public void setTitle(String title) {
        this.title = title;
    }

    public String getTitle() {
        return title;
    }

    public void setOrganization(String organization) {
        this.organization = organization;
    }

    public String getOrganization() {
        return organization;
    }

    public void setSpecialty(String specialty) {
        this.specialty = specialty;
    }

    public String getSpecialty() {
        return specialty;
    }

    public void setWorkYears(String workYears) {
        this.workYears = workYears;
    }

    public String getWorkYears() {
        return workYears;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("gender", getGender())
                .append("idCard", getIdCard())
                .append("phone", getPhone())
                .append("title", getTitle())
                .append("organization", getOrganization())
                .append("specialty", getSpecialty())
                .append("workYears", getWorkYears())
                .append("createTime", getCreateTime())
                .toString();
    }
}
