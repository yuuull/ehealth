package com.ehealth.intervention.plan.mode.controller;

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
import com.ehealth.intervention.plan.mode.domain.InterventionMode;
import com.ehealth.intervention.plan.mode.service.IInterventionModeService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 干预模式Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/mode/mode")
public class InterventionModeController extends BaseController {
    @Autowired
    private IInterventionModeService interventionModeService;

    /**
     * 查询干预模式列表
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:list')")
    @GetMapping("/list")
    public TableDataInfo list(InterventionMode interventionMode) {
        startPage();
        List<InterventionMode> list = interventionModeService.selectInterventionModeList(interventionMode);
        return getDataTable(list);
    }

    /**
     * 导出干预模式列表
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:export')")
    @Log(title = "干预模式", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, InterventionMode interventionMode) {
        List<InterventionMode> list = interventionModeService.selectInterventionModeList(interventionMode);
        ExcelUtil<InterventionMode> util = new ExcelUtil<InterventionMode>(InterventionMode.class);
        util.exportExcel(response, list, "干预模式数据");
    }

    /**
     * 获取干预模式详细信息
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(interventionModeService.selectInterventionModeById(id));
    }

    /**
     * 新增干预模式
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:add')")
    @Log(title = "干预模式", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody InterventionMode interventionMode) {
        return toAjax(interventionModeService.insertInterventionMode(interventionMode));
    }

    /**
     * 修改干预模式
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:edit')")
    @Log(title = "干预模式", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody InterventionMode interventionMode) {
        return toAjax(interventionModeService.updateInterventionMode(interventionMode));
    }

    /**
     * 删除干预模式
     */
    @PreAuthorize("@ss.hasPermi('mode:mode:remove')")
    @Log(title = "干预模式", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(interventionModeService.deleteInterventionModeByIds(ids));
    }
}
