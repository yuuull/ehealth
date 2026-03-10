package com.ehealth.base.olderinfo.healthRelated.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.healthRelated.mapper.SurveyHealthRelatedMapper;
import com.ehealth.base.olderinfo.healthRelated.domain.SurveyHealthRelated;
import com.ehealth.base.olderinfo.healthRelated.service.ISurveyHealthRelatedService;

/**
 * 健康相关Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveyHealthRelatedServiceImpl implements ISurveyHealthRelatedService {
    @Autowired
    private SurveyHealthRelatedMapper surveyHealthRelatedMapper;

    /**
     * 查询健康相关
     *
     * @param id 健康相关主键
     * @return 健康相关
     */
    @Override
    public SurveyHealthRelated selectSurveyHealthRelatedById(Long id) {
        return surveyHealthRelatedMapper.selectSurveyHealthRelatedById(id);
    }

    /**
     * 查询健康相关列表
     *
     * @param surveyHealthRelated 健康相关
     * @return 健康相关
     */
    @Override
    public List<SurveyHealthRelated> selectSurveyHealthRelatedList(SurveyHealthRelated surveyHealthRelated) {
        return surveyHealthRelatedMapper.selectSurveyHealthRelatedList(surveyHealthRelated);
    }

    /**
     * 新增健康相关
     *
     * @param surveyHealthRelated 健康相关
     * @return 结果
     */
    @Override
    public int insertSurveyHealthRelated(SurveyHealthRelated surveyHealthRelated) {
        return surveyHealthRelatedMapper.insertSurveyHealthRelated(surveyHealthRelated);
    }

    /**
     * 修改健康相关
     *
     * @param surveyHealthRelated 健康相关
     * @return 结果
     */
    @Override
    public int updateSurveyHealthRelated(SurveyHealthRelated surveyHealthRelated) {
        return surveyHealthRelatedMapper.updateSurveyHealthRelated(surveyHealthRelated);
    }

    /**
     * 批量删除健康相关
     *
     * @param ids 需要删除的健康相关主键
     * @return 结果
     */
    @Override
    public int deleteSurveyHealthRelatedByIds(Long[] ids) {
        return surveyHealthRelatedMapper.deleteSurveyHealthRelatedByIds(ids);
    }

    /**
     * 删除健康相关信息
     *
     * @param id 健康相关主键
     * @return 结果
     */
    @Override
    public int deleteSurveyHealthRelatedById(Long id) {
        return surveyHealthRelatedMapper.deleteSurveyHealthRelatedById(id);
    }
}
