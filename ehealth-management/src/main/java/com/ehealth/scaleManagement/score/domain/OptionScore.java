package com.ehealth.scaleManagement.score.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 得分管理对象 t_option_score
 *
 * @author zxy
 * @date 2025-12-03
 */
public class OptionScore extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 映射记录ID
     */
    private Long id;

    /**
     * 所属题目ID
     */
    @Excel(name = "所属题目ID")
    private Long questionId;

    /**
     * 选项文本（或填空值）
     */
    @Excel(name = "选项文本", readConverterExp = "或=填空值")
    private String optKey;

    /**
     * 选项得分（可为空）
     */
    @Excel(name = "选项得分", readConverterExp = "可=为空")
    private Long score;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setQuestionId(Long questionId) {
        this.questionId = questionId;
    }

    public Long getQuestionId() {
        return questionId;
    }

    public void setOptKey(String optKey) {
        this.optKey = optKey;
    }

    public String getOptKey() {
        return optKey;
    }

    public void setScore(Long score) {
        this.score = score;
    }

    public Long getScore() {
        return score;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this, ToStringStyle.MULTI_LINE_STYLE)
                .append("id", getId())
                .append("questionId", getQuestionId())
                .append("optKey", getOptKey())
                .append("score", getScore())
                .toString();
    }
}
