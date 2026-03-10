package com.ehealth.scaleManagement.section.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.scaleManagement.section.mapper.SectionMapper;
import com.ehealth.scaleManagement.section.domain.Section;
import com.ehealth.scaleManagement.section.service.ISectionService;

/**
 * 板块管理Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SectionServiceImpl implements ISectionService {
    @Autowired
    private SectionMapper sectionMapper;

    /**
     * 查询板块管理
     *
     * @param id 板块管理主键
     * @return 板块管理
     */
    @Override
    public Section selectSectionById(Long id) {
        return sectionMapper.selectSectionById(id);
    }

    /**
     * 查询板块管理列表
     *
     * @param section 板块管理
     * @return 板块管理
     */
    @Override
    public List<Section> selectSectionList(Section section) {
        return sectionMapper.selectSectionList(section);
    }

    /**
     * 新增板块管理
     *
     * @param section 板块管理
     * @return 结果
     */
    @Override
    public int insertSection(Section section) {
        return sectionMapper.insertSection(section);
    }

    /**
     * 修改板块管理
     *
     * @param section 板块管理
     * @return 结果
     */
    @Override
    public int updateSection(Section section) {
        return sectionMapper.updateSection(section);
    }

    /**
     * 批量删除板块管理
     *
     * @param ids 需要删除的板块管理主键
     * @return 结果
     */
    @Override
    public int deleteSectionByIds(Long[] ids) {
        return sectionMapper.deleteSectionByIds(ids);
    }

    /**
     * 删除板块管理信息
     *
     * @param id 板块管理主键
     * @return 结果
     */
    @Override
    public int deleteSectionById(Long id) {
        return sectionMapper.deleteSectionById(id);
    }
}
