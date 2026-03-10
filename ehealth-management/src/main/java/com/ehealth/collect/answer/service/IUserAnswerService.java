package com.ehealth.collect.answer.service;

import java.util.List;

import com.ehealth.collect.answer.domain.UserAnswer;

/**
 * 答题记录Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IUserAnswerService {
    /**
     * 查询答题记录
     *
     * @param id 答题记录主键
     * @return 答题记录
     */
    public UserAnswer selectUserAnswerById(Long id);

    /**
     * 查询答题记录列表
     *
     * @param userAnswer 答题记录
     * @return 答题记录集合
     */
    public List<UserAnswer> selectUserAnswerList(UserAnswer userAnswer);

    /**
     * 新增答题记录
     *
     * @param userAnswer 答题记录
     * @return 结果
     */
    public int insertUserAnswer(UserAnswer userAnswer);

    /**
     * 修改答题记录
     *
     * @param userAnswer 答题记录
     * @return 结果
     */
    public int updateUserAnswer(UserAnswer userAnswer);

    /**
     * 批量删除答题记录
     *
     * @param ids 需要删除的答题记录主键集合
     * @return 结果
     */
    public int deleteUserAnswerByIds(Long[] ids);

    /**
     * 删除答题记录信息
     *
     * @param id 答题记录主键
     * @return 结果
     */
    public int deleteUserAnswerById(Long id);
}
