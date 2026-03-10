package com.ehealth.questionnaire.questionnaire.controller;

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
import com.ehealth.questionnaire.questionnaire.domain.Questionnaire;
import com.ehealth.questionnaire.questionnaire.service.IQuestionnaireService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 问头管理Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/questionnaire/questionnaire")
public class QuestionnaireController extends BaseController {
    @Autowired
    private IQuestionnaireService questionnaireService;

    /**
     * 查询问头管理列表
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:list')")
    @GetMapping("/list")
    public TableDataInfo list(Questionnaire questionnaire) {
        startPage();
        List<Questionnaire> list = questionnaireService.selectQuestionnaireList(questionnaire);
        return getDataTable(list);
    }

    /**
     * 导出问头管理列表
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:export')")
    @Log(title = "问头管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Questionnaire questionnaire) {
        List<Questionnaire> list = questionnaireService.selectQuestionnaireList(questionnaire);
        ExcelUtil<Questionnaire> util = new ExcelUtil<Questionnaire>(Questionnaire.class);
        util.exportExcel(response, list, "问头管理数据");
    }

    /**
     * 获取问头管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(questionnaireService.selectQuestionnaireById(id));
    }

    /**
     * 新增问头管理
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:add')")
    @Log(title = "问头管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Questionnaire questionnaire) {
        return toAjax(questionnaireService.insertQuestionnaire(questionnaire));
    }

    /**
     * 修改问头管理
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:edit')")
    @Log(title = "问头管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Questionnaire questionnaire) {
        return toAjax(questionnaireService.updateQuestionnaire(questionnaire));
    }

    /**
     * 删除问头管理
     */
    @PreAuthorize("@ss.hasPermi('questionnaire:questionnaire:remove')")
    @Log(title = "问头管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(questionnaireService.deleteQuestionnaireByIds(ids));
    }
}
