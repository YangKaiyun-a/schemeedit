#ifndef DATACONNECT_H
#define DATACONNECT_H

#include <QObject>
#include <QSettings>
#include <QSqlDatabase>
#include <QSqlError>
#include <QThread>

struct DataConnectPrivate
{
    DataConnectPrivate();
    ~DataConnectPrivate();

    bool InitDataBase();  // 初始化数据库

    void SettingInit();  // 设置参数初始化

    bool InitSqliteDataBase();  // 初始化sqllite数据库

    void configFilePath();  // 配置文件位置
};



class DataConnect : public QObject {
    Q_OBJECT
    Q_PROPERTY(bool connected READ getConnected WRITE setConnected NOTIFY connectedChanged)

public:
    explicit DataConnect(QObject* parent = nullptr);
    ~DataConnect();

    Q_INVOKABLE void connectDataBase();     // 连接数据库

    Q_INVOKABLE void disconnectDataBase();  // 断开数据库连接

    static DataConnect& GetInstance()
    {
        static DataConnect m_DataConnect;
        return m_DataConnect;
    }

signals:
    void connectedChanged();

public:
    bool connected = false;

    bool getConnected() const;
    void setConnected(bool newConnected);

private:
    DataConnectPrivate* D;
};

#endif  // DATACONNECT_H
