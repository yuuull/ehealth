package com.ehealth.base.olderinfo.medicalHistory.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.medicalHistory.mapper.SurveyMedicalHistoryMapper;
import com.ehealth.base.olderinfo.medicalHistory.domain.SurveyMedicalHistory;
import com.ehealth.base.olderinfo.medicalHistory.service.ISurveyMedicalHistoryService;

/**
 * 病史信息Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveyMedicalHistoryServiceImpl implements ISurveyMedicalHistoryService {
    @Autowired
    private SurveyMedicalHistoryMapper surveyMedicalHistoryMapper;

    /**
     * 查询病史信息
     *
     * @param id 病史信息主键
     * @return 病史信息
     */
    @Override
    public SurveyMedicalHistory selectSurveyMedicalHistoryById(Long id) {
        return surveyMedicalHistoryMapper.selectSurveyMedicalHistoryById(id);
    }

    /**
     * 查询病史信息列表
     *
     * @param surveyMedicalHistory 病史信息
     * @return 病史信息
     */
    @Override
    public List<SurveyMedicalHistory> selectSurveyMedicalHistoryList(SurveyMedicalHistory surveyMedicalHistory) {
        return surveyMedicalHistoryMapper.selectSurveyMedicalHistoryList(surveyMedicalHistory);
    }

    /**
     * 新增病史信息
     *
     * @param surveyMedicalHistory 病史信息
     * @return 结果
     */
    @Override
    public int insertSurveyMedicalHistory(SurveyMedicalHistory surveyMedicalHistory) {
        return surveyMedicalHistoryMapper.insertSurveyMedicalHistory(surveyMedicalHistory);
    }

    /**
     * 修改病史信息
     *
     * @param surveyMedicalHistory 病史信息
     * @return 结果
     */
    @Override
    public int updateSurveyMedicalHistory(SurveyMedicalHistory surveyMedicalHistory) {
        return surveyMedicalHistoryMapper.updateSurveyMedicalHistory(surveyMedicalHistory);
    }

    /**
     * 批量删除病史信息
     *
     * @param ids 需要删除的病史信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveyMedicalHistoryByIds(Long[] ids) {
        return surveyMedicalHistoryMapper.deleteSurveyMedicalHistoryByIds(ids);
    }

    /**
     * 删除病史信息信息
     *
     * @param id 病史信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveyMedicalHistoryById(Long id) {
        return surveyMedicalHistoryMapper.deleteSurveyMedicalHistoryById(id);
    }
}
