#ifndef TABLEDATA_H
#define TABLEDATA_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "dataaccess.h"

struct TableDataStruct : public QObject {
  Q_OBJECT
  Q_PROPERTY(QString process_table_config_id MEMBER process_table_config_id);
  Q_PROPERTY(QString config_name MEMBER config_name);
  Q_PROPERTY(QString pt_config MEMBER pt_config);

 public:
  QString process_table_config_id = "process_table_config_id";
  QString config_name = "config_name";
  QString pt_config = "pt_config";
};

class TableData : public DataAccess {
  Q_OBJECT
 public:
  explicit TableData(QObject *parent = nullptr);

 public:
  QJsonArray getAllTableDataArray();

 private:
  void createTableStruct() override;

 signals:
};

#endif  // TABLEDATA_H
