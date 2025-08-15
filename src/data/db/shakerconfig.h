#ifndef SHAKERCONFIG_H
#define SHAKERCONFIG_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>
#include <QSettings>

#include "dataaccess.h"

struct ShakerConfigStruct : public QObject {
  Q_OBJECT

  Q_PROPERTY(QString shake_config_id MEMBER shake_config_id);
  Q_PROPERTY(QString opt_mode MEMBER opt_mode);
  Q_PROPERTY(QString frequency MEMBER frequency);
  Q_PROPERTY(QString shake_duration MEMBER shake_duration);
  Q_PROPERTY(QString is_heat MEMBER is_heat);
  Q_PROPERTY(QString temperature MEMBER temperature);
  Q_PROPERTY(QString name MEMBER name);
  Q_PROPERTY(QString heat_duration MEMBER heat_duration);

  Q_PROPERTY(QVariantList ShakerConfigList READ ShakerConfigList CONSTANT);

 public:
  QString shake_config_id = "shaker_config_id";
  QString opt_mode = "opt_mode";
  QString frequency = "frequency";
  QString shake_duration = "shake_duration";
  QString is_heat = "is_heat";
  QString temperature = "temperature";
  QString name = "name";
  QString heat_duration = "heat_duration";

  QVariantList ShakerConfigList() {
    QVariantList list;

    list.append(shake_config_id);
    list.append(opt_mode);
    list.append(frequency);
    list.append(shake_duration);
    list.append(is_heat);
    list.append(temperature);
    list.append(name);
    list.append(heat_duration);

    return list;
  }
};
Q_DECLARE_METATYPE(ShakerConfigStruct);

// 震荡表的处理
class ShakerConfig : public DataAccess {
  Q_OBJECT
 public:
  explicit ShakerConfig(QObject* parent = nullptr);

  enum ShakerConfigEnum {
    shake_config_id = 0,
    opt_mode,        // 震荡模式
    frequency,       // 振荡频率
    shake_duration,  // 振荡时长
    is_heat,         // 是否加热
    temperature,     // 加热温度
    name,            // 加热方案
    heat_duration    // 加热时间
  };
  Q_ENUM(ShakerConfigEnum);

 signals:

 public:
  QJsonArray getShakerConfigList();   // 获取策略List
  QList<QVariantMap> getParamData();  // 通过名称和类型查询数据
  bool updateParamData(int name,
                       QVariantMap map);  // 根据名称和类型更新数据
  bool deleteParamData(int name);         // 通过参数删除数据
  bool insertParamData(int name, QVariantMap);  // 插入数据

 private:
  void createTableStruct() override;

 private:
  ShakerConfigStruct S;
};

#endif  // SHAKERCONFIG_H
