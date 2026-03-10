package com.ehealth.base.olderinfo.surveyUser.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.surveyUser.domain.SurveyUser;

/**
 * 基本信息Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface SurveyUserMapper {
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
     * 删除基本信息
     *
     * @param id 基本信息主键
     * @return 结果
     */
    public int deleteSurveyUserById(Long id);

    /**
     * 批量删除基本信息
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSurveyUserByIds(Long[] ids);
}
