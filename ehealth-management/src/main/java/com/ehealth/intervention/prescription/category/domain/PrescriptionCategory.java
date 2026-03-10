package com.ehealth.intervention.prescription.category.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 处方类别对象 t_prescription_category
 *
 * @author zxy
 * @date 2025-12-03
 */
public class PrescriptionCategory extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 处方类别ID
     */
    @Excel(name = "处方类别ID")
    private Long id;

    /**
     * 处方类别名称
     */
    @Excel(name = "处方类别名称")
    private String name;

    /**
     * 处方描述/说明
     */
    @Excel(name = "处方描述/说明")
    private String description;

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

    public void setDescription(String description) {
        this.description = description;
    }

    public String getDescription() {
        return description;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("name", getName())
                .append("description", getDescription())
                .append("createTime", getCreateTime())
                .toString();
    }
}
