package com.ehealth.base.olderinfo.familyRelation.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.familyRelation.mapper.FamilyRelationMapper;
import com.ehealth.base.olderinfo.familyRelation.domain.FamilyRelation;
import com.ehealth.base.olderinfo.familyRelation.service.IFamilyRelationService;

/**
 * 亲属关系Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class FamilyRelationServiceImpl implements IFamilyRelationService {
    @Autowired
    private FamilyRelationMapper familyRelationMapper;

    /**
     * 查询亲属关系
     *
     * @param id 亲属关系主键
     * @return 亲属关系
     */
    @Override
    public FamilyRelation selectFamilyRelationById(Long id) {
        return familyRelationMapper.selectFamilyRelationById(id);
    }

    /**
     * 查询亲属关系列表
     *
     * @param familyRelation 亲属关系
     * @return 亲属关系
     */
    @Override
    public List<FamilyRelation> selectFamilyRelationList(FamilyRelation familyRelation) {
        return familyRelationMapper.selectFamilyRelationList(familyRelation);
    }

    /**
     * 新增亲属关系
     *
     * @param familyRelation 亲属关系
     * @return 结果
     */
    @Override
    public int insertFamilyRelation(FamilyRelation familyRelation) {
        return familyRelationMapper.insertFamilyRelation(familyRelation);
    }

    /**
     * 修改亲属关系
     *
     * @param familyRelation 亲属关系
     * @return 结果
     */
    @Override
    public int updateFamilyRelation(FamilyRelation familyRelation) {
        return familyRelationMapper.updateFamilyRelation(familyRelation);
    }

    /**
     * 批量删除亲属关系
     *
     * @param ids 需要删除的亲属关系主键
     * @return 结果
     */
    @Override
    public int deleteFamilyRelationByIds(Long[] ids) {
        return familyRelationMapper.deleteFamilyRelationByIds(ids);
    }

    /**
     * 删除亲属关系信息
     *
     * @param id 亲属关系主键
     * @return 结果
     */
    @Override
    public int deleteFamilyRelationById(Long id) {
        return familyRelationMapper.deleteFamilyRelationById(id);
    }
}
