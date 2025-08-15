#include "magnenticbartable.h"

MagnenticBarTable::MagnenticBarTable(QObject *parent) : DataAccess{parent} {
  setTableName("magnentic_bar_config");
}

void MagnenticBarTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-19
     * @Creator          Nueck
     * @FuncPurpose      获取吸磁策略的全部数据给qml显示
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QJsonArray MagnenticBarTable::getAllMagnenticBarArray() {
  QSqlQuery query;

  MagnenticBarStruct m;

  query = queryTableSort(SortType::Desc, m.magnentic_bar_config_id);
  QJsonArray m_array;

  // 判断查询是否活跃
  if (!query.isActive()) return m_array;

  while (query.next()) {
    QString name = query.value(m.name).toString();
    QString id = query.value(m.magnentic_bar_config_id).toString();

    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = id;
    obj["associatedData"] = QJsonArray();

    m_array.append(obj);
  }
  return m_array;
}
