#include "materialkbtable.h"

MaterialKBTable::MaterialKBTable(QObject *parent) : DataAccess{parent} {
  setTableName("material_kb");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-14
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MaterialKBTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取策略List
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray MaterialKBTable::getMaterialKBList() {
  QJsonArray m_list;

  QSqlQuery query;

  MaterialKBStruct m;

  query = queryTableSort(SortType::Asc, m.id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    QString name = query.value(m.name).toString();
    // 存成json结构
    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = name;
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
QList<QVariantMap> MaterialKBTable::getParamData() {
  QList<QVariantMap> m_list;
  QSqlQuery query;

  MaterialKBStruct m;

  query = queryTableSort(SortType::Asc, m.id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 查询第一匹配的数值
  while (query.next()) {
    QVariantMap m_map;
    m_map.insert(m.name, query.value(m.name).toString());
    m_map.insert(m.bValue, query.value(m.bValue).toInt());
    m_map.insert(m.kValue, query.value(m.kValue).toInt());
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
bool MaterialKBTable::updateParamData(QString name, QVariantMap map) {
  MaterialKBStruct m;
  // 遍历map更新数据
  return updateData(map, m.name, name);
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
bool MaterialKBTable::deleteParamData(QString name) {
  MaterialKBStruct m;
  return deleteTableFromParam(m.name, name);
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
bool MaterialKBTable::insertParamData(QString name, QVariantMap map) {
  // 添加名称数据
  Q_UNUSED(name);

  return singleInsert(map);
}
