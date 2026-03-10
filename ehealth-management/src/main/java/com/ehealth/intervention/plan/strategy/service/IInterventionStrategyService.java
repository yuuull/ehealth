package com.ehealth.intervention.plan.strategy.service;

import java.util.List;

import com.ehealth.intervention.plan.strategy.domain.InterventionStrategy;

/**
 * 干预策略Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IInterventionStrategyService {
    /**
     * 查询干预策略
     *
     * @param id 干预策略主键
     * @return 干预策略
     */
    public InterventionStrategy selectInterventionStrategyById(Long id);

    /**
     * 查询干预策略列表
     *
     * @param interventionStrategy 干预策略
     * @return 干预策略集合
     */
    public List<InterventionStrategy> selectInterventionStrategyList(InterventionStrategy interventionStrategy);

    /**
     * 新增干预策略
     *
     * @param interventionStrategy 干预策略
     * @return 结果
     */
    public int insertInterventionStrategy(InterventionStrategy interventionStrategy);

    /**
     * 修改干预策略
     *
     * @param interventionStrategy 干预策略
     * @return 结果
     */
    public int updateInterventionStrategy(InterventionStrategy interventionStrategy);

    /**
     * 批量删除干预策略
     *
     * @param ids 需要删除的干预策略主键集合
     * @return 结果
     */
    public int deleteInterventionStrategyByIds(Long[] ids);

    /**
     * 删除干预策略信息
     *
     * @param id 干预策略主键
     * @return 结果
     */
    public int deleteInterventionStrategyById(Long id);
}
