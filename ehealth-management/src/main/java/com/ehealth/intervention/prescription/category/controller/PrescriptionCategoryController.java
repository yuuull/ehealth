package com.ehealth.intervention.prescription.category.controller;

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
import com.ehealth.intervention.prescription.category.domain.PrescriptionCategory;
import com.ehealth.intervention.prescription.category.service.IPrescriptionCategoryService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 处方类别Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/category/category")
public class PrescriptionCategoryController extends BaseController {
    @Autowired
    private IPrescriptionCategoryService prescriptionCategoryService;

    /**
     * 查询处方类别列表
     */
    @PreAuthorize("@ss.hasPermi('category:category:list')")
    @GetMapping("/list")
    public TableDataInfo list(PrescriptionCategory prescriptionCategory) {
        startPage();
        List<PrescriptionCategory> list = prescriptionCategoryService.selectPrescriptionCategoryList(prescriptionCategory);
        return getDataTable(list);
    }

    /**
     * 导出处方类别列表
     */
    @PreAuthorize("@ss.hasPermi('category:category:export')")
    @Log(title = "处方类别", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, PrescriptionCategory prescriptionCategory) {
        List<PrescriptionCategory> list = prescriptionCategoryService.selectPrescriptionCategoryList(prescriptionCategory);
        ExcelUtil<PrescriptionCategory> util = new ExcelUtil<PrescriptionCategory>(PrescriptionCategory.class);
        util.exportExcel(response, list, "处方类别数据");
    }

    /**
     * 获取处方类别详细信息
     */
    @PreAuthorize("@ss.hasPermi('category:category:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(prescriptionCategoryService.selectPrescriptionCategoryById(id));
    }

    /**
     * 新增处方类别
     */
    @PreAuthorize("@ss.hasPermi('category:category:add')")
    @Log(title = "处方类别", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody PrescriptionCategory prescriptionCategory) {
        return toAjax(prescriptionCategoryService.insertPrescriptionCategory(prescriptionCategory));
    }

    /**
     * 修改处方类别
     */
    @PreAuthorize("@ss.hasPermi('category:category:edit')")
    @Log(title = "处方类别", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody PrescriptionCategory prescriptionCategory) {
        return toAjax(prescriptionCategoryService.updatePrescriptionCategory(prescriptionCategory));
    }

    /**
     * 删除处方类别
     */
    @PreAuthorize("@ss.hasPermi('category:category:remove')")
    @Log(title = "处方类别", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(prescriptionCategoryService.deletePrescriptionCategoryByIds(ids));
    }
}
