package com.ehealth.base.division.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 行政区划对象 t_admin_division
 *
 * @author mqy
 * @date 2025-12-03
 */
public class AdminDivision extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 主键ID
     */
    private Long id;

    /**
     * 行政区划代码（身份证前6位）
     */
    @Excel(name = "行政区划代码", readConverterExp = "身=份证前6位")
    private String divisionCode;

    /**
     * 省级代码
     */
    @Excel(name = "省级代码")
    private String provinceCode;

    /**
     * 地级市代码
     */
    @Excel(name = "地级市代码")
    private String cityCode;

    /**
     * 区县级代码
     */
    @Excel(name = "区县级代码")
    private String districtCode;

    /**
     * 省份名称
     */
    @Excel(name = "省份名称")
    private String provinceName;

    /**
     * 地级市名称
     */
    @Excel(name = "地级市名称")
    private String cityName;

    /**
     * 区县名称
     */
    @Excel(name = "区县名称")
    private String districtName;

    /**
     * 完整名称
     */
    @Excel(name = "完整名称")
    private String fullName;

    /**
     * 行政级别：1-省级，2-地级，3-县级
     */
    @Excel(name = "行政级别：1-省级，2-地级，3-县级")
    private Long adminLevel;

    /**
     * 是否直辖市辖区
     */
    @Excel(name = "是否直辖市辖区")
    private Integer isDirectCity;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setDivisionCode(String divisionCode) {
        this.divisionCode = divisionCode;
    }

    public String getDivisionCode() {
        return divisionCode;
    }

    public void setProvinceCode(String provinceCode) {
        this.provinceCode = provinceCode;
    }

    public String getProvinceCode() {
        return provinceCode;
    }

    public void setCityCode(String cityCode) {
        this.cityCode = cityCode;
    }

    public String getCityCode() {
        return cityCode;
    }

    public void setDistrictCode(String districtCode) {
        this.districtCode = districtCode;
    }

    public String getDistrictCode() {
        return districtCode;
    }

    public void setProvinceName(String provinceName) {
        this.provinceName = provinceName;
    }

    public String getProvinceName() {
        return provinceName;
    }

    public void setCityName(String cityName) {
        this.cityName = cityName;
    }

    public String getCityName() {
        return cityName;
    }

    public void setDistrictName(String districtName) {
        this.districtName = districtName;
    }

    public String getDistrictName() {
        return districtName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getFullName() {
        return fullName;
    }

    public void setAdminLevel(Long adminLevel) {
        this.adminLevel = adminLevel;
    }

    public Long getAdminLevel() {
        return adminLevel;
    }

    public void setIsDirectCity(Integer isDirectCity) {
        this.isDirectCity = isDirectCity;
    }

    public Integer getIsDirectCity() {
        return isDirectCity;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("divisionCode", getDivisionCode())
                .append("provinceCode", getProvinceCode())
                .append("cityCode", getCityCode())
                .append("districtCode", getDistrictCode())
                .append("provinceName", getProvinceName())
                .append("cityName", getCityName())
                .append("districtName", getDistrictName())
                .append("fullName", getFullName())
                .append("adminLevel", getAdminLevel())
                .append("isDirectCity", getIsDirectCity())
                .append("createTime", getCreateTime())
                .append("updateTime", getUpdateTime())
                .toString();
    }
}
