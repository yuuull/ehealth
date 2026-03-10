package com.ehealth.base.simpleUser.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.simpleUser.mapper.SimpleUserMapper;
import com.ehealth.base.simpleUser.domain.SimpleUser;
import com.ehealth.base.simpleUser.service.ISimpleUserService;

/**
 * 极简用户Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class SimpleUserServiceImpl implements ISimpleUserService {
    @Autowired
    private SimpleUserMapper simpleUserMapper;

    /**
     * 查询极简用户
     *
     * @param id 极简用户主键
     * @return 极简用户
     */
    @Override
    public SimpleUser selectSimpleUserById(Long id) {
        return simpleUserMapper.selectSimpleUserById(id);
    }

    /**
     * 查询极简用户列表
     *
     * @param simpleUser 极简用户
     * @return 极简用户
     */
    @Override
    public List<SimpleUser> selectSimpleUserList(SimpleUser simpleUser) {
        return simpleUserMapper.selectSimpleUserList(simpleUser);
    }

    /**
     * 新增极简用户
     *
     * @param simpleUser 极简用户
     * @return 结果
     */
    @Override
    public int insertSimpleUser(SimpleUser simpleUser) {
        return simpleUserMapper.insertSimpleUser(simpleUser);
    }

    /**
     * 修改极简用户
     *
     * @param simpleUser 极简用户
     * @return 结果
     */
    @Override
    public int updateSimpleUser(SimpleUser simpleUser) {
        return simpleUserMapper.updateSimpleUser(simpleUser);
    }

    /**
     * 批量删除极简用户
     *
     * @param ids 需要删除的极简用户主键
     * @return 结果
     */
    @Override
    public int deleteSimpleUserByIds(Long[] ids) {
        return simpleUserMapper.deleteSimpleUserByIds(ids);
    }

    /**
     * 删除极简用户信息
     *
     * @param id 极简用户主键
     * @return 结果
     */
    @Override
    public int deleteSimpleUserById(Long id) {
        return simpleUserMapper.deleteSimpleUserById(id);
    }
}
