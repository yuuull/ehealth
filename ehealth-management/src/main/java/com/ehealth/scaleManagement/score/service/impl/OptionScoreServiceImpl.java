package com.ehealth.scaleManagement.score.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.scaleManagement.score.mapper.OptionScoreMapper;
import com.ehealth.scaleManagement.score.domain.OptionScore;
import com.ehealth.scaleManagement.score.service.IOptionScoreService;

/**
 * 得分管理Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class OptionScoreServiceImpl implements IOptionScoreService {
    @Autowired
    private OptionScoreMapper optionScoreMapper;

    /**
     * 查询得分管理
     *
     * @param id 得分管理主键
     * @return 得分管理
     */
    @Override
    public OptionScore selectOptionScoreById(Long id) {
        return optionScoreMapper.selectOptionScoreById(id);
    }

    /**
     * 查询得分管理列表
     *
     * @param optionScore 得分管理
     * @return 得分管理
     */
    @Override
    public List<OptionScore> selectOptionScoreList(OptionScore optionScore) {
        return optionScoreMapper.selectOptionScoreList(optionScore);
    }

    /**
     * 新增得分管理
     *
     * @param optionScore 得分管理
     * @return 结果
     */
    @Override
    public int insertOptionScore(OptionScore optionScore) {
        return optionScoreMapper.insertOptionScore(optionScore);
    }

    /**
     * 修改得分管理
     *
     * @param optionScore 得分管理
     * @return 结果
     */
    @Override
    public int updateOptionScore(OptionScore optionScore) {
        return optionScoreMapper.updateOptionScore(optionScore);
    }

    /**
     * 批量删除得分管理
     *
     * @param ids 需要删除的得分管理主键
     * @return 结果
     */
    @Override
    public int deleteOptionScoreByIds(Long[] ids) {
        return optionScoreMapper.deleteOptionScoreByIds(ids);
    }

    /**
     * 删除得分管理信息
     *
     * @param id 得分管理主键
     * @return 结果
     */
    @Override
    public int deleteOptionScoreById(Long id) {
        return optionScoreMapper.deleteOptionScoreById(id);
    }
}
