#ifndef PROCESSTABLE_H
#define PROCESSTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "data/db/dataaccess.h"

struct ProcessTableStruct : public QObject {
  Q_OBJECT
  Q_PROPERTY(QString id MEMBER id);
  Q_PROPERTY(QString name MEMBER name);
  Q_PROPERTY(QString cName MEMBER cName);

 public:
  QString id = "table_id";
  QString name = "name";
  QString cName = "c_name";
};

class ProcessTable : public DataAccess {
  Q_OBJECT
 public:
  explicit ProcessTable(QObject *parent = nullptr);

 private:
  void createTableStruct() override;

 signals:

 public:
  QJsonArray getAllProcessTableArray();  // 获取所有的库的数据
};

#endif  // PROCESSTABLE_H
