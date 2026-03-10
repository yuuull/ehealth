package com.ehealth.base.division.controller;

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
import com.ehealth.base.division.domain.AdminDivision;
import com.ehealth.base.division.service.IAdminDivisionService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 行政区划Controller
 *
 * @author mqy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/division/division")
public class AdminDivisionController extends BaseController {
    @Autowired
    private IAdminDivisionService adminDivisionService;

    /**
     * 查询行政区划列表
     */
    @PreAuthorize("@ss.hasPermi('division:division:list')")
    @GetMapping("/list")
    public TableDataInfo list(AdminDivision adminDivision) {
        startPage();
        List<AdminDivision> list = adminDivisionService.selectAdminDivisionList(adminDivision);
        return getDataTable(list);
    }

    /**
     * 导出行政区划列表
     */
    @PreAuthorize("@ss.hasPermi('division:division:export')")
    @Log(title = "行政区划", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, AdminDivision adminDivision) {
        List<AdminDivision> list = adminDivisionService.selectAdminDivisionList(adminDivision);
        ExcelUtil<AdminDivision> util = new ExcelUtil<AdminDivision>(AdminDivision.class);
        util.exportExcel(response, list, "行政区划数据");
    }

    /**
     * 获取行政区划详细信息
     */
    @PreAuthorize("@ss.hasPermi('division:division:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(adminDivisionService.selectAdminDivisionById(id));
    }

    /**
     * 新增行政区划
     */
    @PreAuthorize("@ss.hasPermi('division:division:add')")
    @Log(title = "行政区划", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody AdminDivision adminDivision) {
        return toAjax(adminDivisionService.insertAdminDivision(adminDivision));
    }

    /**
     * 修改行政区划
     */
    @PreAuthorize("@ss.hasPermi('division:division:edit')")
    @Log(title = "行政区划", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody AdminDivision adminDivision) {
        return toAjax(adminDivisionService.updateAdminDivision(adminDivision));
    }

    /**
     * 删除行政区划
     */
    @PreAuthorize("@ss.hasPermi('division:division:remove')")
    @Log(title = "行政区划", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(adminDivisionService.deleteAdminDivisionByIds(ids));
    }
}
