package com.ehealth.base.elevation.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.elevation.mapper.ElevationMapper;
import com.ehealth.base.elevation.domain.Elevation;
import com.ehealth.base.elevation.service.IElevationService;

/**
 * 四省海拔Service业务层处理
 *
 * @author mqy
 * @date 2025-12-03
 */
@Service
public class ElevationServiceImpl implements IElevationService {
    @Autowired
    private ElevationMapper elevationMapper;

    /**
     * 查询四省海拔
     *
     * @param id 四省海拔主键
     * @return 四省海拔
     */
    @Override
    public Elevation selectElevationById(Long id) {
        return elevationMapper.selectElevationById(id);
    }

    /**
     * 查询四省海拔列表
     *
     * @param elevation 四省海拔
     * @return 四省海拔
     */
    @Override
    public List<Elevation> selectElevationList(Elevation elevation) {
        return elevationMapper.selectElevationList(elevation);
    }

    /**
     * 新增四省海拔
     *
     * @param elevation 四省海拔
     * @return 结果
     */
    @Override
    public int insertElevation(Elevation elevation) {
        return elevationMapper.insertElevation(elevation);
    }

    /**
     * 修改四省海拔
     *
     * @param elevation 四省海拔
     * @return 结果
     */
    @Override
    public int updateElevation(Elevation elevation) {
        return elevationMapper.updateElevation(elevation);
    }

    /**
     * 批量删除四省海拔
     *
     * @param ids 需要删除的四省海拔主键
     * @return 结果
     */
    @Override
    public int deleteElevationByIds(Long[] ids) {
        return elevationMapper.deleteElevationByIds(ids);
    }

    /**
     * 删除四省海拔信息
     *
     * @param id 四省海拔主键
     * @return 结果
     */
    @Override
    public int deleteElevationById(Long id) {
        return elevationMapper.deleteElevationById(id);
    }
}
