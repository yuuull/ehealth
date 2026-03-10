package com.ehealth.scaleManagement.score.service;

import java.util.List;

import com.ehealth.scaleManagement.score.domain.OptionScore;

/**
 * 得分管理Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IOptionScoreService {
    /**
     * 查询得分管理
     *
     * @param id 得分管理主键
     * @return 得分管理
     */
    public OptionScore selectOptionScoreById(Long id);

    /**
     * 查询得分管理列表
     *
     * @param optionScore 得分管理
     * @return 得分管理集合
     */
    public List<OptionScore> selectOptionScoreList(OptionScore optionScore);

    /**
     * 新增得分管理
     *
     * @param optionScore 得分管理
     * @return 结果
     */
    public int insertOptionScore(OptionScore optionScore);

    /**
     * 修改得分管理
     *
     * @param optionScore 得分管理
     * @return 结果
     */
    public int updateOptionScore(OptionScore optionScore);

    /**
     * 批量删除得分管理
     *
     * @param ids 需要删除的得分管理主键集合
     * @return 结果
     */
    public int deleteOptionScoreByIds(Long[] ids);

    /**
     * 删除得分管理信息
     *
     * @param id 得分管理主键
     * @return 结果
     */
    public int deleteOptionScoreById(Long id);
}
