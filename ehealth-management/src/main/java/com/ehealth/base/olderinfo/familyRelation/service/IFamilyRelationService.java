package com.ehealth.base.olderinfo.familyRelation.service;

import java.util.List;

import com.ehealth.base.olderinfo.familyRelation.domain.FamilyRelation;

/**
 * 亲属关系Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IFamilyRelationService {
    /**
     * 查询亲属关系
     *
     * @param id 亲属关系主键
     * @return 亲属关系
     */
    public FamilyRelation selectFamilyRelationById(Long id);

    /**
     * 查询亲属关系列表
     *
     * @param familyRelation 亲属关系
     * @return 亲属关系集合
     */
    public List<FamilyRelation> selectFamilyRelationList(FamilyRelation familyRelation);

    /**
     * 新增亲属关系
     *
     * @param familyRelation 亲属关系
     * @return 结果
     */
    public int insertFamilyRelation(FamilyRelation familyRelation);

    /**
     * 修改亲属关系
     *
     * @param familyRelation 亲属关系
     * @return 结果
     */
    public int updateFamilyRelation(FamilyRelation familyRelation);

    /**
     * 批量删除亲属关系
     *
     * @param ids 需要删除的亲属关系主键集合
     * @return 结果
     */
    public int deleteFamilyRelationByIds(Long[] ids);

    /**
     * 删除亲属关系信息
     *
     * @param id 亲属关系主键
     * @return 结果
     */
    public int deleteFamilyRelationById(Long id);
}
