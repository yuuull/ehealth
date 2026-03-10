package com.ehealth.collect.answer.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.collect.answer.mapper.UserAnswerMapper;
import com.ehealth.collect.answer.domain.UserAnswer;
import com.ehealth.collect.answer.service.IUserAnswerService;

/**
 * 答题记录Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class UserAnswerServiceImpl implements IUserAnswerService {
    @Autowired
    private UserAnswerMapper userAnswerMapper;

    /**
     * 查询答题记录
     *
     * @param id 答题记录主键
     * @return 答题记录
     */
    @Override
    public UserAnswer selectUserAnswerById(Long id) {
        return userAnswerMapper.selectUserAnswerById(id);
    }

    /**
     * 查询答题记录列表
     *
     * @param userAnswer 答题记录
     * @return 答题记录
     */
    @Override
    public List<UserAnswer> selectUserAnswerList(UserAnswer userAnswer) {
        return userAnswerMapper.selectUserAnswerList(userAnswer);
    }

    /**
     * 新增答题记录
     *
     * @param userAnswer 答题记录
     * @return 结果
     */
    @Override
    public int insertUserAnswer(UserAnswer userAnswer) {
        return userAnswerMapper.insertUserAnswer(userAnswer);
    }

    /**
     * 修改答题记录
     *
     * @param userAnswer 答题记录
     * @return 结果
     */
    @Override
    public int updateUserAnswer(UserAnswer userAnswer) {
        return userAnswerMapper.updateUserAnswer(userAnswer);
    }

    /**
     * 批量删除答题记录
     *
     * @param ids 需要删除的答题记录主键
     * @return 结果
     */
    @Override
    public int deleteUserAnswerByIds(Long[] ids) {
        return userAnswerMapper.deleteUserAnswerByIds(ids);
    }

    /**
     * 删除答题记录信息
     *
     * @param id 答题记录主键
     * @return 结果
     */
    @Override
    public int deleteUserAnswerById(Long id) {
        return userAnswerMapper.deleteUserAnswerById(id);
    }
}
