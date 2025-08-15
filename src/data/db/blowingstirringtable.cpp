#include "blowingstirringtable.h"

BlowingStirringTable::BlowingStirringTable(QObject* parent)
    : DataAccess(parent) {
  setTableName("blowing_stirring_parameters");
};

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void BlowingStirringTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取吹打策略List
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray BlowingStirringTable::getBlowingStirringList() {
  QJsonArray m_list;
  // 如果表不存在
  if (!initialized) return m_list;

  QSqlQuery query;

  query = queryTableSort(SortType::Asc, B.blowing_stirring_parameters_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    QString name = query.value(B.blowing_stirring_param_name).toString();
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
QList<QVariantMap> BlowingStirringTable::getParamData() {
  QList<QVariantMap> m_list;

  if (!initialized) return m_list;

  QSqlQuery query;

  query = queryTableSort(SortType::Asc, B.blowing_stirring_parameters_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 查询第一匹配的数值
  while (query.next()) {
    QVariantMap m_map;
    m_map[B.blowing_stirring_param_name] =
        query.value(BlowingStirringEnum::blowing_stirring_param_name)
            .toString();
    m_map[B.pre_aspirate_volume] =
        query.value(BlowingStirringEnum::pre_aspirate_volume).toInt();
    m_map[B.first_aspirate_speed] =
        query.value(BlowingStirringEnum::first_aspirate_speed).toInt();
    m_map[B.last_squirt_volume1] =
        query.value(BlowingStirringEnum::last_squirt_volume_1).toInt();
    m_map[B.last_squirt_speed1] =
        query.value(BlowingStirringEnum::last_squirt_speed_1).toInt();
    m_map[B.last_squirt_volume2] =
        query.value(BlowingStirringEnum::last_squirt_volume_2).toInt();
    m_map[B.last_squirt_speed2] =
        query.value(BlowingStirringEnum::last_squirt_speed_2).toInt();
    m_map[B.underliquid_wait_time] =
        query.value(BlowingStirringEnum::underliquid_wait_time).toInt();
    m_map[B.leave_liquid_z_position] =
        query.value(BlowingStirringEnum::leave_liquid_z_position).toInt();
    m_map[B.leave_liquid_z_speed] =
        query.value(BlowingStirringEnum::leave_liquid_z_speed).toInt();
    m_map[B.post_aspirate_volume] =
        query.value(BlowingStirringEnum::post_aspirate_volume).toInt();
    m_map[B.post_aspirate_speed] =
        query.value(BlowingStirringEnum::post_aspirate_speed).toInt();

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
bool BlowingStirringTable::updateParamData(const QString name,
                                           QVariantMap map) {
  if (!initialized) return false;
  // 遍历map更新数据
  return updateData(map, B.blowing_stirring_param_name, name);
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
bool BlowingStirringTable::deleteParamData(const QString name) {
  if (!initialized) return false;

  return deleteTableFromParam(B.blowing_stirring_param_name, name);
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
bool BlowingStirringTable::insertParamData(const QString name,
                                           QVariantMap map) {
  if (!initialized) return false;

  // 添加名称数据
  map[B.blowing_stirring_param_name] = name;
  map[B.transferpette_config_id] = 1;

  return singleInsert(map);
}
