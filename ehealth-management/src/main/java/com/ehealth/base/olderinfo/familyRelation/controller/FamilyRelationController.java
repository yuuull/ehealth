package com.ehealth.base.olderinfo.familyRelation.controller;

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
import com.ehealth.base.olderinfo.familyRelation.domain.FamilyRelation;
import com.ehealth.base.olderinfo.familyRelation.service.IFamilyRelationService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 亲属关系Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/familyRelation/familyRelation")
public class FamilyRelationController extends BaseController {
    @Autowired
    private IFamilyRelationService familyRelationService;

    /**
     * 查询亲属关系列表
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:list')")
    @GetMapping("/list")
    public TableDataInfo list(FamilyRelation familyRelation) {
        startPage();
        List<FamilyRelation> list = familyRelationService.selectFamilyRelationList(familyRelation);
        return getDataTable(list);
    }

    /**
     * 导出亲属关系列表
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:export')")
    @Log(title = "亲属关系", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, FamilyRelation familyRelation) {
        List<FamilyRelation> list = familyRelationService.selectFamilyRelationList(familyRelation);
        ExcelUtil<FamilyRelation> util = new ExcelUtil<FamilyRelation>(FamilyRelation.class);
        util.exportExcel(response, list, "亲属关系数据");
    }

    /**
     * 获取亲属关系详细信息
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(familyRelationService.selectFamilyRelationById(id));
    }

    /**
     * 新增亲属关系
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:add')")
    @Log(title = "亲属关系", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody FamilyRelation familyRelation) {
        return toAjax(familyRelationService.insertFamilyRelation(familyRelation));
    }

    /**
     * 修改亲属关系
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:edit')")
    @Log(title = "亲属关系", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody FamilyRelation familyRelation) {
        return toAjax(familyRelationService.updateFamilyRelation(familyRelation));
    }

    /**
     * 删除亲属关系
     */
    @PreAuthorize("@ss.hasPermi('familyRelation:familyRelation:remove')")
    @Log(title = "亲属关系", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(familyRelationService.deleteFamilyRelationByIds(ids));
    }
}
