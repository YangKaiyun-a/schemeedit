#include "materialtable.h"

MaterialTable::MaterialTable(QObject *parent) : DataAccess{parent} {
  setTableName("material");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MaterialTable::createTableStruct() {}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      获取材料的所有数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray MaterialTable::getAllMaterialArray() {
  QSqlQuery query;

  query = queryTable();
  QJsonArray m_array;

  // 判断查询是否活跃
  if (!query.isActive()) return m_array;

  while (query.next()) {
    QString name = query.value(MaterialEnum::name).toString();
    QString cName = query.value(MaterialEnum::c_name).toString();
    QString type = query.value(MaterialEnum::m_type).toString();

    QJsonObject obj;
    QJsonArray m_array1;
    obj["name"] = cName;
    obj["value"] = name;
    obj["type"] = type;
    obj["associatedData"] = m_array1;

    m_array.append(obj);
  }
  return m_array;
}
