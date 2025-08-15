#include "mqttclient.h"

#include "utils/generalutils.h"

MqttClient::MqttClient(QObject *parent) : QMqttClient{parent} {}

MqttClient::~MqttClient() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-04
     * @Creator          Nueck
     * @FuncPurpose      发送消息接送文件
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool MqttClient::sendMessageJson(QVariantMap json) {
  // 消息接受
  if (this->state() == QMqttClient::Connected) {
    // 测试使用的

    // 将json数据转成btye
    QByteArray byte = GeneralUtils::fromVariantMapToQByteArray(json);

    qDebug() << this->state();

    // 发布消息
    QString str(EXECUTIVE_SCHEME);
    int num = this->publish(str, byte, 1);

    if (num != 0) {
      return true;
    }
    return false;
  }
  return false;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      连接服务器
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::connected(const QString host, int port, QString type) {
  m_type = type;

  setHostname(host);
  setPort(port);
  this->connectToHost();

  // 连接信号
  connect(this, &QMqttClient::stateChanged, this,
          &MqttClient::updateLogStateChange);
  connect(this, &QMqttClient::disconnected, this,
          &MqttClient::brokerDisconnected);
  // 连接成功的信号
  connect(this, &QMqttClient::connected, this, &MqttClient::handleConnected);
  // 消息接受的信号
  connect(this, &QMqttClient::messageReceived, this,
          &MqttClient::onMessageReceived);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-04
     * @Creator          Nueck
     * @FuncPurpose      处理连接成功
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::handleConnected() {
  // 连接成功
  setConnectedStatus(true);
  qInfo() << "--------" << m_type << ":Mqtt连接成功--------";
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-03
     * @Creator          Nueck
     * @FuncPurpose      处理状态变化
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::updateLogStateChange() {}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-03
     * @Creator          Nueck
     * @FuncPurpose      处理信号中断
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::brokerDisconnected() {
  setConnectedStatus(false);
  Q_EMIT mqttDisconnect();
}
/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-03
     * @Creator          Nueck
     * @FuncPurpose      处理收到的消息
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::onMessageReceived(const QByteArray &message,
                                   const QMqttTopicName &topic) {
  // 过滤无效订阅
  if (topic.isValid()) {
    // 判断订阅的节点信息
    if (topic.name() == ACTION_NODE || topic.name() == TEST) {
      handleMessage(message, SignalType::Normal);
    }
    if (topic.name() == FAULT_MESSAGE) {
      handleMessage(message, SignalType::Error);
    }
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      处理订阅的连个状态
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void MqttClient::handleSubscribeState(
    QMqttSubscription::SubscriptionState state) {
  Q_UNUSED(state);

  if (errorSub->state() == QMqttSubscription::Subscribed &&
      nodeSub->state() == QMqttSubscription::Subscribed &&
      testSub->state() == QMqttSubscription::Subscribed) {
    QVariantMap map;
    map["message"] = "全部地址订阅成功";
    Q_EMIT messages(map, SignalType::Sub);
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      停止服务
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool MqttClient::stopService(int id) {
  // 发送信息

  if (this->state() == QMqttClient::Connected) {
    // 发布消息
    // 将id转成二进制数据
    QByteArray byte = GeneralUtils::fromIntToQByteArray(id);

    QString str(WORKFLOW_CONTROL_STOP);
    int num = this->publish(str, byte, 2);
    if (num == 0) return false;
  }
  return true;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-10
     * @Creator          Nueck
     * @FuncPurpose      订阅地址
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::subscribeAdd() {
  if (this->state() == QMqttClient::Connected) {
    // 订阅节点信息地址
    nodeSub = this->subscribe(QMqttTopicFilter(ACTION_NODE), 2);
    errorSub = this->subscribe(QMqttTopicFilter(FAULT_MESSAGE), 2);
    testSub = this->subscribe(QMqttTopicFilter(TEST), 2);

    // 连接订阅信号
    connect(errorSub, &QMqttSubscription::stateChanged, this,
            &MqttClient::handleSubscribeState);
    connect(nodeSub, &QMqttSubscription::stateChanged, this,
            &MqttClient::handleSubscribeState);
    connect(testSub, &QMqttSubscription::stateChanged, this,
            &MqttClient::handleSubscribeState);
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      取消订阅
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void MqttClient::unAllSubscribe() {
  if (this->state() == QMqttClient::Connected) {
    this->unsubscribe(QMqttTopicFilter(ACTION_NODE));
    this->unsubscribe(QMqttTopicFilter(FAULT_MESSAGE));
    this->unsubscribe(QMqttTopicFilter(TEST));
  }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-06
     * @Creator          Nueck
     * @FuncPurpose      处理数据
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void MqttClient::handleMessage(const QByteArray &message, SignalType type) {
  // 将数据赋值给messages（数据处理）
  // 将数据序列化
  QVariantMap m_map;
  QJsonDocument m_doc = GeneralUtils::fromStringToJson(message);
  if (m_doc.isObject()) {
    QJsonObject m_obj = m_doc.object();
    QJsonObject obj;
    obj["message"] = m_obj;
    m_map = obj.toVariantMap();
  }
  Q_EMIT messages(m_map, type);
}

bool MqttClient::connectedStatus() const { return m_connectedStatus; }

void MqttClient::setConnectedStatus(bool newConnectedStatus) {
  if (m_connectedStatus == newConnectedStatus) return;
  m_connectedStatus = newConnectedStatus;
  emit connectedStatusChanged();
}
