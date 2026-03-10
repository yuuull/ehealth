package com.ehealth.collect.volunteerUser.controller;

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
import com.ehealth.collect.volunteerUser.domain.VolunteerUser;
import com.ehealth.collect.volunteerUser.service.IVolunteerUserService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 志愿关联Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/volunteerUser/volunteerUser")
public class VolunteerUserController extends BaseController {
    @Autowired
    private IVolunteerUserService volunteerUserService;

    /**
     * 查询志愿关联列表
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:list')")
    @GetMapping("/list")
    public TableDataInfo list(VolunteerUser volunteerUser) {
        startPage();
        List<VolunteerUser> list = volunteerUserService.selectVolunteerUserList(volunteerUser);
        return getDataTable(list);
    }

    /**
     * 导出志愿关联列表
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:export')")
    @Log(title = "志愿关联", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, VolunteerUser volunteerUser) {
        List<VolunteerUser> list = volunteerUserService.selectVolunteerUserList(volunteerUser);
        ExcelUtil<VolunteerUser> util = new ExcelUtil<VolunteerUser>(VolunteerUser.class);
        util.exportExcel(response, list, "志愿关联数据");
    }

    /**
     * 获取志愿关联详细信息
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(volunteerUserService.selectVolunteerUserById(id));
    }

    /**
     * 新增志愿关联
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:add')")
    @Log(title = "志愿关联", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody VolunteerUser volunteerUser) {
        return toAjax(volunteerUserService.insertVolunteerUser(volunteerUser));
    }

    /**
     * 修改志愿关联
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:edit')")
    @Log(title = "志愿关联", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody VolunteerUser volunteerUser) {
        return toAjax(volunteerUserService.updateVolunteerUser(volunteerUser));
    }

    /**
     * 删除志愿关联
     */
    @PreAuthorize("@ss.hasPermi('volunteerUser:volunteerUser:remove')")
    @Log(title = "志愿关联", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(volunteerUserService.deleteVolunteerUserByIds(ids));
    }
}
