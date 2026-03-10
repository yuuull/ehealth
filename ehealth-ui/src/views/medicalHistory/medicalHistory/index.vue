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
      <el-form-item label="是否有高血压" prop="hasHypertension">
        <el-select v-model="queryParams.hasHypertension" placeholder="请选择是否有高血压" clearable>
          <el-option
            v-for="dict in dict.type.has_hypertension"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="高血压确诊几年" prop="hypertensionYears">
        <el-input
          v-model="queryParams.hypertensionYears"
          placeholder="请输入高血压确诊几年"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="高血压有无并发症" prop="hypertensionComplication">
        <el-select v-model="queryParams.hypertensionComplication" placeholder="请选择高血压有无并发症" clearable>
          <el-option
            v-for="dict in dict.type.hypertension_complication"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="高血压并发症-其他" prop="hypertensionComplicationOther">
        <el-input
          v-model="queryParams.hypertensionComplicationOther"
          placeholder="请输入高血压并发症-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否有糖尿病" prop="hasDiabetes">
        <el-select v-model="queryParams.hasDiabetes" placeholder="请选择是否有糖尿病" clearable>
          <el-option
            v-for="dict in dict.type.has_diabetes"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="糖尿病确诊几年" prop="diabetesYears">
        <el-input
          v-model="queryParams.diabetesYears"
          placeholder="请输入糖尿病确诊几年"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="糖尿病有无并发症" prop="diabetesComplication">
        <el-select v-model="queryParams.diabetesComplication" placeholder="请选择糖尿病有无并发症" clearable>
          <el-option
            v-for="dict in dict.type.hypertension_complication"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="糖尿病并发症-其他" prop="diabetesComplicationOther">
        <el-input
          v-model="queryParams.diabetesComplicationOther"
          placeholder="请输入糖尿病并发症-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="糖化血红蛋白≥6.5%是否确诊糖尿病" prop="hba1cDiabetes">
        <el-select v-model="queryParams.hba1cDiabetes" placeholder="请选择糖化血红蛋白≥6.5%是否确诊糖尿病" clearable>
          <el-option
            v-for="dict in dict.type.hba1c_diabetes"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="糖化血红蛋白确诊糖尿病几年" prop="hba1cYears">
        <el-input
          v-model="queryParams.hba1cYears"
          placeholder="请输入糖化血红蛋白确诊糖尿病几年"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="糖化血红蛋白糖尿病有无并发症" prop="hba1cComplication">
        <el-select v-model="queryParams.hba1cComplication" placeholder="请选择糖化血红蛋白糖尿病有无并发症" clearable>
          <el-option
            v-for="dict in dict.type.hba1c_complication"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="糖化血红蛋白糖尿病并发症-其他" prop="hba1cComplicationOther">
        <el-input
          v-model="queryParams.hba1cComplicationOther"
          placeholder="请输入糖化血红蛋白糖尿病并发症-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否有高血脂" prop="hasHyperlipidemia">
        <el-select v-model="queryParams.hasHyperlipidemia" placeholder="请选择是否有高血脂" clearable>
          <el-option
            v-for="dict in dict.type.has_hyperlipidemia"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="高血脂确诊几年" prop="hyperlipidemiaYears">
        <el-input
          v-model="queryParams.hyperlipidemiaYears"
          placeholder="请输入高血脂确诊几年"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="高血脂有无并发症" prop="hyperlipidemiaComplication">
        <el-select v-model="queryParams.hyperlipidemiaComplication" placeholder="请选择高血脂有无并发症" clearable>
          <el-option
            v-for="dict in dict.type.hyperlipidemia_complication"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="高血脂并发症-其他" prop="hyperlipidemiaComplicationOther">
        <el-input
          v-model="queryParams.hyperlipidemiaComplicationOther"
          placeholder="请输入高血脂并发症-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否有高原常见病" prop="hasHighlandDiseases">
        <el-select v-model="queryParams.hasHighlandDiseases" placeholder="请选择是否有高原常见病" clearable>
          <el-option
            v-for="dict in dict.type.has_highland_diseases"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="高原常见病-其他" prop="highlandDiseasesOther">
        <el-input
          v-model="queryParams.highlandDiseasesOther"
          placeholder="请输入高原常见病-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="高原病是否接受正规治疗" prop="highlandTreatmentStatus">
        <el-select v-model="queryParams.highlandTreatmentStatus" placeholder="请选择高原病是否接受正规治疗" clearable>
          <el-option
            v-for="dict in dict.type.highland_treatment_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="长期用药-其他" prop="longTermMedicationsOther">
        <el-input
          v-model="queryParams.longTermMedicationsOther"
          placeholder="请输入长期用药-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="中枢止痛药-其他" prop="centralAnalgesicsOther">
        <el-input
          v-model="queryParams.centralAnalgesicsOther"
          placeholder="请输入中枢止痛药-其他"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="解热镇痛抗炎药-其他" prop="antipyreticAnalgesicsOther">
        <el-input
          v-model="queryParams.antipyreticAnalgesicsOther"
          placeholder="请输入解热镇痛抗炎药-其他"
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
          v-hasPermi="['medicalHistory:medicalHistory:add']"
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
          v-hasPermi="['medicalHistory:medicalHistory:edit']"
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
          v-hasPermi="['medicalHistory:medicalHistory:remove']"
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
          v-hasPermi="['medicalHistory:medicalHistory:export']"
        >导出
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="medicalHistoryList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="主键" align="center" prop="id"/>
      <el-table-column label="关联用户ID" align="center" prop="userId"/>
      <el-table-column label="是否有高血压" align="center" prop="hasHypertension">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.has_hypertension" :value="scope.row.hasHypertension"/>
        </template>
      </el-table-column>
      <el-table-column label="高血压确诊几年" align="center" prop="hypertensionYears"/>
      <el-table-column label="高血压有无并发症" align="center" prop="hypertensionComplication">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hypertension_complication" :value="scope.row.hypertensionComplication"/>
        </template>
      </el-table-column>
      <el-table-column label="高血压并发症类型" align="center" prop="hypertensionComplicationTypes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hypertension_complication_types"
                    :value="scope.row.hypertensionComplicationTypes ? scope.row.hypertensionComplicationTypes.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="高血压并发症-其他" align="center" prop="hypertensionComplicationOther"/>
      <el-table-column label="是否有糖尿病" align="center" prop="hasDiabetes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.has_diabetes" :value="scope.row.hasDiabetes"/>
        </template>
      </el-table-column>
      <el-table-column label="糖尿病确诊几年" align="center" prop="diabetesYears"/>
      <el-table-column label="糖尿病有无并发症" align="center" prop="diabetesComplication">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hypertension_complication" :value="scope.row.diabetesComplication"/>
        </template>
      </el-table-column>
      <el-table-column label="糖尿病并发症类型" align="center" prop="diabetesComplicationTypes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hypertension_complication_types"
                    :value="scope.row.diabetesComplicationTypes ? scope.row.diabetesComplicationTypes.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="糖尿病并发症-其他" align="center" prop="diabetesComplicationOther"/>
      <el-table-column label="糖化血红蛋白≥6.5%是否确诊糖尿病" align="center" prop="hba1cDiabetes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hba1c_diabetes" :value="scope.row.hba1cDiabetes"/>
        </template>
      </el-table-column>
      <el-table-column label="糖化血红蛋白确诊糖尿病几年" align="center" prop="hba1cYears"/>
      <el-table-column label="糖化血红蛋白糖尿病有无并发症" align="center" prop="hba1cComplication">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hba1c_complication" :value="scope.row.hba1cComplication"/>
        </template>
      </el-table-column>
      <el-table-column label="糖化血红蛋白糖尿病并发症类型" align="center" prop="hba1cComplicationTypes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hba1c_complication_types"
                    :value="scope.row.hba1cComplicationTypes ? scope.row.hba1cComplicationTypes.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="糖化血红蛋白糖尿病并发症-其他" align="center" prop="hba1cComplicationOther"/>
      <el-table-column label="是否有高血脂" align="center" prop="hasHyperlipidemia">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.has_hyperlipidemia" :value="scope.row.hasHyperlipidemia"/>
        </template>
      </el-table-column>
      <el-table-column label="高血脂确诊几年" align="center" prop="hyperlipidemiaYears"/>
      <el-table-column label="高血脂有无并发症" align="center" prop="hyperlipidemiaComplication">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hyperlipidemia_complication" :value="scope.row.hyperlipidemiaComplication"/>
        </template>
      </el-table-column>
      <el-table-column label="高血脂并发症类型" align="center" prop="hyperlipidemiaComplicationTypes">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.hyperlipidemia_complication_types"
                    :value="scope.row.hyperlipidemiaComplicationTypes ? scope.row.hyperlipidemiaComplicationTypes.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="高血脂并发症-其他" align="center" prop="hyperlipidemiaComplicationOther"/>
      <el-table-column label="是否有高原常见病" align="center" prop="hasHighlandDiseases">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.has_highland_diseases" :value="scope.row.hasHighlandDiseases"/>
        </template>
      </el-table-column>
      <el-table-column label="高原常见病" align="center" prop="highlandDiseases">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.highland_diseases"
                    :value="scope.row.highlandDiseases ? scope.row.highlandDiseases.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="高原常见病-其他" align="center" prop="highlandDiseasesOther"/>
      <el-table-column label="高原病是否接受正规治疗" align="center" prop="highlandTreatmentStatus">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.highland_treatment_status" :value="scope.row.highlandTreatmentStatus"/>
        </template>
      </el-table-column>
      <el-table-column label="长期服用的药物或保健品" align="center" prop="longTermMedications">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.long_term_medications"
                    :value="scope.row.longTermMedications ? scope.row.longTermMedications.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="长期用药-其他" align="center" prop="longTermMedicationsOther"/>
      <el-table-column label="服用的止痛药类型" align="center" prop="analgesicType">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.analgesic_type"
                    :value="scope.row.analgesicType ? scope.row.analgesicType.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="服用的中枢止痛药" align="center" prop="centralAnalgesics">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.central_analgesics"
                    :value="scope.row.centralAnalgesics ? scope.row.centralAnalgesics.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="中枢止痛药-其他" align="center" prop="centralAnalgesicsOther"/>
      <el-table-column label="具体服用的解热镇痛抗炎药" align="center" prop="antipyreticAnalgesics">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.antipyretic_analgesics"
                    :value="scope.row.antipyreticAnalgesics ? scope.row.antipyreticAnalgesics.split(',') : []"/>
        </template>
      </el-table-column>
      <el-table-column label="解热镇痛抗炎药-其他" align="center" prop="antipyreticAnalgesicsOther"/>
      <el-table-column label="慢性疾病控制措施" align="center" prop="chronicControlMeasures">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.chronic_control_measures"
                    :value="scope.row.chronicControlMeasures ? scope.row.chronicControlMeasures.split(',') : []"/>
        </template>
      </el-table-column>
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
            v-hasPermi="['medicalHistory:medicalHistory:edit']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['medicalHistory:medicalHistory:remove']"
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

    <!-- 添加或修改病史信息对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="500px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="80px">
        <el-form-item label="关联用户ID" prop="userId">
          <el-input v-model="form.userId" placeholder="请输入关联用户ID"/>
        </el-form-item>
        <el-form-item label="是否有高血压" prop="hasHypertension">
          <el-select v-model="form.hasHypertension" placeholder="请选择是否有高血压">
            <el-option
              v-for="dict in dict.type.has_hypertension"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="高血压确诊几年" prop="hypertensionYears">
          <el-input v-model="form.hypertensionYears" placeholder="请输入高血压确诊几年"/>
        </el-form-item>
        <el-form-item label="高血压有无并发症" prop="hypertensionComplication">
          <el-select v-model="form.hypertensionComplication" placeholder="请选择高血压有无并发症">
            <el-option
              v-for="dict in dict.type.hypertension_complication"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="高血压并发症类型" prop="hypertensionComplicationTypes">
          <el-checkbox-group v-model="form.hypertensionComplicationTypes">
            <el-checkbox
              v-for="dict in dict.type.hypertension_complication_types"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="高血压并发症-其他" prop="hypertensionComplicationOther">
          <el-input v-model="form.hypertensionComplicationOther" placeholder="请输入高血压并发症-其他"/>
        </el-form-item>
        <el-form-item label="是否有糖尿病" prop="hasDiabetes">
          <el-select v-model="form.hasDiabetes" placeholder="请选择是否有糖尿病">
            <el-option
              v-for="dict in dict.type.has_diabetes"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="糖尿病确诊几年" prop="diabetesYears">
          <el-input v-model="form.diabetesYears" placeholder="请输入糖尿病确诊几年"/>
        </el-form-item>
        <el-form-item label="糖尿病有无并发症" prop="diabetesComplication">
          <el-select v-model="form.diabetesComplication" placeholder="请选择糖尿病有无并发症">
            <el-option
              v-for="dict in dict.type.hypertension_complication"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="糖尿病并发症类型" prop="diabetesComplicationTypes">
          <el-checkbox-group v-model="form.diabetesComplicationTypes">
            <el-checkbox
              v-for="dict in dict.type.hypertension_complication_types"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="糖尿病并发症-其他" prop="diabetesComplicationOther">
          <el-input v-model="form.diabetesComplicationOther" placeholder="请输入糖尿病并发症-其他"/>
        </el-form-item>
        <el-form-item label="糖化血红蛋白≥6.5%是否确诊糖尿病" prop="hba1cDiabetes">
          <el-select v-model="form.hba1cDiabetes" placeholder="请选择糖化血红蛋白≥6.5%是否确诊糖尿病">
            <el-option
              v-for="dict in dict.type.hba1c_diabetes"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="糖化血红蛋白确诊糖尿病几年" prop="hba1cYears">
          <el-input v-model="form.hba1cYears" placeholder="请输入糖化血红蛋白确诊糖尿病几年"/>
        </el-form-item>
        <el-form-item label="糖化血红蛋白糖尿病有无并发症" prop="hba1cComplication">
          <el-select v-model="form.hba1cComplication" placeholder="请选择糖化血红蛋白糖尿病有无并发症">
            <el-option
              v-for="dict in dict.type.hba1c_complication"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="糖化血红蛋白糖尿病并发症类型" prop="hba1cComplicationTypes">
          <el-checkbox-group v-model="form.hba1cComplicationTypes">
            <el-checkbox
              v-for="dict in dict.type.hba1c_complication_types"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="糖化血红蛋白糖尿病并发症-其他" prop="hba1cComplicationOther">
          <el-input v-model="form.hba1cComplicationOther" placeholder="请输入糖化血红蛋白糖尿病并发症-其他"/>
        </el-form-item>
        <el-form-item label="是否有高血脂" prop="hasHyperlipidemia">
          <el-select v-model="form.hasHyperlipidemia" placeholder="请选择是否有高血脂">
            <el-option
              v-for="dict in dict.type.has_hyperlipidemia"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="高血脂确诊几年" prop="hyperlipidemiaYears">
          <el-input v-model="form.hyperlipidemiaYears" placeholder="请输入高血脂确诊几年"/>
        </el-form-item>
        <el-form-item label="高血脂有无并发症" prop="hyperlipidemiaComplication">
          <el-select v-model="form.hyperlipidemiaComplication" placeholder="请选择高血脂有无并发症">
            <el-option
              v-for="dict in dict.type.hyperlipidemia_complication"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="高血脂并发症类型" prop="hyperlipidemiaComplicationTypes">
          <el-checkbox-group v-model="form.hyperlipidemiaComplicationTypes">
            <el-checkbox
              v-for="dict in dict.type.hyperlipidemia_complication_types"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="高血脂并发症-其他" prop="hyperlipidemiaComplicationOther">
          <el-input v-model="form.hyperlipidemiaComplicationOther" placeholder="请输入高血脂并发症-其他"/>
        </el-form-item>
        <el-form-item label="是否有高原常见病" prop="hasHighlandDiseases">
          <el-select v-model="form.hasHighlandDiseases" placeholder="请选择是否有高原常见病">
            <el-option
              v-for="dict in dict.type.has_highland_diseases"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="高原常见病" prop="highlandDiseases">
          <el-checkbox-group v-model="form.highlandDiseases">
            <el-checkbox
              v-for="dict in dict.type.highland_diseases"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="高原常见病-其他" prop="highlandDiseasesOther">
          <el-input v-model="form.highlandDiseasesOther" placeholder="请输入高原常见病-其他"/>
        </el-form-item>
        <el-form-item label="高原病是否接受正规治疗" prop="highlandTreatmentStatus">
          <el-select v-model="form.highlandTreatmentStatus" placeholder="请选择高原病是否接受正规治疗">
            <el-option
              v-for="dict in dict.type.highland_treatment_status"
              :key="dict.value"
              :label="dict.label"
              :value="dict.value"
            ></el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="长期服用的药物或保健品" prop="longTermMedications">
          <el-checkbox-group v-model="form.longTermMedications">
            <el-checkbox
              v-for="dict in dict.type.long_term_medications"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="长期用药-其他" prop="longTermMedicationsOther">
          <el-input v-model="form.longTermMedicationsOther" placeholder="请输入长期用药-其他"/>
        </el-form-item>
        <el-form-item label="服用的止痛药类型" prop="analgesicType">
          <el-checkbox-group v-model="form.analgesicType">
            <el-checkbox
              v-for="dict in dict.type.analgesic_type"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="服用的中枢止痛药" prop="centralAnalgesics">
          <el-checkbox-group v-model="form.centralAnalgesics">
            <el-checkbox
              v-for="dict in dict.type.central_analgesics"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="中枢止痛药-其他" prop="centralAnalgesicsOther">
          <el-input v-model="form.centralAnalgesicsOther" placeholder="请输入中枢止痛药-其他"/>
        </el-form-item>
        <el-form-item label="具体服用的解热镇痛抗炎药" prop="antipyreticAnalgesics">
          <el-checkbox-group v-model="form.antipyreticAnalgesics">
            <el-checkbox
              v-for="dict in dict.type.antipyretic_analgesics"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
        </el-form-item>
        <el-form-item label="解热镇痛抗炎药-其他" prop="antipyreticAnalgesicsOther">
          <el-input v-model="form.antipyreticAnalgesicsOther" placeholder="请输入解热镇痛抗炎药-其他"/>
        </el-form-item>
        <el-form-item label="慢性疾病控制措施" prop="chronicControlMeasures">
          <el-checkbox-group v-model="form.chronicControlMeasures">
            <el-checkbox
              v-for="dict in dict.type.chronic_control_measures"
              :key="dict.value"
              :label="dict.value">
              {{ dict.label }}
            </el-checkbox>
          </el-checkbox-group>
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
  listMedicalHistory,
  getMedicalHistory,
  delMedicalHistory,
  addMedicalHistory,
  updateMedicalHistory
} from "@/api/medicalHistory/medicalHistory"

