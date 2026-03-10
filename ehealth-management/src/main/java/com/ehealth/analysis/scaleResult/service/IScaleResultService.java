package com.ehealth.analysis.scaleResult.service;

import java.util.List;

import com.ehealth.analysis.scaleResult.domain.ScaleResult;

/**
 * 加权得分Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IScaleResultService {
    /**
     * 查询加权得分
     *
     * @param id 加权得分主键
     * @return 加权得分
     */
    public ScaleResult selectScaleResultById(Long id);

    /**
     * 查询加权得分列表
     *
     * @param scaleResult 加权得分
     * @return 加权得分集合
     */
    public List<ScaleResult> selectScaleResultList(ScaleResult scaleResult);

    /**
     * 新增加权得分
     *
     * @param scaleResult 加权得分
     * @return 结果
     */
    public int insertScaleResult(ScaleResult scaleResult);

    /**
     * 修改加权得分
     *
     * @param scaleResult 加权得分
     * @return 结果
     */
    public int updateScaleResult(ScaleResult scaleResult);

    /**
     * 批量删除加权得分
     *
     * @param ids 需要删除的加权得分主键集合
     * @return 结果
     */
    public int deleteScaleResultByIds(Long[] ids);

    /**
     * 删除加权得分信息
     *
     * @param id 加权得分主键
     * @return 结果
     */
    public int deleteScaleResultById(Long id);
}
