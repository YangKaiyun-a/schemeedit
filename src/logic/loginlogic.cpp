#include "loginlogic.h"

LoginLogic::LoginLogic(QObject *parent)
    : QObject{parent}
{

}

/*-----------------------------------------------------------------
     * @FuncName
     * @CreatTime        2022-11-08
     * @Creator          Nueck
     * @FuncPurpose      登录业务处理
     * @InputParam       无
     * @OutputParam      无
     * @Return           无
------------------------------------------------------------------*/
void LoginLogic::login(){

    Q_EMIT success();
    return;

    Q_EMIT failure("str");
    return;

}
