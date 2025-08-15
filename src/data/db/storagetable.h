#ifndef STORAGETABLE_H
#define STORAGETABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "data/db/dataaccess.h"

class StorageTable : public DataAccess {
  Q_OBJECT
 public:
  explicit StorageTable(QObject *parent = nullptr);

 signals:

 public:
  QJsonArray getAllStorageArray();  // 获取所有的库的数据

 private:
  void createTableStruct() override;

 private:
  // 添加需要查询的数据
  QString m_name = "name";
  QString m_cName = "c_name";

  // 外键名称
  QString foreignkey = "storage_hole_config_id";
  // 外键需要查询的数据
  QString foreignData = "storage_hole_param";

  QList<QString> list;
};

#endif  // STORAGETABLE_H
