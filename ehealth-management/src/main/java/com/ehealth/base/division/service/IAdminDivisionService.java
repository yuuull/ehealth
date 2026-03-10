package com.ehealth.base.division.service;

import java.util.List;

import com.ehealth.base.division.domain.AdminDivision;

/**
 * 行政区划Service接口
 *
 * @author mqy
 * @date 2025-12-03
 */
public interface IAdminDivisionService {
    /**
     * 查询行政区划
     *
     * @param id 行政区划主键
     * @return 行政区划
     */
    public AdminDivision selectAdminDivisionById(Long id);

    /**
     * 查询行政区划列表
     *
     * @param adminDivision 行政区划
     * @return 行政区划集合
     */
    public List<AdminDivision> selectAdminDivisionList(AdminDivision adminDivision);

    /**
     * 新增行政区划
     *
     * @param adminDivision 行政区划
     * @return 结果
     */
    public int insertAdminDivision(AdminDivision adminDivision);

    /**
     * 修改行政区划
     *
     * @param adminDivision 行政区划
     * @return 结果
     */
    public int updateAdminDivision(AdminDivision adminDivision);

    /**
     * 批量删除行政区划
     *
     * @param ids 需要删除的行政区划主键集合
     * @return 结果
     */
    public int deleteAdminDivisionByIds(Long[] ids);

    /**
     * 删除行政区划信息
     *
     * @param id 行政区划主键
     * @return 结果
     */
    public int deleteAdminDivisionById(Long id);
}
