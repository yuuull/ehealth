package com.ehealth.base.olderinfo.expert.controller;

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
import com.ehealth.base.olderinfo.expert.domain.Expert;
import com.ehealth.base.olderinfo.expert.service.IExpertService;
import com.ehealth.common.utils.poi.ExcelUtil;
import com.ehealth.common.core.page.TableDataInfo;

/**
 * 专家信息Controller
 *
 * @author zxy
 * @date 2025-12-03
 */
@RestController
@RequestMapping("/expert/expert")
public class ExpertController extends BaseController {
    @Autowired
    private IExpertService expertService;

    /**
     * 查询专家信息列表
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:list')")
    @GetMapping("/list")
    public TableDataInfo list(Expert expert) {
        startPage();
        List<Expert> list = expertService.selectExpertList(expert);
        return getDataTable(list);
    }

    /**
     * 导出专家信息列表
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:export')")
    @Log(title = "专家信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Expert expert) {
        List<Expert> list = expertService.selectExpertList(expert);
        ExcelUtil<Expert> util = new ExcelUtil<Expert>(Expert.class);
        util.exportExcel(response, list, "专家信息数据");
    }

    /**
     * 获取专家信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id) {
        return success(expertService.selectExpertById(id));
    }

    /**
     * 新增专家信息
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:add')")
    @Log(title = "专家信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Expert expert) {
        return toAjax(expertService.insertExpert(expert));
    }

    /**
     * 修改专家信息
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:edit')")
    @Log(title = "专家信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Expert expert) {
        return toAjax(expertService.updateExpert(expert));
    }

    /**
     * 删除专家信息
     */
    @PreAuthorize("@ss.hasPermi('expert:expert:remove')")
    @Log(title = "专家信息", businessType = BusinessType.DELETE)
    @DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids) {
        return toAjax(expertService.deleteExpertByIds(ids));
    }
}
