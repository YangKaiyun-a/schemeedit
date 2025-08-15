#ifndef PCRCONFIGTABLE_H
#define PCRCONFIGTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>
#include <QSettings>

#include "dataaccess.h"

struct PcrConfigStruct : public QObject {
  Q_OBJECT
  Q_PROPERTY(QString pcr_config_id MEMBER pcr_config_id);
  Q_PROPERTY(QString name MEMBER name);
  Q_PROPERTY(QString scheme MEMBER scheme);
  Q_PROPERTY(QString scheme_ui MEMBER scheme_ui);
  Q_PROPERTY(QString desc MEMBER desc);

 public:
  QString name = "name";
  QString pcr_config_id = "pcr_config_id";
  QString scheme = "scheme";
  QString scheme_ui = "scheme_ui";
  QString desc = "description";
};

class PcrConfigTable : public DataAccess {
  Q_OBJECT
 public:
  explicit PcrConfigTable(QObject* parent = nullptr);

  enum PcrConfigTableEnum {
    pcr_config_id,
    name,
    scheme,
    scheme_ui,
    description
  };
  Q_ENUM(PcrConfigTableEnum);

 signals:

 public:
  QJsonArray getAllPcrConfigArray();
  QList<QVariantMap> getPcrConfigTableList(QString str, int page,
                                           int num);  // 获取List
  QMap<QString, QString> getParamData(QString name);  // 通过名称和类型查询数据
  bool updateParamData(QString name,

                       QVariantMap map);  // 根据名称和类型更新数据
  bool deleteParamData(QString name);     // 通过参数删除数据
  bool insertParamData(QString name, QVariantMap);  // 插入数据
  bool judgeNameExist(QString name);

 private:
  void createTableStruct() override;

 private:
  PcrConfigStruct P;
};

#endif  // PCRCONFIGTABLE_H
