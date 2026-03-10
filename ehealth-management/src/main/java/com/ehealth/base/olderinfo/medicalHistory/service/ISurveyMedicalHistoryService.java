package com.ehealth.base.olderinfo.medicalHistory.service;

import java.util.List;

import com.ehealth.base.olderinfo.medicalHistory.domain.SurveyMedicalHistory;

/**
 * 病史信息Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ISurveyMedicalHistoryService {
    /**
     * 查询病史信息
     *
     * @param id 病史信息主键
     * @return 病史信息
     */
    public SurveyMedicalHistory selectSurveyMedicalHistoryById(Long id);

    /**
     * 查询病史信息列表
     *
     * @param surveyMedicalHistory 病史信息
     * @return 病史信息集合
     */
    public List<SurveyMedicalHistory> selectSurveyMedicalHistoryList(SurveyMedicalHistory surveyMedicalHistory);

    /**
     * 新增病史信息
     *
     * @param surveyMedicalHistory 病史信息
     * @return 结果
     */
    public int insertSurveyMedicalHistory(SurveyMedicalHistory surveyMedicalHistory);

    /**
     * 修改病史信息
     *
     * @param surveyMedicalHistory 病史信息
     * @return 结果
     */
    public int updateSurveyMedicalHistory(SurveyMedicalHistory surveyMedicalHistory);

    /**
     * 批量删除病史信息
     *
     * @param ids 需要删除的病史信息主键集合
     * @return 结果
     */
    public int deleteSurveyMedicalHistoryByIds(Long[] ids);

    /**
     * 删除病史信息信息
     *
     * @param id 病史信息主键
     * @return 结果
     */
    public int deleteSurveyMedicalHistoryById(Long id);
}
