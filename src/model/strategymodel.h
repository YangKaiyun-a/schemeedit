#ifndef STRATEGYMODEL_H
#define STRATEGYMODEL_H

#include <QAbstractListModel>
#include <QObject>

#include "data/db/blowingstirringtable.h"
#include "data/db/liquidmovetable.h"
#include "data/db/materialkbtable.h"
#include "data/db/shakerconfig.h"

class StrategyModel : public QAbstractListModel {
  Q_PROPERTY(StrategyType type READ type WRITE setType NOTIFY typeChanged)
  Q_OBJECT

 public:
  explicit StrategyModel(QObject* parent = nullptr);

  enum StrategyType {
    Imbibing,   // 吸液
    Spray,      // 喷液体
    Blowing,    // 吹打
    shaker,     // 震荡
    MaterialKB  // 液体KB值

  };
  Q_ENUM(StrategyType)

 public:
  int columnCount(const QModelIndex& parent) const override;
  int rowCount(const QModelIndex& parent) const override;
  QVariant data(const QModelIndex& index, int role) const override;
  bool setData(const QModelIndex& index, const QVariant& value,
               int role = Qt::EditRole) override;
  QHash<int, QByteArray> roleNames() const override;

 public:
  StrategyType type();
  void setType(StrategyType type);

  Q_INVOKABLE int count() const;

  Q_INVOKABLE void setProperty(int index, const QVariant& key,
                               const QVariant& value);

  Q_INVOKABLE void remove(const int index);
  Q_INVOKABLE void removeIndexs(const int start, const int end);
  Q_INVOKABLE QVariantMap get(int index) const;
  Q_INVOKABLE void insert(const int index, const QVariantMap);
  Q_INVOKABLE QString backName(const QString name);  // 将名称更改数据库原来的

 signals:
  void typeChanged();

 public slots:
  void onDataChanged();

 private:
  void converToStrategyJson(QList<QVariantMap> list);
  QList<QVariantMap> getParamMap();
  void updateDataBase(const int index, QVariantMap map);
  QVariant data(int index, int role) const;

  void removeData(const int index);

  void insertData(const int index, const QVariantMap map);

 private:
  BlowingStirringTable B;
  LiquidMoveTable L;
  ShakerConfig S;
  MaterialKBTable M;

  ShakerConfigStruct s;

  StrategyType m_type;

  QStringList strategyTypeList;

  // 利用json存放数据
  QList<QJsonObject> m_data;

  QModelIndex start_index;
  QModelIndex end_index;
};

#endif  // STRATEGYMODEL_H
