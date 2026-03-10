package com.ehealth.base.elevation.mapper;

import java.util.List;

import com.ehealth.base.elevation.domain.Elevation;

/**
 * 四省海拔Mapper接口
 *
 * @author mqy
 * @date 2025-12-03
 */
public interface ElevationMapper {
    /**
     * 查询四省海拔
     *
     * @param id 四省海拔主键
     * @return 四省海拔
     */
    public Elevation selectElevationById(Long id);

    /**
     * 查询四省海拔列表
     *
     * @param elevation 四省海拔
     * @return 四省海拔集合
     */
    public List<Elevation> selectElevationList(Elevation elevation);

    /**
     * 新增四省海拔
     *
     * @param elevation 四省海拔
     * @return 结果
     */
    public int insertElevation(Elevation elevation);

    /**
     * 修改四省海拔
     *
     * @param elevation 四省海拔
     * @return 结果
     */
    public int updateElevation(Elevation elevation);

    /**
     * 删除四省海拔
     *
     * @param id 四省海拔主键
     * @return 结果
     */
    public int deleteElevationById(Long id);

    /**
     * 批量删除四省海拔
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteElevationByIds(Long[] ids);
}
