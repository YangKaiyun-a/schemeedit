#include "mqttlogic.h"

#include "data/Constant.h"
#include "processlogic.h"
#include "utils/generalutils.h"

MqttLogic::MqttLogic(QObject* parent) : QObject{parent} { connectToServer(); }

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-30
     * @Creator          Nueck
     * @FuncPurpose      连接服务器
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void MqttLogic::connectToServer() {
  // 配置文件初始化
  QSettings settings(GlobConstant::Get().configFile, QSettings::IniFormat);

  // 创建Mqtt服务
  realClient = new MqttClient();
  receiveClient = new MqttClient();

  settings.beginGroup("Mqtt");
  // 读取配置文件信息
  QString host = settings.value("Host").toString();
  int hostPort = settings.value("HostPort").toInt();
  QString receiveHost = settings.value("ReceiveHost").toString();
  int receivePort = settings.value("ReceivePort").toInt();

  settings.endGroup();

  // 连接服务器
  realClient->connected(host, hostPort, "服务器");

  // 接受服务器作为主要给qml信息的
  receiveClient->connected(receiveHost, receivePort, "接受服务器");

  // 连接信号
  connect(realClient, &MqttClient::mqttDisconnect, this,
          &MqttLogic::brokerDisconnected);
  connect(receiveClient, &MqttClient::mqttDisconnect, this,
          &MqttLogic::brokerDisconnected);

  connect(realClient, &MqttClient::connectedStatusChanged, this,
          &MqttLogic::handleConnected);
  connect(receiveClient, &MqttClient::connectedStatusChanged, this,
          &MqttLogic::handleConnected);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      Mqtt开启服务
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
QVariantMap MqttLogic::startRun(QVariantList data, MqttLogic::MqttType type) {
  if (!receiveClient->m_connectedStatus)
    return GeneralUtils::returnInfo(false, "接受信息地址没有连接");

  // 判断连接状态
  if (!realClient->m_connectedStatus) {
    return GeneralUtils::returnInfo(true, "服务器没有连接");
  }

  QVariantMap json;

  QJsonObject obj;
  QJsonObject out_obj;

  ProcessLogic p;

  switch (type) {
    case MqttType::Real:

      setType(MqttType::Real);

      // 整机实际运行
      obj.insert(p.node(), "system_physics_running");
      break;

    case MqttType::Mock:

      setType(MqttType::Mock);
      // 整机实际模拟运行
      obj.insert(p.node(), "system_virtual_running");

      break;

    default:
      return GeneralUtils::returnInfo(false, "类型错误");
      break;
  }

  // 需要满足解析的结构才能被解析出来
  out_obj.insert("data", obj);

  data.prepend(out_obj);

  json = p.parsingProcessListToJson(data);

  if (realClient->sendMessageJson(json)) {
    // 订阅地址
    receiveClient->subscribeAdd();
    setRunning(true);
    return GeneralUtils::returnInfo(true, "连接成功");
  }

  return GeneralUtils::returnInfo(false, "运行失败");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-29
     * @Creator          Nueck
     * @FuncPurpose      处理信号中断
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttLogic::brokerDisconnected() {
  if (times > 0) {
    qInfo() << "服务器连接断开";
    // 设置停止
    setRunning(false);
    setConnectionStatus(false);

    // 重新连接
    connectToServer();
    times--;
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-30
     * @Creator          Nueck
     * @FuncPurpose      处理两个服务的连接
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttLogic::handleConnected() {
  if (realClient->m_connectedStatus && receiveClient->m_connectedStatus) {
    setConnectionStatus(true);
    times = TIMES;
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-30
     * @Creator          Nueck
     * @FuncPurpose      重新连接（给qml留的）
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void MqttLogic::reConnectToServer() {
  qInfo() << "重新连接";
  times = 1;
  connectToServer();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      停止运行
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttLogic::stopRun(int id) {
  // 停止连接服务器
  realClient->stopService(id);

  // 取消所有订阅
  receiveClient->unAllSubscribe();

  // 设置停止
  setRunning(false);
}

bool MqttLogic::getRunning() const { return running; }

void MqttLogic::setRunning(bool newRunning) {
  if (running == newRunning) return;
  running = newRunning;
  emit runningChanged();
}

MqttLogic::MqttType MqttLogic::getType() const { return m_type; }

void MqttLogic::setType(const MqttLogic::MqttType& newType) {
  if (m_type == newType) return;
  m_type = newType;
  emit typeChanged();
}

MqttClient* MqttLogic::getMqttClient() const { return realClient; }

void MqttLogic::setMqttClient(MqttClient* newMqttClient) {
  if (realClient == newMqttClient) return;
  realClient = newMqttClient;
  emit mqttClientChanged();
}

bool MqttLogic::getConnectionStatus() const { return connectionStatus; }

void MqttLogic::setConnectionStatus(bool newConnectionStatus) {
  if (connectionStatus == newConnectionStatus) return;
  connectionStatus = newConnectionStatus;
  emit connectionStatusChanged();
}
