<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="被调查用户ID" prop="surveyUserId">
        <el-input
          v-model="queryParams.surveyUserId"
          placeholder="请输入被调查用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="家属用户ID" prop="familyUserId">
        <el-input
          v-model="queryParams.familyUserId"
          placeholder="请输入家属用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="关系描述" prop="relationship">
        <el-input
          v-model="queryParams.relationship"
          placeholder="请输入关系描述"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否与被调查人同住" prop="isCohabiting">
        <el-select v-model="queryParams.isCohabiting" placeholder="请选择是否与被调查人同住" clearable>
          <el-option
            v-for="dict in dict.type.is_cohabiting"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['familyRelation:familyRelation:add']"
        >新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['familyRelation:familyRelation:edit']"
        >修改
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['familyRelation:familyRelation:remove']"
        >删除
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['familyRelation:familyRelation:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="familyRelationList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="关系记录主键" align="center" prop="id"/>
      <el-table-column label="被调查用户ID" align="center" prop="surveyUserId"/>
      <el-table-column label="家属用户ID" align="center" prop="familyUserId"/>
      <el-table-column label="关系描述" align="center" prop="relationship"/>
      <el-table-column label="是否与被调查人同住" align="center" prop="isCohabiting">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.is_cohabiting" :value="scope.row.isCohabiting"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark"/>
      <el-table-column label="关系建立时间" align="center" prop="createdAt" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createdAt, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['familyRelation:familyRelation:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['familyRelation:familyRelation:remove']"
          >删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改亲属关系对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="被调查用户ID" prop="surveyUserId">
          <el-input v-model="form.surveyUserId" placeholder="请输入被调查用户ID"/>
        </el-form-item>
        <el-form-item label="家属用户ID" prop="familyUserId">
          <el-input v-model="form.familyUserId" placeholder="请输入家属用户ID"/>
        </el-form-item>
        <el-form-item label="关系描述" prop="relationship">
          <el-input v-model="form.relationship" placeholder="请输入关系描述"/>
        </el-form-item>
        <el-form-item label="是否与被调查人同住" prop="isCohabiting">
          <el-select v-model="form.isCohabiting" placeholder="请选择是否与被调查人同住">
            <el-option
              v-for="dict in dict.type.is_cohabiting"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入内容"/>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import {
  listFamilyRelation,
  getFamilyRelation,
  delFamilyRelation,
  addFamilyRelation,
  updateFamilyRelation
} from "@/api/familyRelation/familyRelation"

export default {
  name: "FamilyRelation",
  dicts: ['is_cohabiting'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 亲属关系表格数据
      familyRelationList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        surveyUserId: null,
        familyUserId: null,
        relationship: null,
        isCohabiting: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        surveyUserId: [
          {required: true, message: "被调查用户ID不能为空", trigger: "blur"}
        ],
        familyUserId: [
          {required: true, message: "家属用户ID不能为空", trigger: "blur"}
        ],
        relationship: [
          {required: true, message: "关系描述不能为空", trigger: "blur"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询亲属关系列表 */
    getList() {
      this.loading = true
      listFamilyRelation(this.queryParams).then(response => {
        this.familyRelationList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    // 取消按钮
    cancel() {
      this.open = false
      this.reset()
    },
    // 表单重置
    reset() {
      this.form = {
        id: null,
        surveyUserId: null,
        familyUserId: null,
        relationship: null,
        isCohabiting: null,
        remark: null,
        createdAt: null
      }
      this.resetForm("form")
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm")
      this.handleQuery()
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.id)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = "添加亲属关系"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getFamilyRelation(id).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改亲属关系"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateFamilyRelation(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addFamilyRelation(this.form).then(response => {
              this.$modal.msgSuccess("新增成功")
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const ids = row.id || this.ids
      this.$modal.confirm('是否确认删除亲属关系编号为"' + ids + '"的数据项？').then(function () {
        return delFamilyRelation(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('familyRelation/familyRelation/export', {
        ...this.queryParams
      }, `familyRelation_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
