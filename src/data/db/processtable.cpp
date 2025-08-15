#include "processtable.h"

ProcessTable::ProcessTable(QObject *parent) : DataAccess{parent} {
  setTableName("process_table");
}

void ProcessTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-20
     * @Creator          Nueck
     * @FuncPurpose      获取腔室信息
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QJsonArray ProcessTable::getAllProcessTableArray() {
  QSqlQuery query;

  ProcessTableStruct p;

  query = queryTableSort(SortType::Asc, p.id);
  QJsonArray m_array;

  // 判断查询是否活跃
  if (!query.isActive()) return m_array;

  while (query.next()) {
    QString name = query.value(p.name).toString();
    QString cName = query.value(p.cName).toString();

    QJsonObject obj;
    obj["name"] = cName;
    obj["value"] = name;
    obj["associatedData"] = QJsonArray();

    m_array.append(obj);
  }
  return m_array;
}
