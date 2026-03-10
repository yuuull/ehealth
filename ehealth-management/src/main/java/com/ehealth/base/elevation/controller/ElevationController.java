package com.ehealth.base.elevation.controller;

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
import com.ehealth.base.elevation.domain.Elevation;
import com.ehealth.base.elevation.service.IElevationService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 四省海拔Controller
 *
 * @author mqy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/elevation/elevation")
public class ElevationController extends BaseController {
    @Autowired
    private IElevationService elevationService;

    /**
     * 查询四省海拔列表
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:list')")
    @GetMapping("/list")
    public TableDataInfo list(Elevation elevation) {
        startPage();
        List<Elevation> list = elevationService.selectElevationList(elevation);
        return getDataTable(list);
    }

    /**
     * 导出四省海拔列表
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:export')")
    @Log(title = "四省海拔", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Elevation elevation) {
        List<Elevation> list = elevationService.selectElevationList(elevation);
        ExcelUtil<Elevation> util = new ExcelUtil<Elevation>(Elevation.class);
        util.exportExcel(response, list, "四省海拔数据");
    }

    /**
     * 获取四省海拔详细信息
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(elevationService.selectElevationById(id));
    }

    /**
     * 新增四省海拔
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:add')")
    @Log(title = "四省海拔", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Elevation elevation) {
        return toAjax(elevationService.insertElevation(elevation));
    }

    /**
     * 修改四省海拔
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:edit')")
    @Log(title = "四省海拔", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Elevation elevation) {
        return toAjax(elevationService.updateElevation(elevation));
    }

    /**
     * 删除四省海拔
     */
    @PreAuthorize("@ss.hasPermi('elevation:elevation:remove')")
    @Log(title = "四省海拔", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(elevationService.deleteElevationByIds(ids));
    }
}
