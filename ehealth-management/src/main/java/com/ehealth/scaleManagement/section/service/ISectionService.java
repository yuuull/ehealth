package com.ehealth.scaleManagement.section.service;

import java.util.List;

import com.ehealth.scaleManagement.section.domain.Section;

/**
 * 板块管理Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface ISectionService {
    /**
     * 查询板块管理
     *
     * @param id 板块管理主键
     * @return 板块管理
     */
    public Section selectSectionById(Long id);

    /**
     * 查询板块管理列表
     *
     * @param section 板块管理
     * @return 板块管理集合
     */
    public List<Section> selectSectionList(Section section);

    /**
     * 新增板块管理
     *
     * @param section 板块管理
     * @return 结果
     */
    public int insertSection(Section section);

    /**
     * 修改板块管理
     *
     * @param section 板块管理
     * @return 结果
     */
    public int updateSection(Section section);

    /**
     * 批量删除板块管理
     *
     * @param ids 需要删除的板块管理主键集合
     * @return 结果
     */
    public int deleteSectionByIds(Long[] ids);

    /**
     * 删除板块管理信息
     *
     * @param id 板块管理主键
     * @return 结果
     */
    public int deleteSectionById(Long id);
}
