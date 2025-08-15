#ifndef MQTTLOGIC_H
#define MQTTLOGIC_H

#define TIMES 5;

#include <QObject>

#include "data/mqtt/mqttclient.h"

class MqttLogic : public QObject {
  Q_OBJECT
  Q_PROPERTY(
      bool running READ getRunning WRITE setRunning NOTIFY runningChanged)
  Q_PROPERTY(MqttClient* mqttClient READ getMqttClient WRITE setMqttClient
                 NOTIFY mqttClientChanged)
  Q_PROPERTY(MqttType type READ getType WRITE setType NOTIFY typeChanged)
  Q_PROPERTY(bool connectionStatus READ getConnectionStatus WRITE
                 setConnectionStatus NOTIFY connectionStatusChanged)

 public:
  explicit MqttLogic(QObject* parent = nullptr);

  enum MqttType { Real, Mock, Receive };
  Q_ENUM(MqttType);

 signals:

  void mqttClientChanged();

  void runningChanged();

  void typeChanged();

  void connectionStatusChanged();

 public:
  Q_INVOKABLE QVariantMap startRun(QVariantList data, MqttLogic::MqttType type);
  Q_INVOKABLE void stopRun(int id);
  Q_INVOKABLE void reConnectToServer();

 public:
  MqttClient* getMqttClient() const;
  void setMqttClient(MqttClient* newMqttClient);
  bool getRunning() const;
  void setRunning(bool newRunning);

  MqttType getType() const;
  void setType(const MqttType& newType);

  bool getConnectionStatus() const;
  void setConnectionStatus(bool newConnectionStatus);

 private:
  // 连接服务
  void connectToServer();

 private slots:
  void brokerDisconnected();
  void handleConnected();

 private:
  MqttClient* realClient;     // 运行的服务器
  MqttClient* receiveClient;  // 接受消息的服务器
  bool running = false;
  MqttType m_type;
  bool connectionStatus;
  int times = TIMES;
};

#endif  // MQTTLOGIC_H
