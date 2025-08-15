#ifndef LOGINLOGIC_H
#define LOGINLOGIC_H

#include <QObject>

class LoginLogic : public QObject
{

    Q_OBJECT
public:
    explicit LoginLogic(QObject *parent = nullptr);

signals:

    void success();
    void failure(QString);

public:
    Q_INVOKABLE void login();//登录事件

};

#endif // LOGINLOGIC_H
