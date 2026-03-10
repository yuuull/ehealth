package com.ehealth.base.simpleUser.controller;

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
import com.ehealth.base.simpleUser.domain.SimpleUser;
import com.ehealth.base.simpleUser.service.ISimpleUserService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 极简用户Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/simpleUser/simpleUser")
public class SimpleUserController extends BaseController {
    @Autowired
    private ISimpleUserService simpleUserService;

    /**
     * 查询极简用户列表
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:list')")
    @GetMapping("/list")
    public TableDataInfo list(SimpleUser simpleUser) {
        startPage();
        List<SimpleUser> list = simpleUserService.selectSimpleUserList(simpleUser);
        return getDataTable(list);
    }

    /**
     * 导出极简用户列表
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:export')")
    @Log(title = "极简用户", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SimpleUser simpleUser) {
        List<SimpleUser> list = simpleUserService.selectSimpleUserList(simpleUser);
        ExcelUtil<SimpleUser> util = new ExcelUtil<SimpleUser>(SimpleUser.class);
        util.exportExcel(response, list, "极简用户数据");
    }

    /**
     * 获取极简用户详细信息
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(simpleUserService.selectSimpleUserById(id));
    }

    /**
     * 新增极简用户
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:add')")
    @Log(title = "极简用户", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SimpleUser simpleUser) {
        return toAjax(simpleUserService.insertSimpleUser(simpleUser));
    }

    /**
     * 修改极简用户
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:edit')")
    @Log(title = "极简用户", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SimpleUser simpleUser) {
        return toAjax(simpleUserService.updateSimpleUser(simpleUser));
    }

    /**
     * 删除极简用户
     */
    @PreAuthorize("@ss.hasPermi('simpleUser:simpleUser:remove')")
    @Log(title = "极简用户", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(simpleUserService.deleteSimpleUserByIds(ids));
    }
}
