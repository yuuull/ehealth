package com.ehealth.questionnaire.questionnaire.service;

import java.util.List;

import com.ehealth.questionnaire.questionnaire.domain.Questionnaire;

/**
 * 问头管理Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IQuestionnaireService {
    /**
     * 查询问头管理
     *
     * @param id 问头管理主键
     * @return 问头管理
     */
    public Questionnaire selectQuestionnaireById(Long id);

    /**
     * 查询问头管理列表
     *
     * @param questionnaire 问头管理
     * @return 问头管理集合
     */
    public List<Questionnaire> selectQuestionnaireList(Questionnaire questionnaire);

    /**
     * 新增问头管理
     *
     * @param questionnaire 问头管理
     * @return 结果
     */
    public int insertQuestionnaire(Questionnaire questionnaire);

    /**
     * 修改问头管理
     *
     * @param questionnaire 问头管理
     * @return 结果
     */
    public int updateQuestionnaire(Questionnaire questionnaire);

    /**
     * 批量删除问头管理
     *
     * @param ids 需要删除的问头管理主键集合
     * @return 结果
     */
    public int deleteQuestionnaireByIds(Long[] ids);

    /**
     * 删除问头管理信息
     *
     * @param id 问头管理主键
     * @return 结果
     */
    public int deleteQuestionnaireById(Long id);
}
