package com.ehealth.intervention.record.work.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.intervention.record.work.mapper.VolunteerWorkMapper;
import com.ehealth.intervention.record.work.domain.VolunteerWork;
import com.ehealth.intervention.record.work.service.IVolunteerWorkService;

/**
 * 志愿工量Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class VolunteerWorkServiceImpl implements IVolunteerWorkService {
    @Autowired
    private VolunteerWorkMapper volunteerWorkMapper;

    /**
     * 查询志愿工量
     *
     * @param id 志愿工量主键
     * @return 志愿工量
     */
    @Override
    public VolunteerWork selectVolunteerWorkById(Long id) {
        return volunteerWorkMapper.selectVolunteerWorkById(id);
    }

    /**
     * 查询志愿工量列表
     *
     * @param volunteerWork 志愿工量
     * @return 志愿工量
     */
    @Override
    public List<VolunteerWork> selectVolunteerWorkList(VolunteerWork volunteerWork) {
        return volunteerWorkMapper.selectVolunteerWorkList(volunteerWork);
    }

    /**
     * 新增志愿工量
     *
     * @param volunteerWork 志愿工量
     * @return 结果
     */
    @Override
    public int insertVolunteerWork(VolunteerWork volunteerWork) {
        return volunteerWorkMapper.insertVolunteerWork(volunteerWork);
    }

    /**
     * 修改志愿工量
     *
     * @param volunteerWork 志愿工量
     * @return 结果
     */
    @Override
    public int updateVolunteerWork(VolunteerWork volunteerWork) {
        return volunteerWorkMapper.updateVolunteerWork(volunteerWork);
    }

    /**
     * 批量删除志愿工量
     *
     * @param ids 需要删除的志愿工量主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerWorkByIds(Long[] ids) {
        return volunteerWorkMapper.deleteVolunteerWorkByIds(ids);
    }

    /**
     * 删除志愿工量信息
     *
     * @param id 志愿工量主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerWorkById(Long id) {
        return volunteerWorkMapper.deleteVolunteerWorkById(id);
    }
}
