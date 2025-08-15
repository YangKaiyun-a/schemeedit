#ifndef GENERALUTILS_H
#define GENERALUTILS_H

#include <QDataStream>
#include <QIODevice>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QJsonValue>
#include <QObject>

class GeneralUtils : public QObject {
  Q_OBJECT
 public:
  explicit GeneralUtils(QObject* parent = nullptr);

 public:
  // 使用静态方法，可以不需要new则使用
  // QByte转QjsonDocument
  static QJsonDocument converToJson(QByteArray data);

  // Qstring转QjsonDocument
  static QJsonDocument fromStringToJson(QString data);

  // QjsonDocument转QString
  static QString fromJsonToString(QJsonDocument json);

  // int转Qbyte
  static QByteArray fromIntToQByteArray(int i);

  // 从Qjsonobj转成Qstring
  static QString fromObjToString(QJsonObject json);

  // 从QVariantMap转成Qstring
  static QString fromMapToString(QVariantMap json);

  // 将自定义的QVariantList转为Jsonarray字符串后转化成QString
  static QString fromVariantListToString(QVariantList lists);

  // 将QVariantList转化成QJsonDocument
  static QJsonDocument fromVariantList(QVariantList lists);

  // 将QVariantMap转化成QJsonObject
  static QJsonObject fromVariantMap(QVariantMap map);

  // 将QVariantMap转化成QByteArray
  static QByteArray fromVariantMapToQByteArray(QVariantMap map);

  // 获取随机字符
  static QString getRandomString(int length);

  // 获取当前时间的字符串形式
  static QString getCurrentDataString();

  // 返回一个json给qml
  static QVariantMap returnInfo(bool status, QString info);

  // 返回时间的自定义格式
  static QString getDateTimeString(QDateTime datetime);

 signals:
};

#endif  // GENERALUTILS_H
