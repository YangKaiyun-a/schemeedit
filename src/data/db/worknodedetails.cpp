#include "worknodedetails.h"

#include "utils/generalutils.h"

WorkNodeDetails::WorkNodeDetails(QObject *parent) : DataAccess{parent} {
  setTableName("worknode_details");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      创建数据表结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void WorkNodeDetails::createTableStruct() {
  QSqlQuery query = getQuery();

  QString createTableStr =
      "CREATE TABLE worknode_details ( \
          worknode_details_name varchar(255) NOT NULL,\
          worknode_config_details json NULL,\
          CONSTRAINT worknode_details_pkey PRIMARY KEY (worknode_details_name)\
      )";

  query.prepare(createTableStr);

  if (!query.exec()) {
    qDebug() << "Error creating worknode_details table: " << query.lastError();
    initialized = false;
  } else {
    qDebug() << "worknode_details Table created successfully";
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-11
     * @Creator          Nueck
     * @FuncPurpose      获取关联的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject WorkNodeDetails::getConfigDetails(QString name) {
  QJsonObject m_obj;
  QSqlQuery query;

  query = queryTableFromParam(m_name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return m_obj;

  // 查询第一匹配的数值
  if (query.first()) {
    QString ui =
        query.value(WorkNodeDetailsEnum::worknode_config_deails).toString();
    QJsonDocument m_doc = GeneralUtils::fromStringToJson(ui);

    if (!m_doc.isObject()) return m_obj;
    m_obj = m_doc.object();
  }

  return m_obj;
}
