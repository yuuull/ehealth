package com.ehealth.intervention.record.guidance.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.record.guidance.mapper.ExpertGuidanceMapper;
import com.ehealth.intervention.record.guidance.domain.ExpertGuidance;
import com.ehealth.intervention.record.guidance.service.IExpertGuidanceService;

/**
 * 指导记录Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class ExpertGuidanceServiceImpl implements IExpertGuidanceService {
    @Autowired
    private ExpertGuidanceMapper expertGuidanceMapper;

    /**
     * 查询指导记录
     *
     * @param id 指导记录主键
     * @return 指导记录
     */
    @Override
    public ExpertGuidance selectExpertGuidanceById(Long id) {
        return expertGuidanceMapper.selectExpertGuidanceById(id);
    }

    /**
     * 查询指导记录列表
     *
     * @param expertGuidance 指导记录
     * @return 指导记录
     */
    @Override
    public List<ExpertGuidance> selectExpertGuidanceList(ExpertGuidance expertGuidance) {
        return expertGuidanceMapper.selectExpertGuidanceList(expertGuidance);
    }

    /**
     * 新增指导记录
     *
     * @param expertGuidance 指导记录
     * @return 结果
     */
    @Override
    public int insertExpertGuidance(ExpertGuidance expertGuidance) {
        return expertGuidanceMapper.insertExpertGuidance(expertGuidance);
    }

    /**
     * 修改指导记录
     *
     * @param expertGuidance 指导记录
     * @return 结果
     */
    @Override
    public int updateExpertGuidance(ExpertGuidance expertGuidance) {
        return expertGuidanceMapper.updateExpertGuidance(expertGuidance);
    }

    /**
     * 批量删除指导记录
     *
     * @param ids 需要删除的指导记录主键
     * @return 结果
     */
    @Override
    public int deleteExpertGuidanceByIds(Long[] ids) {
        return expertGuidanceMapper.deleteExpertGuidanceByIds(ids);
    }

    /**
     * 删除指导记录信息
     *
     * @param id 指导记录主键
     * @return 结果
     */
    @Override
    public int deleteExpertGuidanceById(Long id) {
        return expertGuidanceMapper.deleteExpertGuidanceById(id);
    }
}
