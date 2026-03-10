package com.ehealth.intervention.plan.mode.service;

import java.util.List;

import com.ehealth.intervention.plan.mode.domain.InterventionMode;

/**
 * 干预模式Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IInterventionModeService {
    /**
     * 查询干预模式
     *
     * @param id 干预模式主键
     * @return 干预模式
     */
    public InterventionMode selectInterventionModeById(Long id);

    /**
     * 查询干预模式列表
     *
     * @param interventionMode 干预模式
     * @return 干预模式集合
     */
    public List<InterventionMode> selectInterventionModeList(InterventionMode interventionMode);

    /**
     * 新增干预模式
     *
     * @param interventionMode 干预模式
     * @return 结果
     */
    public int insertInterventionMode(InterventionMode interventionMode);

    /**
     * 修改干预模式
     *
     * @param interventionMode 干预模式
     * @return 结果
     */
    public int updateInterventionMode(InterventionMode interventionMode);

    /**
     * 批量删除干预模式
     *
     * @param ids 需要删除的干预模式主键集合
     * @return 结果
     */
    public int deleteInterventionModeByIds(Long[] ids);

    /**
     * 删除干预模式信息
     *
     * @param id 干预模式主键
     * @return 结果
     */
    public int deleteInterventionModeById(Long id);
}
