#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include "app_environment.h"
#include "data/datainit.h"
#include "log/loghandler.h"
#include "register/registertoqml.h"
#include "test/testclass.h"

int main(int argc, char* argv[])
{
    // 设置环境变量
    set_qt_environment();

    QGuiApplication app(argc, argv);

    // 高分辨率下的缩放策略（不舍入）
    app.setAttribute(Qt::AA_EnableHighDpiScaling);
    app.setHighDpiScaleFactorRoundingPolicy(Qt::HighDpiScaleFactorRoundingPolicy::Round);

    // QT的日志框架（初始化)
    LogHandler::Get().installMessageHandler();

    // 注册类（单例）
    RegisterToQml::GetInstance();

    // 数据初始化
    DataInit::GetInstance();

    QQmlApplicationEngine engine;

    const QUrl url("qrc:/main.qml");
    QObject::connect(
        &engine, &QQmlApplicationEngine::objectCreated, &app,
        [url](QObject* obj, const QUrl& objUrl) {
            if (!obj && url == objUrl) QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);

    // 添加导入包的位置
    engine.addImportPath("qrc:/imports");
    engine.addImportPath("qrc:/ui");
    engine.load(url);

// 如果是debug，添加测试模块
#ifdef QT_DEBUG
    // 测试类基本的接口测试在这里
    TestClass::GetInstance();
#endif

    // 事件循环后
    int ret = app.exec();

    // 程序序结束时释放LogHandler的资源
    LogHandler::Get().uninstallMessageHandler();

    return ret;
}
