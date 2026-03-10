package com.ehealth.intervention.prescription.category.service;

import java.util.List;

import com.ehealth.intervention.prescription.category.domain.PrescriptionCategory;

/**
 * 处方类别Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IPrescriptionCategoryService {
    /**
     * 查询处方类别
     *
     * @param id 处方类别主键
     * @return 处方类别
     */
    public PrescriptionCategory selectPrescriptionCategoryById(Long id);

    /**
     * 查询处方类别列表
     *
     * @param prescriptionCategory 处方类别
     * @return 处方类别集合
     */
    public List<PrescriptionCategory> selectPrescriptionCategoryList(PrescriptionCategory prescriptionCategory);

    /**
     * 新增处方类别
     *
     * @param prescriptionCategory 处方类别
     * @return 结果
     */
    public int insertPrescriptionCategory(PrescriptionCategory prescriptionCategory);

    /**
     * 修改处方类别
     *
     * @param prescriptionCategory 处方类别
     * @return 结果
     */
    public int updatePrescriptionCategory(PrescriptionCategory prescriptionCategory);

    /**
     * 批量删除处方类别
     *
     * @param ids 需要删除的处方类别主键集合
     * @return 结果
     */
    public int deletePrescriptionCategoryByIds(Long[] ids);

    /**
     * 删除处方类别信息
     *
     * @param id 处方类别主键
     * @return 结果
     */
    public int deletePrescriptionCategoryById(Long id);
}
