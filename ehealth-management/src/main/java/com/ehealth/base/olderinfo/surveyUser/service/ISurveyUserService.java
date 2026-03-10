package com.ehealth.base.olderinfo.surveyUser.service;

import java.util.List;

import com.ehealth.base.olderinfo.surveyUser.domain.SurveyUser;

/**
 * 基本信息Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ISurveyUserService {
    /**
     * 查询基本信息
     *
     * @param id 基本信息主键
     * @return 基本信息
     */
    public SurveyUser selectSurveyUserById(Long id);

    /**
     * 查询基本信息列表
     *
     * @param surveyUser 基本信息
     * @return 基本信息集合
     */
    public List<SurveyUser> selectSurveyUserList(SurveyUser surveyUser);

    /**
     * 新增基本信息
     *
     * @param surveyUser 基本信息
     * @return 结果
     */
    public int insertSurveyUser(SurveyUser surveyUser);

    /**
     * 修改基本信息
     *
     * @param surveyUser 基本信息
     * @return 结果
     */
    public int updateSurveyUser(SurveyUser surveyUser);

    /**
     * 批量删除基本信息
     *
     * @param ids 需要删除的基本信息主键集合
     * @return 结果
     */
    public int deleteSurveyUserByIds(Long[] ids);

    /**
     * 删除基本信息信息
     *
     * @param id 基本信息主键
     * @return 结果
     */
    public int deleteSurveyUserById(Long id);
}
