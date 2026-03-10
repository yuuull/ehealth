package com.ehealth.base.olderinfo.lifestyle.controller;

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
import com.ehealth.base.olderinfo.lifestyle.domain.SurveyLifestyle;
import com.ehealth.base.olderinfo.lifestyle.service.ISurveyLifestyleService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 生活习惯Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/lifestyle/lifestyle")
public class SurveyLifestyleController extends BaseController {
    @Autowired
    private ISurveyLifestyleService surveyLifestyleService;

    /**
     * 查询生活习惯列表
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:list')")
    @GetMapping("/list")
    public TableDataInfo list(SurveyLifestyle surveyLifestyle) {
        startPage();
        List<SurveyLifestyle> list = surveyLifestyleService.selectSurveyLifestyleList(surveyLifestyle);
        return getDataTable(list);
    }

    /**
     * 导出生活习惯列表
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:export')")
    @Log(title = "生活习惯", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SurveyLifestyle surveyLifestyle) {
        List<SurveyLifestyle> list = surveyLifestyleService.selectSurveyLifestyleList(surveyLifestyle);
        ExcelUtil<SurveyLifestyle> util = new ExcelUtil<SurveyLifestyle>(SurveyLifestyle.class);
        util.exportExcel(response, list, "生活习惯数据");
    }

    /**
     * 获取生活习惯详细信息
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(surveyLifestyleService.selectSurveyLifestyleById(id));
    }

    /**
     * 新增生活习惯
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:add')")
    @Log(title = "生活习惯", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SurveyLifestyle surveyLifestyle) {
        return toAjax(surveyLifestyleService.insertSurveyLifestyle(surveyLifestyle));
    }

    /**
     * 修改生活习惯
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:edit')")
    @Log(title = "生活习惯", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SurveyLifestyle surveyLifestyle) {
        return toAjax(surveyLifestyleService.updateSurveyLifestyle(surveyLifestyle));
    }

    /**
     * 删除生活习惯
     */
    @PreAuthorize("@ss.hasPermi('lifestyle:lifestyle:remove')")
    @Log(title = "生活习惯", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(surveyLifestyleService.deleteSurveyLifestyleByIds(ids));
    }
}
