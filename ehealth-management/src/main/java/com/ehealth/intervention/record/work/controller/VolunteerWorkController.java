package com.ehealth.intervention.record.work.controller;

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
import com.ehealth.intervention.record.work.domain.VolunteerWork;
import com.ehealth.intervention.record.work.service.IVolunteerWorkService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 志愿工量Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/work/work")
public class VolunteerWorkController extends BaseController {
    @Autowired
    private IVolunteerWorkService volunteerWorkService;

    /**
     * 查询志愿工量列表
     */
    @PreAuthorize("@ss.hasPermi('work:work:list')")
    @GetMapping("/list")
    public TableDataInfo list(VolunteerWork volunteerWork) {
        startPage();
        List<VolunteerWork> list = volunteerWorkService.selectVolunteerWorkList(volunteerWork);
        return getDataTable(list);
    }

    /**
     * 导出志愿工量列表
     */
    @PreAuthorize("@ss.hasPermi('work:work:export')")
    @Log(title = "志愿工量", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, VolunteerWork volunteerWork) {
        List<VolunteerWork> list = volunteerWorkService.selectVolunteerWorkList(volunteerWork);
        ExcelUtil<VolunteerWork> util = new ExcelUtil<VolunteerWork>(VolunteerWork.class);
        util.exportExcel(response, list, "志愿工量数据");
    }

    /**
     * 获取志愿工量详细信息
     */
    @PreAuthorize("@ss.hasPermi('work:work:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(volunteerWorkService.selectVolunteerWorkById(id));
    }

    /**
     * 新增志愿工量
     */
    @PreAuthorize("@ss.hasPermi('work:work:add')")
    @Log(title = "志愿工量", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody VolunteerWork volunteerWork) {
        return toAjax(volunteerWorkService.insertVolunteerWork(volunteerWork));
    }

    /**
     * 修改志愿工量
     */
    @PreAuthorize("@ss.hasPermi('work:work:edit')")
    @Log(title = "志愿工量", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody VolunteerWork volunteerWork) {
        return toAjax(volunteerWorkService.updateVolunteerWork(volunteerWork));
    }

    /**
     * 删除志愿工量
     */
    @PreAuthorize("@ss.hasPermi('work:work:remove')")
    @Log(title = "志愿工量", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(volunteerWorkService.deleteVolunteerWorkByIds(ids));
    }
}
