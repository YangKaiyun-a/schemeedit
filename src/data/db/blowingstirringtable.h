#ifndef BLOWINGSTIRRINGTABLE_H
#define BLOWINGSTIRRINGTABLE_H

#include <QJsonArray>
#include <QJsonObject>
#include <QObject>
#include <QSettings>

#include "dataaccess.h"

struct BlowingStirringStruct : public QObject {
  Q_OBJECT

  Q_PROPERTY(QString blowing_stirring_parameters_id MEMBER
                 blowing_stirring_parameters_id);
  Q_PROPERTY(
      QString blowing_stirring_param_name MEMBER blowing_stirring_param_name);
  Q_PROPERTY(QString material_id MEMBER material_id);
  Q_PROPERTY(QString transferpette_config_id MEMBER transferpette_config_id);
  Q_PROPERTY(QString first_aspirate_speed MEMBER first_aspirate_speed);
  Q_PROPERTY(QString mix_speed MEMBER mix_speed);
  Q_PROPERTY(QString last_squirt_volume1 MEMBER last_squirt_volume1);
  Q_PROPERTY(QString last_squirt_speed1 MEMBER last_squirt_speed1);
  Q_PROPERTY(QString last_squirt_volume2 MEMBER last_squirt_volume2);
  Q_PROPERTY(QString last_squirt_speed2 MEMBER last_squirt_speed2);
  Q_PROPERTY(QString underliquid_wait_time MEMBER underliquid_wait_time);
  Q_PROPERTY(QString leave_liquid_z_position MEMBER leave_liquid_z_position);
  Q_PROPERTY(QString leave_liquid_z_speed MEMBER leave_liquid_z_speed);
  Q_PROPERTY(QString post_aspirate_volume MEMBER post_aspirate_volume);
  Q_PROPERTY(QString post_aspirate_speed MEMBER post_aspirate_speed);
  Q_PROPERTY(QString pre_aspirate_volume MEMBER pre_aspirate_volume)

  Q_PROPERTY(QVariantList blowingParamList READ blowingParamList CONSTANT);

 public:
  QString blowing_stirring_parameters_id = "blowing_stirring_parameters_id";
  QString blowing_stirring_param_name = "blowing_stirring_param_name";
  QString material_id = "material_id";
  QString transferpette_config_id = "transferpette_config_id";
  QString pre_aspirate_volume = "pre_aspirate_volume";
  QString first_aspirate_speed = "first_aspirate_speed";
  QString mix_speed = "mix_speed";
  QString last_squirt_volume1 = "last_squirt_volume_1";
  QString last_squirt_speed1 = "last_squirt_speed_1";
  QString last_squirt_volume2 = "last_squirt_volume_2";
  QString last_squirt_speed2 = "last_squirt_speed_2";
  QString underliquid_wait_time = "underliquid_wait_time";
  QString leave_liquid_z_position = "leave_liquid_z_position";
  QString leave_liquid_z_speed = "leave_liquid_z_speed";
  QString post_aspirate_volume = "post_aspirate_volume";
  QString post_aspirate_speed = "post_aspirate_speed";

  QVariantList blowingParamList() {
    QVariantList list;

    list.append(blowing_stirring_param_name);
    list.append(pre_aspirate_volume);
    list.append(first_aspirate_speed);
    list.append(last_squirt_volume1);
    list.append(last_squirt_speed1);
    list.append(last_squirt_volume2);
    list.append(last_squirt_speed2);
    list.append(underliquid_wait_time);
    list.append(leave_liquid_z_position);
    list.append(leave_liquid_z_speed);
    list.append(post_aspirate_volume);
    list.append(post_aspirate_speed);

    return list;
  }
};

class BlowingStirringTable : public DataAccess {
  Q_OBJECT

 public:
  explicit BlowingStirringTable(QObject* parent = nullptr);

  enum BlowingStirringEnum {
    blowing_stirring_parameters_id = 0,
    blowing_stirring_param_name,
    material_id,              // 物料编码
    transferpette_config_id,  // 移液器配置序号',
    pre_aspirate_volume,      // 前吸体积。前吸空气体积。单位 uL
    first_aspirate_speed,     // 第一次吸液速度。单位 uL/s
    mix_speed,  // 吹打速度。单位 uL/s。丢弃，不再使用，由方案下发
    last_squirt_volume_1,     // 最后一次喷液体积。单位 uL'
    last_squirt_speed_1,      // 最后一次喷液速度。单位 uL/s'
    last_squirt_volume_2,     // 最后一次喷液体积。单位 uL'
    last_squirt_speed_2,      // 最后一次喷液速度。单位 uL/s'
    underliquid_wait_time,    // 液面下等待时间。单位 ms'
    leave_liquid_z_position,  //'离开液面高度。单位 mm'
    leave_liquid_z_speed,     // '离开液面速度。单位 mm/s'
    post_aspirate_volume,     // '回吸体积。单位 uL'
    post_aspirate_speed,      //'回吸速度。单位 uL/s'
  };
  Q_ENUM(BlowingStirringEnum);

 public:
  QJsonArray getBlowingStirringList();  // 获取吹打策略List
  QList<QVariantMap> getParamData();    // 通过名称和类型查询数据
  bool updateParamData(QString name,

                       QVariantMap map);  // 根据名称和类型更新数据
  bool deleteParamData(QString name);     // 通过参数删除数据
  bool insertParamData(QString name, QVariantMap);  // 插入数据

 private:
  void createTableStruct() override;

 signals:

 private:
  BlowingStirringStruct B;
};

#endif  // BLOWINGSTIRRINGTABLE_H
