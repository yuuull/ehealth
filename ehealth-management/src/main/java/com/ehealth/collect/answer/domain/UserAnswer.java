package com.ehealth.collect.answer.domain;

import java.math.BigDecimal;
import java.util.Date;

import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ehealth.common.annotation.Excel;
import com.ehealth.common.core.domain.BaseEntity;

/**
 * 答题记录对象 t_user_answer
 *
 * @author zxy
 * @date 2025-12-03
 */
public class UserAnswer extends BaseEntity {
    private static final long serialVersionUID = 1L;

    /**
     * 答题记录主键（BIGINT）
     */
    @Excel(name = "答题记录主键", readConverterExp = "B=IGINT")
    private Long id;

    /**
     * 被调查用户ID（来自t_survey_user）
     */
    @Excel(name = "被调查用户ID", readConverterExp = "来=自t_survey_user")
    private Long surveyUserId;

    /**
     * 所属问卷ID（NULL=属于量表）
     */
    @Excel(name = "所属问卷ID", readConverterExp = "N=ULL=属于量表")
    private Long questionnaireId;

    /**
     * 所属量表ID（NULL=属于问卷）
     */
    @Excel(name = "所属量表ID", readConverterExp = "N=ULL=属于问卷")
    private Long scaleId;

    /**
     * 所属题目ID
     */
    @Excel(name = "所属题目ID")
    private Long questionId;

    /**
     * 一次填写会话ID
     */
    @Excel(name = "一次填写会话ID")
    private String sessionId;

    /**
     * 用户答案（单选=文本；多选=JSON数组；填空=值）
     */
    @Excel(name = "用户答案", readConverterExp = "单=选=文本；多选=JSON数组；填空=值")
    private String answerJson;

    /**
     * 该题原始得分（生成列）
     */
    @Excel(name = "该题原始得分", readConverterExp = "生=成列")
    private BigDecimal rawScore;

    /**
     * 答题时间
     */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "答题时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date createdAt;

    public void setId(Long id) {
        this.id = id;
    }

    public Long getId() {
        return id;
    }

    public void setSurveyUserId(Long surveyUserId) {
        this.surveyUserId = surveyUserId;
    }

    public Long getSurveyUserId() {
        return surveyUserId;
    }

    public void setQuestionnaireId(Long questionnaireId) {
        this.questionnaireId = questionnaireId;
    }

    public Long getQuestionnaireId() {
        return questionnaireId;
    }

    public void setScaleId(Long scaleId) {
        this.scaleId = scaleId;
    }

    public Long getScaleId() {
        return scaleId;
    }

    public void setQuestionId(Long questionId) {
        this.questionId = questionId;
    }

    public Long getQuestionId() {
        return questionId;
    }

    public void setSessionId(String sessionId) {
        this.sessionId = sessionId;
    }

    public String getSessionId() {
        return sessionId;
    }

    public void setAnswerJson(String answerJson) {
        this.answerJson = answerJson;
    }

    public String getAnswerJson() {
        return answerJson;
    }

    public void setRawScore(BigDecimal rawScore) {
        this.rawScore = rawScore;
    }

    public BigDecimal getRawScore() {
        return rawScore;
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
                .append("surveyUserId", getSurveyUserId())
                .append("questionnaireId", getQuestionnaireId())
                .append("scaleId", getScaleId())
                .append("questionId", getQuestionId())
                .append("sessionId", getSessionId())
                .append("answerJson", getAnswerJson())
                .append("rawScore", getRawScore())
                .append("createdAt", getCreatedAt())
                .toString();
    }
}
