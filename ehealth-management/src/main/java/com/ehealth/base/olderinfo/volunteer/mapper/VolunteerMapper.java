package com.ehealth.base.olderinfo.volunteer.mapper;

import java.util.List;

import com.ehealth.base.olderinfo.volunteer.domain.Volunteer;

/**
 * 志愿信息Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface VolunteerMapper {
    /**
     * 查询志愿信息
     *
     * @param id 志愿信息主键
     * @return 志愿信息
     */
    public Volunteer selectVolunteerById(Long id);

    /**
     * 查询志愿信息列表
     *
     * @param volunteer 志愿信息
     * @return 志愿信息集合
     */
    public List<Volunteer> selectVolunteerList(Volunteer volunteer);

    /**
     * 新增志愿信息
     *
     * @param volunteer 志愿信息
     * @return 结果
     */
    public int insertVolunteer(Volunteer volunteer);

    /**
     * 修改志愿信息
     *
     * @param volunteer 志愿信息
     * @return 结果
     */
    public int updateVolunteer(Volunteer volunteer);

    /**
     * 删除志愿信息
     *
     * @param id 志愿信息主键
     * @return 结果
     */
    public int deleteVolunteerById(Long id);

    /**
     * 批量删除志愿信息
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteVolunteerByIds(Long[] ids);
}
