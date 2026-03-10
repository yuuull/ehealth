<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="行政区划代码" prop="divisionCode">
        <el-input
          v-model="queryParams.divisionCode"
          placeholder="请输入行政区划代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="省级代码" prop="provinceCode">
        <el-input
          v-model="queryParams.provinceCode"
          placeholder="请输入省级代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="地级市代码" prop="cityCode">
        <el-input
          v-model="queryParams.cityCode"
          placeholder="请输入地级市代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="区县级代码" prop="districtCode">
        <el-input
          v-model="queryParams.districtCode"
          placeholder="请输入区县级代码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="省份名称" prop="provinceName">
        <el-input
          v-model="queryParams.provinceName"
          placeholder="请输入省份名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="地级市名称" prop="cityName">
        <el-input
          v-model="queryParams.cityName"
          placeholder="请输入地级市名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="区县名称" prop="districtName">
        <el-input
          v-model="queryParams.districtName"
          placeholder="请输入区县名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="完整名称" prop="fullName">
        <el-input
          v-model="queryParams.fullName"
          placeholder="请输入完整名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="行政级别：1-省级，2-地级，3-县级" prop="adminLevel">
        <el-input
          v-model="queryParams.adminLevel"
          placeholder="请输入行政级别：1-省级，2-地级，3-县级"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否直辖市辖区" prop="isDirectCity">
        <el-input
          v-model="queryParams.isDirectCity"
          placeholder="请输入是否直辖市辖区"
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
          v-hasPermi="['division:division:add']"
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
          v-hasPermi="['division:division:edit']"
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
          v-hasPermi="['division:division:remove']"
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
          v-hasPermi="['division:division:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="divisionList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="主键ID" align="center" prop="id"/>
      <el-table-column label="行政区划代码" align="center" prop="divisionCode"/>
      <el-table-column label="省级代码" align="center" prop="provinceCode"/>
      <el-table-column label="地级市代码" align="center" prop="cityCode"/>
      <el-table-column label="区县级代码" align="center" prop="districtCode"/>
      <el-table-column label="省份名称" align="center" prop="provinceName"/>
      <el-table-column label="地级市名称" align="center" prop="cityName"/>
      <el-table-column label="区县名称" align="center" prop="districtName"/>
      <el-table-column label="完整名称" align="center" prop="fullName"/>
      <el-table-column label="行政级别：1-省级，2-地级，3-县级" align="center" prop="adminLevel"/>
      <el-table-column label="是否直辖市辖区" align="center" prop="isDirectCity"/>
      <el-table-column label="创建时间" align="center" prop="createTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['division:division:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['division:division:remove']"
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

    <!-- 添加或修改行政区划对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="行政区划代码" prop="divisionCode">
          <el-input v-model="form.divisionCode" placeholder="请输入行政区划代码"/>
        </el-form-item>
        <el-form-item label="省级代码" prop="provinceCode">
          <el-input v-model="form.provinceCode" placeholder="请输入省级代码"/>
        </el-form-item>
        <el-form-item label="地级市代码" prop="cityCode">
          <el-input v-model="form.cityCode" placeholder="请输入地级市代码"/>
        </el-form-item>
        <el-form-item label="区县级代码" prop="districtCode">
          <el-input v-model="form.districtCode" placeholder="请输入区县级代码"/>
        </el-form-item>
        <el-form-item label="省份名称" prop="provinceName">
          <el-input v-model="form.provinceName" placeholder="请输入省份名称"/>
        </el-form-item>
        <el-form-item label="地级市名称" prop="cityName">
          <el-input v-model="form.cityName" placeholder="请输入地级市名称"/>
        </el-form-item>
        <el-form-item label="区县名称" prop="districtName">
          <el-input v-model="form.districtName" placeholder="请输入区县名称"/>
        </el-form-item>
        <el-form-item label="完整名称" prop="fullName">
          <el-input v-model="form.fullName" placeholder="请输入完整名称"/>
        </el-form-item>
        <el-form-item label="行政级别：1-省级，2-地级，3-县级" prop="adminLevel">
          <el-input v-model="form.adminLevel" placeholder="请输入行政级别：1-省级，2-地级，3-县级"/>
        </el-form-item>
        <el-form-item label="是否直辖市辖区" prop="isDirectCity">
          <el-input v-model="form.isDirectCity" placeholder="请输入是否直辖市辖区"/>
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
import {listDivision, getDivision, delDivision, addDivision, updateDivision} from "@/api/division/division"

export default {
  name: "Division",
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
      // 行政区划表格数据
      divisionList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        divisionCode: null,
        provinceCode: null,
        cityCode: null,
        districtCode: null,
        provinceName: null,
        cityName: null,
        districtName: null,
        fullName: null,
        adminLevel: null,
        isDirectCity: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        divisionCode: [
          {required: true, message: "行政区划代码不能为空", trigger: "blur"}
        ],
        provinceCode: [
          {required: true, message: "省级代码不能为空", trigger: "blur"}
        ],
        cityCode: [
          {required: true, message: "地级市代码不能为空", trigger: "blur"}
        ],
        districtCode: [
          {required: true, message: "区县级代码不能为空", trigger: "blur"}
        ],
        provinceName: [
          {required: true, message: "省份名称不能为空", trigger: "blur"}
        ],
        cityName: [
          {required: true, message: "地级市名称不能为空", trigger: "blur"}
        ],
        districtName: [
          {required: true, message: "区县名称不能为空", trigger: "blur"}
        ],
        fullName: [
          {required: true, message: "完整名称不能为空", trigger: "blur"}
        ],
        adminLevel: [
          {required: true, message: "行政级别：1-省级，2-地级，3-县级不能为空", trigger: "blur"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询行政区划列表 */
    getList() {
      this.loading = true
      listDivision(this.queryParams).then(response => {
        this.divisionList = response.rows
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
        divisionCode: null,
        provinceCode: null,
        cityCode: null,
        districtCode: null,
        provinceName: null,
        cityName: null,
        districtName: null,
        fullName: null,
        adminLevel: null,
        isDirectCity: null,
        createTime: null,
        updateTime: null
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
      this.title = "添加行政区划"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getDivision(id).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改行政区划"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateDivision(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addDivision(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除行政区划编号为"' + ids + '"的数据项？').then(function () {
        return delDivision(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('division/division/export', {
        ...this.queryParams
      }, `division_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
