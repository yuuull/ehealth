package com.ehealth.scaleManagement.scale.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.scaleManagement.scale.mapper.ScaleMapper;
import com.ehealth.scaleManagement.scale.domain.Scale;
import com.ehealth.scaleManagement.scale.service.IScaleService;

/**
 * 量头管理Service业务层处理
 *
 * @author zxy
 * @date 2025-12-01
 */
@Service
public class ScaleServiceImpl implements IScaleService {
    @Autowired
    private ScaleMapper scaleMapper;

    /**
     * 查询量头管理
     *
     * @param id 量头管理主键
     * @return 量头管理
     */
    @Override
    public Scale selectScaleById(Long id) {
        return scaleMapper.selectScaleById(id);
    }

    /**
     * 查询量头管理列表
     *
     * @param scale 量头管理
     * @return 量头管理
     */
    @Override
    public List<Scale> selectScaleList(Scale scale) {
        return scaleMapper.selectScaleList(scale);
    }

    /**
     * 新增量头管理
     *
     * @param scale 量头管理
     * @return 结果
     */
    @Override
    public int insertScale(Scale scale) {
        return scaleMapper.insertScale(scale);
    }

    /**
     * 修改量头管理
     *
     * @param scale 量头管理
     * @return 结果
     */
    @Override
    public int updateScale(Scale scale) {
        return scaleMapper.updateScale(scale);
    }

    /**
     * 批量删除量头管理
     *
     * @param ids 需要删除的量头管理主键
     * @return 结果
     */
    @Override
    public int deleteScaleByIds(Long[] ids) {
        return scaleMapper.deleteScaleByIds(ids);
    }

    /**
     * 删除量头管理信息
     *
     * @param id 量头管理主键
     * @return 结果
     */
    @Override
    public int deleteScaleById(Long id) {
        return scaleMapper.deleteScaleById(id);
    }
}
