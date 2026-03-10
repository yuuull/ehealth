package com.ehealth.base.olderinfo.healthRelated.controller;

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
import com.ehealth.base.olderinfo.healthRelated.domain.SurveyHealthRelated;
import com.ehealth.base.olderinfo.healthRelated.service.ISurveyHealthRelatedService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 健康相关Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/healthRelated/healthRelated")
public class SurveyHealthRelatedController extends BaseController {
    @Autowired
    private ISurveyHealthRelatedService surveyHealthRelatedService;

    /**
     * 查询健康相关列表
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:list')")
    @GetMapping("/list")
    public TableDataInfo list(SurveyHealthRelated surveyHealthRelated) {
        startPage();
        List<SurveyHealthRelated> list = surveyHealthRelatedService.selectSurveyHealthRelatedList(surveyHealthRelated);
        return getDataTable(list);
    }

    /**
     * 导出健康相关列表
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:export')")
    @Log(title = "健康相关", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SurveyHealthRelated surveyHealthRelated) {
        List<SurveyHealthRelated> list = surveyHealthRelatedService.selectSurveyHealthRelatedList(surveyHealthRelated);
        ExcelUtil<SurveyHealthRelated> util = new ExcelUtil<SurveyHealthRelated>(SurveyHealthRelated.class);
        util.exportExcel(response, list, "健康相关数据");
    }

    /**
     * 获取健康相关详细信息
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(surveyHealthRelatedService.selectSurveyHealthRelatedById(id));
    }

    /**
     * 新增健康相关
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:add')")
    @Log(title = "健康相关", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SurveyHealthRelated surveyHealthRelated) {
        return toAjax(surveyHealthRelatedService.insertSurveyHealthRelated(surveyHealthRelated));
    }

    /**
     * 修改健康相关
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:edit')")
    @Log(title = "健康相关", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SurveyHealthRelated surveyHealthRelated) {
        return toAjax(surveyHealthRelatedService.updateSurveyHealthRelated(surveyHealthRelated));
    }

    /**
     * 删除健康相关
     */
    @PreAuthorize("@ss.hasPermi('healthRelated:healthRelated:remove')")
    @Log(title = "健康相关", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(surveyHealthRelatedService.deleteSurveyHealthRelatedByIds(ids));
    }
}
