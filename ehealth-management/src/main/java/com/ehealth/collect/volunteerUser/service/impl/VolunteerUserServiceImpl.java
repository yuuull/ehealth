package com.ehealth.collect.volunteerUser.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.collect.volunteerUser.mapper.VolunteerUserMapper;
import com.ehealth.collect.volunteerUser.domain.VolunteerUser;
import com.ehealth.collect.volunteerUser.service.IVolunteerUserService;

/**
 * 志愿关联Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class VolunteerUserServiceImpl implements IVolunteerUserService {
    @Autowired
    private VolunteerUserMapper volunteerUserMapper;

    /**
     * 查询志愿关联
     *
     * @param id 志愿关联主键
     * @return 志愿关联
     */
    @Override
    public VolunteerUser selectVolunteerUserById(Long id) {
        return volunteerUserMapper.selectVolunteerUserById(id);
    }

    /**
     * 查询志愿关联列表
     *
     * @param volunteerUser 志愿关联
     * @return 志愿关联
     */
    @Override
    public List<VolunteerUser> selectVolunteerUserList(VolunteerUser volunteerUser) {
        return volunteerUserMapper.selectVolunteerUserList(volunteerUser);
    }

    /**
     * 新增志愿关联
     *
     * @param volunteerUser 志愿关联
     * @return 结果
     */
    @Override
    public int insertVolunteerUser(VolunteerUser volunteerUser) {
        return volunteerUserMapper.insertVolunteerUser(volunteerUser);
    }

    /**
     * 修改志愿关联
     *
     * @param volunteerUser 志愿关联
     * @return 结果
     */
    @Override
    public int updateVolunteerUser(VolunteerUser volunteerUser) {
        return volunteerUserMapper.updateVolunteerUser(volunteerUser);
    }

    /**
     * 批量删除志愿关联
     *
     * @param ids 需要删除的志愿关联主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerUserByIds(Long[] ids) {
        return volunteerUserMapper.deleteVolunteerUserByIds(ids);
    }

    /**
     * 删除志愿关联信息
     *
     * @param id 志愿关联主键
     * @return 结果
     */
    @Override
    public int deleteVolunteerUserById(Long id) {
        return volunteerUserMapper.deleteVolunteerUserById(id);
    }
}
