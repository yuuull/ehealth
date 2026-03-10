package com.ehealth.intervention.record.guidance.mapper;

import java.util.List;

import com.ehealth.intervention.record.guidance.domain.ExpertGuidance;

/**
 * 指导记录Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ExpertGuidanceMapper {
    /**
     * 查询指导记录
     *
     * @param id 指导记录主键
     * @return 指导记录
     */
    public ExpertGuidance selectExpertGuidanceById(Long id);

    /**
     * 查询指导记录列表
     *
     * @param expertGuidance 指导记录
     * @return 指导记录集合
     */
    public List<ExpertGuidance> selectExpertGuidanceList(ExpertGuidance expertGuidance);

    /**
     * 新增指导记录
     *
     * @param expertGuidance 指导记录
     * @return 结果
     */
    public int insertExpertGuidance(ExpertGuidance expertGuidance);

    /**
     * 修改指导记录
     *
     * @param expertGuidance 指导记录
     * @return 结果
     */
    public int updateExpertGuidance(ExpertGuidance expertGuidance);

    /**
     * 删除指导记录
     *
     * @param id 指导记录主键
     * @return 结果
     */
    public int deleteExpertGuidanceById(Long id);

    /**
     * 批量删除指导记录
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExpertGuidanceByIds(Long[] ids);
}
