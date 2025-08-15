#include "processlogic.h"

#include "data/Constant.h"
#include "data/db/nodetable.h"
#include "data/db/workflowtable.h"
#include "utils/generalutils.h"

ProcessLogic::ProcessLogic(QObject *parent) : QObject{parent},
    paramData(new ParamDataLogic)
{
    // 初始化node和平行节点值
    m_node = GlobConstant::Get().m_node;
    m_parallel = GlobConstant::Get().m_parallel;

    // 设置真实运行状态
    QSettings settings(GlobConstant::Get().configFile, QSettings::IniFormat);

    settings.beginGroup("Type");
    setOpenRealRun(settings.value("openRealRun", false).toBool());
    settings.endGroup();

    init();
}

void ProcessLogic::init()
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-07
     * @Creator          Nueck
     * @FuncPurpose      析构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
ProcessLogic::~ProcessLogic() = default;

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取配置模块
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getConfigModule()
{
    NodeTable n;
    QVariantMap map = n.getModule(NodeTable::Config);

    QVariantList m_lists;
    foreach (auto key, map.keys())
    {
        QVariantMap m_map;

        m_map["name"] = map.value(key);
        m_map["e_name"] = key;

        // 判断是不是特殊的标志
        if (key == "stage_mark")
        {
            m_map["type"] = ProcessType::MarkNode;
        }
        else
        {
            m_map["type"] = ProcessType::ConfigNode;
        }

        m_lists << m_map;
    }

    return m_lists;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取对应模块
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getModule(NodeTable::ModuleType type)
{
    NodeTable n;
    QVariantMap map = n.getModule(type);

    return moduleToJSon(map);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-18
     * @Creator          Nueck
     * @FuncPurpose      获取模块的多少
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getModuleContent()
{
    QVariantList m_modelList;

    // 设置有多少模块 // 设置有多少模块
    QList<QString> list;

    list << "DP24"
         << "PCR"
         << "堆栈"
         << "吸磁"
         << "冷存"
         << "震荡"
         << "转运"
         << "热封"
         << "卡扣"
         << "废料"
         << "复位";

    for (int var = 0; var < list.size(); ++var)
    {
        QVariantMap m_map;
        m_map["name"] = list.at(var);
        m_map["moduleType"] = NodeTable::ModuleType::DP24 + var;

        m_modelList.append(m_map);
    }

    return m_modelList;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-07
     * @Creator          Nueck
     * @FuncPurpose      获取actionList,用于qml调用
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getActionLists()
{
    NodeTable n;
    QVariantMap map = n.getCEContrast();

    return moduleToJSon(map);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      将模块转成json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::moduleToJSon(QVariantMap map)
{
    QVariantList m_lists;
    foreach (auto key, map.keys())
    {
        QVariantMap m_map;
        m_map["name"] = map.value(key);
        m_map["e_name"] = key;
        m_map["type"] = ProcessType::FlowNode;
        m_lists << m_map;
    }

    return m_lists;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-30
     * @Creator          Nueck
     * @FuncPurpose      获取组合动作节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getGroupActionLists()
{
    QVariantList m_lists;

    WorkFlowTable w;
    QVariantMap map = w.getCEContrast();

    // 遍历map和生成相应结构的json
    foreach (auto key, map.keys())
    {
        QVariantMap m_map;
        m_map["name"] = map.value(key);
        m_map["e_name"] = key;
        m_map["type"] = ProcessType::GroupNode;
        m_lists << m_map;
    }

    return m_lists;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-07
     * @Creator          Nueck
     * @FuncPurpose      获取流程节点数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessLogic::getProcessJson(QString e_name, ProcessType type)
{
    int deep = 0;

    QJsonObject m_obj;
    NodeTable n;
    switch (type)
    {
    case ProcessType::FlowNode:

        // 获取ui数据
        m_obj = n.getNodeUIJsonParam(e_name);
        return traverseJSON(m_obj, deep, ProcessType::FlowNode).toVariantMap();

        break;
    case ProcessType::GroupNode:

        return converToGroupJson(deep, e_name).toVariantMap();
        break;

    case ProcessType::ConfigNode:

        // 获取ui数据
        m_obj = n.getNodeUIJsonParam(e_name);

        return traverseJSON(m_obj, deep, ProcessType::ConfigNode).toVariantMap();
        break;

        // 获取标志节点的json
    case ProcessType::MarkNode:

        // 对于标志节点中的英文和中文名称一样
        return generateMarkJson(deep, e_name).toVariantMap();
        break;
    }

    return QVariantMap();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-30
     * @Creator          Nueck
     * @FuncPurpose      将组合节点的内容解析成相应的UI视图
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject ProcessLogic::converToGroupJson(int deep, QString e_name)
{
    // 创建json对象
    QJsonObject m_json;
    // 分支节点
    QJsonArray m_branch;

    WorkFlowTable w;
    // 英文节点转中文
    QString name = w.getCName(e_name);

    m_json.insert("name", name);
    m_json.insert("e_name", e_name);

    // 默认深度为0
    // 上一个或者下一个为空则为-1
    m_json.insert("deep", deep);
    m_json.insert("prevIndex", -1);
    m_json.insert("nextIndex", -1);

    m_json.insert("type", ProcessType::GroupNode);
    m_json.insert("branch_data", m_branch);
    m_json.insert("branch_name", "分支");

    // 分支类型(分支节点，提示节点)
    m_json.insert("branch_type", "");

    // 组合动作的节点数据
    QJsonObject obj = w.getNodeTableJson(e_name);

    int isConfig = obj.value("is_config").toInt();

    // 放在第二层避免listmodel自动把json统一结构
    m_json.insert("is_config", isConfig);

    QJsonArray m_data;
    // 如果是配置读取data中的数据

    // 把config数据拿出来
    QJsonArray m_array = obj.value("config").toArray();

    foreach (QJsonValue v, m_array)
    {
        if (v.isObject())
        {
            QJsonObject m_innerObj = v.toObject();
            // 对解析出来的节点进行UI化
            ProcessType m_type = judgeType(m_innerObj);
            m_data.append(traverseJSON(m_innerObj, deep, m_type));
        }
    }

    QJsonObject m_innerObj;

    m_innerObj.insert("group_data", m_data);

    m_innerObj.insert(m_node, e_name);

    m_json.insert("data", m_innerObj);

    return m_json;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-06
     * @Creator          Nueck
     * @FuncPurpose      获取标志节点的json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject ProcessLogic::generateMarkJson(int deep, QString name)
{
    // 创建json对象
    QJsonObject m_json;

    m_json.insert("name", name);
    m_json.insert("e_name", name);

    // 默认深度为0
    // 上一个或者下一个为空则为-1
    m_json.insert("deep", deep);
    m_json.insert("prevIndex", -1);
    m_json.insert("nextIndex", -1);

    m_json.insert("type", ProcessType::MarkNode);

    QJsonArray m_branch;
    m_json.insert("branch_data", m_branch);
    m_json.insert("branch_name", "分支");

    // 分支类型(分支节点，提示节点)
    m_json.insert("branch_type", "");

    QJsonObject m;
    m.insert(m_node, "stage_mark");
    m.insert("stage_message", name);
    m_json.insert("is_config", Constant::IsConfig::YES);
    m_json.insert("data", m);

    return m_json;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-10
     * @Creator          Nueck
     * @FuncPurpose      遍历节点中的json生成对应json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject ProcessLogic::traverseJSON(QJsonObject obj, int deep, ProcessType type)
{
    // 创建json对象
    QJsonObject m_json;
    // 分支节点
    QJsonArray m_branch;

    NodeTable n;
    // 英文节点转中文
    QString m_name = n.getCName(obj.value(m_node).toString());

    m_json.insert("name", m_name);
    m_json.insert("e_name", obj.value(m_node).toString());

    // 默认深度为0
    // 上一个或者下一个为空则为-1
    m_json.insert("deep", deep);
    m_json.insert("prevIndex", -1);
    m_json.insert("nextIndex", -1);

    m_json.insert("type", type);
    m_json.insert("data", obj);
    m_json.insert("branch_data", m_branch);
    m_json.insert("branch_name", "分支");

    // 分支类型(分支节点，提示节点)
    m_json.insert("branch_type", "");

    // 然后深度++
    deep++;

    return m_json;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-05
     * @Creator          Nueck
     * @FuncPurpose      根据名称判断所属类型
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
ProcessLogic::ProcessType ProcessLogic::judgeType(QJsonObject obj)
{
    QString name = obj.value(m_node).toString();

    NodeTable n;
    int module = n.getModuleRefer(name);

    switch (module)
    {
        // 如果节点显示为配置节点
    case NodeTable::ModuleType::Config:
        return ProcessType::ConfigNode;
        break;
    default:
        return ProcessType::FlowNode;
    }

    return ProcessType::FlowNode;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-08
     * @Creator          Nueck
     * @FuncPurpose      获取数据视图中的json数组
     * @InputParam       type是节点类型不是数据的显示的类型
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList ProcessLogic::getDataViewListJson(QVariantMap m_data, QString name, int type)
{
    QVariantList m_lists;

    // 根据类型判断是否是标志节点
    if (type == ProcessType::MarkNode || type == ProcessType::GroupNode)
        return m_lists;

    NodeTable n;

    return n.getNodeUIJson(m_data, name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-08
     * @Creator          Nueck
     * @FuncPurpose      将流程中的data数据list生成json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap ProcessLogic::parsingProcessListToJson(QVariantList list)
{
    // 创建一个json对象
    QVariantMap m_json;

    QJsonDocument doc = GeneralUtils::fromVariantList(list);

    if (doc.isArray())
    {
        QJsonArray array = doc.array();
        QJsonArray m_array;
        for (const QJsonValue &value : array)
        {
            QJsonObject obj = value.toObject();
            // 解析json文件
            m_array.append(dataToJSON(obj));
        }

        m_json.insert("config", m_array);
    }

    return m_json;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-11
     * @Creator          Nueck
     * @FuncPurpose      流程json转配置json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject ProcessLogic::dataToJSON(QJsonObject obj)
{
    QJsonObject m_obj;
    QJsonObject m_innerObj = obj.value("data").toObject();

    for (const QString &m_key : m_innerObj.keys())
    {
        if (m_key == "group_data") continue;
        m_obj.insert(m_key, m_innerObj.value(m_key));
    }

    if (!obj.value("branch_data").isArray()) return m_obj;

    // 用于解析子节点的所有
    //         m_data = obj.value("data").toObject();
    //         m_innerArray = m_data.value("group_data").toArray();
    //         foreach (QJsonValue m_value, m_innerArray) {
    //           QJsonObject m_innerObj = m_value.toObject();
    //           m_array.append(dataToJSON(m_innerObj));
    //         }

    QSettings settings(GlobConstant::Get().configFile, QSettings::IniFormat);

    // 设置分支显示情况
    QString m_type = settings.value("Type/BranchData").toString();

    QJsonArray m_array = obj.value("branch_data").toArray();
    if (m_array.isEmpty())
    {
        return m_obj;
    }
    else
    {
        QJsonArray m_innerArray;

        foreach (QJsonValue m_innerValue, m_array)
        {
            QJsonObject m_innerObj = m_innerValue.toObject();

            if (m_type == "string")
            {
                QJsonObject m_stringObj = m_innerObj.value("data").toObject();
                m_innerArray.append(m_stringObj.value(m_node).toString());
            }
            else if (m_type == "json")
            {
                m_innerArray.append(dataToJSON(m_innerObj));
            }
        }
        m_obj.insert(m_parallel, m_innerArray);
        return m_obj;
    }
}

QVariantList ProcessLogic::processLists()
{
    return m_processLists;
}

void ProcessLogic::setProcessLists(QVariantList list)
{
    m_processLists = list;
}

QString ProcessLogic::node()
{
    return m_node;
}

QString ProcessLogic::parallelNode()
{
    return m_parallel;
}

bool ProcessLogic::getOpenRealRun() const
{
    return openRealRun;
}

void ProcessLogic::setOpenRealRun(bool newOpenRealRun)
{
    if (openRealRun == newOpenRealRun)
        return;

    openRealRun = newOpenRealRun;

    emit openRealRunChanged();
}

ParamDataLogic *ProcessLogic::getParamData() const
{
    return paramData;
}

void ProcessLogic::setParamData(ParamDataLogic *newParamData)
{
    if (paramData == newParamData)
        return;

    paramData = newParamData;

    emit paramDataChanged();
}
