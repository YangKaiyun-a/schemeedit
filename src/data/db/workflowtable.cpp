#include "workflowtable.h"

#include "data/Constant.h"
#include "utils/generalutils.h"

WorkFlowTable::WorkFlowTable(QObject* parent) : DataAccess(parent)
{
    //此时会改变基类中的tableName变量
    setTableName("workflow_config");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void WorkFlowTable::createTableStruct()
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取List
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QList<QString> WorkFlowTable::getWorkFlowList()
{
    QSqlQuery query;

    // 对修改时间进行降序排序
    query = queryTableFromParam(workFlowStruct.is_config, QString::number(Constant::IsConfig::YES));

    QList<QString> m_list;
    // 判断查询是否活跃
    if (!query.isActive()) return m_list;

    // 通过参数配置
    while (query.next())
    {
        QString name = query.value(workFlowStruct.sub_name).toString();
        m_list.append(name);
    }

    return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-28
     * @Creator          Nueck
     * @FuncPurpose      获取table表的数据
     * @InputParam       第几页，一页多少。（page<0无效查询（传递-1））
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList WorkFlowTable::getWorkFlowTableList(int page, int num, const QString str)
{
    QVariantList m_list;
    QSqlQuery query;

    // 对参数进行过滤
    QVariantMap map;
    map[workFlowStruct.is_config] = Constant::IsConfig::YES;

    // 对修改时间进行降序排序（加模糊查询）
    query = fuzzyQueryTableUseParamAndSortAndPage(workFlowStruct.sub_c_name, str, page, num, SortType::Desc, workFlowStruct.modify_time, map);

    // 判断查询是否活跃
    if (!query.isActive())
        return m_list;

    // 通过参数配置
    while (query.next())
    {
        QVariantMap m_map;

        // 流程的id
        m_map["id"] = query.value(workFlowStruct.workflow_config_id).toInt();
        // 文本的英文（作为k）
        m_map["e_name"] = query.value(workFlowStruct.sub_name).toString();
        // 获取文件的内容
        m_map["name"] = query.value(workFlowStruct.sub_c_name).toString();
        // 通量
        m_map["flux"] = query.value(workFlowStruct.flux).toString();
        // 说明
        m_map["desc"] = query.value(workFlowStruct.description).toString();
        // 是否是子节点
        m_map["is_child_node"] = query.value(workFlowStruct.is_child_node).toBool();
        // 创建时间
        m_map["create_time"] = GeneralUtils::getDateTimeString(query.value(workFlowStruct.create_time).toDateTime());
        // 修改时间
        m_map["modify_time"] = GeneralUtils::getDateTimeString(query.value(workFlowStruct.modify_time).toDateTime());

        m_list.append(m_map);
    }

    return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-29
     * @Creator          Nueck
     * @FuncPurpose      通过名称获取UIjson
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString WorkFlowTable::getWorkFlowUIJson(const QString e_name)
{
    QString obj;
    QSqlQuery query;

    query = queryTableFromParam(workFlowStruct.sub_name, e_name);

    if (!query.isActive()) return obj;

    // 由于随机的名称是KEY，查到数据走第一数据
    if (query.first())
    {
        return query.value(workFlowStruct.sub_ui).toString();
    }
    return obj;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      更新数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool WorkFlowTable::updateParamData(const QString e_name, QVariantMap map)
{
    // 遍历map更新数据
    return updateData(map, workFlowStruct.sub_name, e_name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      删除数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool WorkFlowTable::deleteParamData(const QString e_name)
{
    return deleteTableFromParam(workFlowStruct.sub_name, e_name);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      插入数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool WorkFlowTable::insertParamData(QVariantMap map)
{
    // 设置is_config为可配置
    map[workFlowStruct.is_config] = Constant::IsConfig::YES;

    return singleInsert(map);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-30
     * @Creator          Nueck
     * @FuncPurpose      获取英文和json的多对照表
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject WorkFlowTable::getNodeTableJson(const QString name)
{
    QJsonObject m_obj;

    QSqlQuery query;

    query = queryTableFromParam(workFlowStruct.sub_name, name);

    // 判断查询是否活跃
    if (!query.isActive())
        return m_obj;

    // 通过参数配置
    if (query.first())
    {
        QString v = query.value(workFlowStruct.sub_config).toString();

        m_obj = GeneralUtils::fromStringToJson(v).object();
    }

    return m_obj;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-28
     * @Creator          Nueck
     * @FuncPurpose      获取随机名称（英文）
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString WorkFlowTable::getRandomEName()
{
    // 获取长度为10的随机名称
    QString eName = GeneralUtils::getRandomString(10);

    // 判断数据是否有相同的
    if (eNameExistStatus(eName))
    {
        // 否则递归生成
        return getRandomEName();
    }

    return eName;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-29
     * @Creator          Nueck
     * @FuncPurpose      获取数据总数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int WorkFlowTable::getCount()
{
    return getRowNum();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-28
     * @Creator          Nueck
     * @FuncPurpose      通过英文名判断是否有相同的
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool WorkFlowTable::eNameExistStatus(const QString e_name)
{
    // 查询一下，如果有数据则存在相同名称
    QSqlQuery query = queryTableFromParam(workFlowStruct.sub_name, e_name);

    // 判断查询是否活跃
    if (query.isValid())
        return true;

    return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-28
     * @Creator          Nueck
     * @FuncPurpose      通过中文名判断是否有相同的
     * @InputParam       无
     * @OutputParam      无C
     * @Return           无
------------------------------------------------------------------*/
bool WorkFlowTable::cNameExistStatus(const QString name)
{
    // 查询一下，如果有数据则存在相同名称
    QSqlQuery query = queryTableFromParam(workFlowStruct.sub_c_name, name);

    // 判断查询是否活跃
    if (query.isValid())
        return true;

    return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-30
     * @Creator          Nueck
     * @FuncPurpose      通过英文名称获取中文名称
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString WorkFlowTable::getCName(const QString name)
{
    QSqlQuery query;

    query = queryTableFromParam(workFlowStruct.sub_name, name);

    // 判断查询是否活跃
    if (!query.isActive())
        return "";

    // 通过参数配置
    if (query.first())
    {
        return query.value(workFlowStruct.sub_c_name).toString();
    }

    return "";
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-02
     * @Creator          Nueck
     * @FuncPurpose      中英文对照的的map
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap WorkFlowTable::getCEContrast()
{
    QVariantMap map;
    QSqlQuery query;

    query = queryTable();

    // 判断查询是否活跃
    if (!query.isActive())
        return map;

    // 通过参数配置
    while (query.next())
    {
        bool child = query.value(workFlowStruct.is_child_node).toBool();
        int config = query.value(workFlowStruct.is_config).toInt();
        if (config == 1)
            continue;

        // 如果是子流程和可配置
        if (child)
        {
            QString k = query.value(workFlowStruct.sub_name).toString();
            QString v = query.value(workFlowStruct.sub_c_name).toString();
            map[k] = v;
        }
    }

    return map;
}
