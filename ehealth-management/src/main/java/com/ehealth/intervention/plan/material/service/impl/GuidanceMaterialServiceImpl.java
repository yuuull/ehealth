package com.ehealth.intervention.plan.material.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.plan.material.mapper.GuidanceMaterialMapper;
import com.ehealth.intervention.plan.material.domain.GuidanceMaterial;
import com.ehealth.intervention.plan.material.service.IGuidanceMaterialService;

/**
 * 指导资料Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class GuidanceMaterialServiceImpl implements IGuidanceMaterialService {
    @Autowired
    private GuidanceMaterialMapper guidanceMaterialMapper;

    /**
     * 查询指导资料
     *
     * @param id 指导资料主键
     * @return 指导资料
     */
    @Override
    public GuidanceMaterial selectGuidanceMaterialById(Long id) {
        return guidanceMaterialMapper.selectGuidanceMaterialById(id);
    }

    /**
     * 查询指导资料列表
     *
     * @param guidanceMaterial 指导资料
     * @return 指导资料
     */
    @Override
    public List<GuidanceMaterial> selectGuidanceMaterialList(GuidanceMaterial guidanceMaterial) {
        return guidanceMaterialMapper.selectGuidanceMaterialList(guidanceMaterial);
    }

    /**
     * 新增指导资料
     *
     * @param guidanceMaterial 指导资料
     * @return 结果
     */
    @Override
    public int insertGuidanceMaterial(GuidanceMaterial guidanceMaterial) {
        return guidanceMaterialMapper.insertGuidanceMaterial(guidanceMaterial);
    }

    /**
     * 修改指导资料
     *
     * @param guidanceMaterial 指导资料
     * @return 结果
     */
    @Override
    public int updateGuidanceMaterial(GuidanceMaterial guidanceMaterial) {
        return guidanceMaterialMapper.updateGuidanceMaterial(guidanceMaterial);
    }

    /**
     * 批量删除指导资料
     *
     * @param ids 需要删除的指导资料主键
     * @return 结果
     */
    @Override
    public int deleteGuidanceMaterialByIds(Long[] ids) {
        return guidanceMaterialMapper.deleteGuidanceMaterialByIds(ids);
    }

    /**
     * 删除指导资料信息
     *
     * @param id 指导资料主键
     * @return 结果
     */
    @Override
    public int deleteGuidanceMaterialById(Long id) {
        return guidanceMaterialMapper.deleteGuidanceMaterialById(id);
    }
}
