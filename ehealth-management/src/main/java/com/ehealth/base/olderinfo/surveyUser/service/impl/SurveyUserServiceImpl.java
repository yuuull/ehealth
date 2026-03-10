package com.ehealth.base.olderinfo.surveyUser.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.surveyUser.mapper.SurveyUserMapper;
import com.ehealth.base.olderinfo.surveyUser.domain.SurveyUser;
import com.ehealth.base.olderinfo.surveyUser.service.ISurveyUserService;

/**
 * 基本信息Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveyUserServiceImpl implements ISurveyUserService {
    @Autowired
    private SurveyUserMapper surveyUserMapper;

    /**
     * 查询基本信息
     *
     * @param id 基本信息主键
     * @return 基本信息
     */
    @Override
    public SurveyUser selectSurveyUserById(Long id) {
        return surveyUserMapper.selectSurveyUserById(id);
    }

    /**
     * 查询基本信息列表
     *
     * @param surveyUser 基本信息
     * @return 基本信息
     */
    @Override
    public List<SurveyUser> selectSurveyUserList(SurveyUser surveyUser) {
        return surveyUserMapper.selectSurveyUserList(surveyUser);
    }

    /**
     * 新增基本信息
     *
     * @param surveyUser 基本信息
     * @return 结果
     */
    @Override
    public int insertSurveyUser(SurveyUser surveyUser) {
        return surveyUserMapper.insertSurveyUser(surveyUser);
    }

    /**
     * 修改基本信息
     *
     * @param surveyUser 基本信息
     * @return 结果
     */
    @Override
    public int updateSurveyUser(SurveyUser surveyUser) {
        return surveyUserMapper.updateSurveyUser(surveyUser);
    }

    /**
     * 批量删除基本信息
     *
     * @param ids 需要删除的基本信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveyUserByIds(Long[] ids) {
        return surveyUserMapper.deleteSurveyUserByIds(ids);
    }

    /**
     * 删除基本信息信息
     *
     * @param id 基本信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveyUserById(Long id) {
        return surveyUserMapper.deleteSurveyUserById(id);
    }
}
