package com.ehealth.intervention.plan.strategy.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.plan.strategy.mapper.InterventionStrategyMapper;
import com.ehealth.intervention.plan.strategy.domain.InterventionStrategy;
import com.ehealth.intervention.plan.strategy.service.IInterventionStrategyService;

/**
 * 干预策略Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class InterventionStrategyServiceImpl implements IInterventionStrategyService {
    @Autowired
    private InterventionStrategyMapper interventionStrategyMapper;

    /**
     * 查询干预策略
     *
     * @param id 干预策略主键
     * @return 干预策略
     */
    @Override
    public InterventionStrategy selectInterventionStrategyById(Long id) {
        return interventionStrategyMapper.selectInterventionStrategyById(id);
    }

    /**
     * 查询干预策略列表
     *
     * @param interventionStrategy 干预策略
     * @return 干预策略
     */
    @Override
    public List<InterventionStrategy> selectInterventionStrategyList(InterventionStrategy interventionStrategy) {
        return interventionStrategyMapper.selectInterventionStrategyList(interventionStrategy);
    }

    /**
     * 新增干预策略
     *
     * @param interventionStrategy 干预策略
     * @return 结果
     */
    @Override
    public int insertInterventionStrategy(InterventionStrategy interventionStrategy) {
        return interventionStrategyMapper.insertInterventionStrategy(interventionStrategy);
    }

    /**
     * 修改干预策略
     *
     * @param interventionStrategy 干预策略
     * @return 结果
     */
    @Override
    public int updateInterventionStrategy(InterventionStrategy interventionStrategy) {
        return interventionStrategyMapper.updateInterventionStrategy(interventionStrategy);
    }

    /**
     * 批量删除干预策略
     *
     * @param ids 需要删除的干预策略主键
     * @return 结果
     */
    @Override
    public int deleteInterventionStrategyByIds(Long[] ids) {
        return interventionStrategyMapper.deleteInterventionStrategyByIds(ids);
    }

    /**
     * 删除干预策略信息
     *
     * @param id 干预策略主键
     * @return 结果
     */
    @Override
    public int deleteInterventionStrategyById(Long id) {
        return interventionStrategyMapper.deleteInterventionStrategyById(id);
    }
}
