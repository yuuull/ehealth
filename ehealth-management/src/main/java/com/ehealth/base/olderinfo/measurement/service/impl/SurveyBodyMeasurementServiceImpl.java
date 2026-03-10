package com.ehealth.base.olderinfo.measurement.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.measurement.mapper.SurveyBodyMeasurementMapper;
import com.ehealth.base.olderinfo.measurement.domain.SurveyBodyMeasurement;
import com.ehealth.base.olderinfo.measurement.service.ISurveyBodyMeasurementService;

/**
 * 身体状态Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveyBodyMeasurementServiceImpl implements ISurveyBodyMeasurementService {
    @Autowired
    private SurveyBodyMeasurementMapper surveyBodyMeasurementMapper;

    /**
     * 查询身体状态
     *
     * @param id 身体状态主键
     * @return 身体状态
     */
    @Override
    public SurveyBodyMeasurement selectSurveyBodyMeasurementById(Long id) {
        return surveyBodyMeasurementMapper.selectSurveyBodyMeasurementById(id);
    }

    /**
     * 查询身体状态列表
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 身体状态
     */
    @Override
    public List<SurveyBodyMeasurement> selectSurveyBodyMeasurementList(SurveyBodyMeasurement surveyBodyMeasurement) {
        return surveyBodyMeasurementMapper.selectSurveyBodyMeasurementList(surveyBodyMeasurement);
    }

    /**
     * 新增身体状态
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 结果
     */
    @Override
    public int insertSurveyBodyMeasurement(SurveyBodyMeasurement surveyBodyMeasurement) {
        return surveyBodyMeasurementMapper.insertSurveyBodyMeasurement(surveyBodyMeasurement);
    }

    /**
     * 修改身体状态
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 结果
     */
    @Override
    public int updateSurveyBodyMeasurement(SurveyBodyMeasurement surveyBodyMeasurement) {
        return surveyBodyMeasurementMapper.updateSurveyBodyMeasurement(surveyBodyMeasurement);
    }

    /**
     * 批量删除身体状态
     *
     * @param ids 需要删除的身体状态主键
     * @return 结果
     */
    @Override
    public int deleteSurveyBodyMeasurementByIds(Long[] ids) {
        return surveyBodyMeasurementMapper.deleteSurveyBodyMeasurementByIds(ids);
    }

    /**
     * 删除身体状态信息
     *
     * @param id 身体状态主键
     * @return 结果
     */
    @Override
    public int deleteSurveyBodyMeasurementById(Long id) {
        return surveyBodyMeasurementMapper.deleteSurveyBodyMeasurementById(id);
    }
}
