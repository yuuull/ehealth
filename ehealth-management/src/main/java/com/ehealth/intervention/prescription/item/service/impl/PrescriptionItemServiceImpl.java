package com.ehealth.intervention.prescription.item.service.impl;

import java.util.List;

import com.ehealth.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.prescription.item.mapper.PrescriptionItemMapper;
import com.ehealth.intervention.prescription.item.domain.PrescriptionItem;
import com.ehealth.intervention.prescription.item.service.IPrescriptionItemService;

/**
 * 处方内容Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class PrescriptionItemServiceImpl implements IPrescriptionItemService {
    @Autowired
    private PrescriptionItemMapper prescriptionItemMapper;

    /**
     * 查询处方内容
     *
     * @param id 处方内容主键
     * @return 处方内容
     */
    @Override
    public PrescriptionItem selectPrescriptionItemById(Long id) {
        return prescriptionItemMapper.selectPrescriptionItemById(id);
    }

    /**
     * 查询处方内容列表
     *
     * @param prescriptionItem 处方内容
     * @return 处方内容
     */
    @Override
    public List<PrescriptionItem> selectPrescriptionItemList(PrescriptionItem prescriptionItem) {
        return prescriptionItemMapper.selectPrescriptionItemList(prescriptionItem);
    }

    /**
     * 新增处方内容
     *
     * @param prescriptionItem 处方内容
     * @return 结果
     */
    @Override
    public int insertPrescriptionItem(PrescriptionItem prescriptionItem) {
        prescriptionItem.setCreateTime(DateUtils.getNowDate());
        return prescriptionItemMapper.insertPrescriptionItem(prescriptionItem);
    }

    /**
     * 修改处方内容
     *
     * @param prescriptionItem 处方内容
     * @return 结果
     */
    @Override
    public int updatePrescriptionItem(PrescriptionItem prescriptionItem) {
        return prescriptionItemMapper.updatePrescriptionItem(prescriptionItem);
    }

    /**
     * 批量删除处方内容
     *
     * @param ids 需要删除的处方内容主键
     * @return 结果
     */
    @Override
    public int deletePrescriptionItemByIds(Long[] ids) {
        return prescriptionItemMapper.deletePrescriptionItemByIds(ids);
    }

    /**
     * 删除处方内容信息
     *
     * @param id 处方内容主键
     * @return 结果
     */
    @Override
    public int deletePrescriptionItemById(Long id) {
        return prescriptionItemMapper.deletePrescriptionItemById(id);
    }
}
