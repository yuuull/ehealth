package com.ehealth.intervention.prescription.item.service;

import java.util.List;

import com.ehealth.intervention.prescription.item.domain.PrescriptionItem;

/**
 * 处方内容Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IPrescriptionItemService {
    /**
     * 查询处方内容
     *
     * @param id 处方内容主键
     * @return 处方内容
     */
    public PrescriptionItem selectPrescriptionItemById(Long id);

    /**
     * 查询处方内容列表
     *
     * @param prescriptionItem 处方内容
     * @return 处方内容集合
     */
    public List<PrescriptionItem> selectPrescriptionItemList(PrescriptionItem prescriptionItem);

    /**
     * 新增处方内容
     *
     * @param prescriptionItem 处方内容
     * @return 结果
     */
    public int insertPrescriptionItem(PrescriptionItem prescriptionItem);

    /**
     * 修改处方内容
     *
     * @param prescriptionItem 处方内容
     * @return 结果
     */
    public int updatePrescriptionItem(PrescriptionItem prescriptionItem);

    /**
     * 批量删除处方内容
     *
     * @param ids 需要删除的处方内容主键集合
     * @return 结果
     */
    public int deletePrescriptionItemByIds(Long[] ids);

    /**
     * 删除处方内容信息
     *
     * @param id 处方内容主键
     * @return 结果
     */
    public int deletePrescriptionItemById(Long id);
}
