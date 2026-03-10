package com.ehealth.base.olderinfo.volunteer.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 志愿信息对象 t_volunteer
 *
 * @author zxy
 * @date 2025-12-03
 */
public class Volunteer extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * ID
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
     * 紧急联系人电话
     */
    @Excel(name = "紧急联系人电话")
    private String emergencyContactPhone;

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

    public void setEmergencyContactPhone(String emergencyContactPhone) {
        this.emergencyContactPhone = emergencyContactPhone;
    }

    public String getEmergencyContactPhone() {
        return emergencyContactPhone;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("gender", getGender())
                .append("idCard", getIdCard())
                .append("phone", getPhone())
                .append("emergencyContactPhone", getEmergencyContactPhone())
                .append("createTime", getCreateTime())
                .toString();
    }
}
