#ifndef MATERIALKBTABLE_H
#define MATERIALKBTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>

#include "data/db/dataaccess.h"

struct MaterialKBStruct : public QObject {
  Q_OBJECT
  Q_PROPERTY(QString bValue MEMBER bValue);
  Q_PROPERTY(QString name MEMBER name);
  Q_PROPERTY(QString kValue MEMBER kValue);
  Q_PROPERTY(QString id MEMBER id);
  Q_PROPERTY(QVariantList materialKBList READ materialKBList CONSTANT);

 public:
  QString name = "material_kb_name";
  QString bValue = "b_value";
  QString kValue = "k_value";
  QString id = "material_kb_id";

  QVariantList materialKBList() {
    QVariantList list;

    list.append(name);
    list.append(kValue);
    list.append(bValue);

    return list;
  }
};
Q_DECLARE_METATYPE(MaterialKBStruct)

class MaterialKBTable : public DataAccess {
  Q_OBJECT
 public:
  explicit MaterialKBTable(QObject *parent = nullptr);

 public:
  QJsonArray getMaterialKBList();     // 获取策略List
  QList<QVariantMap> getParamData();  // 通过名称和类型查询数据
  bool updateParamData(QString name,
                       QVariantMap map);  // 根据名称和类型更新数据
  bool deleteParamData(QString name);     // 通过参数删除数据
  bool insertParamData(QString name, QVariantMap);  // 插入数据

 private:
  void createTableStruct() override;

 signals:
};

#endif  // MATERIALKBTABLE_H
