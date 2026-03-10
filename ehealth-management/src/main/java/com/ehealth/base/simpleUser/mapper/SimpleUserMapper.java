package com.ehealth.base.simpleUser.mapper;

import java.util.List;

import com.ehealth.base.simpleUser.domain.SimpleUser;

/**
 * 极简用户Mapper接口
 *
 * @author zxy
 * @date 2025-12-03
 */
public interface SimpleUserMapper {
    /**
     * 查询极简用户
     *
     * @param id 极简用户主键
     * @return 极简用户
     */
    public SimpleUser selectSimpleUserById(Long id);

    /**
     * 查询极简用户列表
     *
     * @param simpleUser 极简用户
     * @return 极简用户集合
     */
    public List<SimpleUser> selectSimpleUserList(SimpleUser simpleUser);

    /**
     * 新增极简用户
     *
     * @param simpleUser 极简用户
     * @return 结果
     */
    public int insertSimpleUser(SimpleUser simpleUser);

    /**
     * 修改极简用户
     *
     * @param simpleUser 极简用户
     * @return 结果
     */
    public int updateSimpleUser(SimpleUser simpleUser);

    /**
     * 删除极简用户
     *
     * @param id 极简用户主键
     * @return 结果
     */
    public int deleteSimpleUserById(Long id);

    /**
     * 批量删除极简用户
     *
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteSimpleUserByIds(Long[] ids);
}
