package com.ehealth.base.olderinfo.socialRelationship.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.socialRelationship.domain.SurveySocialRelationship;

/**
 * 社会信息Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface SurveySocialRelationshipMapper {
    /**
     * 查询社会信息
     *
     * @param id 社会信息主键
     * @return 社会信息
     */
    public SurveySocialRelationship selectSurveySocialRelationshipById(Long id);

    /**
     * 查询社会信息列表
     *
     * @param surveySocialRelationship 社会信息
     * @return 社会信息集合
     */
    public List<SurveySocialRelationship> selectSurveySocialRelationshipList(SurveySocialRelationship surveySocialRelationship);

    /**
     * 新增社会信息
     *
     * @param surveySocialRelationship 社会信息
     * @return 结果
     */
    public int insertSurveySocialRelationship(SurveySocialRelationship surveySocialRelationship);

    /**
     * 修改社会信息
     *
     * @param surveySocialRelationship 社会信息
     * @return 结果
     */
    public int updateSurveySocialRelationship(SurveySocialRelationship surveySocialRelationship);

    /**
     * 删除社会信息
     *
     * @param id 社会信息主键
     * @return 结果
     */
    public int deleteSurveySocialRelationshipById(Long id);

    /**
     * 批量删除社会信息
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSurveySocialRelationshipByIds(Long[] ids);
}
