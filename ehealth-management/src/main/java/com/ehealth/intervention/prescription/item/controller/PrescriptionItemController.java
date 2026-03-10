package com.ehealth.intervention.prescription.item.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ehealth.common.annotation.Log;
import com.ehealth.common.core.controller.BaseController;
import com.ehealth.common.core.domain.AjaxResult;
import com.ehealth.common.enums.BusinessType;
import com.ehealth.intervention.prescription.item.domain.PrescriptionItem;
import com.ehealth.intervention.prescription.item.service.IPrescriptionItemService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 处方内容Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/item/item")
public class PrescriptionItemController extends BaseController {
    @Autowired
    private IPrescriptionItemService prescriptionItemService;

    /**
     * 查询处方内容列表
     */
    @PreAuthorize("@ss.hasPermi('item:item:list')")
    @GetMapping("/list")
    public TableDataInfo list(PrescriptionItem prescriptionItem) {
        startPage();
        List<PrescriptionItem> list = prescriptionItemService.selectPrescriptionItemList(prescriptionItem);
        return getDataTable(list);
    }

    /**
     * 导出处方内容列表
     */
    @PreAuthorize("@ss.hasPermi('item:item:export')")
    @Log(title = "处方内容", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PrescriptionItem prescriptionItem) {
        List<PrescriptionItem> list = prescriptionItemService.selectPrescriptionItemList(prescriptionItem);
        ExcelUtil<PrescriptionItem> util = new ExcelUtil<PrescriptionItem>(PrescriptionItem.class);
        util.exportExcel(response, list, "处方内容数据");
    }

    /**
     * 获取处方内容详细信息
     */
    @PreAuthorize("@ss.hasPermi('item:item:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(prescriptionItemService.selectPrescriptionItemById(id));
    }

    /**
     * 新增处方内容
     */
    @PreAuthorize("@ss.hasPermi('item:item:add')")
    @Log(title = "处方内容", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody PrescriptionItem prescriptionItem) {
        return toAjax(prescriptionItemService.insertPrescriptionItem(prescriptionItem));
    }

    /**
     * 修改处方内容
     */
    @PreAuthorize("@ss.hasPermi('item:item:edit')")
    @Log(title = "处方内容", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody PrescriptionItem prescriptionItem) {
        return toAjax(prescriptionItemService.updatePrescriptionItem(prescriptionItem));
    }

    /**
     * 删除处方内容
     */
    @PreAuthorize("@ss.hasPermi('item:item:remove')")
    @Log(title = "处方内容", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(prescriptionItemService.deletePrescriptionItemByIds(ids));
    }
}
