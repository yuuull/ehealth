package com.ehealth.scaleManagement.scale.service;

import java.util.List;

import com.ehealth.scaleManagement.scale.domain.Scale;

/**
 * 量头管理Service接口
 *
 * @author zxy
 * @date 2025-12-01
 */
public interface IScaleService {
    /**
     * 查询量头管理
     *
     * @param id 量头管理主键
     * @return 量头管理
     */
    public Scale selectScaleById(Long id);

    /**
     * 查询量头管理列表
     *
     * @param scale 量头管理
     * @return 量头管理集合
     */
    public List<Scale> selectScaleList(Scale scale);

    /**
     * 新增量头管理
     *
     * @param scale 量头管理
     * @return 结果
     */
    public int insertScale(Scale scale);

    /**
     * 修改量头管理
     *
     * @param scale 量头管理
     * @return 结果
     */
    public int updateScale(Scale scale);

    /**
     * 批量删除量头管理
     *
     * @param ids 需要删除的量头管理主键集合
     * @return 结果
     */
    public int deleteScaleByIds(Long[] ids);

    /**
     * 删除量头管理信息
     *
     * @param id 量头管理主键
     * @return 结果
     */
    public int deleteScaleById(Long id);
}
