<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="关联用户ID" prop="userId">
        <el-input
          v-model="queryParams.userId"
          placeholder="请输入关联用户ID"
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
          v-hasPermi="['lifestyle:lifestyle:add']"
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
          v-hasPermi="['lifestyle:lifestyle:edit']"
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
          v-hasPermi="['lifestyle:lifestyle:remove']"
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
          v-hasPermi="['lifestyle:lifestyle:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="lifestyleList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="主键" align="center" prop="id"/>
      <el-table-column label="关联用户ID" align="center" prop="userId"/>
      <el-table-column label="吸烟状态" align="center" prop="smokingStatus">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.smoking_status" :value="scope.row.smokingStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="开始吸烟年龄" align="center" prop="smokingStartAge"/>
      <el-table-column label="每日吸烟量" align="center" prop="dailyCigarettes"/>
      <el-table-column label="吸烟年限" align="center" prop="smokingDuration"/>
      <el-table-column label="是否有戒烟尝试" align="center" prop="quitSmokingAttempt">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.quit_smoking_attempt" :value="scope.row.quitSmokingAttempt"/>
        </template>
      </el-table-column>
      <el-table-column label="被动吸烟暴露年限" align="center" prop="passiveSmokingDuration"/>
      <el-table-column label="饮酒频率" align="center" prop="drinkingFrequency">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.drinking_frequency" :value="scope.row.drinkingFrequency"/>
        </template>
      </el-table-column>
      <el-table-column label="偶尔饮酒每次饮酒量" align="center" prop="occasionalDrinkingAmount"/>
      <el-table-column label="每天饮酒每次饮酒量" align="center" prop="dailyDrinkingAmount"/>
      <el-table-column label="饮酒史" align="center" prop="drinkingHistoryYears"/>
      <el-table-column label="睡眠时长" align="center" prop="sleepDuration">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sleep_duration" :value="scope.row.sleepDuration"/>
        </template>
      </el-table-column>
      <el-table-column label="对睡眠质量是否满意" align="center" prop="sleepSatisfaction">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sleep_satisfaction" :value="scope.row.sleepSatisfaction"/>
        </template>
      </el-table-column>
      <el-table-column label="影响睡眠的主要因素" align="center" prop="sleepIssues">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sleep_issues"
                    :value="scope.row.sleepIssues ? scope.row.sleepIssues.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="影响睡眠因素-其他" align="center" prop="sleepIssuesOther"/>
      <el-table-column label="常进行的身体活动类型" align="center" prop="exerciseTypes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.exercise_types"
                    :value="scope.row.exerciseTypes ? scope.row.exerciseTypes.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="身体活动类型-其他" align="center" prop="exerciseTypesOther"/>
      <el-table-column label="每周身体活动情况" align="center" prop="exerciseFrequency">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.exercise_frequency"
                    :value="scope.row.exerciseFrequency ? scope.row.exerciseFrequency.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="每天久坐或卧躺累计时间" align="center" prop="sedentaryDuration">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sedentary_duration" :value="scope.row.sedentaryDuration"/>
        </template>
      </el-table-column>
      <el-table-column label="久坐时常做的事情" align="center" prop="sedentaryActivities">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sedentary_activities"
                    :value="scope.row.sedentaryActivities ? scope.row.sedentaryActivities.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="久坐活动-其他" align="center" prop="sedentaryActivitiesOther"/>
      <el-table-column label="创建时间" align="center" prop="createdAt" width="180">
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
            v-hasPermi="['lifestyle:lifestyle:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['lifestyle:lifestyle:remove']"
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

    <!-- 添加或修改生活习惯对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="关联用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入关联用户ID"/>
        </el-form-item>
        <el-form-item label="吸烟状态" prop="smokingStatus">
          <el-select v-model="form.smokingStatus" placeholder="请选择吸烟状态">
            <el-option
              v-for="dict in dict.type.smoking_status"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="开始吸烟年龄" prop="smokingStartAge">
          <el-input v-model="form.smokingStartAge" placeholder="请输入开始吸烟年龄"/>
        </el-form-item>
        <el-form-item label="每日吸烟量" prop="dailyCigarettes">
          <el-input v-model="form.dailyCigarettes" placeholder="请输入每日吸烟量"/>
        </el-form-item>
        <el-form-item label="吸烟年限" prop="smokingDuration">
          <el-input v-model="form.smokingDuration" placeholder="请输入吸烟年限"/>
        </el-form-item>
        <el-form-item label="是否有戒烟尝试" prop="quitSmokingAttempt">
          <el-select v-model="form.quitSmokingAttempt" placeholder="请选择是否有戒烟尝试">
            <el-option
              v-for="dict in dict.type.quit_smoking_attempt"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="被动吸烟暴露年限" prop="passiveSmokingDuration">
          <el-input v-model="form.passiveSmokingDuration" placeholder="请输入被动吸烟暴露年限"/>
        </el-form-item>
        <el-form-item label="饮酒频率" prop="drinkingFrequency">
          <el-select v-model="form.drinkingFrequency" placeholder="请选择饮酒频率">
            <el-option
              v-for="dict in dict.type.drinking_frequency"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="偶尔饮酒每次饮酒量" prop="occasionalDrinkingAmount">
          <el-input v-model="form.occasionalDrinkingAmount" placeholder="请输入偶尔饮酒每次饮酒量"/>
        </el-form-item>
        <el-form-item label="每天饮酒每次饮酒量" prop="dailyDrinkingAmount">
          <el-input v-model="form.dailyDrinkingAmount" placeholder="请输入每天饮酒每次饮酒量"/>
        </el-form-item>
        <el-form-item label="饮酒史" prop="drinkingHistoryYears">
          <el-input v-model="form.drinkingHistoryYears" placeholder="请输入饮酒史"/>
        </el-form-item>
        <el-form-item label="睡眠时长" prop="sleepDuration">
          <el-select v-model="form.sleepDuration" placeholder="请选择睡眠时长">
            <el-option
              v-for="dict in dict.type.sleep_duration"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="对睡眠质量是否满意" prop="sleepSatisfaction">
          <el-select v-model="form.sleepSatisfaction" placeholder="请选择对睡眠质量是否满意">
            <el-option
              v-for="dict in dict.type.sleep_satisfaction"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="影响睡眠的主要因素" prop="sleepIssues">
          <el-checkbox-group v-model="form.sleepIssues">
            <el-checkbox
              v-for="dict in dict.type.sleep_issues"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="影响睡眠因素-其他" prop="sleepIssuesOther">
          <el-input v-model="form.sleepIssuesOther" placeholder="请输入影响睡眠因素-其他"/>
        </el-form-item>
        <el-form-item label="常进行的身体活动类型" prop="exerciseTypes">
          <el-checkbox-group v-model="form.exerciseTypes">
            <el-checkbox
              v-for="dict in dict.type.exercise_types"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="身体活动类型-其他" prop="exerciseTypesOther">
          <el-input v-model="form.exerciseTypesOther" placeholder="请输入身体活动类型-其他"/>
        </el-form-item>
        <el-form-item label="每周身体活动情况" prop="exerciseFrequency">
          <el-checkbox-group v-model="form.exerciseFrequency">
            <el-checkbox
              v-for="dict in dict.type.exercise_frequency"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="每天久坐或卧躺累计时间" prop="sedentaryDuration">
          <el-select v-model="form.sedentaryDuration" placeholder="请选择每天久坐或卧躺累计时间">
            <el-option
              v-for="dict in dict.type.sedentary_duration"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="久坐时常做的事情" prop="sedentaryActivities">
          <el-checkbox-group v-model="form.sedentaryActivities">
            <el-checkbox
              v-for="dict in dict.type.sedentary_activities"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="久坐活动-其他" prop="sedentaryActivitiesOther">
          <el-input v-model="form.sedentaryActivitiesOther" placeholder="请输入久坐活动-其他"/>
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
import {listLifestyle, getLifestyle, delLifestyle, addLifestyle, updateLifestyle} from "@/api/lifestyle/lifestyle"

