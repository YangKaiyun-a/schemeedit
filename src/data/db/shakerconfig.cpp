#include "shakerconfig.h"

ShakerConfig::ShakerConfig(QObject* parent) : DataAccess(parent) {
  setTableName("shaker_config");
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
void ShakerConfig::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取策略List
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray ShakerConfig::getShakerConfigList() {
  QJsonArray m_list;

  QSqlQuery query;

  query = queryTableSort(SortType::Asc, S.shake_config_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    int name = query.value(ShakerConfigEnum::shake_config_id).toInt();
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
QList<QVariantMap> ShakerConfig::getParamData() {
  QList<QVariantMap> m_list;
  QSqlQuery query;

  query = queryTableSort(SortType::Asc, S.shake_config_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 查询第一匹配的数值
  while (query.next()) {
    QVariantMap m_map;
    m_map.insert(S.shake_config_id,
                 query.value(ShakerConfigEnum::shake_config_id).toInt());
    m_map.insert(S.frequency, query.value(ShakerConfigEnum::frequency).toInt());
    m_map.insert(S.shake_duration,
                 query.value(ShakerConfigEnum::shake_duration).toInt());
    m_map.insert(S.heat_duration,
                 query.value(ShakerConfigEnum::heat_duration).toInt());
    m_map.insert(S.name, query.value(ShakerConfigEnum::name).toString());
    m_map.insert(S.opt_mode, query.value(ShakerConfigEnum::opt_mode).toInt());
    m_map.insert(S.temperature,
                 query.value(ShakerConfigEnum::temperature).toInt());
    m_map.insert(S.is_heat, query.value(ShakerConfigEnum::is_heat).toInt());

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
bool ShakerConfig::updateParamData(int name, QVariantMap map) {
  // 遍历map更新数据
  return updateData(map, S.shake_config_id, QString::number(name));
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
bool ShakerConfig::deleteParamData(int name) {
  return deleteTableFromParam(S.shake_config_id, QString::number(name));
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
bool ShakerConfig::insertParamData(int name, QVariantMap map) {
  // 添加名称数据
  Q_UNUSED(name);

  return singleInsert(map);
}
