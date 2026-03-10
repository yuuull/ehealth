package com.ehealth.base.olderinfo.socialRelationship.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.socialRelationship.mapper.SurveySocialRelationshipMapper;
import com.ehealth.base.olderinfo.socialRelationship.domain.SurveySocialRelationship;
import com.ehealth.base.olderinfo.socialRelationship.service.ISurveySocialRelationshipService;

/**
 * 社会信息Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SurveySocialRelationshipServiceImpl implements ISurveySocialRelationshipService {
    @Autowired
    private SurveySocialRelationshipMapper surveySocialRelationshipMapper;

    /**
     * 查询社会信息
     *
     * @param id 社会信息主键
     * @return 社会信息
     */
    @Override
    public SurveySocialRelationship selectSurveySocialRelationshipById(Long id) {
        return surveySocialRelationshipMapper.selectSurveySocialRelationshipById(id);
    }

    /**
     * 查询社会信息列表
     *
     * @param surveySocialRelationship 社会信息
     * @return 社会信息
     */
    @Override
    public List<SurveySocialRelationship> selectSurveySocialRelationshipList(SurveySocialRelationship surveySocialRelationship) {
        return surveySocialRelationshipMapper.selectSurveySocialRelationshipList(surveySocialRelationship);
    }

    /**
     * 新增社会信息
     *
     * @param surveySocialRelationship 社会信息
     * @return 结果
     */
    @Override
    public int insertSurveySocialRelationship(SurveySocialRelationship surveySocialRelationship) {
        return surveySocialRelationshipMapper.insertSurveySocialRelationship(surveySocialRelationship);
    }

    /**
     * 修改社会信息
     *
     * @param surveySocialRelationship 社会信息
     * @return 结果
     */
    @Override
    public int updateSurveySocialRelationship(SurveySocialRelationship surveySocialRelationship) {
        return surveySocialRelationshipMapper.updateSurveySocialRelationship(surveySocialRelationship);
    }

    /**
     * 批量删除社会信息
     *
     * @param ids 需要删除的社会信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveySocialRelationshipByIds(Long[] ids) {
        return surveySocialRelationshipMapper.deleteSurveySocialRelationshipByIds(ids);
    }

    /**
     * 删除社会信息信息
     *
     * @param id 社会信息主键
     * @return 结果
     */
    @Override
    public int deleteSurveySocialRelationshipById(Long id) {
        return surveySocialRelationshipMapper.deleteSurveySocialRelationshipById(id);
    }
}
