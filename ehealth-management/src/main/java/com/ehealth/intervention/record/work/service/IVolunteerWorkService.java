package com.ehealth.intervention.record.work.service;

import java.util.List;

import com.ehealth.intervention.record.work.domain.VolunteerWork;

/**
 * 志愿工量Service接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface IVolunteerWorkService {
    /**
     * 查询志愿工量
     *
     * @param id 志愿工量主键
     * @return 志愿工量
     */
    public VolunteerWork selectVolunteerWorkById(Long id);

    /**
     * 查询志愿工量列表
     *
     * @param volunteerWork 志愿工量
     * @return 志愿工量集合
     */
    public List<VolunteerWork> selectVolunteerWorkList(VolunteerWork volunteerWork);

    /**
     * 新增志愿工量
     *
     * @param volunteerWork 志愿工量
     * @return 结果
     */
    public int insertVolunteerWork(VolunteerWork volunteerWork);

    /**
     * 修改志愿工量
     *
     * @param volunteerWork 志愿工量
     * @return 结果
     */
    public int updateVolunteerWork(VolunteerWork volunteerWork);

    /**
     * 批量删除志愿工量
     *
     * @param ids 需要删除的志愿工量主键集合
     * @return 结果
     */
    public int deleteVolunteerWorkByIds(Long[] ids);

    /**
     * 删除志愿工量信息
     *
     * @param id 志愿工量主键
     * @return 结果
     */
    public int deleteVolunteerWorkById(Long id);
}
