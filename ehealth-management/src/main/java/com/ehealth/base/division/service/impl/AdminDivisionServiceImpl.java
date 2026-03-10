package com.ehealth.base.division.service.impl;

import java.util.List;

import com.ehealth.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.division.mapper.AdminDivisionMapper;
import com.ehealth.base.division.domain.AdminDivision;
import com.ehealth.base.division.service.IAdminDivisionService;

/**
 * 行政区划Service业务层处理
 *
 * @author mqy
 * @date 2025-12-03
 */
@Service
public class AdminDivisionServiceImpl implements IAdminDivisionService {
    @Autowired
    private AdminDivisionMapper adminDivisionMapper;

    /**
     * 查询行政区划
     *
     * @param id 行政区划主键
     * @return 行政区划
     */
    @Override
    public AdminDivision selectAdminDivisionById(Long id) {
        return adminDivisionMapper.selectAdminDivisionById(id);
    }

    /**
     * 查询行政区划列表
     *
     * @param adminDivision 行政区划
     * @return 行政区划
     */
    @Override
    public List<AdminDivision> selectAdminDivisionList(AdminDivision adminDivision) {
        return adminDivisionMapper.selectAdminDivisionList(adminDivision);
    }

    /**
     * 新增行政区划
     *
     * @param adminDivision 行政区划
     * @return 结果
     */
    @Override
    public int insertAdminDivision(AdminDivision adminDivision) {
        adminDivision.setCreateTime(DateUtils.getNowDate());
        return adminDivisionMapper.insertAdminDivision(adminDivision);
    }

    /**
     * 修改行政区划
     *
     * @param adminDivision 行政区划
     * @return 结果
     */
    @Override
    public int updateAdminDivision(AdminDivision adminDivision) {
        adminDivision.setUpdateTime(DateUtils.getNowDate());
        return adminDivisionMapper.updateAdminDivision(adminDivision);
    }

    /**
     * 批量删除行政区划
     *
     * @param ids 需要删除的行政区划主键
     * @return 结果
     */
    @Override
    public int deleteAdminDivisionByIds(Long[] ids) {
        return adminDivisionMapper.deleteAdminDivisionByIds(ids);
    }

    /**
     * 删除行政区划信息
     *
     * @param id 行政区划主键
     * @return 结果
     */
    @Override
    public int deleteAdminDivisionById(Long id) {
        return adminDivisionMapper.deleteAdminDivisionById(id);
    }
}
