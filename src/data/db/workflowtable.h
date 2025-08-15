#ifndef WORKFLOWTABLE_H
#define WORKFLOWTABLE_H

#include <QObject>
#include <QSettings>

#include "dataaccess.h"

struct WorkFlowStruct : public QObject {
    Q_OBJECT

    Q_PROPERTY(QString workflow_config_id MEMBER workflow_config_id);
    Q_PROPERTY(QString sub_name MEMBER sub_name);
    Q_PROPERTY(QString sub_c_name MEMBER sub_c_name);
    Q_PROPERTY(QString sub_config MEMBER sub_config);
    Q_PROPERTY(QString is_config MEMBER is_config);
    Q_PROPERTY(QString sub_ui MEMBER sub_ui);
    Q_PROPERTY(QString flux MEMBER flux);
    Q_PROPERTY(QString create_time MEMBER create_time);
    Q_PROPERTY(QString modify_time MEMBER modify_time);
    Q_PROPERTY(QString description MEMBER description);

public:
    QString workflow_config_id = "workflow_config_id";
    QString sub_name = "sub_name";
    QString sub_c_name = "sub_c_name";
    QString sub_config = "sub_config";
    QString is_config = "is_config";
    QString sub_ui = "sub_ui";
    QString flux = "flux";
    QString create_time = "create_time";
    QString modify_time = "modify_time";
    QString description = "description";
    QString is_child_node = "is_child_node";
};

class WorkFlowTable : public DataAccess {
    Q_OBJECT

public:
    explicit WorkFlowTable(QObject* parent = nullptr);

    enum WorkFlowEnum {
        workflow_config_id,
        sub_name,
        sub_c_name,
        sub_config,
        is_config,
        sub_ui,
        flux,
        create_time,
        modify_time,
        description,
        is_child_node
    };
    Q_ENUM(WorkFlowEnum)

public:
    QList<QString> getWorkFlowList();
    QVariantList getWorkFlowTableList(int page, int num, QString str);  // 获取表的list(提供分页,提供模糊查询)
    QString getWorkFlowUIJson(QString e_name);                          // 通过英文名称获取UI文件
    bool updateParamData(QString e_name, QVariantMap map);              // 根据名称和类型更新数据
    bool deleteParamData(QString name);                                 // 通过参数删除数据
    bool insertParamData(QVariantMap);                                  // 插入数据
    QJsonObject getNodeTableJson(QString name);                         // 获取英文和json的map
    QVariantMap getCEContrast();                                        // 中英文的对照
    QString getCName(QString name);                                     // 通过英文名获取中文名称
    QString getRandomEName();                                           // 生成随机的英文名称
    bool cNameExistStatus(QString name);                                // 判断英文名称有没有重复的
    int getCount();                                                     // 获取数据的总数

private:
    void createTableStruct() override;
    bool eNameExistStatus(QString e_name);                              // 判断英文名称有没有重复的

public:
    WorkFlowStruct workFlowStruct;
};

#endif  // WORKFLOWTABLE_H
