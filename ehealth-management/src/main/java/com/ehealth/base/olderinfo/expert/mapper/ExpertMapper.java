package com.ehealth.base.olderinfo.expert.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.expert.domain.Expert;

/**
 * 专家信息Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ExpertMapper {
    /**
     * 查询专家信息
     *
     * @param id 专家信息主键
     * @return 专家信息
     */
    public Expert selectExpertById(Long id);

    /**
     * 查询专家信息列表
     *
     * @param expert 专家信息
     * @return 专家信息集合
     */
    public List<Expert> selectExpertList(Expert expert);

    /**
     * 新增专家信息
     *
     * @param expert 专家信息
     * @return 结果
     */
    public int insertExpert(Expert expert);

    /**
     * 修改专家信息
     *
     * @param expert 专家信息
     * @return 结果
     */
    public int updateExpert(Expert expert);

    /**
     * 删除专家信息
     *
     * @param id 专家信息主键
     * @return 结果
     */
    public int deleteExpertById(Long id);

    /**
     * 批量删除专家信息
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExpertByIds(Long[] ids);
}
