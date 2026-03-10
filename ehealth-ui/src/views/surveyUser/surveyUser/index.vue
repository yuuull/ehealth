<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="真实姓名" prop="realName">
        <el-input
          v-model="queryParams.realName"
          placeholder="请输入真实姓名"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="身份证号" prop="idCard">
        <el-input
          v-model="queryParams.idCard"
          placeholder="请输入身份证号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="手机号" prop="phone">
        <el-input
          v-model="queryParams.phone"
          placeholder="请输入手机号"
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
          v-hasPermi="['surveyUser:surveyUser:add']"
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
          v-hasPermi="['surveyUser:surveyUser:edit']"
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
          v-hasPermi="['surveyUser:surveyUser:remove']"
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
          v-hasPermi="['surveyUser:surveyUser:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="surveyUserList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="被调查用户主键" align="center" prop="id"/>
      <el-table-column label="真实姓名" align="center" prop="realName"/>
      <el-table-column label="出生年月" align="center" prop="birthDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.birthDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="性别" align="center" prop="gender">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.gender" :value="scope.row.gender"/>
        </template>
      </el-table-column>
      <el-table-column label="身份证号" align="center" prop="idCard"/>
      <el-table-column label="手机号" align="center" prop="phone"/>
      <el-table-column label="现居省份" align="center" prop="province"/>
      <el-table-column label="现居城市" align="center" prop="city"/>
      <el-table-column label="现居区县" align="center" prop="district"/>
      <el-table-column label="详细地址" align="center" prop="addressDetail"/>
      <el-table-column label="籍贯" align="center" prop="nativePlace"/>
      <el-table-column label="现居住地开始日期" align="center" prop="livingStartDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.livingStartDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="民族" align="center" prop="ethnicity"/>
      <el-table-column label="学历" align="center" prop="educationLevel">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.education_level" :value="scope.row.educationLevel"/>
        </template>
      </el-table-column>
      <el-table-column label="婚姻状况" align="center" prop="maritalStatus">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.marital_status" :value="scope.row.maritalStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="退休前职业" align="center" prop="preRetirementJob"/>
      <el-table-column label="宗教信仰" align="center" prop="religion"/>
      <el-table-column label="户口类型" align="center" prop="hukouType">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hukou_type" :value="scope.row.hukouType"/>
        </template>
      </el-table-column>
      <el-table-column label="社保类型" align="center" prop="socialSecurity">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.social_security" :value="scope.row.socialSecurity"/>
        </template>
      </el-table-column>
      <el-table-column label="年收入" align="center" prop="annualIncome">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.annual_income" :value="scope.row.annualIncome"/>
        </template>
      </el-table-column>
      <el-table-column label="紧急联系人姓名" align="center" prop="emergencyContact"/>
      <el-table-column label="紧急联系人电话" align="center" prop="emergencyPhone"/>
      <el-table-column label="记录创建时间" align="center" prop="createdAt" width="180">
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
            v-hasPermi="['surveyUser:surveyUser:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['surveyUser:surveyUser:remove']"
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

    <!-- 添加或修改基本信息对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="真实姓名" prop="realName">
          <el-input v-model="form.realName" placeholder="请输入真实姓名"/>
        </el-form-item>
        <el-form-item label="出生年月" prop="birthDate">
          <el-date-picker clearable
                          v-model="form.birthDate"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择出生年月">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="性别" prop="gender">
          <el-select v-model="form.gender" placeholder="请选择性别">
            <el-option
              v-for="dict in dict.type.gender"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="身份证号" prop="idCard">
          <el-input v-model="form.idCard" placeholder="请输入身份证号"/>
        </el-form-item>
        <el-form-item label="手机号" prop="phone">
          <el-input v-model="form.phone" placeholder="请输入手机号"/>
        </el-form-item>
        <el-form-item label="现居省份" prop="province">
          <el-input v-model="form.province" placeholder="请输入现居省份"/>
        </el-form-item>
        <el-form-item label="现居城市" prop="city">
          <el-input v-model="form.city" placeholder="请输入现居城市"/>
        </el-form-item>
        <el-form-item label="现居区县" prop="district">
          <el-input v-model="form.district" placeholder="请输入现居区县"/>
        </el-form-item>
        <el-form-item label="详细地址" prop="addressDetail">
          <el-input v-model="form.addressDetail" placeholder="请输入详细地址"/>
        </el-form-item>
        <el-form-item label="籍贯" prop="nativePlace">
          <el-input v-model="form.nativePlace" placeholder="请输入籍贯"/>
        </el-form-item>
        <el-form-item label="现居住地开始日期" prop="livingStartDate">
          <el-date-picker clearable
                          v-model="form.livingStartDate"
                          type="date"
                          value-format="yyyy-MM-dd"
                          placeholder="请选择现居住地开始日期">
          </el-date-picker>
        </el-form-item>
        <el-form-item label="民族" prop="ethnicity">
          <el-input v-model="form.ethnicity" placeholder="请输入民族"/>
        </el-form-item>
        <el-form-item label="学历" prop="educationLevel">
          <el-select v-model="form.educationLevel" placeholder="请选择学历">
            <el-option
              v-for="dict in dict.type.education_level"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="婚姻状况" prop="maritalStatus">
          <el-select v-model="form.maritalStatus" placeholder="请选择婚姻状况">
            <el-option
              v-for="dict in dict.type.marital_status"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="退休前职业" prop="preRetirementJob">
          <el-input v-model="form.preRetirementJob" placeholder="请输入退休前职业"/>
        </el-form-item>
        <el-form-item label="宗教信仰" prop="religion">
          <el-input v-model="form.religion" placeholder="请输入宗教信仰"/>
        </el-form-item>
        <el-form-item label="户口类型" prop="hukouType">
          <el-select v-model="form.hukouType" placeholder="请选择户口类型">
            <el-option
              v-for="dict in dict.type.hukou_type"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="社保类型" prop="socialSecurity">
          <el-select v-model="form.socialSecurity" placeholder="请选择社保类型">
            <el-option
              v-for="dict in dict.type.social_security"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="年收入" prop="annualIncome">
          <el-select v-model="form.annualIncome" placeholder="请选择年收入">
            <el-option
              v-for="dict in dict.type.annual_income"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="紧急联系人姓名" prop="emergencyContact">
          <el-input v-model="form.emergencyContact" placeholder="请输入紧急联系人姓名"/>
        </el-form-item>
        <el-form-item label="紧急联系人电话" prop="emergencyPhone">
          <el-input v-model="form.emergencyPhone" placeholder="请输入紧急联系人电话"/>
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
  listSurveyUser,
  getSurveyUser,
  delSurveyUser,
  addSurveyUser,
  updateSurveyUser
} from "@/api/surveyUser/surveyUser"

