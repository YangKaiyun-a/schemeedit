#ifndef PROCESSLOGIC_H
#define PROCESSLOGIC_H

#include <QJsonDocument>
#include <QObject>
#include <QSettings>

#include "data/db/nodetable.h"
#include "paramdatalogic.h"

class ProcessLogic : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantList processLists READ processLists WRITE setProcessLists NOTIFY processListsChanged)
    Q_PROPERTY(QString node READ node NOTIFY nodeChanged)
    Q_PROPERTY(QString parallelNode READ parallelNode NOTIFY parallelNodeChanged)
    Q_PROPERTY(bool openRealRun READ getOpenRealRun WRITE setOpenRealRun NOTIFY openRealRunChanged)
    Q_PROPERTY(ParamDataLogic *paramData READ getParamData WRITE setParamData NOTIFY paramDataChanged)

public:
    explicit ProcessLogic(QObject *parent = nullptr);
    void init();
    ~ProcessLogic() override;

    enum ProcessType { FlowNode, MarkNode, ConfigNode, GroupNode };
    Q_ENUM(ProcessType);

signals:

    void processListsChanged();
    // processLists数据变化发送的信号
    void nodeChanged();
    void parallelNodeChanged();

    void openRealRunChanged();

    void paramDataChanged();

public:
    QVariantList processLists();    // 用于processLists中获取值
    void setProcessLists(QVariantList processLists);  // 用于processLists中的赋值
    QString node();                 // 获取数据库中json特有的标志（类似id）
    QString parallelNode();         // 获取数据库中json特有的标志（类似id）

public:
    Q_INVOKABLE QVariantList getActionLists();      // 获取动作节点
    Q_INVOKABLE QVariantList getConfigModule();     // 获取配置模块
    Q_INVOKABLE QVariantList getModuleContent();    // 获取模块分配多少
    Q_INVOKABLE QVariantList
    getModule(NodeTable::ModuleType type);           // 获取其他模块
    Q_INVOKABLE QVariantList getGroupActionLists();  // 获取组合动作节点
    Q_INVOKABLE QVariantMap
    getProcessJson(QString name,
                   ProcessLogic::ProcessType type);  // 通过name获取动作节点json
    Q_INVOKABLE QVariantList getDataViewListJson(QVariantMap data, QString name, int type);

    Q_INVOKABLE QVariantMap parsingProcessListToJson(QVariantList array);  // 将流程中的data数据list生成json

    bool getOpenRealRun() const;
    void setOpenRealRun(bool newOpenRealRun);

    ParamDataLogic *getParamData() const;
    void setParamData(ParamDataLogic *newParamData);

private:
    QJsonObject traverseJSON(QJsonObject m_obj, int deep, ProcessType type);  // 遍历获取数据库中的json生成对应json
    QJsonObject dataToJSON(QJsonObject obj);    // 流程json转配置json
    QJsonObject converToGroupJson(int deep, QString e_name);  // 将组合中的节点转换成可用json
    QJsonObject generateMarkJson(int deep, QString name);  // 通过名称生成标志节点的json
    QVariantList moduleToJSon(QVariantMap map);  // 将模块转化成json
    ProcessType judgeType(QJsonObject obj);

private:
    ParamDataLogic *paramData;

    bool openRealRun = false;
    QString m_node;               // 用于存放k值
    QString m_parallel;           // 用于存放平行节点名称
    QVariantList m_processLists;  // 存放processLists中的数值
};

#endif  // PROCESSLOGIC_H
