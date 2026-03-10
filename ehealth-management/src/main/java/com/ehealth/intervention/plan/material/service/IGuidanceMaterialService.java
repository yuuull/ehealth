package com.ehealth.intervention.plan.material.service;

import java.util.List;

import com.ehealth.intervention.plan.material.domain.GuidanceMaterial;

/**
 * 指导资料Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IGuidanceMaterialService {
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
     * 批量删除指导资料
     *
     * @param ids 需要删除的指导资料主键集合
     * @return 结果
     */
    public int deleteGuidanceMaterialByIds(Long[] ids);

    /**
     * 删除指导资料信息
     *
     * @param id 指导资料主键
     * @return 结果
     */
    public int deleteGuidanceMaterialById(Long id);
}
