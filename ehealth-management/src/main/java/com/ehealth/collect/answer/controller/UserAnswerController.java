package com.ehealth.collect.answer.controller;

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
import com.ehealth.collect.answer.domain.UserAnswer;
import com.ehealth.collect.answer.service.IUserAnswerService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 答题记录Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/answer/answer")
public class UserAnswerController extends BaseController {
    @Autowired
    private IUserAnswerService userAnswerService;

    /**
     * 查询答题记录列表
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:list')")
    @GetMapping("/list")
    public TableDataInfo list(UserAnswer userAnswer) {
        startPage();
        List<UserAnswer> list = userAnswerService.selectUserAnswerList(userAnswer);
        return getDataTable(list);
    }

    /**
     * 导出答题记录列表
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:export')")
    @Log(title = "答题记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, UserAnswer userAnswer) {
        List<UserAnswer> list = userAnswerService.selectUserAnswerList(userAnswer);
        ExcelUtil<UserAnswer> util = new ExcelUtil<UserAnswer>(UserAnswer.class);
        util.exportExcel(response, list, "答题记录数据");
    }

    /**
     * 获取答题记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(userAnswerService.selectUserAnswerById(id));
    }

    /**
     * 新增答题记录
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:add')")
    @Log(title = "答题记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody UserAnswer userAnswer) {
        return toAjax(userAnswerService.insertUserAnswer(userAnswer));
    }

    /**
     * 修改答题记录
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:edit')")
    @Log(title = "答题记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody UserAnswer userAnswer) {
        return toAjax(userAnswerService.updateUserAnswer(userAnswer));
    }

    /**
     * 删除答题记录
     */
    @PreAuthorize("@ss.hasPermi('answer:answer:remove')")
    @Log(title = "答题记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(userAnswerService.deleteUserAnswerByIds(ids));
    }
}