export default {
  name: "MedicalHistory",
  dicts: ['hyperlipidemia_complication_types', 'highland_diseases', 'hba1c_complication', 'hba1c_complication_types', 'highland_treatment_status', 'hyperlipidemia_complication', 'hypertension_complication', 'analgesic_type', 'antipyretic_analgesics', 'has_hyperlipidemia', 'long_term_medications', 'hba1c_diabetes', 'hypertension_complication_types', 'chronic_control_measures', 'has_diabetes', 'has_hypertension', 'has_highland_diseases', 'central_analgesics'],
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
      // 病史信息表格数据
      medicalHistoryList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        userId: null,
        hasHypertension: null,
        hypertensionYears: null,
        hypertensionComplication: null,
        hypertensionComplicationTypes: null,
        hypertensionComplicationOther: null,
        hasDiabetes: null,
        diabetesYears: null,
        diabetesComplication: null,
        diabetesComplicationTypes: null,
        diabetesComplicationOther: null,
        hba1cDiabetes: null,
        hba1cYears: null,
        hba1cComplication: null,
        hba1cComplicationTypes: null,
        hba1cComplicationOther: null,
        hasHyperlipidemia: null,
        hyperlipidemiaYears: null,
        hyperlipidemiaComplication: null,
        hyperlipidemiaComplicationTypes: null,
        hyperlipidemiaComplicationOther: null,
        hasHighlandDiseases: null,
        highlandDiseases: null,
        highlandDiseasesOther: null,
        highlandTreatmentStatus: null,
        longTermMedications: null,
        longTermMedicationsOther: null,
        analgesicType: null,
        centralAnalgesics: null,
        centralAnalgesicsOther: null,
        antipyreticAnalgesics: null,
        antipyreticAnalgesicsOther: null,
        chronicControlMeasures: null,
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        userId: [
          {required: true, message: "关联用户ID不能为空", trigger: "blur"}
        ],
        hasHighlandDiseases: [
          {required: true, message: "是否有高原常见病不能为空", trigger: "change"}
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询病史信息列表 */
    getList() {
      this.loading = true
      listMedicalHistory(this.queryParams).then(response => {
        this.medicalHistoryList = response.rows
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
        hasHypertension: null,
        hypertensionYears: null,
        hypertensionComplication: null,
        hypertensionComplicationTypes: [],
        hypertensionComplicationOther: null,
        hasDiabetes: null,
        diabetesYears: null,
        diabetesComplication: null,
        diabetesComplicationTypes: [],
        diabetesComplicationOther: null,
        hba1cDiabetes: null,
        hba1cYears: null,
        hba1cComplication: null,
        hba1cComplicationTypes: [],
        hba1cComplicationOther: null,
        hasHyperlipidemia: null,
        hyperlipidemiaYears: null,
        hyperlipidemiaComplication: null,
        hyperlipidemiaComplicationTypes: [],
        hyperlipidemiaComplicationOther: null,
        hasHighlandDiseases: null,
        highlandDiseases: [],
        highlandDiseasesOther: null,
        highlandTreatmentStatus: null,
        longTermMedications: [],
        longTermMedicationsOther: null,
        analgesicType: [],
        centralAnalgesics: [],
        centralAnalgesicsOther: null,
        antipyreticAnalgesics: [],
        antipyreticAnalgesicsOther: null,
        chronicControlMeasures: [],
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
      this.title = "添加病史信息"
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const id = row.id || this.ids
      getMedicalHistory(id).then(response => {
        this.form = response.data
        this.form.hypertensionComplicationTypes = this.form.hypertensionComplicationTypes.split(",")
        this.form.diabetesComplicationTypes = this.form.diabetesComplicationTypes.split(",")
        this.form.hba1cComplicationTypes = this.form.hba1cComplicationTypes.split(",")
        this.form.hyperlipidemiaComplicationTypes = this.form.hyperlipidemiaComplicationTypes.split(",")
        this.form.highlandDiseases = this.form.highlandDiseases.split(",")
        this.form.longTermMedications = this.form.longTermMedications.split(",")
        this.form.analgesicType = this.form.analgesicType.split(",")
        this.form.centralAnalgesics = this.form.centralAnalgesics.split(",")
        this.form.antipyreticAnalgesics = this.form.antipyreticAnalgesics.split(",")
        this.form.chronicControlMeasures = this.form.chronicControlMeasures.split(",")
        this.open = true
        this.title = "修改病史信息"
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          this.form.hypertensionComplicationTypes = this.form.hypertensionComplicationTypes.join(",")
          this.form.diabetesComplicationTypes = this.form.diabetesComplicationTypes.join(",")
          this.form.hba1cComplicationTypes = this.form.hba1cComplicationTypes.join(",")
          this.form.hyperlipidemiaComplicationTypes = this.form.hyperlipidemiaComplicationTypes.join(",")
          this.form.highlandDiseases = this.form.highlandDiseases.join(",")
          this.form.longTermMedications = this.form.longTermMedications.join(",")
          this.form.analgesicType = this.form.analgesicType.join(",")
          this.form.centralAnalgesics = this.form.centralAnalgesics.join(",")
          this.form.antipyreticAnalgesics = this.form.antipyreticAnalgesics.join(",")
          this.form.chronicControlMeasures = this.form.chronicControlMeasures.join(",")
          if (this.form.id != null) {
            updateMedicalHistory(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addMedicalHistory(this.form).then(response => {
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
      this.$modal.confirm('是否确认删除病史信息编号为"' + ids + '"的数据项？').then(function () {
        return delMedicalHistory(ids)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {
      })
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('medicalHistory/medicalHistory/export', {
        ...this.queryParams
      }, `medicalHistory_${new Date().getTime()}.xlsx`)
    }
  }
}
</script>
