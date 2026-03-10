<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="答题记录主键" prop="id">
        <el-input
          v-model="queryParams.id"
          placeholder="请输入答题记录主键"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="被调查用户ID" prop="surveyUserId">
        <el-input
          v-model="queryParams.surveyUserId"
          placeholder="请输入被调查用户ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="所属问卷ID" prop="questionnaireId">
        <el-input
          v-model="queryParams.questionnaireId"
          placeholder="请输入所属问卷ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="所属量表ID" prop="scaleId">
        <el-input
          v-model="queryParams.scaleId"
          placeholder="请输入所属量表ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="所属题目ID" prop="questionId">
        <el-input
          v-model="queryParams.questionId"
          placeholder="请输入所属题目ID"
          clearable
          @keyup.enter.native="handleQuery"
        />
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
          v-hasPermi="['answer:answer:add']"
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
          v-hasPermi="['answer:answer:edit']"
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
          v-hasPermi="['answer:answer:remove']"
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
          v-hasPermi="['answer:answer:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="answerList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="答题记录主键" align="center" prop="id"/>
      <el-table-column label="被调查用户ID" align="center" prop="surveyUserId"/>
      <el-table-column label="所属问卷ID" align="center" prop="questionnaireId"/>
      <el-table-column label="所属量表ID" align="center" prop="scaleId"/>
      <el-table-column label="所属题目ID" align="center" prop="questionId"/>
      <el-table-column label="一次填写会话ID" align="center" prop="sessionId"/>
      <el-table-column label="用户答案" align="center" prop="answerJson"/>
      <el-table-column label="该题原始得分" align="center" prop="rawScore"/>
      <el-table-column label="答题时间" align="center" prop="createdAt" width="180">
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
            v-hasPermi="['answer:answer:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['answer:answer:remove']"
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

    <!-- 添加或修改答题记录对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="被调查用户ID" prop="surveyUserId">
          <el-input v-model="form.surveyUserId" placeholder="请输入被调查用户ID"/>
        </el-form-item>
        <el-form-item label="所属问卷ID" prop="questionnaireId">
          <el-input v-model="form.questionnaireId" placeholder="请输入所属问卷ID"/>
        </el-form-item>
        <el-form-item label="所属量表ID" prop="scaleId">
          <el-input v-model="form.scaleId" placeholder="请输入所属量表ID"/>
        </el-form-item>
        <el-form-item label="所属题目ID" prop="questionId">
          <el-input v-model="form.questionId" placeholder="请输入所属题目ID"/>
        </el-form-item>
        <el-form-item label="一次填写会话ID" prop="sessionId">
          <el-input v-model="form.sessionId" placeholder="请输入一次填写会话ID"/>
        </el-form-item>
        <el-form-item label="用户答案" prop="answerJson">
          <el-input v-model="form.answerJson" placeholder="请输入用户答案"/>
        </el-form-item>
        <el-form-item label="该题原始得分" prop="rawScore">
          <el-input v-model="form.rawScore" placeholder="请输入该题原始得分"/>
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
import {listAnswer, getAnswer, delAnswer, addAnswer, updateAnswer} from "@/api/answer/answer"

export default {
  name: "Answer",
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
      // 答题记录表格数据
      answerList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        id: null,
        surveyUserId: null,
        questionnaireId: null,
        scaleId: null,
        questionId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        surveyUserId: [
          {required: true, message: "被调查用户ID不能为空", trigger: "blur"}
        ],
        questionId: [
          {required: true, message: "所属题目ID不能为空", trigger: "blur"}
        ],
        sessionId: [
          {required: true, message: "一次填写会话ID不能为空", trigger: "blur"}
        ],
        answerJson: [
          {required: true, message: "用户答案不能为空", trigger: "blur"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询答题记录列表 */
    getList() {
      this.loading = true
      listAnswer(this.queryParams).then(response => {
        this.answerList = response.rows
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
        questionnaireId: null,
        scaleId: null,
        questionId: null,
        sessionId: null,
        answerJson: null,
        rawScore: null,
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
      this.title = "添加答题记录"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getAnswer(id).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改答题记录"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateAnswer(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addAnswer(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除答题记录编号为"' + ids + '"的数据项？').then(function () {
        return delAnswer(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('answer/answer/export', {
        ...this.queryParams
      }, `answer_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
