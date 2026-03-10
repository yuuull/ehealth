package com.ehealth.intervention.plan.strategy.mapper;

import java.util.List;

import com.ehealth.intervention.plan.strategy.domain.InterventionStrategy;

/**
 * 干预策略Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface InterventionStrategyMapper {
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
     * 删除干预策略
     *
     * @param id 干预策略主键
     * @return 结果
     */
    public int deleteInterventionStrategyById(Long id);

    /**
     * 批量删除干预策略
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteInterventionStrategyByIds(Long[] ids);
}
