package com.ehealth.base.olderinfo.surveyUser.controller;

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
import com.ehealth.base.olderinfo.surveyUser.domain.SurveyUser;
import com.ehealth.base.olderinfo.surveyUser.service.ISurveyUserService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 基本信息Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/surveyUser/surveyUser")
public class SurveyUserController extends BaseController {
    @Autowired
    private ISurveyUserService surveyUserService;

    /**
     * 查询基本信息列表
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:list')")
    @GetMapping("/list")
    public TableDataInfo list(SurveyUser surveyUser) {
        startPage();
        List<SurveyUser> list = surveyUserService.selectSurveyUserList(surveyUser);
        return getDataTable(list);
    }

    /**
     * 导出基本信息列表
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:export')")
    @Log(title = "基本信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SurveyUser surveyUser) {
        List<SurveyUser> list = surveyUserService.selectSurveyUserList(surveyUser);
        ExcelUtil<SurveyUser> util = new ExcelUtil<SurveyUser>(SurveyUser.class);
        util.exportExcel(response, list, "基本信息数据");
    }

    /**
     * 获取基本信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(surveyUserService.selectSurveyUserById(id));
    }

    /**
     * 新增基本信息
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:add')")
    @Log(title = "基本信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SurveyUser surveyUser) {
        return toAjax(surveyUserService.insertSurveyUser(surveyUser));
    }

    /**
     * 修改基本信息
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:edit')")
    @Log(title = "基本信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SurveyUser surveyUser) {
        return toAjax(surveyUserService.updateSurveyUser(surveyUser));
    }

    /**
     * 删除基本信息
     */
    @PreAuthorize("@ss.hasPermi('surveyUser:surveyUser:remove')")
    @Log(title = "基本信息", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(surveyUserService.deleteSurveyUserByIds(ids));
    }
}