export default {
  name: "SurveyUser",
  dicts: ['marital_status', 'gender', 'social_security', 'education_level', 'hukou_type', 'annual_income'],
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
      // 基本信息表格数据
      surveyUserList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        realName: null,
        idCard: null,
        phone: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        realName: [
          {required: true, message: "真实姓名不能为空", trigger: "blur"}
        ],
        birthDate: [
          {required: true, message: "出生年月不能为空", trigger: "blur"}
        ],
        gender: [
          {required: true, message: "性别不能为空", trigger: "change"}
        ],
        idCard: [
          {required: true, message: "身份证号不能为空", trigger: "blur"}
        ],
        phone: [
          {required: true, message: "手机号不能为空", trigger: "blur"}
        ],
        province: [
          {required: true, message: "现居省份不能为空", trigger: "blur"}
        ],
        city: [
          {required: true, message: "现居城市不能为空", trigger: "blur"}
        ],
        district: [
          {required: true, message: "现居区县不能为空", trigger: "blur"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询基本信息列表 */
    getList() {
      this.loading = true
      listSurveyUser(this.queryParams).then(response => {
        this.surveyUserList = response.rows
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
        realName: null,
        birthDate: null,
        gender: null,
        idCard: null,
        phone: null,
        province: null,
        city: null,
        district: null,
        addressDetail: null,
        nativePlace: null,
        livingStartDate: null,
        ethnicity: null,
        educationLevel: null,
        maritalStatus: null,
        preRetirementJob: null,
        religion: null,
        hukouType: null,
        socialSecurity: null,
        annualIncome: null,
        emergencyContact: null,
        emergencyPhone: null,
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
      this.title = "添加基本信息"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getSurveyUser(id).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改基本信息"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.id != null) {
            updateSurveyUser(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addSurveyUser(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除基本信息编号为"' + ids + '"的数据项？').then(function () {
        return delSurveyUser(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('surveyUser/surveyUser/export', {
        ...this.queryParams
      }, `surveyUser_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
