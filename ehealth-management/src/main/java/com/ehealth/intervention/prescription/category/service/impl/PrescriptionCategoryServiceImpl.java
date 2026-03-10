package com.ehealth.intervention.prescription.category.service.impl;

import java.util.List;

import com.ehealth.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.prescription.category.mapper.PrescriptionCategoryMapper;
import com.ehealth.intervention.prescription.category.domain.PrescriptionCategory;
import com.ehealth.intervention.prescription.category.service.IPrescriptionCategoryService;

/**
 * 处方类别Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class PrescriptionCategoryServiceImpl implements IPrescriptionCategoryService {
    @Autowired
    private PrescriptionCategoryMapper prescriptionCategoryMapper;

    /**
     * 查询处方类别
     *
     * @param id 处方类别主键
     * @return 处方类别
     */
    @Override
    public PrescriptionCategory selectPrescriptionCategoryById(Long id) {
        return prescriptionCategoryMapper.selectPrescriptionCategoryById(id);
    }

    /**
     * 查询处方类别列表
     *
     * @param prescriptionCategory 处方类别
     * @return 处方类别
     */
    @Override
    public List<PrescriptionCategory> selectPrescriptionCategoryList(PrescriptionCategory prescriptionCategory) {
        return prescriptionCategoryMapper.selectPrescriptionCategoryList(prescriptionCategory);
    }

    /**
     * 新增处方类别
     *
     * @param prescriptionCategory 处方类别
     * @return 结果
     */
    @Override
    public int insertPrescriptionCategory(PrescriptionCategory prescriptionCategory) {
        prescriptionCategory.setCreateTime(DateUtils.getNowDate());
        return prescriptionCategoryMapper.insertPrescriptionCategory(prescriptionCategory);
    }

    /**
     * 修改处方类别
     *
     * @param prescriptionCategory 处方类别
     * @return 结果
     */
    @Override
    public int updatePrescriptionCategory(PrescriptionCategory prescriptionCategory) {
        return prescriptionCategoryMapper.updatePrescriptionCategory(prescriptionCategory);
    }

    /**
     * 批量删除处方类别
     *
     * @param ids 需要删除的处方类别主键
     * @return 结果
     */
    @Override
    public int deletePrescriptionCategoryByIds(Long[] ids) {
        return prescriptionCategoryMapper.deletePrescriptionCategoryByIds(ids);
    }

    /**
     * 删除处方类别信息
     *
     * @param id 处方类别主键
     * @return 结果
     */
    @Override
    public int deletePrescriptionCategoryById(Long id) {
        return prescriptionCategoryMapper.deletePrescriptionCategoryById(id);
    }
}
