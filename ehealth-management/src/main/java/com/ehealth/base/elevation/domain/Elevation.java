package com.ehealth.base.elevation.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 四省海拔对象 t_elevation
 *
 * @author mqy
 * @date 2025-12-03
 */
public class Elevation extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * $column.columnComment
     */
    private Long id;

    /**
     * 省份
     */
    @Excel(name = "省份")
    private String province;

    /**
     * 市/自治州
     */
    @Excel(name = "市/自治州")
    private String city;

    /**
     * 市海拔高度
     */
    @Excel(name = "市海拔高度")
    private Long cityElevation;

    /**
     * 区县
     */
    @Excel(name = "区县")
    private String district;

    /**
     * 区县海拔高度
     */
    @Excel(name = "区县海拔高度")
    private Long districtElevation;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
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

    public void setCityElevation(Long cityElevation) {
        this.cityElevation = cityElevation;
    }

    public Long getCityElevation() {
        return cityElevation;
    }

    public void setDistrict(String district) {
        this.district = district;
    }

    public String getDistrict() {
        return district;
    }

    public void setDistrictElevation(Long districtElevation) {
        this.districtElevation = districtElevation;
    }

    public Long getDistrictElevation() {
        return districtElevation;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("province", getProvince())
                .append("city", getCity())
                .append("cityElevation", getCityElevation())
                .append("district", getDistrict())
                .append("districtElevation", getDistrictElevation())
                .toString();
    }
}
