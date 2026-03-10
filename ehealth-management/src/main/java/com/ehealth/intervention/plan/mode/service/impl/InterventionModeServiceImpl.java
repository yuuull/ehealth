package com.ehealth.intervention.plan.mode.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.plan.mode.mapper.InterventionModeMapper;
import com.ehealth.intervention.plan.mode.domain.InterventionMode;
import com.ehealth.intervention.plan.mode.service.IInterventionModeService;

/**
 * 干预模式Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class InterventionModeServiceImpl implements IInterventionModeService {
    @Autowired
    private InterventionModeMapper interventionModeMapper;

    /**
     * 查询干预模式
     *
     * @param id 干预模式主键
     * @return 干预模式
     */
    @Override
    public InterventionMode selectInterventionModeById(Long id) {
        return interventionModeMapper.selectInterventionModeById(id);
    }

    /**
     * 查询干预模式列表
     *
     * @param interventionMode 干预模式
     * @return 干预模式
     */
    @Override
    public List<InterventionMode> selectInterventionModeList(InterventionMode interventionMode) {
        return interventionModeMapper.selectInterventionModeList(interventionMode);
    }

    /**
     * 新增干预模式
     *
     * @param interventionMode 干预模式
     * @return 结果
     */
    @Override
    public int insertInterventionMode(InterventionMode interventionMode) {
        return interventionModeMapper.insertInterventionMode(interventionMode);
    }

    /**
     * 修改干预模式
     *
     * @param interventionMode 干预模式
     * @return 结果
     */
    @Override
    public int updateInterventionMode(InterventionMode interventionMode) {
        return interventionModeMapper.updateInterventionMode(interventionMode);
    }

    /**
     * 批量删除干预模式
     *
     * @param ids 需要删除的干预模式主键
     * @return 结果
     */
    @Override
    public int deleteInterventionModeByIds(Long[] ids) {
        return interventionModeMapper.deleteInterventionModeByIds(ids);
    }

    /**
     * 删除干预模式信息
     *
     * @param id 干预模式主键
     * @return 结果
     */
    @Override
    public int deleteInterventionModeById(Long id) {
        return interventionModeMapper.deleteInterventionModeById(id);
    }
}
