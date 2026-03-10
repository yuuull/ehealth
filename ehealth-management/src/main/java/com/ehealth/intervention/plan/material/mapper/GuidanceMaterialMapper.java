package com.ehealth.intervention.plan.material.mapper;

import java.util.List;

import com.ehealth.intervention.plan.material.domain.GuidanceMaterial;

/**
 * 指导资料Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface GuidanceMaterialMapper {
    /**
     * 查询指导资料
     *
     * @param id 指导资料主键
     * @return 指导资料
     */
    public GuidanceMaterial selectGuidanceMaterialById(Long id);

    /**
     * 查询指导资料列表
     *
     * @param guidanceMaterial 指导资料
     * @return 指导资料集合
     */
    public List<GuidanceMaterial> selectGuidanceMaterialList(GuidanceMaterial guidanceMaterial);

    /**
     * 新增指导资料
     *
     * @param guidanceMaterial 指导资料
     * @return 结果
     */
    public int insertGuidanceMaterial(GuidanceMaterial guidanceMaterial);

    /**
     * 修改指导资料
     *
     * @param guidanceMaterial 指导资料
     * @return 结果
     */
    public int updateGuidanceMaterial(GuidanceMaterial guidanceMaterial);

    /**
     * 删除指导资料
     *
     * @param id 指导资料主键
     * @return 结果
     */
    public int deleteGuidanceMaterialById(Long id);

    /**
     * 批量删除指导资料
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteGuidanceMaterialByIds(Long[] ids);
}
