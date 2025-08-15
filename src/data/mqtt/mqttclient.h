#ifndef MQTTCLIENT_H
#define MQTTCLIENT_H

// 设备复位
#define MODULE_RESET "hcsci/control/module_reset"
// 执行方案(json)
#define EXECUTIVE_SCHEME "hcsci/control/raw_json"
// 实时动作节点提交(json)
#define ACTION_NODE "hcsci/report/action_node"
// 错误信息提交(json)
#define FAULT_MESSAGE "hcsci/report/fault_message"
// 停止topic
#define WORKFLOW_CONTROL_STOP "hcsci/control/stop"

// test topic
#define TEST "hcsci/scheme/test"

#include <QDataStream>
#include <QMqttClient>
#include <QObject>
#include <QSettings>
#include <QThread>

struct GatherMessageStruct : public QObject {
  Q_OBJECT

 public:
  enum actionState {
    START = 0,  // 动作开始
    FINISH,     // 动作结束
    UNDEFINED
  };
  Q_ENUM(actionState);

  Q_PROPERTY(QString actionId MEMBER actionId)
  Q_PROPERTY(QString actionName MEMBER actionName)
  Q_PROPERTY(QString actuator MEMBER actuator)
  Q_PROPERTY(QString tableId MEMBER tableId);
  Q_PROPERTY(QString flowId MEMBER flowId);
  Q_PROPERTY(QString state MEMBER state);
  Q_PROPERTY(QString tipType MEMBER tipType);
  Q_PROPERTY(QString boardName MEMBER boardName);
  Q_PROPERTY(QString holeIndex MEMBER holeIndex);
  Q_PROPERTY(QString quantity MEMBER quantity);
  Q_PROPERTY(QString stageMessage MEMBER stageMessage);
  Q_PROPERTY(QString duration MEMBER duration);

  QString actionId = "actionId";          // 动作ID
  QString actionName = "actionName";      // 动作名称
  QString actuator = "actuator";          // 执行动作机构
  QString tableId = "tableId";            // 执行机构所在台面id
  QString flowId = "flowId";              // 动作所属流程id
  QString state = "state";                // 动作状态
  QString tipType = "tipType";            // tip头类型
  QString boardName = "boardName";        // 板位名称
  QString holeIndex = "holeIndex";        // 位置索引
  QString quantity = "quantity";          // 取头数量
  QString stageMessage = "stageMessage";  // 阶段名称
  QString duration = "duration";  // 动作持续时间，只对吸磁、振荡动作生效
};

class MqttClient : public QMqttClient {
  Q_OBJECT
  Q_PROPERTY(bool connectedStatus READ connectedStatus WRITE setConnectedStatus
                 NOTIFY connectedStatusChanged)

 public:
  explicit MqttClient(QObject *parent = nullptr);
  ~MqttClient();

  enum SignalType { Normal, Error, Stop, Sub };
  Q_ENUM(SignalType);

 public:
  bool sendMessageJson(QVariantMap json);  // 发送消息接送
  bool stopService(int id);                // 停止服务

  void connected(QString host, int port,
                 QString type);  // 根据不同主机信息连接不同服务器
  void subscribeAdd();           // 订阅地址
  void unAllSubscribe();         // 取消所有的订阅

 signals:

  void subAddressChanged();

  void pubAddressChanged();

  void messages(QVariantMap messages, int type);

  void mqttDisconnect();

  void connectedStatusChanged();

 private slots:

  void handleConnected();
  void updateLogStateChange();
  void brokerDisconnected();
  void onMessageReceived(const QByteArray &message,
                         const QMqttTopicName &topic);
  void handleSubscribeState(QMqttSubscription::SubscriptionState state);

 private:
  void handleMessage(const QByteArray &message, SignalType type);

 public:
  bool m_connectedStatus = false;

  bool connectedStatus() const;
  void setConnectedStatus(bool newConnectedStatus);

 private:
  QMqttSubscription *nodeSub;
  QMqttSubscription *errorSub;
  QMqttSubscription *testSub;
  QString m_type;
};

#endif  // MQTTCLIENT_H
