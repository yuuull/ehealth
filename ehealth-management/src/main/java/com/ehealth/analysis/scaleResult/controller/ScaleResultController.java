package com.ehealth.analysis.scaleResult.controller;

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
import com.ehealth.analysis.scaleResult.domain.ScaleResult;
import com.ehealth.analysis.scaleResult.service.IScaleResultService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 加权得分Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/scaleResult/scaleResult")
public class ScaleResultController extends BaseController {
    @Autowired
    private IScaleResultService scaleResultService;

    /**
     * 查询加权得分列表
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:list')")
    @GetMapping("/list")
    public TableDataInfo list(ScaleResult scaleResult) {
        startPage();
        List<ScaleResult> list = scaleResultService.selectScaleResultList(scaleResult);
        return getDataTable(list);
    }

    /**
     * 导出加权得分列表
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:export')")
    @Log(title = "加权得分", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ScaleResult scaleResult) {
        List<ScaleResult> list = scaleResultService.selectScaleResultList(scaleResult);
        ExcelUtil<ScaleResult> util = new ExcelUtil<ScaleResult>(ScaleResult.class);
        util.exportExcel(response, list, "加权得分数据");
    }

    /**
     * 获取加权得分详细信息
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(scaleResultService.selectScaleResultById(id));
    }

    /**
     * 新增加权得分
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:add')")
    @Log(title = "加权得分", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ScaleResult scaleResult) {
        return toAjax(scaleResultService.insertScaleResult(scaleResult));
    }

    /**
     * 修改加权得分
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:edit')")
    @Log(title = "加权得分", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ScaleResult scaleResult) {
        return toAjax(scaleResultService.updateScaleResult(scaleResult));
    }

    /**
     * 删除加权得分
     */
    @PreAuthorize("@ss.hasPermi('scaleResult:scaleResult:remove')")
    @Log(title = "加权得分", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(scaleResultService.deleteScaleResultByIds(ids));
    }
}
