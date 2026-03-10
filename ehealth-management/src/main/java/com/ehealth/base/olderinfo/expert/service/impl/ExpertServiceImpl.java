package com.ehealth.base.olderinfo.expert.service.impl;

import java.util.List;

import com.ehealth.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ehealth.base.olderinfo.expert.mapper.ExpertMapper;
import com.ehealth.base.olderinfo.expert.domain.Expert;
import com.ehealth.base.olderinfo.expert.service.IExpertService;

/**
 * 专家信息Service业务层处理
 *
 * @author zxy
 * @date 2025-12-03
 */
@Service
public class ExpertServiceImpl implements IExpertService {
    @Autowired
    private ExpertMapper expertMapper;

    /**
     * 查询专家信息
     *
     * @param id 专家信息主键
     * @return 专家信息
     */
    @Override
    public Expert selectExpertById(Long id) {
        return expertMapper.selectExpertById(id);
    }

    /**
     * 查询专家信息列表
     *
     * @param expert 专家信息
     * @return 专家信息
     */
    @Override
    public List<Expert> selectExpertList(Expert expert) {
        return expertMapper.selectExpertList(expert);
    }

    /**
     * 新增专家信息
     *
     * @param expert 专家信息
     * @return 结果
     */
    @Override
    public int insertExpert(Expert expert) {
        expert.setCreateTime(DateUtils.getNowDate());
        return expertMapper.insertExpert(expert);
    }

    /**
     * 修改专家信息
     *
     * @param expert 专家信息
     * @return 结果
     */
    @Override
    public int updateExpert(Expert expert) {
        return expertMapper.updateExpert(expert);
    }

    /**
     * 批量删除专家信息
     *
     * @param ids 需要删除的专家信息主键
     * @return 结果
     */
    @Override
    public int deleteExpertByIds(Long[] ids) {
        return expertMapper.deleteExpertByIds(ids);
    }

    /**
     * 删除专家信息信息
     *
     * @param id 专家信息主键
     * @return 结果
     */
    @Override
    public int deleteExpertById(Long id) {
        return expertMapper.deleteExpertById(id);
    }
}
