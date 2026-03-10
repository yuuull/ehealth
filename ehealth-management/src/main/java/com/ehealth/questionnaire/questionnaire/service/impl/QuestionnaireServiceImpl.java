package com.ehealth.questionnaire.questionnaire.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.questionnaire.questionnaire.mapper.QuestionnaireMapper;
import com.ehealth.questionnaire.questionnaire.domain.Questionnaire;
import com.ehealth.questionnaire.questionnaire.service.IQuestionnaireService;

/**
 * 问头管理Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class QuestionnaireServiceImpl implements IQuestionnaireService {
    @Autowired
    private QuestionnaireMapper questionnaireMapper;

    /**
     * 查询问头管理
     *
     * @param id 问头管理主键
     * @return 问头管理
     */
    @Override
    public Questionnaire selectQuestionnaireById(Long id) {
        return questionnaireMapper.selectQuestionnaireById(id);
    }

    /**
     * 查询问头管理列表
     *
     * @param questionnaire 问头管理
     * @return 问头管理
     */
    @Override
    public List<Questionnaire> selectQuestionnaireList(Questionnaire questionnaire) {
        return questionnaireMapper.selectQuestionnaireList(questionnaire);
    }

    /**
     * 新增问头管理
     *
     * @param questionnaire 问头管理
     * @return 结果
     */
    @Override
    public int insertQuestionnaire(Questionnaire questionnaire) {
        return questionnaireMapper.insertQuestionnaire(questionnaire);
    }

    /**
     * 修改问头管理
     *
     * @param questionnaire 问头管理
     * @return 结果
     */
    @Override
    public int updateQuestionnaire(Questionnaire questionnaire) {
        return questionnaireMapper.updateQuestionnaire(questionnaire);
    }

    /**
     * 批量删除问头管理
     *
     * @param ids 需要删除的问头管理主键
     * @return 结果
     */
    @Override
    public int deleteQuestionnaireByIds(Long[] ids) {
        return questionnaireMapper.deleteQuestionnaireByIds(ids);
    }

    /**
     * 删除问头管理信息
     *
     * @param id 问头管理主键
     * @return 结果
     */
    @Override
    public int deleteQuestionnaireById(Long id) {
        return questionnaireMapper.deleteQuestionnaireById(id);
    }
}
