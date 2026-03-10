package com.ehealth.intervention.prescription.item.mapper;

import java.util.List;

import com.ehealth.intervention.prescription.item.domain.PrescriptionItem;

/**
 * 处方内容Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface PrescriptionItemMapper {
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
     * 删除处方内容
     *
     * @param id 处方内容主键
     * @return 结果
     */
    public int deletePrescriptionItemById(Long id);

    /**
     * 批量删除处方内容
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deletePrescriptionItemByIds(Long[] ids);
}
