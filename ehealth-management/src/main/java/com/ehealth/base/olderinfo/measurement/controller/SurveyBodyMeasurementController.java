package com.ehealth.base.olderinfo.measurement.controller;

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
import com.ehealth.base.olderinfo.measurement.domain.SurveyBodyMeasurement;
import com.ehealth.base.olderinfo.measurement.service.ISurveyBodyMeasurementService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 身体状态Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/measurement/measurement")
public class SurveyBodyMeasurementController extends BaseController {
    @Autowired
    private ISurveyBodyMeasurementService surveyBodyMeasurementService;

    /**
     * 查询身体状态列表
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:list')")
    @GetMapping("/list")
    public TableDataInfo list(SurveyBodyMeasurement surveyBodyMeasurement) {
        startPage();
        List<SurveyBodyMeasurement> list = surveyBodyMeasurementService.selectSurveyBodyMeasurementList(surveyBodyMeasurement);
        return getDataTable(list);
    }

    /**
     * 导出身体状态列表
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:export')")
    @Log(title = "身体状态", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, SurveyBodyMeasurement surveyBodyMeasurement) {
        List<SurveyBodyMeasurement> list = surveyBodyMeasurementService.selectSurveyBodyMeasurementList(surveyBodyMeasurement);
        ExcelUtil<SurveyBodyMeasurement> util = new ExcelUtil<SurveyBodyMeasurement>(SurveyBodyMeasurement.class);
        util.exportExcel(response, list, "身体状态数据");
    }

    /**
     * 获取身体状态详细信息
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(surveyBodyMeasurementService.selectSurveyBodyMeasurementById(id));
    }

    /**
     * 新增身体状态
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:add')")
    @Log(title = "身体状态", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody SurveyBodyMeasurement surveyBodyMeasurement) {
        return toAjax(surveyBodyMeasurementService.insertSurveyBodyMeasurement(surveyBodyMeasurement));
    }

    /**
     * 修改身体状态
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:edit')")
    @Log(title = "身体状态", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody SurveyBodyMeasurement surveyBodyMeasurement) {
        return toAjax(surveyBodyMeasurementService.updateSurveyBodyMeasurement(surveyBodyMeasurement));
    }

    /**
     * 删除身体状态
     */
    @PreAuthorize("@ss.hasPermi('measurement:measurement:remove')")
    @Log(title = "身体状态", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(surveyBodyMeasurementService.deleteSurveyBodyMeasurementByIds(ids));
    }
}
