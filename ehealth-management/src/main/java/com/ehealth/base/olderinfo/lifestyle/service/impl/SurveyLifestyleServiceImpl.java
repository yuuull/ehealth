package com.ehealth.base.olderinfo.lifestyle.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.lifestyle.mapper.SurveyLifestyleMapper;
import com.ehealth.base.olderinfo.lifestyle.domain.SurveyLifestyle;
import com.ehealth.base.olderinfo.lifestyle.service.ISurveyLifestyleService;

/**
 * 生活习惯Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveyLifestyleServiceImpl implements ISurveyLifestyleService {
    @Autowired
    private SurveyLifestyleMapper surveyLifestyleMapper;

    /**
     * 查询生活习惯
     *
     * @param id 生活习惯主键
     * @return 生活习惯
     */
    @Override
    public SurveyLifestyle selectSurveyLifestyleById(Long id) {
        return surveyLifestyleMapper.selectSurveyLifestyleById(id);
    }

    /**
     * 查询生活习惯列表
     *
     * @param surveyLifestyle 生活习惯
     * @return 生活习惯
     */
    @Override
    public List<SurveyLifestyle> selectSurveyLifestyleList(SurveyLifestyle surveyLifestyle) {
        return surveyLifestyleMapper.selectSurveyLifestyleList(surveyLifestyle);
    }

    /**
     * 新增生活习惯
     *
     * @param surveyLifestyle 生活习惯
     * @return 结果
     */
    @Override
    public int insertSurveyLifestyle(SurveyLifestyle surveyLifestyle) {
        return surveyLifestyleMapper.insertSurveyLifestyle(surveyLifestyle);
    }

    /**
     * 修改生活习惯
     *
     * @param surveyLifestyle 生活习惯
     * @return 结果
     */
    @Override
    public int updateSurveyLifestyle(SurveyLifestyle surveyLifestyle) {
        return surveyLifestyleMapper.updateSurveyLifestyle(surveyLifestyle);
    }

    /**
     * 批量删除生活习惯
     *
     * @param ids 需要删除的生活习惯主键
     * @return 结果
     */
    @Override
    public int deleteSurveyLifestyleByIds(Long[] ids) {
        return surveyLifestyleMapper.deleteSurveyLifestyleByIds(ids);
    }

    /**
     * 删除生活习惯信息
     *
     * @param id 生活习惯主键
     * @return 结果
     */
    @Override
    public int deleteSurveyLifestyleById(Long id) {
        return surveyLifestyleMapper.deleteSurveyLifestyleById(id);
    }
}
