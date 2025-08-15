#include "dataconnect.h"

#include "data/Constant.h"

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-20
     * @Creator          Nueck
     * @FuncPurpose      初始化数据配置文件结构
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
DataConnectPrivate::DataConnectPrivate() {
    // 配置文件信息
    configFilePath();
    // 判断文件是否存在
    if (!QFile::exists(GlobConstant::Get().configFile)) {
        QFile load_file(GlobConstant::Get().configFile);

        if (Q_UNLIKELY(!load_file.open(QIODevice::ReadOnly | QIODevice::Append) ||
                       !load_file.exists())) {
            qWarning() << "--------配置文件创建失败--------";
            return;
        }
        load_file.close();

        // 设备参数初始化
        SettingInit();
    }
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      析构函数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
DataConnectPrivate::~DataConnectPrivate()
{
    QString remoteData = QStringLiteral("@0x%1").arg(quintptr(QThread::currentThreadId()), 16, 16, QLatin1Char('0'));
    QSqlDatabase::database(remoteData).close();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-20
     * @Creator          Nueck
     * @FuncPurpose      数据库初始化
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
bool DataConnectPrivate::InitDataBase()
{
    // 配置文件初始化
    QSettings settings(GlobConstant::Get().configFile, QSettings::IniFormat);

    // 默认不连接
    if (!settings.value("DataBase/Connected", false).toBool())
    {
        qInfo("--------外部数据库配置选项连接为false--------");
        return false;
    }

    settings.beginGroup("DataBase");
    // 读取配置文件信息
    int port = settings.value("Port", 3306).toInt();
    QString hostName = settings.value("HostName").toString();
    QString dataName = settings.value("DataName").toString();
    QString dataBaseName = settings.value("DataBaseName").toString();
    QString userName = settings.value("UserName").toString();
    QString password = settings.value("Password").toString();
    settings.endGroup();

    // 名称的末尾结尾为0
    QString connectionName = QStringLiteral("@0x%1").arg(quintptr(QThread::currentThreadId()), 16, 16, QLatin1Char('0'));

    // 连接数据库
    QSqlDatabase sql = QSqlDatabase::addDatabase(dataName, connectionName);
    //设置超时时间
    sql.setConnectOptions( "connect_timeout=3" );
    sql.setHostName(hostName);  // 数据库服务器IP
    sql.setUserName(userName);  // 数据库用户名
    sql.setPassword(password);  // 数据库用户名密码
    sql.setPort(port);
    sql.setDatabaseName(dataBaseName);  // 数据库名

    // 判断数据库是否连接
    if (!sql.open())
    {

        if (sql.lastError().type() == QSqlError::ConnectionError)
        {
            // 连接超时
            qDebug() << "Connection timed out";
        }
        else
        {
            // 其他连接错误
            qWarning() << "--------外部数据库 数据库连接失败----";
            qDebug() << sql.lastError().text();
        }

        return false;
    }

    qInfo() << "--------外部数据库 数据库连接成功-------- ";

    // 标记连接成功
    return true;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-12-01
     * @Creator          Nueck
     * @FuncPurpose      设置参数初始化
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void DataConnectPrivate::SettingInit() {
    // 设置默认值
    QSettings settings(GlobConstant::Get().configFile, QSettings::IniFormat);

    // 设置基本的数据库的信息
    settings.beginGroup("DataBase");
    settings.setValue("Connected", false);  // 默认连接数据库
    settings.setValue("HostName", "127.0.0.1");
    settings.setValue("Port", 3306);
    settings.setValue("DataName", "QMYSQL");
    settings.setValue("UserName", "root");
    settings.setValue("Password", "123456");
    settings.setValue("DataBaseName", "gl01_dev");
    settings.endGroup();

    // 设置Mqtt服务
    settings.beginGroup("Mqtt");
    settings.setValue("Host", "127.0.0.1");
    settings.setValue("HostPort", 1883);
    settings.setValue("ReceiveHost", "127.0.0.1");
    settings.setValue("ReceivePort", 1883);
    settings.endGroup();

    // 设置分支类型情况
    settings.beginGroup("Type");
    settings.setValue("BranchData", "string");
    settings.setValue("openRealRun", false);
    settings.endGroup();
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2023-01-05
     * @Creator          Nueck
     * @FuncPurpose      配置文件位置
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/

void DataConnectPrivate::configFilePath() {
    // 启动时候就生成config和data的目录
    GlobConstant::Get().configDir.setPath("config");
    GlobConstant::Get().dataDir.setPath("data");

    // 创建config文件夹(如果不存在)
    if (!GlobConstant::Get().configDir.exists()) {
        GlobConstant::Get().configDir.mkpath(".");  // 可以递归创建文件夹
    }

    // 创建data文件夹(如果不存在)
    if (!GlobConstant::Get().dataDir.exists()) {
        GlobConstant::Get().dataDir.mkpath(".");
    }

    // 配置文件路径
    GlobConstant::Get().configFile =
        GlobConstant::Get().configDir.absoluteFilePath("config.ini");

    // 配置data中流程数据获取文件位置
    GlobConstant::Get().processDataFile =
        GlobConstant::Get().dataDir.absoluteFilePath("processData.json");
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-21
     * @Creator          Nueck
     * @FuncPurpose      构造函数（初始化私有类）
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
DataConnect::DataConnect(QObject* parent) : QObject{parent}, D(new DataConnectPrivate)
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-25
     * @Creator          Nueck
     * @FuncPurpose      析构函数
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
DataConnect::~DataConnect()
{
    // 避免内存泄露
    delete D;
    D = nullptr;
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-21
     * @Creator          Nueck
     * @FuncPurpose      连接数据库的接口
     * @InputParam       无
     * @OutputParam      无
     * @Return           连接情况
------------------------------------------------------------------*/
void DataConnect::connectDataBase()
{
    if (D->InitDataBase())
        setConnected(true);
    else
        setConnected(false);
}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-10-31
     * @Creator          Nueck
     * @FuncPurpose      断了开外部数据库的连接
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void DataConnect::disconnectDataBase() {
    // 获取当前线程的名称（外部数据库为0）
    QString connectionName = QStringLiteral("@0x%1").arg(
        quintptr(QThread::currentThreadId()), 16, 16, QLatin1Char('0'));

    // 关闭数据库连接
    QSqlDatabase::database(connectionName).removeDatabase(connectionName);
}

bool DataConnect::getConnected() const { return connected; }

void DataConnect::setConnected(bool newConnected) {
    if (connected == newConnected) return;
    connected = newConnected;
    emit connectedChanged();
}
