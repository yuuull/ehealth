package com.ehealth.analysis.scaleResult.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.analysis.scaleResult.mapper.ScaleResultMapper;
import com.ehealth.analysis.scaleResult.domain.ScaleResult;
import com.ehealth.analysis.scaleResult.service.IScaleResultService;

/**
 * 加权得分Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class ScaleResultServiceImpl implements IScaleResultService {
    @Autowired
    private ScaleResultMapper scaleResultMapper;

    /**
     * 查询加权得分
     *
     * @param id 加权得分主键
     * @return 加权得分
     */
    @Override
    public ScaleResult selectScaleResultById(Long id) {
        return scaleResultMapper.selectScaleResultById(id);
    }

    /**
     * 查询加权得分列表
     *
     * @param scaleResult 加权得分
     * @return 加权得分
     */
    @Override
    public List<ScaleResult> selectScaleResultList(ScaleResult scaleResult) {
        return scaleResultMapper.selectScaleResultList(scaleResult);
    }

    /**
     * 新增加权得分
     *
     * @param scaleResult 加权得分
     * @return 结果
     */
    @Override
    public int insertScaleResult(ScaleResult scaleResult) {
        return scaleResultMapper.insertScaleResult(scaleResult);
    }

    /**
     * 修改加权得分
     *
     * @param scaleResult 加权得分
     * @return 结果
     */
    @Override
    public int updateScaleResult(ScaleResult scaleResult) {
        return scaleResultMapper.updateScaleResult(scaleResult);
    }

    /**
     * 批量删除加权得分
     *
     * @param ids 需要删除的加权得分主键
     * @return 结果
     */
    @Override
    public int deleteScaleResultByIds(Long[] ids) {
        return scaleResultMapper.deleteScaleResultByIds(ids);
    }

    /**
     * 删除加权得分信息
     *
     * @param id 加权得分主键
     * @return 结果
     */
    @Override
    public int deleteScaleResultById(Long id) {
        return scaleResultMapper.deleteScaleResultById(id);
    }
}
