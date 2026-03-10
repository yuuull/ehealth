package com.ehealth.scaleManagement.score.controller;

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
import com.ehealth.scaleManagement.score.domain.OptionScore;
import com.ehealth.scaleManagement.score.service.IOptionScoreService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 得分管理Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/score/score")
public class OptionScoreController extends BaseController {
    @Autowired
    private IOptionScoreService optionScoreService;

    /**
     * 查询得分管理列表
     */
    @PreAuthorize("@ss.hasPermi('score:score:list')")
    @GetMapping("/list")
    public TableDataInfo list(OptionScore optionScore) {
        startPage();
        List<OptionScore> list = optionScoreService.selectOptionScoreList(optionScore);
        return getDataTable(list);
    }

    /**
     * 导出得分管理列表
     */
    @PreAuthorize("@ss.hasPermi('score:score:export')")
    @Log(title = "得分管理", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, OptionScore optionScore) {
        List<OptionScore> list = optionScoreService.selectOptionScoreList(optionScore);
        ExcelUtil<OptionScore> util = new ExcelUtil<OptionScore>(OptionScore.class);
        util.exportExcel(response, list, "得分管理数据");
    }

    /**
     * 获取得分管理详细信息
     */
    @PreAuthorize("@ss.hasPermi('score:score:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(optionScoreService.selectOptionScoreById(id));
    }

    /**
     * 新增得分管理
     */
    @PreAuthorize("@ss.hasPermi('score:score:add')")
    @Log(title = "得分管理", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody OptionScore optionScore) {
        return toAjax(optionScoreService.insertOptionScore(optionScore));
    }

    /**
     * 修改得分管理
     */
    @PreAuthorize("@ss.hasPermi('score:score:edit')")
    @Log(title = "得分管理", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody OptionScore optionScore) {
        return toAjax(optionScoreService.updateOptionScore(optionScore));
    }

    /**
     * 删除得分管理
     */
    @PreAuthorize("@ss.hasPermi('score:score:remove')")
    @Log(title = "得分管理", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(optionScoreService.deleteOptionScoreByIds(ids));
    }
}