export default {
  name: "Lifestyle",
  dicts: ['sleep_satisfaction', 'exercise_frequency', 'sleep_duration', 'sedentary_duration', 'smoking_status', 'quit_smoking_attempt', 'sleep_issues', 'exercise_types', 'sedentary_activities', 'drinking_frequency'],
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
      // 生活习惯表格数据
      lifestyleList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        userId: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        userId: [
          {required: true, message: "关联用户ID不能为空", trigger: "blur"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询生活习惯列表 */
    getList() {
      this.loading = true
      listLifestyle(this.queryParams).then(response => {
        this.lifestyleList = response.rows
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
        userId: null,
        smokingStatus: null,
        smokingStartAge: null,
        dailyCigarettes: null,
        smokingDuration: null,
        quitSmokingAttempt: null,
        passiveSmokingDuration: null,
        drinkingFrequency: null,
        occasionalDrinkingAmount: null,
        dailyDrinkingAmount: null,
        drinkingHistoryYears: null,
        sleepDuration: null,
        sleepSatisfaction: null,
        sleepIssues: [],
        sleepIssuesOther: null,
        exerciseTypes: [],
        exerciseTypesOther: null,
        exerciseFrequency: [],
        sedentaryDuration: null,
        sedentaryActivities: [],
        sedentaryActivitiesOther: null,
        createdAt: null,
        updatedAt: null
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
      this.title = "添加生活习惯"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getLifestyle(id).then(response => {
        this.form = response.data
        this.form.sleepIssues = this.form.sleepIssues.split(",")
        this.form.exerciseTypes = this.form.exerciseTypes.split(",")
        this.form.exerciseFrequency = this.form.exerciseFrequency.split(",")
        this.form.sedentaryActivities = this.form.sedentaryActivities.split(",")
        this.open = true
        this.title = "修改生活习惯"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.sleepIssues = this.form.sleepIssues.join(",")
          this.form.exerciseTypes = this.form.exerciseTypes.join(",")
          this.form.exerciseFrequency = this.form.exerciseFrequency.join(",")
          this.form.sedentaryActivities = this.form.sedentaryActivities.join(",")
          if (this.form.id != null) {
            updateLifestyle(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addLifestyle(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除生活习惯编号为"' + ids + '"的数据项？').then(function () {
        return delLifestyle(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('lifestyle/lifestyle/export', {
        ...this.queryParams
      }, `lifestyle_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
