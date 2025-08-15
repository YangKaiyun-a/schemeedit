#include "generalutils.h"

GeneralUtils::GeneralUtils(QObject* parent) : QObject{parent} {}

/*-----------------------------------------------------------------
     * @FuncName         converToJson
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      Qbyte转json
     * @InputParam       QByteArray
     * @OutputParam      无
     * @Return           QJsonDocument
------------------------------------------------------------------*/
QJsonDocument GeneralUtils::converToJson(QByteArray data) {
  QJsonParseError json_error;

  QJsonDocument jsonDoc(QJsonDocument::fromJson(data, &json_error));

  if (json_error.error != QJsonParseError::NoError) {
    qWarning() << QString("converToJson: %1").arg(json_error.errorString());

    // 返回一个空的，可以用来判断
    return QJsonDocument();
  }
  return jsonDoc;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-20
     * @Creator          Nueck
     * @FuncPurpose      从QjsonObj转QSTring
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::fromObjToString(QJsonObject json) {
  QJsonDocument doc(json);

  QByteArray byte = doc.toJson(QJsonDocument::Compact);

  QString strJson(byte);
  return strJson;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-20
     * @Creator          Nueck
     * @FuncPurpose      从QjsonObj转QSTring
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::fromMapToString(QVariantMap json) {
  QJsonDocument doc(fromVariantMap(json));
  QString strJson(doc.toJson(QJsonDocument::Compact));
  return strJson;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      Qstring转QjsonDocument
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonDocument GeneralUtils::fromStringToJson(QString data) {
  QJsonParseError json_error;

  if (data.isEmpty()) {
    return QJsonDocument();
  }

  QJsonDocument jsonDoc(QJsonDocument::fromJson(data.toUtf8(), &json_error));

  if (json_error.error != QJsonParseError::NoError) {
    qWarning()
        << QString("fromStringToJson: %1 ").arg(json_error.errorString());

    // 返回一个空的，可以用来判断
    return QJsonDocument();
  }
  return jsonDoc;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      Json转String
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::fromJsonToString(QJsonDocument json) {
  // 使用QJsonDocument::Compact（无格式化）
  return QString(json.toJson(QJsonDocument::Compact));
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      int转QbyteArray
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QByteArray GeneralUtils::fromIntToQByteArray(int i) {
  QByteArray array;
  // 获取数字长度
  QDataStream stream(&array, QIODevice::WriteOnly);

  stream << i;

  return array;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-07
     * @Creator          Nueck
     * @FuncPurpose 将自定义的QVariantList转为Jsonarray字符串后转化成Qstring
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::fromVariantListToString(QVariantList lists) {
  QJsonParseError json_error;
  // QVariantList转为Jsonarray字符串
  QJsonArray jsonArray = QJsonArray::fromVariantList(lists);

  QJsonDocument jsonDoc(jsonArray);

  return QString(jsonDoc.toJson(QJsonDocument::Compact));
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-07
     * @Creator          Nueck
     * @FuncPurpose      将QVariantList转化成QJsonDocument
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonDocument GeneralUtils::fromVariantList(QVariantList lists) {
  QJsonParseError json_error;
  // QVariantList转为Jsonarray字符串
  QJsonArray jsonArray = QJsonArray::fromVariantList(lists);

  QJsonDocument jsonDoc(jsonArray);

  return jsonDoc;
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-08
     * @Creator          Nueck
     * @FuncPurpose      将QVariantMap转化成QJsonObject
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject GeneralUtils::fromVariantMap(QVariantMap map) {
  return QJsonObject::fromVariantMap(map);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-04
     * @Creator          Nueck
     * @FuncPurpose      将QVariantMap转化成QByteArray
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QByteArray GeneralUtils::fromVariantMapToQByteArray(QVariantMap map) {
  QJsonObject jsonObject = QJsonObject::fromVariantMap(map);
  QJsonDocument jsonDoc(jsonObject);
  QByteArray jsonData = jsonDoc.toJson();

  return jsonData;
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      获得长度为10相应随机字符
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::getRandomString(int length) {
  srand(QDateTime::currentMSecsSinceEpoch());

  const char ch[] = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
  int size = sizeof(ch);

  QString str;
  int num = 0;
  for (int i = 0; i < length; ++i) {
    num = rand() % (size - 1);
    str.append(ch[num]);
  }

  return str;
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      返回描述
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap GeneralUtils::returnInfo(bool status, const QString info) {
  QVariantMap m_map;

  m_map["status"] = status;
  m_map["desc"] = info;

  return m_map;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      获取时间的字符串形式
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QString GeneralUtils::getDateTimeString(QDateTime datatime) {
  return datatime.toString("yyyy-MM-dd hh:mm:ss");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-17
     * @Creator          Nueck
     * @FuncPurpose      获取当前时间的字符串形式
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QString GeneralUtils::getCurrentDataString() {
  QDateTime dateTime;
  return dateTime.currentDateTime().toString("yyyy-MM-dd hh:mm:ss");
}
