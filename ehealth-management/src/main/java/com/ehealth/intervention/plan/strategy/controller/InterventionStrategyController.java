package com.ehealth.intervention.plan.strategy.controller;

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
import com.ehealth.intervention.plan.strategy.domain.InterventionStrategy;
import com.ehealth.intervention.plan.strategy.service.IInterventionStrategyService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 干预策略Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/strategy/strategy")
public class InterventionStrategyController extends BaseController {
    @Autowired
    private IInterventionStrategyService interventionStrategyService;

    /**
     * 查询干预策略列表
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:list')")
    @GetMapping("/list")
    public TableDataInfo list(InterventionStrategy interventionStrategy) {
        startPage();
        List<InterventionStrategy> list = interventionStrategyService.selectInterventionStrategyList(interventionStrategy);
        return getDataTable(list);
    }

    /**
     * 导出干预策略列表
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:export')")
    @Log(title = "干预策略", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, InterventionStrategy interventionStrategy) {
        List<InterventionStrategy> list = interventionStrategyService.selectInterventionStrategyList(interventionStrategy);
        ExcelUtil<InterventionStrategy> util = new ExcelUtil<InterventionStrategy>(InterventionStrategy.class);
        util.exportExcel(response, list, "干预策略数据");
    }

    /**
     * 获取干预策略详细信息
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(interventionStrategyService.selectInterventionStrategyById(id));
    }

    /**
     * 新增干预策略
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:add')")
    @Log(title = "干预策略", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody InterventionStrategy interventionStrategy) {
        return toAjax(interventionStrategyService.insertInterventionStrategy(interventionStrategy));
    }

    /**
     * 修改干预策略
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:edit')")
    @Log(title = "干预策略", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody InterventionStrategy interventionStrategy) {
        return toAjax(interventionStrategyService.updateInterventionStrategy(interventionStrategy));
    }

    /**
     * 删除干预策略
     */
    @PreAuthorize("@ss.hasPermi('strategy:strategy:remove')")
    @Log(title = "干预策略", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(interventionStrategyService.deleteInterventionStrategyByIds(ids));
    }
}
