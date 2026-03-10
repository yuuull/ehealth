package com.ehealth.base.olderinfo.lifestyle.service;

import java.util.List;

import com.ehealth.base.olderinfo.lifestyle.domain.SurveyLifestyle;

/**
 * 生活习惯Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ISurveyLifestyleService {
    /**
     * 查询生活习惯
     *
     * @param id 生活习惯主键
     * @return 生活习惯
     */
    public SurveyLifestyle selectSurveyLifestyleById(Long id);

    /**
     * 查询生活习惯列表
     *
     * @param surveyLifestyle 生活习惯
     * @return 生活习惯集合
     */
    public List<SurveyLifestyle> selectSurveyLifestyleList(SurveyLifestyle surveyLifestyle);

    /**
     * 新增生活习惯
     *
     * @param surveyLifestyle 生活习惯
     * @return 结果
     */
    public int insertSurveyLifestyle(SurveyLifestyle surveyLifestyle);

    /**
     * 修改生活习惯
     *
     * @param surveyLifestyle 生活习惯
     * @return 结果
     */
    public int updateSurveyLifestyle(SurveyLifestyle surveyLifestyle);

    /**
     * 批量删除生活习惯
     *
     * @param ids 需要删除的生活习惯主键集合
     * @return 结果
     */
    public int deleteSurveyLifestyleByIds(Long[] ids);

    /**
     * 删除生活习惯信息
     *
     * @param id 生活习惯主键
     * @return 结果
     */
    public int deleteSurveyLifestyleById(Long id);
}
