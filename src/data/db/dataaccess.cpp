#include "dataaccess.h"

#include "utils/stringutils.h"

DataAccess::DataAccess(QObject* parent) : QObject{parent}
{
    QString name = QStringLiteral("@0x%1").arg(quintptr(QThread::currentThreadId()), 16, 16, QLatin1Char('0'));

    if (QSqlDatabase::contains(name))
        connectionName = name;

    // 信号连接
    connect(this, &DataAccess::tableNameChanged, this, &DataAccess::tableNameChangedSlot);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      只是用来获取当前的query对象
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::getQuery()
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen() || tableName.isEmpty())
    {
        query.finish();
        return query;
    }
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      查询表的所有内容
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::queryTable()
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen() || tableName.isEmpty())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // 仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 设置访问数据库的字段
    QString str = QString("SELECT * FROM %1").arg(tableName);

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(str)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----query:" << tableName << "----" << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      查询所有数据后排序
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::queryTableSort(SortType type, QString sort_param)
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen() || tableName.isEmpty())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // 仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 添加排序
    QString sort;

    switch (type)
    {
    case SortType::Asc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "ASC";
        break;
    case SortType::Desc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "DESC";
        break;
    default:
        sort = "";
        break;
    }

    // 设置访问数据库的字段
    QString str = QString("SELECT * FROM %1 ORDER BY %6 %7")
                      .arg(tableName)
                      .arg(sort_param)
                      .arg(sort);

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(str)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----queryTableSort:" << tableName << "----" << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-23
     * @Creator          Nueck
     * @FuncPurpose      查询带参数的限制的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::queryTableFromParam(QString param, QString limit_param)
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // 仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 设置访问数据库的字段
    QString str;
    if (param.isEmpty())
    {
        str = QString("SELECT * FROM %1 ").arg(tableName);
    }
    else
    {
        str = QString("SELECT * FROM %1 WHERE %2 = '%3'")
                  .arg(tableName)
                  .arg(param)
                  .arg(limit_param);
    }

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(str)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----query:" << tableName << "----" << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      限制参数加排序
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::queryTableFromParamSort(QString param, QString limit_param, SortType type, QString sort_param)
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // 仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 添加排序
    QString sort;
    switch (type)
    {
    case SortType::Asc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "ASC";
        break;
    case SortType::Desc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "DESC";
        break;
    default:
        sort = "";
        break;
    }

    // 设置访问数据库的字段
    QString str;
    if (param.isEmpty())
    {
        str = QString("SELECT * FROM %1 ").arg(tableName);
    }
    else
    {
        str = QString("SELECT * FROM %1 WHERE %2 = '%3' ORDER BY %6 %7")
                  .arg(tableName)
                  .arg(param)
                  .arg(limit_param)
                  .arg(sort_param)
                  .arg(sort);
    }

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(str)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----queryTableFromParamSort:" << tableName << "----" << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      查询带参数的限制的数据(用于不确定数据表的查询有判断)
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::queryTableUseParam(QString table, QString param, QString limit_param)
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen() || table.isEmpty())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // TODO:如果数据表不存在
    //  判断数据表是否存在
    if (!tableExistStatus(table))
    {
        query.finish();
        return query;
    }

    // 仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 设置访问数据库的字段
    QString str;
    if (param.isEmpty() || limit_param.isEmpty())
    {
        str = QString("SELECT * FROM %1 ").arg(table);
    }
    else
    {
        str = QString("SELECT * FROM %1 WHERE %2 = '%3'")
                  .arg(table)
                  .arg(param)
                  .arg(limit_param);
    }

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(str)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----queryTableUseParam:" << tableName << "----"
                << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      模糊查询带排序限制的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QSqlQuery DataAccess::fuzzyQueryTableFromParam(QString param, QString limit,
                                               int page, int num, SortType type,
                                               QString sort_param) {
  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断数据库是否连接
  if (!QSqlDatabase::database(connectionName).isOpen() || tableName.isEmpty()) {
    query.finish();
    return query;
  }

  // 判断是否初始化正常
  if (!initialized) {
    query.finish();
    return query;
  }

  // 参数字段不能为空
  if (param.isEmpty()) {
    query.finish();
    return query;
  }

  // 写的有问题实力不够只能暂时这样（屎山需要你的帮忙）

  //  仅仅转发提高查询速度
  query.setForwardOnly(true);

  // 添加排序
  QString sort;
  switch (type) {
    case SortType::Asc:
      if (sort_param.isEmpty()) {
        query.finish();
        return query;
      }
      sort = "ASC";
      break;
    case SortType::Desc:
      if (sort_param.isEmpty()) {
        query.finish();
        return query;
      }
      sort = "DESC";
      break;
    default:
      sort = "";
      break;
  }

  // 走的是全模糊（由于走的全表查询性能会在大量数据同时查的时候会很慢）
  QString str;
  QString result;
  // 设置方式
  if (sort.isEmpty()) {
    if (page < 0) {
      str = QString("SELECT * FROM %1  WHERE %2  LIKE '%$%'")
                .arg(tableName)
                .arg(param);

    } else {
      str = QString("SELECT * FROM %1 WHERE %2 LIKE '%$%' LIMIT %4 OFFSET %3")
                .arg(tableName)
                .arg(param)
                .arg(num * page)
                .arg(num);
    }
  } else {
    if (page < 0) {
      str = QString("SELECT * FROM %1  WHERE %2  LIKE '%$%' ORDER BY %3 %4")
                .arg(tableName)
                .arg(param)
                .arg(sort_param)
                .arg(sort);
    } else {
      str = QString(
                "SELECT * FROM %1 WHERE %2 LIKE '%$%'  ORDER BY %5 %6 LIMIT "
                "%3 OFFSET %4")
                .arg(tableName)
                .arg(param)
                .arg(num * page)
                .arg(num)
                .arg(sort_param)
                .arg(sort);
    }
  }

  result = str.replace("$", limit);
  // 判断是否执行成功
  if (Q_LIKELY(query.exec(result))) {
    return query;
  }

  // 输出执行错误
  qCritical() << "----query(模糊查询):" << tableName << "----" << str
              << "---:" << query.lastError().text();

  query.finish();
  return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-30
     * @Creator          Nueck
     * @FuncPurpose      查询带条件带排序方式带查询数据限制limit
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QSqlQuery DataAccess::fuzzyQueryTableUseParamAndSortAndPage(QString param, QString limit, int page, int num, SortType type, QString sort_param, QVariantMap values)
{
    QSqlQuery query(QSqlDatabase::database(connectionName));

    // 判断数据库是否连接
    if (!QSqlDatabase::database(connectionName).isOpen() || tableName.isEmpty())
    {
        query.finish();
        return query;
    }

    // 判断是否初始化正常
    if (!initialized)
    {
        query.finish();
        return query;
    }

    // 参数字段不能为空
    if (param.isEmpty())
    {
        query.finish();
        return query;
    }

    // 写的有问题实力不够只能暂时这样（屎山需要你的帮忙）

    //  仅仅转发提高查询速度
    query.setForwardOnly(true);

    // 添加排序
    QString sort;
    switch (type)
    {
    case SortType::Asc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "ASC";
        break;
    case SortType::Desc:
        if (sort_param.isEmpty())
        {
            query.finish();
            return query;
        }
        sort = "DESC";
        break;
    default:
        sort = "";
        break;
    }

    // 限制条件将参数和值遍历处理放在参数字段里面
    QString args;
    foreach (const QString& key, values.keys())
    {
        args.append(QString("%1='%2' AND").arg(key).arg(values.value(key).toString()));
    }

    // 走的是全模糊（由于走的全表查询性能会在大量数据同时查的时候会很慢）
    QString str;
    // 设置方式
    if (sort.isEmpty())
    {
        if (page < 0)
        {
            str = QString("SELECT * FROM %1  WHERE %3 %2  LIKE '%$%'")
                      .arg(tableName)
                      .arg(param)
                      .arg(args);
        }
        else
        {
            str = QString("SELECT * FROM %1 WHERE %5 %2 LIKE '%$%' LIMIT %4 OFFSET %3")
                    .arg(tableName)
                    .arg(param)
                    .arg(num * page)
                    .arg(num)
                    .arg(args);
        }
    }
    else
    {
        if (page < 0)
        {
            str = QString("SELECT * FROM %1  WHERE %5 %2  LIKE '%$%' ORDER BY %3 %4")
                      .arg(tableName)
                      .arg(param)
                      .arg(sort_param)
                      .arg(sort)
                      .arg(args);
        }
        else
        {
            str = QString(
                      "SELECT * FROM %1 WHERE %2 %3 LIKE '%$%' ORDER BY %4 %5 LIMIT "
                      "%7 OFFSET %6")
                      .arg(tableName)
                      .arg(args)
                      .arg(param)
                      .arg(sort_param)
                      .arg(sort)
                      .arg(num * page)
                      .arg(num);
        }
    }

    QString result = str.replace("$", limit);

    // 判断是否执行成功
    if (Q_LIKELY(query.exec(result)))
    {
        return query;
    }

    // 输出执行错误
    qCritical() << "----fuzzyQueryTableUseParamAndSortAndPage(模糊查询):"
                << tableName << "----" << str
                << "---:" << query.lastError().text();

    query.finish();
    return query;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-31
     * @Creator          Nueck
     * @FuncPurpose      指定特定参数更新数据
     * @InputParam       字段名和参数 ，特定的限制和数据库的表名
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataAccess::updateData(QVariantMap values, QString param,
                            QString limit_param) {
  // 判断是否连接
  if (!QSqlDatabase::database(connectionName).isOpen() || values.isEmpty())
    return false;

  // 判断是否初始化正常
  if (!initialized) {
    return false;
  }

  // 将参数和值遍历处理放在参数字段里面
  QString args;

  QVariantMap::iterator iter = values.begin();

  while (iter != values.end()) {
    iter++;
    if (iter != values.end()) {
      iter--;
      args.append(QString("%1='%2',")
                      .arg(iter.key())
                      .arg(values.value(iter.key()).toString()));
    } else {
      iter--;
      args.append(QString("%1='%2'")
                      .arg(iter.key())
                      .arg(values.value(iter.key()).toString()));
    }
    iter++;
  }
  // 参数过滤数据库表名
  QString m_tableName = StringUtils::simplifyString(tableName);

  QString str;

  // 如果参数为空不更新数据
  if (param.isEmpty()) {
    return false;
  } else {
    str = QString("update %1 set %2 where %3='%4'")
              .arg(m_tableName)
              .arg(args)
              .arg(param)
              .arg(limit_param);
  }

  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断执行插入的成功情况
  if (query.exec(str)) {
    // 复用的query
    query.clear();
    return true;
  }

  // 执行错误输出日志
  qCritical() << "----updateData(更新数据):" << m_tableName
              << "----:" << query.lastError().text();

  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-31
     * @Creator          Nueck
     * @FuncPurpose      单行数据的插入使用insert set
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataAccess::singleInsert(QVariantMap values) {
  // 判断是否连接
  if (!QSqlDatabase::database(connectionName).isOpen() || values.isEmpty())
    return false;

  // 判断是否初始化正常
  if (!initialized) {
    return false;
  }

  // 将参数和值遍历处理放在参数字段里面
  QString args;
  QString datas;

  QVariantMap::iterator iter = values.begin();

  while (iter != values.end()) {
    iter++;
    if (iter != values.end()) {
      iter--;
      args.append(QString("%1,").arg(iter.key()));
      datas.append(QString("'%1',").arg(
          values.value(iter.key()).toString().remove("/")));
    } else {
      iter--;
      args.append(QString("%1").arg(iter.key()));
      datas.append(
          QString("'%1'").arg(values.value(iter.key()).toString().remove("/")));
    }
    iter++;
  }
  // 参数过滤数据库表名
  QString m_tableName = StringUtils::simplifyString(tableName);
  // 插入的的命令
  QString str = QString("INSERT INTO  %1 (%2) VALUES (%3)")
                    .arg(m_tableName)
                    .arg(args)
                    .arg(datas);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断执行插入的成功情况
  if (query.exec(str)) {
    // 复用的query
    query.clear();
    return true;
  }

  // 执行错误输出日志
  qCritical() << "----单行插入:" << m_tableName << "----:" << str
              << "----:" << query.lastError().text();

  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-31
     * @Creator          Nueck
     * @FuncPurpose      插入数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void DataAccess::insertData(QList<QList<QString>> values) {
  // 判断是否连接
  if (!QSqlDatabase::database(connectionName).isOpen() || values.isEmpty())
    return;

  // 值遍历处理放在参数字段里面
  QString args;
  int n = values.size();
  for (int i = 0; i < n; i++) {
    QList<QString> list = values.at(i);
    args.append("(");
    int len = list.size();
    for (int j = 0; j < len; ++j) {
      if (j == len - 1)
        args.append(QString("'%1'").arg(list.at(j)));
      else
        args.append(QString("'%1',").arg(list.at(j)));
    }
    if (i == n - 1)
      args.append(")");
    else
      args.append("),");
  }

  // 参数过滤数据库表名
  QString m_tableName = StringUtils::simplifyString(tableName);
  // 插入的的命令
  QString str = QString("insert into %1 values %2").arg(m_tableName).arg(args);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断执行插入的成功情况
  if (query.exec(str)) {
    // 复用的query
    query.clear();
    return;
  }

  // 执行错误输出日志
  qCritical() << "----insertData(插入数据):" << m_tableName
              << "----:" << query.lastError().text();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-27
     * @Creator          Nueck
     * @FuncPurpose      通过两个参数删除确定的表中数据
     * @InputParam       表名，列表字段名，需要删除的字段名
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

bool DataAccess::deleteTableFromParam(QString param1, QString param2) {
  // 判断是否连接
  if (!QSqlDatabase::database(connectionName).isOpen() || param1.isEmpty() ||
      param2.isEmpty())
    return false;

  // 判断是否初始化正常
  if (!initialized) {
    return false;
  }

  // 参数过滤
  QString m_tableName = StringUtils::simplifyString(tableName);

  QString str = QString("delete from %1 where %2 = '%3'")
                    .arg(m_tableName)
                    .arg(param1)
                    .arg(param2);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断执行删除成功情况
  if (query.exec(str)) {
    // 复用的query
    query.clear();
    return true;
  }
  // 执行错误输出日志
  qCritical() << "----deleteTableFromParam:" << tableName
              << "----:" << query.lastError().text();

  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-27
     * @Creator          Nueck
     * @FuncPurpose      删除表中的所有数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void DataAccess::deleteTableAllData() {
  // 判断是否连接
  if (!QSqlDatabase::database(connectionName).isOpen()) return;

  // 判断是否初始化正常
  if (!initialized) return;

  // 对表名的初步过滤
  QString m_tableName = StringUtils::simplifyString(tableName);

  QString str = QString("delete from %1").arg(m_tableName);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  // 判断执行删除成功没
  if (query.exec(str)) {
    // 复用的query
    query.clear();
    return;
  }

  // 执行错误输出日志
  qCritical() << "----deleteTableAllData:" << tableName
              << "----:" << query.lastError().text();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      获取数据表的列数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int DataAccess::getColumn() {
  // 设置运行参数
  QString countStr = QString(
                         "select count(*) from INFORMATION_SCHEMA.COLUMNS "
                         "where table_name='%1' ")
                         .arg(tableName);

  // 拿到数据库
  QSqlQuery query(QSqlDatabase::database(connectionName));

  if (!query.exec(countStr)) {
    // 执行错误输出日志
    qCritical() << "----getColumn:" << tableName
                << "----:" << query.lastError().text();
  }

  query.first();
  int i = query.value(0).toInt();
  // 复用的query
  query.clear();
  return i;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-29
     * @Creator          Nueck
     * @FuncPurpose      获取数据库的总数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int DataAccess::getRowNum() {
  // 设置运行参数
  QString countStr = QString("select count(*) from %1 ").arg(tableName);

  // 拿到数据库
  QSqlQuery query(QSqlDatabase::database(connectionName));

  if (!query.exec(countStr)) {
    // 执行错误输出日志
    qCritical() << "----getRowNum:" << tableName
                << "----:" << query.lastError().text();

    return 0;
  }

  query.first();
  int i = query.value(0).toInt();
  query.clear();
  return i;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      判断表是否存在
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataAccess::tableExistStatus(QString name)
{
    QSqlDatabase db = QSqlDatabase::database(connectionName);
    QStringList tables = db.tables();
    if (tables.contains(name))
    {
        // 表存在
        return true;
    }
    else
    {
        // 表不存在
        return false;
    }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      判断字段是否存在
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataAccess::tableFieldExistStatus(QString field) {
  if (!QSqlDatabase::database(connectionName).isOpen()) return false;

  QString str = QString(
                    "SELECT * FROM INFORMATION_SCHEMA.COLUMNS \
                        WHERE TABLE_NAME = '%1' AND COLUMN_NAME = '%2'")
                    .arg(tableName)
                    .arg(field);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  query.prepare(str);

  if (Q_LIKELY(!query.exec())) {
    // 执行错误输出日志
    qCritical() << "----tableFieldExistStatus:" << tableName
                << "----:" << query.lastError().text();
    return false;
  }

  // 如果有数据则存在字段
  if (Q_LIKELY(query.isValid())) {
    return true;
  }
  // 执行错误输出日志
  qCritical() << "----tableFieldExistStatus:" << tableName
              << "----:" << query.lastError().text();
  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      重置自增id(使用时候数据清空才有效)
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataAccess::resetAutoIncrement() {
  QString str = QString("ALTER TABLE %1 AUTO_INCREMENT = 1").arg(tableName);

  QSqlQuery query(QSqlDatabase::database(connectionName));

  query.prepare(str);

  if (Q_LIKELY(!query.exec())) {
    // 执行错误输出日志
    qCritical() << "----tableFieldExistStatus:" << tableName << "----:" << str
                << "---:" << query.lastError().text();
    return false;
  }

  return true;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-27
     * @Creator          Nueck
     * @FuncPurpose      数据表更改变化
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void DataAccess::tableNameChangedSlot()
{
    // 判断表是否存在
    if (tableExistStatus(tableName))
        initialized = true;
    else
        createTableStruct();
}

QString DataAccess::getTableName() const
{
    return tableName;
}

void DataAccess::setTableName(const QString& newTableName)
{
    if (tableName == newTableName)
        return;

    tableName = newTableName;
    emit tableNameChanged();
}
