#ifndef REGISTERTOQML_H
#define REGISTERTOQML_H

#include <QJSValue>
#include <QObject>
#include <QQmlEngine>

class RegisterToQml : public QObject {
    Q_OBJECT
public:
    explicit RegisterToQml(QObject* parent = nullptr);
    ~RegisterToQml();

    // 使用单例
    static RegisterToQml& GetInstance()
    {
        static RegisterToQml m_registerToQml;
        return m_registerToQml;
    }

signals:

    // TODO:qml调用信号（触发实例注册的延迟可以进行初始化优化）

private:
    void Backend();

    void Model();

    void DataTable();

    // 数据库连接
    void DataBase();

    // 自定义类型
    void CustomType();

    // 需要的struct
    void Struct();
};

#endif  // REGISTERTOQML_H
