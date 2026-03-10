package com.ehealth.scaleManagement.scale.controller;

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
import com.ehealth.scaleManagement.scale.domain.Scale;
import com.ehealth.scaleManagement.scale.service.IScaleService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 量头管理Controller
 *
 * @author zxy
 * @date 2025-12-01
 */
@RestController
@RequestMapping("/scale/scale")
public class ScaleController extends BaseController {
    @Autowired
    private IScaleService scaleService;

    /**
     * 查询量头管理列表
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:list')")
    @GetMapping("/list")
    public TableDataInfo list(Scale scale) {
        startPage();
        List<Scale> list = scaleService.selectScaleList(scale);
        return getDataTable(list);
    }

    /**
     * 导出量头管理列表
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:export')")
    @Log(title = "量头管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Scale scale) {
        List<Scale> list = scaleService.selectScaleList(scale);
        ExcelUtil<Scale> util = new ExcelUtil<Scale>(Scale.class);
        util.exportExcel(response, list, "量头管理数据");
    }

    /**
     * 获取量头管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(scaleService.selectScaleById(id));
    }

    /**
     * 新增量头管理
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:add')")
    @Log(title = "量头管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Scale scale) {
        return toAjax(scaleService.insertScale(scale));
    }

    /**
     * 修改量头管理
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:edit')")
    @Log(title = "量头管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Scale scale) {
        return toAjax(scaleService.updateScale(scale));
    }

    /**
     * 删除量头管理
     */
    @PreAuthorize("@ss.hasPermi('scale:scale:remove')")
    @Log(title = "量头管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(scaleService.deleteScaleByIds(ids));
    }
}
