package com.ehealth.intervention.prescription.item.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 处方内容对象 t_prescription_item
 *
 * @author zxy
 * @date 2025-12-03
 */
public class PrescriptionItem extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 内容ID
     */
    @Excel(name = "内容ID")
    private Long id;

    /**
     * 所属处方类别ID
     */
    @Excel(name = "所属处方类别ID")
    private Long categoryId;

    /**
     * 运动类型
     */
    @Excel(name = "运动类型")
    private String exerciseType;

    /**
     * 内容项标识（如“运动频率”）
     */
    @Excel(name = "内容项标识", readConverterExp = "如=“运动频率”")
    private String contentKey;

    /**
     * 负荷安排
     */
    @Excel(name = "负荷安排")
    private String loadArrangement;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setCategoryId(Long categoryId) {
        this.categoryId = categoryId;
    }

    public Long getCategoryId() {
        return categoryId;
    }

    public void setExerciseType(String exerciseType) {
        this.exerciseType = exerciseType;
    }

    public String getExerciseType() {
        return exerciseType;
    }

    public void setContentKey(String contentKey) {
        this.contentKey = contentKey;
    }

    public String getContentKey() {
        return contentKey;
    }

    public void setLoadArrangement(String loadArrangement) {
        this.loadArrangement = loadArrangement;
    }

    public String getLoadArrangement() {
        return loadArrangement;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("categoryId", getCategoryId())
                .append("exerciseType", getExerciseType())
                .append("contentKey", getContentKey())
                .append("loadArrangement", getLoadArrangement())
                .append("createTime", getCreateTime())
                .toString();
    }
}
