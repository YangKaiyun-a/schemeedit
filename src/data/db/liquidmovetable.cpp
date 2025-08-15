#include "liquidmovetable.h"

LiquidMoveTable::LiquidMoveTable(QObject* parent) : DataAccess(parent) {
  setTableName("liquid_moving_parameters");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void LiquidMoveTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获得吸液策略参数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray LiquidMoveTable::getImbibingStrategyList() {
  QSqlQuery query;

  query = queryTableFromParamSort(
      liquidMoveStruct.param_type, QString::number(LiquidType::imbibing),
      SortType::Asc, liquidMoveStruct.liquid_moving_parameters_id);

  QJsonArray m_list;
  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    QString name = query.value(LiquidMoveEnum::liquid_moving_name).toString();

    // 存成json结构
    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = name;
    obj["associatedData"] = QJsonArray();
    m_list.append(obj);
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取喷液策略list
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray LiquidMoveTable::getSprayStrategyList() {
  QJsonArray m_list;
  QSqlQuery query;

  query = queryTableFromParamSort(
      liquidMoveStruct.param_type, QString::number(LiquidType::spray),
      SortType::Asc, liquidMoveStruct.liquid_moving_parameters_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    QString name = query.value(LiquidMoveEnum::liquid_moving_name).toString();

    // 存成json结构
    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = name;
    obj["associatedData"] = QJsonArray();
    m_list.append(obj);
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      通过参数查询数据生成json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QList<QVariantMap> LiquidMoveTable::getParamData(LiquidModeType type) {
  QList<QVariantMap> m_list;

  QSqlQuery query;

  if (type == LiquidModeType::imbibingMode) {
    query = queryTableFromParamSort(
        liquidMoveStruct.param_type, QString::number(LiquidType::imbibing),
        SortType::Asc, liquidMoveStruct.liquid_moving_parameters_id);

  } else if (type == LiquidModeType::sprayMode) {
    query = queryTableFromParamSort(
        liquidMoveStruct.param_type, QString::number(LiquidType::spray),
        SortType::Asc, liquidMoveStruct.liquid_moving_parameters_id);
  }

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 查询第一匹配的数值
  while (query.next()) {
    QVariantMap m_map;
    QString name = query.value(LiquidMoveEnum::liquid_moving_name).toString();
    m_map[liquidMoveStruct.liquid_moving_name] = name;
    m_map[liquidMoveStruct.pre_aspirate_volume] =
        query.value(LiquidMoveEnum::pre_aspirate_volume).toInt();
    m_map[liquidMoveStruct.aspirate_compensate_volume] =
        query.value(LiquidMoveEnum::squirt_trim_volume).toInt();
    m_map[liquidMoveStruct.squirt_trim_volume] =
        query.value(LiquidMoveEnum::squirt_trim_volume).toInt();
    m_map[liquidMoveStruct.squirt_trim_speed] =
        query.value(LiquidMoveEnum::squirt_trim_speed).toInt();
    m_map[liquidMoveStruct.aspirate_compensate_volume] =
        query.value(LiquidMoveEnum::aspirate_compensate_volume).toInt();
    m_map[liquidMoveStruct.squirt_compensate_volume] =
        query.value(LiquidMoveEnum::squirt_compensate_volume).toInt();
    m_map[liquidMoveStruct.underliquid_wait_time] =
        query.value(LiquidMoveEnum::underliquid_wait_time).toInt();
    m_map[liquidMoveStruct.leave_liquid_z_position] =
        query.value(LiquidMoveEnum::leave_liquid_z_position).toInt();
    m_map[liquidMoveStruct.leave_liquid_z_speed] =
        query.value(LiquidMoveEnum::leave_liquid_z_speed).toInt();
    m_map[liquidMoveStruct.post_aspirate_volume] =
        query.value(LiquidMoveEnum::post_aspirate_volume).toInt();
    m_map[liquidMoveStruct.post_aspirate_speed] =
        query.value(LiquidMoveEnum::post_aspirate_speed).toInt();

    m_list.append(m_map);
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      更新数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool LiquidMoveTable::updateParamData(const QString name,
                                      Constant::PipettingType type,
                                      QVariantMap map) {
  // 遍历map更新数据
  return updateData(map, liquidMoveStruct.liquid_moving_name, name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      删除数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool LiquidMoveTable::deleteParamData(const QString name,
                                      Constant::PipettingType type) {
  return deleteTableFromParam(liquidMoveStruct.liquid_moving_name, name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      插入数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool LiquidMoveTable::insertParamData(QString name,
                                      Constant::PipettingType type,
                                      QVariantMap map) {
  // 添加名称数据
  map.insert(liquidMoveStruct.liquid_moving_name, name);

  // 暂时没有看见移液器配置序号需要改动暂时使用默认值1作为基础
  map.insert(liquidMoveStruct.transferpette_config_id, 1);

  switch (type) {
    case Constant::PipettingType::imbibing:
      map.insert("param_type", 0);

      break;
    case Constant::PipettingType::spray:
      map.insert("param_type", 1);
      break;

    default:
      map.insert("param_type", -1);
      break;
  }

  return singleInsert(map);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      提取名称
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString LiquidMoveTable::extractName(const QString name) {
  return name.left(name.length() - 3);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      将名称转成数据库需要的名称
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString LiquidMoveTable::backName(QString name, Constant::PipettingType type) {
  // 如果吸液
  if (type == Constant::PipettingType::imbibing)
    return name + "_吸液";
  else if (type == Constant::PipettingType::spray)
    return name + "_喷液";
  return name;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      通过名称区分吸喷
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int LiquidMoveTable::differentiate(const QString name) {
  QString m_name = name.right(2);

  if (m_name == "吸液")
    return Constant::PipettingType::imbibing;
  else if (m_name == "喷液")
    return Constant::PipettingType::spray;

  return -1;
}
