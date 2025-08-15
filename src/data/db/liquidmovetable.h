#ifndef LIQUIDMOVETABLE_H
#define LIQUIDMOVETABLE_H

#include <QObject>
#include <QSettings>

#include "data/Constant.h"
#include "dataaccess.h"

struct LiquidMoveStruct : public QObject {
    Q_OBJECT

    Q_PROPERTY(QString liquid_moving_parameters_id MEMBER liquid_moving_parameters_id);
    Q_PROPERTY(QString transferpette_config_id MEMBER transferpette_config_id);
    Q_PROPERTY(QString material_id MEMBER material_id);
    Q_PROPERTY(QString liquid_moving_name MEMBER liquid_moving_name);
    Q_PROPERTY(QString pre_aspirate_volume MEMBER pre_aspirate_volume);
    Q_PROPERTY(QString squirt_trim_volume MEMBER squirt_trim_volume);
    Q_PROPERTY(QString squirt_trim_speed MEMBER squirt_trim_speed);
    Q_PROPERTY(QString squirt_compensate_volume MEMBER squirt_compensate_volume);
    Q_PROPERTY(QString aspirate_compensate_volume MEMBER aspirate_compensate_volume);
    Q_PROPERTY(QString underliquid_wait_time MEMBER underliquid_wait_time);
    Q_PROPERTY(QString leave_liquid_z_position MEMBER leave_liquid_z_position);
    Q_PROPERTY(QString leave_liquid_z_speed MEMBER leave_liquid_z_speed);
    Q_PROPERTY(QString post_aspirate_volume MEMBER post_aspirate_volume);
    Q_PROPERTY(QString post_aspirate_speed MEMBER post_aspirate_speed);
    Q_PROPERTY(QString param_type MEMBER param_type);

    Q_PROPERTY(QVariantList imbibingParamList READ imbibingParamList CONSTANT);
    Q_PROPERTY(QVariantList sprayParamList READ sprayParamList CONSTANT);

public:
    QString liquid_moving_parameters_id = "liquid_moving_parameters_id";    // id
    QString transferpette_config_id = "transferpette_config_id";                      // 移液器配置序号
    QString material_id = "material_id";                                    // 物料编码
    QString liquid_moving_name = "liquid_moving_name";
    QString pre_aspirate_volume = "pre_aspirate_volume";                    // 前吸体积。前吸空气体积。单位 uL
    QString squirt_trim_volume = "squirt_trim_volume";                      // 回喷体积。吸液后回喷。单位 uL/s
    QString squirt_trim_speed = "squirt_trim_speed";                        // 回喷速度。吸液后回喷。单位 uL/s
    QString aspirate_compensate_volume = "aspirate_compensate_volume";      // 吸液补偿。单位 uL
    QString squirt_compensate_volume = "squirt_compensate_volume";          // 喷液补偿。单位 uL
    QString underliquid_wait_time = "underliquid_wait_time";                // 液面下等待时间。单位 ms
    QString leave_liquid_z_position = "leave_liquid_z_position";            // 离开液面高度。单位 mm
    QString leave_liquid_z_speed = "leave_liquid_z_speed";                  // 离开液面速度。单位 uL/s
    QString post_aspirate_volume = "post_aspirate_volume";                  // 回吸体积。单位 uL
    QString post_aspirate_speed = "post_aspirate_speed";                    // 回吸速度。单位 uL/s
    QString param_type = "param_type";

    QVariantList imbibingParamList()
    {
        QVariantList list;
        list.append(liquid_moving_name);
        list.append(pre_aspirate_volume);
        list.append(aspirate_compensate_volume);
        list.append(underliquid_wait_time);
        list.append(leave_liquid_z_position);
        list.append(leave_liquid_z_speed);
        list.append(post_aspirate_volume);
        list.append(post_aspirate_speed);

        return list;
    }

    QVariantList sprayParamList()
    {
        QVariantList list;

        list.append(liquid_moving_name);
        list.append(squirt_trim_volume);
        list.append(squirt_trim_speed);
        list.append(squirt_compensate_volume);
        list.append(underliquid_wait_time);
        list.append(leave_liquid_z_position);
        list.append(leave_liquid_z_speed);
        list.append(post_aspirate_volume);
        list.append(post_aspirate_speed);

        return list;
    }
};
Q_DECLARE_METATYPE(LiquidMoveStruct);


class LiquidMoveTable : public DataAccess {
    Q_OBJECT

public:
    explicit LiquidMoveTable(QObject* parent = nullptr);

    enum LiquidMoveEnum {
        liquid_moving_parameters_id = 0,  // id
        transferpette_config_id,          // 移液器配置序号
        material_id,                      // 物料编码
        liquid_moving_name,               //
        pre_aspirate_volume,  // 前吸体积。前吸空气体积。单位 uL
        squirt_trim_volume,   // 回喷体积。吸液后回喷。单位 uL/s
        squirt_trim_speed,    // 回喷速度
        aspirate_compensate_volume,  // 吸液补偿。单位 uL
        squirt_compensate_volume,    // 喷液补偿。单位 uL
        underliquid_wait_time,       // 液面下等待时间。单位 ms
        leave_liquid_z_position,     // 离开液面高度。单位 mm
        leave_liquid_z_speed,        // 离开液面速度。单位 uL/s
        post_aspirate_volume,        // 回吸体积。单位 uL
        post_aspirate_speed,         // 回吸速度。单位 uL/s
        param_type
    };
    Q_ENUM(LiquidMoveEnum);

    enum LiquidType {
        no = -1,
        imbibing = 0,
        spray,
        imbibingAndSpray,
    };
    Q_ENUM(LiquidType)

    enum LiquidModeType {
        imbibingMode = 0,
        sprayMode,
    };
    Q_ENUM(LiquidModeType)

public:
    QJsonArray getImbibingStrategyList();  // 获取吸液策略List
    QJsonArray getSprayStrategyList();     // 获取吸液策略List
    QList<QVariantMap> getParamData(
        LiquidModeType type);  // 通过名称和类型查询数据
    bool updateParamData(QString name, Constant::PipettingType type,
                         QVariantMap map);  // 根据名称和类型更新数据
    bool deleteParamData(QString name,
                         Constant::PipettingType type);  // 通过参数删除数据
    bool insertParamData(QString name, Constant::PipettingType type,
                         QVariantMap);  // 插入数据

    QString backName(QString name,
                     Constant::PipettingType type);  // 将名称转换成数据库名称

private:
    QString extractName(QString name);  // 提取名称
    int differentiate(QString name);    // 通过名称区分
    void createTableStruct() override;

signals:

private:
    LiquidMoveStruct liquidMoveStruct;
};

#endif  // LIQUIDMOVETABLE_H
