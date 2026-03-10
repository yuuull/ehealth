package com.ehealth.intervention.plan.material.controller;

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
import com.ehealth.intervention.plan.material.domain.GuidanceMaterial;
import com.ehealth.intervention.plan.material.service.IGuidanceMaterialService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 指导资料Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/material/material")
public class GuidanceMaterialController extends BaseController {
    @Autowired
    private IGuidanceMaterialService guidanceMaterialService;

    /**
     * 查询指导资料列表
     */
    @PreAuthorize("@ss.hasPermi('material:material:list')")
    @GetMapping("/list")
    public TableDataInfo list(GuidanceMaterial guidanceMaterial) {
        startPage();
        List<GuidanceMaterial> list = guidanceMaterialService.selectGuidanceMaterialList(guidanceMaterial);
        return getDataTable(list);
    }

    /**
     * 导出指导资料列表
     */
    @PreAuthorize("@ss.hasPermi('material:material:export')")
    @Log(title = "指导资料", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, GuidanceMaterial guidanceMaterial) {
        List<GuidanceMaterial> list = guidanceMaterialService.selectGuidanceMaterialList(guidanceMaterial);
        ExcelUtil<GuidanceMaterial> util = new ExcelUtil<GuidanceMaterial>(GuidanceMaterial.class);
        util.exportExcel(response, list, "指导资料数据");
    }

    /**
     * 获取指导资料详细信息
     */
    @PreAuthorize("@ss.hasPermi('material:material:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(guidanceMaterialService.selectGuidanceMaterialById(id));
    }

    /**
     * 新增指导资料
     */
    @PreAuthorize("@ss.hasPermi('material:material:add')")
    @Log(title = "指导资料", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody GuidanceMaterial guidanceMaterial) {
        return toAjax(guidanceMaterialService.insertGuidanceMaterial(guidanceMaterial));
    }

    /**
     * 修改指导资料
     */
    @PreAuthorize("@ss.hasPermi('material:material:edit')")
    @Log(title = "指导资料", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody GuidanceMaterial guidanceMaterial) {
        return toAjax(guidanceMaterialService.updateGuidanceMaterial(guidanceMaterial));
    }

    /**
     * 删除指导资料
     */
    @PreAuthorize("@ss.hasPermi('material:material:remove')")
    @Log(title = "指导资料", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(guidanceMaterialService.deleteGuidanceMaterialByIds(ids));
    }
}
