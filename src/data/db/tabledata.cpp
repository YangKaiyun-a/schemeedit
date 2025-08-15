#include "tabledata.h"

#include "qjsonarray.h"

TableData::TableData(QObject *parent) : DataAccess{parent} {
  setTableName("process_table_config");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-2-1
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void TableData::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-02-13
     * @Creator          Nueck
     * @FuncPurpose      获取台面配置数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QJsonArray TableData::getAllTableDataArray() {
  QSqlQuery query;
  TableDataStruct t;

  query = queryTableSort(SortType::Desc, t.process_table_config_id);
  QJsonArray m_array;

  // 判断查询是否活跃
  if (!query.isActive()) return m_array;

  while (query.next()) {
    QString name = query.value(t.config_name).toString();

    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = name;

    m_array.append(obj);
  }
  return m_array;
}
