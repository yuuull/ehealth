package com.ehealth.base.olderinfo.medicalHistory.controller;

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
import com.ehealth.base.olderinfo.medicalHistory.domain.SurveyMedicalHistory;
import com.ehealth.base.olderinfo.medicalHistory.service.ISurveyMedicalHistoryService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 病史信息Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/medicalHistory/medicalHistory")
public class SurveyMedicalHistoryController extends BaseController {
    @Autowired
    private ISurveyMedicalHistoryService surveyMedicalHistoryService;

    /**
     * 查询病史信息列表
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:list')")
    @GetMapping("/list")
    public TableDataInfo list(SurveyMedicalHistory surveyMedicalHistory) {
        startPage();
        List<SurveyMedicalHistory> list = surveyMedicalHistoryService.selectSurveyMedicalHistoryList(surveyMedicalHistory);
        return getDataTable(list);
    }

    /**
     * 导出病史信息列表
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:export')")
    @Log(title = "病史信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SurveyMedicalHistory surveyMedicalHistory) {
        List<SurveyMedicalHistory> list = surveyMedicalHistoryService.selectSurveyMedicalHistoryList(surveyMedicalHistory);
        ExcelUtil<SurveyMedicalHistory> util = new ExcelUtil<SurveyMedicalHistory>(SurveyMedicalHistory.class);
        util.exportExcel(response, list, "病史信息数据");
    }

    /**
     * 获取病史信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(surveyMedicalHistoryService.selectSurveyMedicalHistoryById(id));
    }

    /**
     * 新增病史信息
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:add')")
    @Log(title = "病史信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SurveyMedicalHistory surveyMedicalHistory) {
        return toAjax(surveyMedicalHistoryService.insertSurveyMedicalHistory(surveyMedicalHistory));
    }

    /**
     * 修改病史信息
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:edit')")
    @Log(title = "病史信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SurveyMedicalHistory surveyMedicalHistory) {
        return toAjax(surveyMedicalHistoryService.updateSurveyMedicalHistory(surveyMedicalHistory));
    }

    /**
     * 删除病史信息
     */
    @PreAuthorize("@ss.hasPermi('medicalHistory:medicalHistory:remove')")
    @Log(title = "病史信息", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(surveyMedicalHistoryService.deleteSurveyMedicalHistoryByIds(ids));
    }
}
