package com.ehealth.collect.volunteerUser.mapper;

import java.util.List;

import com.ehealth.collect.volunteerUser.domain.VolunteerUser;

/**
 * 志愿关联Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface VolunteerUserMapper {
    /**
     * 查询志愿关联
     *
     * @param id 志愿关联主键
     * @return 志愿关联
     */
    public VolunteerUser selectVolunteerUserById(Long id);

    /**
     * 查询志愿关联列表
     *
     * @param volunteerUser 志愿关联
     * @return 志愿关联集合
     */
    public List<VolunteerUser> selectVolunteerUserList(VolunteerUser volunteerUser);

    /**
     * 新增志愿关联
     *
     * @param volunteerUser 志愿关联
     * @return 结果
     */
    public int insertVolunteerUser(VolunteerUser volunteerUser);

    /**
     * 修改志愿关联
     *
     * @param volunteerUser 志愿关联
     * @return 结果
     */
    public int updateVolunteerUser(VolunteerUser volunteerUser);

    /**
     * 删除志愿关联
     *
     * @param id 志愿关联主键
     * @return 结果
     */
    public int deleteVolunteerUserById(Long id);

    /**
     * 批量删除志愿关联
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVolunteerUserByIds(Long[] ids);
}
