package com.ehealth.intervention.record.guidance.controller;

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
import com.ehealth.intervention.record.guidance.domain.ExpertGuidance;
import com.ehealth.intervention.record.guidance.service.IExpertGuidanceService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 指导记录Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/guidance/guidance")
public class ExpertGuidanceController extends BaseController {
    @Autowired
    private IExpertGuidanceService expertGuidanceService;

    /**
     * 查询指导记录列表
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExpertGuidance expertGuidance) {
        startPage();
        List<ExpertGuidance> list = expertGuidanceService.selectExpertGuidanceList(expertGuidance);
        return getDataTable(list);
    }

    /**
     * 导出指导记录列表
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:export')")
    @Log(title = "指导记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExpertGuidance expertGuidance) {
        List<ExpertGuidance> list = expertGuidanceService.selectExpertGuidanceList(expertGuidance);
        ExcelUtil<ExpertGuidance> util = new ExcelUtil<ExpertGuidance>(ExpertGuidance.class);
        util.exportExcel(response, list, "指导记录数据");
    }

    /**
     * 获取指导记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(expertGuidanceService.selectExpertGuidanceById(id));
    }

    /**
     * 新增指导记录
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:add')")
    @Log(title = "指导记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExpertGuidance expertGuidance) {
        return toAjax(expertGuidanceService.insertExpertGuidance(expertGuidance));
    }

    /**
     * 修改指导记录
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:edit')")
    @Log(title = "指导记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExpertGuidance expertGuidance) {
        return toAjax(expertGuidanceService.updateExpertGuidance(expertGuidance));
    }

    /**
     * 删除指导记录
     */
    @PreAuthorize("@ss.hasPermi('guidance:guidance:remove')")
    @Log(title = "指导记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(expertGuidanceService.deleteExpertGuidanceByIds(ids));
    }
}
