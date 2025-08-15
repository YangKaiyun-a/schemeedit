#include "storagetable.h"

StorageTable::StorageTable(QObject* parent) : DataAccess{parent} {
  setTableName("storage");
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
void StorageTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      获取所有的数据生成一个array
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonArray StorageTable::getAllStorageArray() {
  // 这部分暂时这样写之后可能要改
  QString str = QString(
      "SELECT o.name, c.rows_in_shelf ,c.cols_in_shelf FROM storage o JOIN  "
      "shelf_type  c ON o.shelf_type_id = c.shelf_type_id");

  QSqlQuery query = getQuery();

  query.setForwardOnly(true);

  QJsonArray m_array;

  // 执行参数
  query.prepare(str);

  if (!query.exec()) {
    qDebug() << "Error getAllStorageArray: " << query.lastError();

    return QJsonArray();
  }

  while (query.next()) {
    QString name = query.value("name").toString();
    int rows = query.value("rows_in_shelf").toInt();
    int cols = query.value("cols_in_shelf").toInt();

    // A-H
    list << "A"
         << "B"
         << "C"
         << "D"
         << "E"
         << "F"
         << "G"
         << "H";

    QJsonArray array;
    // 生成板位数目
    for (int i = 1; i <= rows; i++) {
      for (int var = 1; var <= cols; ++var) {
        QString str = list.at(i - 1);
        QString localtion = QString("%1%2").arg(str).arg(var);

        QJsonObject innerObj;
        innerObj["name"] = localtion;
        innerObj["value"] = QString::number(rows * (var - 1) + i);

        array.append(innerObj);
      }
    }

    // 存成json结构
    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = name;
    obj["associatedData"] = array;

    m_array.append(obj);
  }

  return m_array;
}
