#ifndef PCRLOGIC_H
#define PCRLOGIC_H

#include "data/db/pcrconfigtable.h"
#include <QObject>
#include <QVariantMap>

class PCRLogic : public QObject {
  Q_OBJECT

public:
  explicit PCRLogic(QObject *parent = nullptr);
  ~PCRLogic() override;

public:
  Q_INVOKABLE QVariantMap saveToTable(QVariantMap map);
  Q_INVOKABLE QVariantMap removeData(QString name);
  Q_INVOKABLE QVariantList getPcrConfigList(int page, int num, QString str);
  Q_INVOKABLE QVariantMap getParamData(QString name);
  Q_INVOKABLE QVariantMap judgeNameExist(QString name);

signals:

private:
  QVariantMap updateData(QString name, QVariantMap map);

private:
  // 转化为json
  QJsonObject converToJson(QJsonObject arry);
  QVariantMap parsingJson(QString str);

  PcrConfigTable *P;

  PcrConfigStruct p;
};

#endif // PCRLOGIC_H
