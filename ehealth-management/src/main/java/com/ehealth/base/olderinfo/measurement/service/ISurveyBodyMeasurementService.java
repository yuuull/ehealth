package com.ehealth.base.olderinfo.measurement.service;

import java.util.List;

import com.ehealth.base.olderinfo.measurement.domain.SurveyBodyMeasurement;

/**
 * 身体状态Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ISurveyBodyMeasurementService {
    /**
     * 查询身体状态
     *
     * @param id 身体状态主键
     * @return 身体状态
     */
    public SurveyBodyMeasurement selectSurveyBodyMeasurementById(Long id);

    /**
     * 查询身体状态列表
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 身体状态集合
     */
    public List<SurveyBodyMeasurement> selectSurveyBodyMeasurementList(SurveyBodyMeasurement surveyBodyMeasurement);

    /**
     * 新增身体状态
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 结果
     */
    public int insertSurveyBodyMeasurement(SurveyBodyMeasurement surveyBodyMeasurement);

    /**
     * 修改身体状态
     *
     * @param surveyBodyMeasurement 身体状态
     * @return 结果
     */
    public int updateSurveyBodyMeasurement(SurveyBodyMeasurement surveyBodyMeasurement);

    /**
     * 批量删除身体状态
     *
     * @param ids 需要删除的身体状态主键集合
     * @return 结果
     */
    public int deleteSurveyBodyMeasurementByIds(Long[] ids);

    /**
     * 删除身体状态信息
     *
     * @param id 身体状态主键
     * @return 结果
     */
    public int deleteSurveyBodyMeasurementById(Long id);
}
