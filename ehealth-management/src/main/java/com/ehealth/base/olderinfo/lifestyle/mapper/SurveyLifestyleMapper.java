package com.ehealth.base.olderinfo.lifestyle.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.lifestyle.domain.SurveyLifestyle;

/**
 * 生活习惯Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface SurveyLifestyleMapper {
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
     * 删除生活习惯
     *
     * @param id 生活习惯主键
     * @return 结果
     */
    public int deleteSurveyLifestyleById(Long id);

    /**
     * 批量删除生活习惯
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSurveyLifestyleByIds(Long[] ids);
}
