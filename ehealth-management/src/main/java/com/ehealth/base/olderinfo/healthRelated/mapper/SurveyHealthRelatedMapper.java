package com.ehealth.base.olderinfo.healthRelated.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.healthRelated.domain.SurveyHealthRelated;

/**
 * 健康相关Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface SurveyHealthRelatedMapper {
    /**
     * 查询健康相关
     *
     * @param id 健康相关主键
     * @return 健康相关
     */
    public SurveyHealthRelated selectSurveyHealthRelatedById(Long id);

    /**
     * 查询健康相关列表
     *
     * @param surveyHealthRelated 健康相关
     * @return 健康相关集合
     */
    public List<SurveyHealthRelated> selectSurveyHealthRelatedList(SurveyHealthRelated surveyHealthRelated);

    /**
     * 新增健康相关
     *
     * @param surveyHealthRelated 健康相关
     * @return 结果
     */
    public int insertSurveyHealthRelated(SurveyHealthRelated surveyHealthRelated);

    /**
     * 修改健康相关
     *
     * @param surveyHealthRelated 健康相关
     * @return 结果
     */
    public int updateSurveyHealthRelated(SurveyHealthRelated surveyHealthRelated);

    /**
     * 删除健康相关
     *
     * @param id 健康相关主键
     * @return 结果
     */
    public int deleteSurveyHealthRelatedById(Long id);

    /**
     * 批量删除健康相关
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSurveyHealthRelatedByIds(Long[] ids);
}
