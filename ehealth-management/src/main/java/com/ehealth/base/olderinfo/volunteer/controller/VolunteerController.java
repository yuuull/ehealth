package com.ehealth.base.olderinfo.volunteer.controller;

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
import com.ehealth.base.olderinfo.volunteer.domain.Volunteer;
import com.ehealth.base.olderinfo.volunteer.service.IVolunteerService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 志愿信息Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/volunteer/volunteer")
public class VolunteerController extends BaseController {
    @Autowired
    private IVolunteerService volunteerService;

    /**
     * 查询志愿信息列表
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:list')")
    @GetMapping("/list")
    public TableDataInfo list(Volunteer volunteer) {
        startPage();
        List<Volunteer> list = volunteerService.selectVolunteerList(volunteer);
        return getDataTable(list);
    }

    /**
     * 导出志愿信息列表
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:export')")
    @Log(title = "志愿信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Volunteer volunteer) {
        List<Volunteer> list = volunteerService.selectVolunteerList(volunteer);
        ExcelUtil<Volunteer> util = new ExcelUtil<Volunteer>(Volunteer.class);
        util.exportExcel(response, list, "志愿信息数据");
    }

    /**
     * 获取志愿信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(volunteerService.selectVolunteerById(id));
    }

    /**
     * 新增志愿信息
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:add')")
    @Log(title = "志愿信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Volunteer volunteer) {
        return toAjax(volunteerService.insertVolunteer(volunteer));
    }

    /**
     * 修改志愿信息
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:edit')")
    @Log(title = "志愿信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Volunteer volunteer) {
        return toAjax(volunteerService.updateVolunteer(volunteer));
    }

    /**
     * 删除志愿信息
     */
    @PreAuthorize("@ss.hasPermi('volunteer:volunteer:remove')")
    @Log(title = "志愿信息", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(volunteerService.deleteVolunteerByIds(ids));
    }
}
