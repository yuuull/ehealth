package com.ehealth.base.olderinfo.volunteer.service.impl;

import java.util.List;

import com.ehealth.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.volunteer.mapper.VolunteerMapper;
import com.ehealth.base.olderinfo.volunteer.domain.Volunteer;
import com.ehealth.base.olderinfo.volunteer.service.IVolunteerService;

/**
 * 志愿信息Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class VolunteerServiceImpl implements IVolunteerService {
    @Autowired
    private VolunteerMapper volunteerMapper;

    /**
     * 查询志愿信息
     *
     * @param id 志愿信息主键
     * @return 志愿信息
     */
    @Override
    public Volunteer selectVolunteerById(Long id) {
        return volunteerMapper.selectVolunteerById(id);
    }

    /**
     * 查询志愿信息列表
     *
     * @param volunteer 志愿信息
     * @return 志愿信息
     */
    @Override
    public List<Volunteer> selectVolunteerList(Volunteer volunteer) {
        return volunteerMapper.selectVolunteerList(volunteer);
    }

    /**
     * 新增志愿信息
     *
     * @param volunteer 志愿信息
     * @return 结果
     */
    @Override
    public int insertVolunteer(Volunteer volunteer) {
        volunteer.setCreateTime(DateUtils.getNowDate());
        return volunteerMapper.insertVolunteer(volunteer);
    }

    /**
     * 修改志愿信息
     *
     * @param volunteer 志愿信息
     * @return 结果
     */
    @Override
    public int updateVolunteer(Volunteer volunteer) {
        return volunteerMapper.updateVolunteer(volunteer);
    }

    /**
     * 批量删除志愿信息
     *
     * @param ids 需要删除的志愿信息主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerByIds(Long[] ids) {
        return volunteerMapper.deleteVolunteerByIds(ids);
    }

    /**
     * 删除志愿信息信息
     *
     * @param id 志愿信息主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerById(Long id) {
        return volunteerMapper.deleteVolunteerById(id);
    }
}
