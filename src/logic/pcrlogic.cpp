#include "pcrlogic.h"

#include "utils/generalutils.h"

PCRLogic::PCRLogic(QObject* parent) : QObject{parent}, P(new PcrConfigTable) {}

PCRLogic::~PCRLogic() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      保存文件成json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap PCRLogic::saveToTable(QVariantMap map) {
  // 将数据转化成doc可用
  QJsonObject obj = GeneralUtils::fromVariantMap(map);

  QString name = map.value("name").toString();

  // 生成json
  QJsonObject m_obj = converToJson(obj);

  QVariantMap m_map;

  m_map[p.name] = name;
  m_map[p.scheme] = GeneralUtils::fromObjToString(m_obj);
  m_map[p.scheme_ui] = GeneralUtils::fromObjToString(obj);
  m_map[p.desc] = map.value(p.desc).toString();

  bool isAdd = property("isAdd").toBool();

  if (isAdd) {
    bool status = P->insertParamData(name, m_map);

    if (status) {
      return GeneralUtils::returnInfo(status, "添加数据成功");
    }

    return GeneralUtils::returnInfo(status, "添加数据失败");

  } else {
    return updateData(name, m_map);
  }

  qDebug() << m_map;
  return GeneralUtils::returnInfo(false, "保存数据失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-19
     * @Creator          Nueck
     * @FuncPurpose      获取list列表
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QVariantList PCRLogic::getPcrConfigList(int page, int num, QString string) {
  QVariantList m_list;
  QList<QVariantMap> list = P->getPcrConfigTableList(string, page, num);

  foreach (const QVariantMap map, list) {
    QVariantMap m_map;
    QString name = map.value(p.name).toString();
    QString desc = map.value(p.desc).toString();
    m_map.insert("name", name);
    m_map.insert("desc", desc);
    m_list.append(m_map);
  }

  return m_list;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      删除数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap PCRLogic::removeData(QString name) {
  // 删除数据
  bool status = P->deleteParamData(name);
  if (status) {
    return GeneralUtils::returnInfo(status, "删除数据成功");
  }

  return GeneralUtils::returnInfo(status, "删除数据失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-20
     * @Creator          Nueck
     * @FuncPurpose      根据名称获取相对应的数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap PCRLogic::getParamData(QString name) {
  QMap<QString, QString> map = P->getParamData(name);
  QString obj = map.value(p.scheme_ui);

  return GeneralUtils::fromStringToJson(obj).object().toVariantMap();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-20
     * @Creator          Nueck
     * @FuncPurpose      将数据库文件解析对应的json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap PCRLogic::parsingJson(QString str) {
  QJsonDocument m_doc = GeneralUtils::fromStringToJson(str);

  if (!m_doc.isObject()) return QVariantMap();

  QJsonObject m_obj;

  QJsonObject obj = m_doc.object();

  QJsonArray array = obj.value("thermalCyclingConditions").toArray();

  foreach (const QJsonValue value, array) {
    if (value.isObject()) {
      QJsonObject m_innerObj = value.toObject();
      // 获取热盖温度
      m_obj.insert("lidTemperature",
                   m_innerObj.value("lidTemperature").toInt());

      // 获取步骤
      QJsonArray m_array = m_innerObj.value("step").toArray();

      QJsonArray m_innerArray;
      // 遍历步骤
      QJsonArray tempArray;

      int i = 0;
      int tempNum = 0;
      for (const QJsonValue& value : m_array) {
        QJsonObject innerObj = value.toObject();
        if (innerObj.value("loop").isObject()) {
          QJsonObject temp = innerObj.value("loop").toObject();
          int gotoNum = temp.value("goto").toInt();

          for (int j = 0; j < gotoNum; j++) {
            QJsonObject obj;
            obj.insert("times", 1);
            QJsonArray q;
            q.append(tempArray.at(j).toObject());
            obj.insert("innerModel", q);
            m_innerArray.append(obj);
          }

          QJsonObject obj;
          obj.insert("times", temp.value("repeat").toInt() + 1);

          QJsonArray q;
          for (int var = gotoNum - 1; var < i; ++var) {
            q.append(tempArray.at(var).toObject());
          }
          obj.insert("innerModel", q);

          m_innerArray.append(obj);

          tempNum = i;

          i++;
          continue;
        }
        QJsonObject ture = innerObj.value("temperature").toObject();

        QJsonObject tempObj;
        int time = ture.value("duration").toInt();
        int temperature = ture.value("temperature").toInt();
        double ramp = ture.value("ramp").toDouble();

        int hour = time / (60 * 60);
        int min = (time - (hour * 60 * 60)) / 60;
        int seconds = (time - (hour * 60 * 60)) - (min * 60);

        tempObj.insert("hour", hour);
        tempObj.insert("min", min);
        tempObj.insert("seconds", seconds);
        tempObj.insert("temperature", temperature);
        tempObj.insert("ramp", ramp);
        tempArray.append(tempObj);

        // 如果是最后
        if (i == m_array.count() - 1) {
          for (int var = tempNum; var < m_array.count(); ++var) {
            QJsonObject obj;
            obj.insert("times", 1);
            QJsonArray q;
            q.append(tempArray.at(var).toObject());
            obj.insert("innerModel", q);
            m_innerArray.append(obj);
          }
        }

        i++;
      }

      m_obj.insert("step", m_innerArray);

      return m_obj.toVariantMap();
    }
  }

  return QVariantMap();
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
QVariantMap PCRLogic::judgeNameExist(QString name) {
  if (P->judgeNameExist(name)) {
    return GeneralUtils::returnInfo(true, "");
  }
  return GeneralUtils::returnInfo(false, "方案名称重复");
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-16
     * @Creator          Nueck
     * @FuncPurpose      更新数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

QVariantMap PCRLogic::updateData(QString name, QVariantMap map) {
  // 生成json放进数据库
  bool status = P->updateParamData(name, map);

  if (status) {
    return GeneralUtils::returnInfo(status, "更新数据成功");
  }

  return GeneralUtils::returnInfo(status, "更新数据失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-15
     * @Creator          Nueck
     * @FuncPurpose      转化成json
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QJsonObject PCRLogic::converToJson(QJsonObject obj) {
  // 生成一个json
  QJsonObject m_mainObj;

  // 生成次节点
  QJsonArray secondaryArray;

  QJsonObject Obj;

  Obj.insert("id", "");

  if (obj.value("lidTemperature").isString())
    Obj.insert("lidTemperature", obj.value("lidTemperature").toString());
  else
    Obj.insert("lidTemperature", obj.value("lidTemperature").toInt());

  // 提取子节点
  if (obj.value("step").isArray()) {
    QJsonArray array = obj.value("step").toArray();

    QJsonArray m_array;

    // 遍历阶段节点
    int i = 1;
    int temp = 1;
    foreach (QJsonValue m_value, array) {
      // 拿到次数
      if (m_value.isObject()) {
        QJsonObject m_obj = m_value.toObject();

        int num = m_obj.value("times").toInt();
        bool hold = m_obj.value("hold").toBool();
        if (m_obj.value("innerModel").isArray()) {
          // 拿到步骤节点内容
          QJsonArray m_innerArray = m_obj.value("innerModel").toArray();
          // 将此时的第一个作为循环节点的开始
          temp = i;

          foreach (QJsonValue m_innerValue, m_innerArray) {
            if (m_innerValue.isObject()) {
              // 读取步骤节点数据
              QJsonObject m_innerObj = m_innerValue.toObject();

              // 获取数据
              int hour = m_innerObj.value("hour").toInt();
              int min = m_innerObj.value("min").toInt();
              int seconds = m_innerObj.value("seconds").toInt();
              int temperature = m_innerObj.value("temperature").toInt();
              double ramp = m_innerObj.value("ramp").toDouble();

              QJsonObject innerObj;
              innerObj.insert("nr", i);
              if (hold) {
                QJsonObject innerObj1;
                innerObj1.insert("temperature", temperature);
                innerObj.insert("pause", innerObj1);
                m_array.append(innerObj);
              } else {
                QJsonObject innerObj2;
                innerObj2.insert("ramp", ramp);
                innerObj2.insert("measure", "real time");
                innerObj2.insert("duration",
                                 seconds + min * 60 + hour * 60 * 60);
                innerObj2.insert("temperature", temperature);
                innerObj2.insert("durationChange", 0);
                innerObj2.insert("temperatureChange", 0);
                innerObj.insert("temperature", innerObj2);

                m_array.append(innerObj);
              }

              i++;
            }
          }
        }

        num--;

        if (num > 0) {
          QJsonObject innerObj;
          innerObj.insert("nr", i);
          QJsonObject loopObj;
          loopObj.insert("goto", temp);
          loopObj.insert("repeat", num);
          innerObj.insert("loop", loopObj);

          m_array.append(innerObj);

          i++;
        }
      }
    }

    Obj.insert("step", m_array);

    secondaryArray.append(Obj);
    m_mainObj.insert("thermalCyclingConditions", secondaryArray);
  }
  return m_mainObj;
}
