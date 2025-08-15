#include "pcrconfigtable.h"

PcrConfigTable::PcrConfigTable(QObject* parent) : DataAccess(parent) {
  setTableName("pcr_config");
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
void PcrConfigTable::createTableStruct() {
  QSqlQuery query = getQuery();

  QString createTableStr =
      "CREATE TABLE pcr_config  (\
          pcr_config_id int NOT NULL AUTO_INCREMENT COMMENT 'pcr_config_id',\
          name varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PCR方案' COMMENT '方案中文名称',\
          scheme json NULL COMMENT 'PCR方案内容',\
          scheme_ui json NULL COMMENT 'PCR方案的UI内容',\
          description varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '说明',\
          PRIMARY KEY (pcr_config_id) USING BTREE\
        ) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;\
  ";

  query.prepare(createTableStr);

  if (!query.exec()) {
    qDebug() << "Error creating pcr_config table: " << query.lastError();
    initialized = false;
  } else {
    qDebug() << "pcr_config Table created successfully";
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-19
     * @Creator          Nueck
     * @FuncPurpose      获取pcr策略的全部数据给qml显示
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QJsonArray PcrConfigTable::getAllPcrConfigArray() {
  QSqlQuery query;

  query = queryTableSort(SortType::Desc, P.pcr_config_id);
  QJsonArray m_array;

  // 判断查询是否活跃
  if (!query.isActive()) return m_array;

  while (query.next()) {
    QString name = query.value(PcrConfigTableEnum::name).toString();
    QString id = query.value(PcrConfigTableEnum::pcr_config_id).toString();

    QJsonObject obj;
    obj["name"] = name;
    obj["value"] = id;
    obj["associatedData"] = QJsonArray();

    m_array.append(obj);
  }
  return m_array;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      获取名称pcrList
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QList<QVariantMap> PcrConfigTable::getPcrConfigTableList(const QString str,
                                                         int page, int num) {
  QList<QVariantMap> m_list;
  QSqlQuery query;

  query = fuzzyQueryTableFromParam(P.name, str, page, num, SortType::Desc,
                                   P.pcr_config_id);

  // 判断查询是否活跃
  if (!query.isActive()) return m_list;

  // 通过参数配置
  while (query.next()) {
    QVariantMap m_map;
    QString name = query.value(PcrConfigTableEnum::name).toString();
    QString desc = query.value(PcrConfigTableEnum::description).toString();
    m_map.insert(P.name, name);
    m_map.insert(P.desc, desc);

    m_list.append(m_map);
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-02
     * @Creator          Nueck
     * @FuncPurpose      通过参数查询数据(提供模糊查询)
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QMap<QString, QString> PcrConfigTable::getParamData(const QString name) {
  QMap<QString, QString> m_map;
  QSqlQuery query;

  query = queryTableFromParam(P.name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return m_map;

  if (query.first()) {
    QString name = query.value(PcrConfigTableEnum::name).toString();
    QString desc = query.value(PcrConfigTableEnum::description).toString();
    QString json = query.value(PcrConfigTableEnum::scheme).toString();
    QString ui = query.value(PcrConfigTableEnum::scheme_ui).toString();

    // 名称为K ，json为值
    m_map[P.name] = name;
    m_map[P.scheme] = json;
    m_map[P.desc] = desc;
    m_map[P.scheme_ui] = ui;
  }

  return m_map;
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-20
     * @Creator          Nueck
     * @FuncPurpose      判断名称是否存在
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool PcrConfigTable::judgeNameExist(const QString name) {
  QSqlQuery query;
  query = queryTableFromParam(P.name, name);

  // 判断查询是否活跃
  if (!query.isActive()) return false;

  while (query.next()) {
    return false;
  }

  return true;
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
bool PcrConfigTable::updateParamData(const QString name, QVariantMap map) {
  // 遍历map更新数据
  return updateData(map, P.name, name);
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
bool PcrConfigTable::deleteParamData(const QString name) {
  return deleteTableFromParam(P.name, name);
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
bool PcrConfigTable::insertParamData(QString name, QVariantMap map) {
  Q_UNUSED(name);

  if (singleInsert(map)) return true;
  return false;
}
