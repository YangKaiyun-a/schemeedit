#include "nodetable.h"

#include "data/Constant.h"
#include "utils/generalutils.h"

NodeTable::NodeTable(QObject *parent)
    : DataAccess(parent), W(new WorkNodeDetails) {
  setTableName("workflow_node");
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
void NodeTable::createTableStruct() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-26
     * @Creator          Nueck
     * @FuncPurpose      析构函数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
NodeTable::~NodeTable() = default;

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-30
     * @Creator          Nueck
     * @FuncPurpose      通过英文名称获取中文名称
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString NodeTable::getCName(QString name) {
  QSqlQuery query;

  NodeTableStruct n;

  query = queryTableFromParam(n.node_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return "";

  // 通过参数配置
  if (query.first()) {
    return query.value(NodeTable::node_c_name).toString();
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
QVariantMap NodeTable::getCEContrast() {
  QVariantMap map;
  QSqlQuery query;

  query = queryTable();

  // 判断查询是否活跃
  if (!query.isActive()) return map;

  // TODO:增加自定义性（表名可通过配置选项更改）
  // 通过参数配置
  while (query.next()) {
    QString k = query.value(NodeTable::node_name).toString();
    QString v = query.value(NodeTable::node_c_name).toString();

    // 英文为K 中文为V
    map[k] = v;
  }

  return map;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获得模块节点
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap NodeTable::getModule(NodeTable::ModuleType type) {
  QVariantMap m_map;

  QSqlQuery query;

  NodeTableStruct n;

  query = queryTableFromParam(n.node_module, QString::number(type));

  // 判断查询是否活跃
  if (!query.isActive()) return m_map;

  // 通过参数配置
  while (query.next()) {
    QString k = query.value(NodeTable::node_name).toString();
    QString v = query.value(NodeTable::node_c_name).toString();

    // 英文为K，中文为V
    m_map[k] = v;
  }

  return m_map;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-05
     * @Creator          Nueck
     * @FuncPurpose      获取英文和类型参照
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

int NodeTable::getModuleRefer(QString name) {
  QSqlQuery query;

  NodeTableStruct n;
  query = queryTableFromParam(n.node_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return ModuleType::Ohter;

  // 通过参数配置
  if (query.first()) {
    int i = query.value(NodeTableEnum::node_module).toInt();
    return i;
  }

  return ModuleType::Ohter;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-26
     * @Creator          Nueck
     * @FuncPurpose      通过英文名作为键调用data查询数据json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QJsonObject NodeTable::getNodeTableJson(QString name) {
  QJsonObject m_obj;

  QSqlQuery query;

  NodeTableStruct n;

  query = queryTableFromParam(n.node_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return m_obj;

  // 如果是不可配置参数归零
  //  通过参数配置
  if (query.first()) {
    QString node_config = query.value(NodeTable::node_config).toString();
    QJsonDocument m_doc = GeneralUtils::fromStringToJson(node_config);
    m_obj[GlobConstant::Get().m_node] =
        m_doc.object().value(GlobConstant::Get().m_node).toString();
    return m_obj;
  }

  return m_obj;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      获取ui数据List
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantList NodeTable::getNodeUIJson(QVariantMap data, QString name) {
  QVariantList m_list;

  QSqlQuery query;

  NodeTableStruct n;

  query = queryTableFromParam(n.node_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  QJsonObject m_obj;

  if (query.first()) {
    QVariant n = query.value(NodeTable::node_ui);

    if (n.isNull()) {
      return m_list;
    }

    QString ui = n.toString();

    QJsonDocument m_doc = GeneralUtils::fromStringToJson(ui);

    if (!m_doc.isObject()) return m_list;
    m_obj = m_doc.object();
  }

  QJsonArray array;
  // 处理数据
  if (m_obj.value("data").isArray()) {
    QJsonArray m_array = m_obj.value("data").toArray();
    // 遍历
    foreach (const QJsonValue value, m_array) {
      QString m_name = value.toString();
      if (!value.isUndefined()) {
        QJsonObject m_obj1 = W->getConfigDetails(m_name);

        QJsonObject m_obj2 = m_obj1.value("paramConfig").toObject();

        QJsonArray array1 = m_obj2.value("group").toArray();

        for (int i = 0; i < array1.count(); i++) {
          QJsonObject obj = array1[i].toObject();
          QString name = obj.value("name").toString();

          // 统一转成string类型
          obj["value"] = data.value(name).toString();
          array1[i] = obj;
        }

        m_obj2["group"] = array1;

        array.append(m_obj2);
      }
    }

    m_list = array.toVariantList();
    return m_list;
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-12
     * @Creator          Nueck
     * @FuncPurpose      获取特定Ui参数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject NodeTable::getNodeUIJsonParam(QString name) {
  QJsonObject m_obj;

  QSqlQuery query;

  NodeTableStruct n;

  query = queryTableFromParam(n.node_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return m_obj;

  // 生成一个c_node
  m_obj.insert(GlobConstant::Get().m_node, name);

  QJsonObject obj;
  if (query.first()) {
    QString ui = query.value(NodeTable::node_ui).toString();
    QJsonDocument m_doc = GeneralUtils::fromStringToJson(ui);

    if (!m_doc.isObject()) return m_obj;
    obj = m_doc.object();
  }

  // 解析ui的参数生成一个Qjsonobj给节点使用

  // 获取完整数据
  if (obj.value("data").isArray()) {
    QJsonArray m_array = obj.value("data").toArray();
    // 遍历
    foreach (const QJsonValue value, m_array) {
      QString m_name = value.toString();
      if (!value.isUndefined()) {
        QJsonObject m_obj1;
        m_obj1 = W->getConfigDetails(m_name);

        QJsonArray array =
            m_obj1.value("paramConfig").toObject().value("group").toArray();

        foreach (const QJsonValue m_value, array) {
          QString name = m_value.toObject().value("name").toString();
          QJsonValue value =
              m_value.toObject().value("value").toVariant().toJsonValue();

          m_obj.insert(name, value);
        }
      }
    }
  }

  return m_obj;
}
