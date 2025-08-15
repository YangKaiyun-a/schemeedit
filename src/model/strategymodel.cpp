#include "strategymodel.h"

#include "data/Constant.h"
#include "utils/generalutils.h"

StrategyModel::StrategyModel(QObject* parent)
    : QAbstractListModel(parent),
      B(new BlowingStirringTable),
      L(new LiquidMoveTable),
      S(new ShakerConfig) {
  // 绑定信号
  connect(this, &StrategyModel::typeChanged, this,
          &StrategyModel::onDataChanged);
}

int StrategyModel::columnCount(const QModelIndex& parent) const {
  Q_UNUSED(parent);
  if (m_data.isEmpty()) {
    return 0;
  }
  return m_data.at(0).count();
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      数量
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
int StrategyModel::rowCount(const QModelIndex& parent) const {
  Q_UNUSED(parent);
  return m_data.count();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      继承数据显示方法
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariant StrategyModel::data(const QModelIndex& index, int role) const {
  QVariant value;
  if (index.isValid()) {
    return data(index.row(), role);
  }
  return value;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      设置数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool StrategyModel::setData(const QModelIndex& index, const QVariant& value,
                            int role) {
  QJsonValue m_value = value.toJsonValue();

  if (index.row() >= 0 && index.row() < count()) {
    if (m_value.isObject()) {
      QJsonObject m_obj = m_value.toObject();
      m_data.replace(index.row(), m_obj);

      Q_EMIT dataChanged(index, index);
      return true;
    }
  }

  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      别名
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QHash<int, QByteArray> StrategyModel::roleNames() const {
  QHash<int, QByteArray> roles;

  roles[Qt::UserRole] = "modelData";

  if (!m_data.isEmpty()) {
    QJsonObject obj = m_data.at(0);
    int i = 1;
    foreach (const QString& key, obj.keys()) {
      roles.insert(Qt::UserRole + i, key.toUtf8());
      i++;
    }
  }

  return roles;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      获取数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariant StrategyModel::data(int index, int role) const {
  QVariant v;

  if (index >= count() || index < 0) return v;

  switch (role) {
    case Qt::UserRole:

      return m_data.at(index);

      break;
    default:

      QString key = roleNames().value(role);

      return m_data.at(index).value(key).toString();

      break;
  }

  return v;
}

int StrategyModel::count() const { return m_data.count(); }

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      设置数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void StrategyModel::setProperty(int index, const QVariant& key,
                                const QVariant& value) {
  if (index >= 0 && index < count()) {
    QJsonObject obj = m_data.at(index);

    obj[key.toString()] = value.toJsonValue();

    // 更新数据库数据
    updateDataBase(index, obj.toVariantMap());

    m_data.replace(index, obj);

    emit dataChanged(createIndex(index, 0), createIndex(index, 0));
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      获取
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QVariantMap StrategyModel::get(int index) const {
  if (index >= 0 && index < count()) {
    return m_data.at(index).toVariantMap();
  }
  return QVariantMap();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      插入数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::insert(const int index, const QVariantMap map) {
  if (index >= 0 && index < count()) {
    if (m_data.isEmpty()) {
      return;
    }

    insertData(index, map);

    // 删除所有数据然后更新
    beginRemoveRows(QModelIndex(), 0, m_data.count() - 1);
    m_data.clear();
    endRemoveRows();

    onDataChanged();
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      删除数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::remove(const int index) {
  if (index >= 0 && index < m_data.count()) {
    removeData(index);

    // 删除所有数据然后更新
    beginRemoveRows(QModelIndex(), 0, m_data.count() - 1);
    m_data.clear();
    endRemoveRows();

    onDataChanged();
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      删除多个值
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::removeIndexs(const int start, const int end) {
  if (end < start) {
    qWarning() << "结束值大于开始，无法删除";
    return;
  }

  if (start >= 0 && end >= 0 && end < m_data.count()) {
    beginRemoveRows(QModelIndex(), start, end);

    // 删除数据
    int num = end - start + 1;
    m_data.remove(start, num);

    endRemoveRows();
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      删除数据库数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::removeData(const int index) {
  if (index >= 0) {
    QString name;

    LiquidMoveStruct l;
    BlowingStirringStruct b;
    MaterialKBStruct m;

    switch (m_type) {
      case StrategyType::Imbibing:

        name = m_data.at(index).value(l.liquid_moving_name).toString();
        L.deleteParamData(name, Constant::PipettingType::imbibing);
        break;
      case StrategyType::Spray:
        name = m_data.at(index).value(l.liquid_moving_name).toString();
        L.deleteParamData(name, Constant::PipettingType::spray);
        break;

      case StrategyType::Blowing:
        name = m_data.at(index).value(b.blowing_stirring_param_name).toString();
        B.deleteParamData(name);
        break;

      case StrategyType::shaker:
        S.deleteParamData(m_data.at(index).value(s.shake_config_id).toInt());
        break;
      case StrategyType::MaterialKB:
        M.deleteParamData(m_data.at(index).value(m.name).toString());
        break;
    }
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-12
     * @Creator          Nueck
     * @FuncPurpose      插入数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::insertData(const int index, const QVariantMap map) {
  QString name;

  LiquidMoveStruct l;
  BlowingStirringStruct b;
  MaterialKBStruct m;
  switch (m_type) {
    case StrategyType::Imbibing:

      name = map.value(l.liquid_moving_name).toString();
      L.insertParamData(name, Constant::PipettingType::imbibing, map);

      break;
    case StrategyType::Spray:

      name = map.value(l.liquid_moving_name).toString();
      L.insertParamData(name, Constant::PipettingType::spray, map);
      break;

    case StrategyType::Blowing:
      name = map.value(b.blowing_stirring_param_name).toString();
      B.insertParamData(name, map);
      break;

    case StrategyType::shaker:
      S.insertParamData(map.value(s.shake_config_id).toInt(), map);
      break;

    case StrategyModel::MaterialKB:
      M.insertParamData(map.value(m.name).toString(), map);
      break;
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-12
     * @Creator          Nueck
     * @FuncPurpose      将名称改成数据库原来的
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString StrategyModel::backName(const QString name) {
  switch (m_type) {
    case StrategyType::Imbibing:

      return L.backName(name, Constant::PipettingType::imbibing);

      break;
    case StrategyType::Spray:

      return L.backName(name, Constant::PipettingType::spray);
      break;

    default:
      return name;
      break;
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      处理type发生变化的信号
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::onDataChanged() {
  // 如果设置了类型去拿相应的数据
  QList<QVariantMap> list = getParamMap();

  converToStrategyJson(list);

  start_index = createIndex(0, 0);
  end_index = createIndex(m_data.count() - 1, 0);

  beginInsertRows(QModelIndex(), start_index.row(), end_index.row());

  emit dataChanged(start_index, end_index);

  endInsertRows();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      获取数据库对应参数的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QList<QVariantMap> StrategyModel::getParamMap() {
  QList<QVariantMap> m_list;

  switch (m_type) {
      // 吸液
    case StrategyType::Imbibing:

      m_list = L.getParamData(L.imbibingMode);

      break;
      // 喷液
    case StrategyType::Spray:
      m_list = L.getParamData(L.sprayMode);
      break;

      // 吹打
    case StrategyType::Blowing:
      m_list = B.getParamData();
      break;

      // 震荡
    case StrategyType::shaker:
      m_list = S.getParamData();
      break;

      // KB值
    case StrategyModel::MaterialKB:
      m_list = M.getParamData();
      break;
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-08
     * @Creator          Nueck
     * @FuncPurpose      更新数据库数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::updateDataBase(const int index, QVariantMap map) {
  if (m_type < 0) {
    qWarning() << ("update: type is empty");
    return;
  }

  LiquidMoveStruct l;
  BlowingStirringStruct b;
  MaterialKBStruct m;

  QString name;

  switch (m_type) {
      // 吸液
    case StrategyType::Imbibing:

      name = m_data.at(index).value(l.liquid_moving_name).toString();
      L.updateParamData(name, Constant::PipettingType::imbibing, map);
      break;
      // 喷液
    case StrategyType::Spray:
      name = m_data.at(index).value(l.liquid_moving_name).toString();
      L.updateParamData(name, Constant::PipettingType::spray, map);
      break;

      // 吹打
    case StrategyType::Blowing:
      name = m_data.at(index).value(b.blowing_stirring_param_name).toString();
      B.updateParamData(name, map);
      break;

      // 震荡
    case StrategyType::shaker:
      S.updateParamData(m_data.at(index).value(s.shake_config_id).toInt(), map);
      break;

      // KB值
    case StrategyModel::MaterialKB:
      M.updateParamData(m_data.at(index).value(m.name).toString(), map);
      break;
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-07
     * @Creator          Nueck
     * @FuncPurpose      将数据库数据转换成qml可用json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void StrategyModel::converToStrategyJson(QList<QVariantMap> list) {
  foreach (QVariantMap map, list) {
    QJsonObject m_obj = GeneralUtils::fromVariantMap(map);
    m_data.append(m_obj);
  }
}

StrategyModel::StrategyType StrategyModel::type() { return m_type; }

void StrategyModel::setType(StrategyType str) {
  m_type = str;
  emit typeChanged();
}
